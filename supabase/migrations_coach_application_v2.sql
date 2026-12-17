-- KE (owner 2026-12-17): coach application v2 - tax residence, certification, languages, exact price per session, niche.
alter table public.coach_applications
  add column if not exists tax_country text,
  add column if not exists tax_city text,
  add column if not exists cert_title text,
  add column if not exists cert_body text,
  add column if not exists cert_year int,
  add column if not exists cert_path text,
  add column if not exists languages text[] not null default '{}',
  add column if not exists price_per_session numeric(8,2),
  add column if not exists price_min numeric(8,2),
  add column if not exists niche text;
do $$ begin
  if not exists (select 1 from pg_constraint where conname='coach_app_niche_len') then
    alter table public.coach_applications add constraint coach_app_niche_len check (niche is null or char_length(niche)<=300);
  end if;
  if not exists (select 1 from pg_constraint where conname='coach_app_price_ok') then
    alter table public.coach_applications add constraint coach_app_price_ok check ((price_per_session is null or price_per_session between 0 and 1000) and (price_min is null or price_min between 0 and 1000));
  end if;
end $$;

-- Applications are written only through this function (status, reviewer and user come from the server).
create or replace function public.submit_coach_application(
  p_full_name text, p_tax_country text, p_tax_city text,
  p_cert_title text, p_cert_body text, p_cert_year int, p_cert_path text,
  p_languages text[], p_price numeric, p_price_min numeric,
  p_experience text, p_niche text, p_note text)
returns uuid language plpgsql security definer set search_path=public as $$
declare v_id uuid; v_uid uuid := auth.uid();
begin
  if v_uid is null then raise exception 'Sign in first'; end if;
  if exists (select 1 from coach_applications where user_id=v_uid and status='pending') then raise exception 'You already have an application under review'; end if;
  if coalesce(trim(p_full_name),'')='' then raise exception 'Add your name'; end if;
  if coalesce(trim(p_tax_country),'')='' or coalesce(trim(p_tax_city),'')='' then raise exception 'Add your country and city of tax residence'; end if;
  if coalesce(trim(p_cert_title),'')='' then raise exception 'Add your main certification'; end if;
  if coalesce(array_length(p_languages,1),0)=0 then raise exception 'Choose at least one language'; end if;
  if p_price is null or p_price<=0 or p_price>1000 then raise exception 'Add the price you would like per session'; end if;
  if p_price_min is not null and (p_price_min<0 or p_price_min>p_price) then raise exception 'The lowest price must not be above your desired price'; end if;
  if char_length(coalesce(p_niche,''))>300 then raise exception 'Keep your niche to 300 characters'; end if;
  if p_cert_path is not null and p_cert_path !~ ('^' || v_uid::text || '/') then p_cert_path := null; end if;
  insert into coach_applications(user_id,status,full_name,qualifications,experience,specialties,note,
      tax_country,tax_city,cert_title,cert_body,cert_year,cert_path,languages,price_per_session,price_min,niche)
  values(v_uid,'pending',trim(p_full_name),trim(p_cert_title),nullif(trim(coalesce(p_experience,'')),''),nullif(trim(coalesce(p_niche,'')),''),nullif(trim(coalesce(p_note,'')),''),
      trim(p_tax_country),trim(p_tax_city),trim(p_cert_title),nullif(trim(coalesce(p_cert_body,'')),''),p_cert_year,p_cert_path,
      (select coalesce(array_agg(distinct trim(l)),'{}') from unnest(p_languages) l where trim(l)<>''),round(p_price,2),round(p_price_min,2),nullif(trim(coalesce(p_niche,'')),''))
  returning id into v_id;
  return v_id;
end $$;
revoke execute on function public.submit_coach_application(text,text,text,text,text,int,text,text[],numeric,numeric,text,text,text) from public, anon, authenticated;
grant execute on function public.submit_coach_application(text,text,text,text,text,int,text,text[],numeric,numeric,text,text,text) to authenticated;
-- The client no longer inserts directly (it could set status and reviewer columns).
revoke insert on public.coach_applications from authenticated;
select column_name from information_schema.columns where table_schema='public' and table_name='coach_applications' and column_name in ('tax_country','languages','price_per_session','niche','cert_path') order by 1;
