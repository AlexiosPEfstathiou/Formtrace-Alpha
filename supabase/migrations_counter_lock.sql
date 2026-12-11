-- JW (owner 2026-12-11): while a trainee's counter offer waits for the coach, the offer is locked - the trainee cannot
-- decline it or send another change until the coach answers (accepting was already pending-only). The client also re-reads
-- the offer before Accept / Decline / Propose a change, so nobody acts on terms they have not seen.
create or replace function public.decline_offer(p_offer uuid, p_reason text default null, p_note text default null)
returns public.offers language plpgsql security definer set search_path = public as $$
declare v public.offers;
begin
  select * into v from public.offers where id = p_offer;
  if not found then raise exception 'offer not found'; end if;
  if v.trainee_id <> auth.uid() then raise exception 'not your offer'; end if;
  if v.status = 'countered' then raise exception 'your proposed change is waiting for the coach - you can decide once they answer'; end if;
  if v.status <> 'pending' then raise exception 'this offer is no longer open'; end if;
  if p_reason is not null and p_reason not in ('price','schedule','other_coach','fit','other') then raise exception 'unknown reason'; end if;
  update public.offers
     set status = 'rejected', decline_reason = p_reason,
         decline_note = left(nullif(trim(coalesce(p_note,'')),''), 500), declined_at = now()
   where id = p_offer returning * into v;
  return v;
end $$;
revoke execute on function public.decline_offer(uuid, text, text) from public, anon, authenticated;
grant execute on function public.decline_offer(uuid, text, text) to authenticated;

create or replace function public.counter_offer(p_offer uuid, p_weeks integer, p_sessions integer, p_weekly_cents integer, p_note text default null::text)
returns offers language plpgsql security definer set search_path to 'public' as $function$
declare v public.offers;
begin
  select * into v from public.offers where id = p_offer;
  if not found then raise exception 'offer not found'; end if;
  if v.trainee_id <> auth.uid() then raise exception 'not your offer'; end if;
  if v.status = 'countered' then raise exception 'your proposed change is waiting for the coach'; end if;
  if v.status <> 'pending' then raise exception 'this offer is no longer open'; end if;
  if p_weeks is null or p_weeks < 1 or p_weeks > 104 then raise exception 'weeks must be 1-104'; end if;
  if p_sessions is null or p_sessions < 1 or p_sessions > 14 then raise exception 'sessions per week must be 1-14'; end if;
  if p_weekly_cents is null or p_weekly_cents < 0 then raise exception 'price must be 0 or more'; end if;
  update public.offers
     set status = 'countered',
         counter_length_weeks = p_weeks, counter_sessions = p_sessions, counter_weekly_cents = p_weekly_cents,
         counter_note = nullif(trim(coalesce(p_note,'')),''), counter_at = now(),
         counter_outcome = null, counter_reply = null, counter_resolved_at = null
   where id = p_offer returning * into v;
  return v;
end;
$function$;

select has_function_privilege('authenticated','public.decline_offer(uuid,text,text)','execute') dec_auth,
       has_function_privilege('anon','public.decline_offer(uuid,text,text)','execute') dec_anon,
       has_function_privilege('authenticated','public.counter_offer(uuid,integer,integer,integer,text)','execute') cnt_auth,
       has_function_privilege('anon','public.counter_offer(uuid,integer,integer,integer,text)','execute') cnt_anon;
