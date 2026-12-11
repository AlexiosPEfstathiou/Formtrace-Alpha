-- JU (owner go 2026-12-11): a week never costs more than its weekly price. Missed sessions are charged only up to the
-- agreed sessions left after the reviewed ones (missed_count still records every missed session).
create or replace function public.recompute_cycle(p_engagement uuid, p_cycle_start date)
returns void language plpgsql security definer set search_path to 'public' as $function$
declare
  eng record;
  today date := current_date;
  pay_date date := public.cycle_payment_date(p_cycle_start);
  reviewed int; missed int; billable_rev int; billable_missed int;
  rev_cents int; noshow int; tot int;
  existing_status text;
begin
  select e.id, o.rate_per_workout_cents as weekly_cents,
         o.workouts_per_week_cap as agreed, o.noshow_fraction_pct as pct
    into eng
  from public.engagements e
  left join public.offers o on o.id = e.offer_id
  where e.id = p_engagement;
  if eng.id is null then return; end if;
  if eng.weekly_cents is null or eng.agreed is null or eng.agreed <= 0 then return; end if;

  select status into existing_status from public.payment_cycles
    where engagement_id = p_engagement and cycle_start = p_cycle_start;
  if existing_status = 'paid' then return; end if;

  select
    count(*) filter (where a.status = 'reviewed'),
    count(*) filter (where a.status in ('assigned','submitted') and coalesce(a.due_date,(a.created_at at time zone 'UTC')::date) < today)
    into reviewed, missed
  from public.assigned_workouts a
  where a.engagement_id = p_engagement
    and public.cycle_start_of(coalesce(a.due_date,(a.created_at at time zone 'UTC')::date)) = p_cycle_start;

  billable_rev    := least(reviewed, eng.agreed);
  billable_missed := least(missed, eng.agreed - billable_rev);   -- JU: the weekly price is the ceiling
  rev_cents := round(eng.weekly_cents::numeric * billable_rev / eng.agreed);
  noshow    := round(eng.weekly_cents::numeric * billable_missed / eng.agreed * coalesce(eng.pct,0) / 100.0);
  tot       := least(rev_cents + noshow, eng.weekly_cents);      -- JU: and never above it after rounding

  insert into public.payment_cycles (
    engagement_id, cycle_start, agreed_count, reviewed_count, missed_count,
    weekly_rate_cents, noshow_fraction_pct, reviewed_cents, noshow_cents, total_cents,
    status, payment_date, decided_at
  ) values (
    p_engagement, p_cycle_start, eng.agreed, reviewed, missed,
    eng.weekly_cents, coalesce(eng.pct,0), rev_cents, tot - rev_cents, tot,
    case when today >= pay_date then 'payable' else 'pending' end,
    pay_date,
    case when today >= pay_date then now() else null end
  )
  on conflict (engagement_id, cycle_start) do update
    set reviewed_count = excluded.reviewed_count,
        missed_count   = excluded.missed_count,
        reviewed_cents = excluded.reviewed_cents,
        noshow_cents   = excluded.noshow_cents,
        total_cents    = excluded.total_cents,
        status         = excluded.status,
        decided_at     = coalesce(public.payment_cycles.decided_at, excluded.decided_at);
end;
$function$;
