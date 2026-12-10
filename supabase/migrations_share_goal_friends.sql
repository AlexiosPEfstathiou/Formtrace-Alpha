-- JF (owner 2026-12-10): from "Your journey", a trainee can tell chosen friends that a goal is complete, so they can
-- congratulate. Sends a push to each chosen CONFIRMED friend (kind 'achievement'); the goal already shows in their In touch
-- feed, where the Congratulate button lives. Once per friend per goal. Safe to run twice.
create or replace function public.share_goal_with_friends(p_eng uuid, p_to uuid[])
returns integer language plpgsql security definer set search_path = public as $$
declare e record; nm text; f uuid; n integer := 0;
begin
  select id, trainee_id, goal_title, status into e from public.engagements where id = p_eng;
  if e.id is null or e.trainee_id <> auth.uid() then raise exception 'not your goal'; end if;
  if e.status <> 'completed' then raise exception 'goal not completed'; end if;
  select public.public_name(display_name, coalesce(name_style,'first')) into nm from public.profiles where id = auth.uid();
  if to_regclass('public.push_outbox') is null then return 0; end if;
  foreach f in array coalesce(p_to, '{}'::uuid[]) loop
    continue when f = auth.uid() or not public.are_connected(auth.uid(), f);
    continue when exists (select 1 from public.push_outbox where to_user = f and kind = 'achievement'
                           and title = coalesce(nm,'Your friend') || ' completed a goal'
                           and body = left('"' || coalesce(e.goal_title,'A goal') || '" - send your congratulations', 160));
    insert into public.push_outbox (to_user, kind, title, body, url)
    values (f, 'achievement', coalesce(nm,'Your friend') || ' completed a goal',
            left('"' || coalesce(e.goal_title,'A goal') || '" - send your congratulations', 160), '/#intouch');
    n := n + 1;
  end loop;
  return n;
end; $$;
revoke execute on function public.share_goal_with_friends(uuid, uuid[]) from public, anon, authenticated;
grant execute on function public.share_goal_with_friends(uuid, uuid[]) to authenticated;
-- Verify: expect one row, security definer = true
select proname, prosecdef from pg_proc where proname = 'share_goal_with_friends';
