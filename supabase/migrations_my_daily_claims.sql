-- JS (owner 2026-12-11): claimed daily points are read from the database, so another device or a fresh sign-in
-- never shows "Claim" for points already paid. Read-only; the claim functions already pay once per ref.
create or replace function public.my_daily_claims(p_day date)
returns text[] language sql stable security definer set search_path = public as $$
  select coalesce(array_agg(distinct case
           when split_part(ref, ':', 2) = 'workout' and reason = 'Daily task: rest day' then 'rest'
           else split_part(ref, ':', 2) end), '{}')
    from public.points_ledger
   where auth.uid() is not null
     and user_id = auth.uid()
     and ref like 'daily:%'
     and split_part(ref, ':', 3) = auth.uid()::text
     and split_part(ref, ':', 4) = p_day::text;
$$;
revoke execute on function public.my_daily_claims(date) from public, anon, authenticated;
grant execute on function public.my_daily_claims(date) to authenticated;

select has_function_privilege('authenticated','public.my_daily_claims(date)','execute') as auth_exec,
       has_function_privilege('anon','public.my_daily_claims(date)','execute') as anon_exec,
       (select count(*) from public.points_ledger where ref like 'daily:%') as daily_rows;
