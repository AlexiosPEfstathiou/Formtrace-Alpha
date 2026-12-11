-- JX (owner 2026-12-11): coach points are CLAIMED, never auto-paid (rule IB). The coach-action triggers now record an earned,
-- unclaimed reward in points_pending; the coach taps "Claim +N" on Home (claim_pending_points) and only then does it reach
-- points_ledger. Points already paid stay paid.
create table if not exists public.points_pending (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  amount integer not null check (amount > 0),
  reason text not null,
  ref text not null unique,
  created_at timestamptz not null default now(),
  claimed_at timestamptz
);
alter table public.points_pending enable row level security;
drop policy if exists "own pending points" on public.points_pending;
create policy "own pending points" on public.points_pending for select using (user_id = auth.uid());
create index if not exists points_pending_open on public.points_pending (user_id) where claimed_at is null;

create or replace function public._earn_points(p_user uuid, p_pts integer, p_reason text, p_ref text)
returns boolean language plpgsql security definer set search_path = public as $$
begin
  if p_user is null or coalesce(p_pts, 0) <= 0 then return false; end if;
  if exists (select 1 from public.points_ledger where ref = p_ref) then return false; end if;   -- already paid
  insert into public.points_pending (user_id, amount, reason, ref) values (p_user, p_pts, p_reason, p_ref) on conflict (ref) do nothing;
  return found;
exception when others then
  raise warning 'earn points skipped (%): %', p_ref, sqlerrm; return false;
end $$;
revoke execute on function public._earn_points(uuid, integer, text, text) from public, anon, authenticated;

create or replace function public._coach_action_points() returns trigger language plpgsql security definer set search_path to 'public' as $function$
declare j jsonb := to_jsonb(new); o jsonb := case when tg_op = 'UPDATE' then to_jsonb(old) else null end; v_coach uuid; v_tz text;
begin
  begin
    if tg_table_name = 'reviews' then
      perform public._earn_points((j->>'coach_id')::uuid, 5, 'Reviewed a session', 'coach:review:' || (j->>'submission_id'));
    elsif tg_table_name = 'assigned_workouts' then
      select coach_id into v_coach from public.engagements where id = (j->>'engagement_id')::uuid;
      if v_coach is not null and v_coach = auth.uid() then
        perform public._earn_points(v_coach, 2, 'Assigned a session', 'coach:assign:' || (j->>'id'));
      end if;
    elsif tg_table_name = 'offers' then
      if (j->>'counter_resolved_at') is not null and (o->>'counter_resolved_at') is null then
        perform public._earn_points((j->>'coach_id')::uuid, 3, 'Answered a counter-offer', 'coach:counter:' || (j->>'id'));
      end if;
    elsif tg_table_name = 'call_proposals' then
      if (j->>'status') = 'accepted' and coalesce(o->>'status', '') <> 'accepted' then
        select coach_id into v_coach from public.engagements where id = (j->>'engagement_id')::uuid;
        perform public._earn_points(v_coach, 3, 'Arranged a call', 'coach:call:' || (j->>'id'));
      end if;
    elsif tg_table_name = 'macro_goals' then
      select coach_id into v_coach from public.engagements where id = (j->>'engagement_id')::uuid;
      if v_coach is not null and (j->>'set_by')::uuid = v_coach and ((j->>'kcal') is not null or (j->>'protein_g') is not null) then
        perform public._earn_points(v_coach, 2, 'Set calorie goals', 'coach:macros:' || (j->>'engagement_id') || ':' || (j->>'week_start'));
      end if;
    elsif tg_table_name = 'coach_stripe_accounts' then
      if coalesce((j->>'details_submitted')::boolean, false) and coalesce((j->>'transfers_active')::boolean, false) then
        perform public._earn_points((j->>'coach_id')::uuid, 20, 'Finished Stripe payout setup', 'coach:stripe:' || (j->>'coach_id'));
      end if;
    elsif tg_table_name = 'profiles' then
      if (j->>'role') = 'coach' and (j->>'last_market_at') is not null and (j->>'last_market_at') is distinct from (o->>'last_market_at') then
        v_tz := coalesce(nullif(j->>'tz', ''), 'Europe/Dublin');
        perform public._earn_points((j->>'id')::uuid, 1, 'Checked Open goals',
                                    'coach:market:' || (j->>'id') || ':' || ((j->>'last_market_at')::timestamptz at time zone v_tz)::date);
      end if;
    end if;
  exception when others then raise warning 'coach points skipped (%): %', tg_table_name, sqlerrm; end;
  return new;
end $function$;

-- what the signed-in user can claim, grouped by reason
create or replace function public.my_pending_points()
returns table (reason text, n integer, points integer) language sql stable security definer set search_path = public as $$
  select reason, count(*)::int, sum(amount)::int from public.points_pending
   where user_id = auth.uid() and claimed_at is null group by reason order by min(created_at);
$$;
revoke execute on function public.my_pending_points() from public, anon, authenticated;
grant execute on function public.my_pending_points() to authenticated;

-- claim one reason group (or everything when p_reason is null): pays into points_ledger, marks claimed
create or replace function public.claim_pending_points(p_reason text default null)
returns jsonb language plpgsql security definer set search_path = public as $$
declare uid uuid := auth.uid(); r record; v_paid int := 0; v_bal bigint;
begin
  if uid is null then raise exception 'not authenticated'; end if;
  for r in select * from public.points_pending where user_id = uid and claimed_at is null and (p_reason is null or reason = p_reason) for update loop
    if public._award_points(uid, r.amount, r.reason, r.ref) then v_paid := v_paid + r.amount; end if;
    update public.points_pending set claimed_at = now() where id = r.id;
  end loop;
  select coalesce(sum(amount), 0) into v_bal from public.points_ledger where user_id = uid;
  return jsonb_build_object('points', v_paid, 'balance', v_bal);
end $$;
revoke execute on function public.claim_pending_points(text) from public, anon, authenticated;
grant execute on function public.claim_pending_points(text) to authenticated;

-- JX: Calls and Calories tasks open trainees alphabetically (first name shown to the coach)
create or replace function public.coach_todo_targets() returns jsonb language sql stable security definer set search_path to 'public' as $function$
  with wk as (
    select date_trunc('week', now() at time zone coalesce((select tz from public.profiles where id = auth.uid()), 'Europe/Dublin'))::date as mon
  ), mine as (
    select e.id, e.offer_id, e.started_at, lower(coalesce(p.display_name, '')) as nm
      from public.engagements e left join public.profiles p on p.id = e.trainee_id
     where e.coach_id = auth.uid() and e.status = 'active'
  )
  select jsonb_build_object(
    'review', coalesce((select jsonb_agg(id order by first_sub) from (
                 select e.id, min(s.created_at) as first_sub from mine e
                   join public.assigned_workouts aw on aw.engagement_id = e.id and aw.status = 'submitted'
                   left join public.submissions s on s.assigned_id = aw.id
                  group by e.id) x), '[]'::jsonb),
    'assign', coalesce((select jsonb_agg(e.id order by e.started_at) from mine e join public.offers o on o.id = e.offer_id
                  where coalesce(o.workouts_per_week_cap, 0) > (select count(*) from public.assigned_workouts aw where aw.engagement_id = e.id and aw.week_start = (select mon from wk))), '[]'::jsonb),
    'calls',  coalesce((select jsonb_agg(e.id order by e.nm, e.started_at) from mine e
                  where not exists (select 1 from public.call_proposals cp where cp.engagement_id = e.id and cp.status in ('pending','accepted','countered')
                                      and cp.proposed_date between (select mon from wk) and (select mon from wk) + 6)), '[]'::jsonb),
    'macros', coalesce((select jsonb_agg(e.id order by e.nm, e.started_at) from mine e
                  where not exists (select 1 from public.macro_goals mg where mg.engagement_id = e.id and mg.week_start = (select mon from wk))), '[]'::jsonb)
  );
$function$;
