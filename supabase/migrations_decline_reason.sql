-- JR (owner 2026-12-11): the trainee declines an offer with a reason that reaches the coach.
alter table public.offers add column if not exists decline_reason text;
alter table public.offers add column if not exists decline_note text;
alter table public.offers add column if not exists declined_at timestamptz;

create or replace function public.decline_offer(p_offer uuid, p_reason text default null, p_note text default null)
returns public.offers language plpgsql security definer set search_path = public as $$
declare v public.offers;
begin
  select * into v from public.offers where id = p_offer;
  if not found then raise exception 'offer not found'; end if;
  if v.trainee_id <> auth.uid() then raise exception 'not your offer'; end if;
  if v.status not in ('pending','countered') then raise exception 'this offer is no longer open'; end if;
  if p_reason is not null and p_reason not in ('price','schedule','other_coach','fit','other') then raise exception 'unknown reason'; end if;
  update public.offers
     set status = 'rejected', decline_reason = p_reason,
         decline_note = left(nullif(trim(coalesce(p_note,'')),''), 500), declined_at = now()
   where id = p_offer returning * into v;
  return v;
end $$;
revoke execute on function public.decline_offer(uuid, text, text) from public, anon, authenticated;
grant execute on function public.decline_offer(uuid, text, text) to authenticated;

-- push to the coach when the trainee declines (side effect: catches its own errors)
create or replace function public.push_on_offer() returns trigger language plpgsql security definer set search_path to 'public' as $function$
begin
  begin
  if tg_op = 'INSERT' and new.status = 'pending' then
    insert into public.push_outbox (to_user, kind, title, body, url)
    values (new.trainee_id, 'offer', '✉ New offer from ' || public._name_of(new.coach_id), coalesce(new.title,'Your goal') || ' · ' || coalesce(new.price_text,''), '/#listings');
  elsif tg_op = 'UPDATE' and new.status = 'countered' and old.status is distinct from 'countered' then
    insert into public.push_outbox (to_user, kind, title, body, url)
    values (new.coach_id, 'offer', '↩ ' || public._name_of(new.trainee_id) || ' proposed a change', coalesce(new.title,'Offer') || ' · 48 h to respond', '/#market');
  elsif tg_op = 'UPDATE' and new.status = 'pending' and old.status = 'countered' then
    insert into public.push_outbox (to_user, kind, title, body, url)
    values (new.trainee_id, 'offer', case when new.counter_outcome='accepted' then '✓ Your change was accepted' else '↩ Original terms kept' end, coalesce(new.title,'Offer') || ' · your decision', '/#listings');
  elsif tg_op = 'UPDATE' and new.status = 'accepted' and old.status is distinct from 'accepted' then
    insert into public.push_outbox (to_user, kind, title, body, url)
    values (new.coach_id, 'offer', '🎉 ' || public._name_of(new.trainee_id) || ' accepted your offer', coalesce(new.title,'Goal'), '/#trainee-home');
  elsif tg_op = 'UPDATE' and new.status = 'rejected' and old.status is distinct from 'rejected' and new.declined_at is not null then
    insert into public.push_outbox (to_user, kind, title, body, url)
    values (new.coach_id, 'offer', public._name_of(new.trainee_id) || ' declined your offer',
      coalesce(new.title,'Offer') || ' · ' || case new.decline_reason when 'price' then 'Price' when 'schedule' then 'Schedule' when 'other_coach' then 'Chose another coach' when 'fit' then 'Not the right fit' when 'other' then 'Other reason' else 'No reason given' end, '/#market');
  end if;
  exception when others then
    raise warning 'push_on_offer skipped: %', sqlerrm;
  end;
  return new;
end; $function$;

select (select count(*) from information_schema.columns where table_schema='public' and table_name='offers' and column_name in ('decline_reason','decline_note','declined_at')) as cols,
       has_function_privilege('authenticated','public.decline_offer(uuid,text,text)','execute') as auth_exec,
       has_function_privilege('anon','public.decline_offer(uuid,text,text)','execute') as anon_exec;
