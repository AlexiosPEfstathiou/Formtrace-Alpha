-- GJ part 2 (2026-12-11): money-rule tests. Runs the REAL functions (recompute_cycle, queue_refund, queue_weekly_releases)
-- on made-up goals inside one transaction and ROLLS EVERYTHING BACK - nothing is kept, no Stripe call is made (the two
-- webhook triggers are switched off inside the transaction as well). Run the whole file as one query (SQL editor or MCP).
-- Expected: every row pass = true. Change :coach / :trainee below only if those test accounts are deleted.
begin;
alter table public.payment_releases disable trigger "release-send";
alter table public.payment_refunds  disable trigger "refund-send";
create temp table t_res (n int, test text, expected text, got text, pass boolean) on commit drop;

do $$
declare
  c  uuid := 'd3e10dff-4883-4ff0-83f1-49854ff7f4f3';   -- test coach (not founding)
  tr uuid := '15c60d9c-3d5b-4d2b-882e-309fca2b7dfb';   -- test trainee
  wk date := date_trunc('week', current_date)::date;   -- this Monday
  past date := wk - 21;                                -- a Monday three weeks ago
  o uuid; e uuid; r record; v bigint; comm numeric; cr bigint;
begin
  comm := coalesce((select value from platform_rates where key='coach_commission_pct'),0);

  ------------------------------------------------------------------ 1. weekly charge (recompute_cycle)
  -- EUR 9 a week, 3 sessions agreed, a missed session costs 50 %: 2 reviewed + 1 missed -> 6.00 + 1.50 = 7.50
  insert into offers (coach_id, trainee_id, title, pitch_video_path, status, rate_per_workout_cents, workouts_per_week_cap, noshow_fraction_pct, length_weeks)
  values (c, tr, 'TEST money 1', 'test.mp4', 'accepted', 900, 3, 50, 4) returning id into o;
  insert into engagements (offer_id, coach_id, trainee_id, goal_title, status) values (o, c, tr, 'TEST money 1', 'active') returning id into e;
  insert into assigned_workouts (engagement_id, snapshot, due_date, status) values
    (e, '{}'::jsonb, past, 'reviewed'), (e, '{}'::jsonb, past+1, 'reviewed'), (e, '{}'::jsonb, past+2, 'assigned');
  perform public.recompute_cycle(e, past);
  select * into r from payment_cycles where engagement_id = e and cycle_start = past;
  insert into t_res values (1, 'cycle: reviewed part (2 of 3 x EUR 9)', '600', r.reviewed_cents::text, r.reviewed_cents = 600);
  insert into t_res values (2, 'cycle: missed part (1 of 3 x 50 %)', '150', r.noshow_cents::text, r.noshow_cents = 150);
  insert into t_res values (3, 'cycle: total = reviewed + missed', '750', r.total_cents::text, r.total_cents = 750);
  -- a 4th reviewed session in the same week is capped at the agreed 3
  insert into assigned_workouts (engagement_id, snapshot, due_date, status) values (e, '{}'::jsonb, past+3, 'reviewed'), (e, '{}'::jsonb, past+4, 'reviewed');
  perform public.recompute_cycle(e, past);
  select * into r from payment_cycles where engagement_id = e and cycle_start = past;
  -- the weekly price is the ceiling (trainee's Payment details: "that is the ceiling") - FAILS until JU is fixed (charged 10.50)
  insert into t_res values (4, 'cycle: a week never costs more than the weekly price', '<= 900', r.total_cents||' (reviewed '||r.reviewed_cents||', missed '||r.noshow_cents||')', r.total_cents <= 900);

  ------------------------------------------------------------------ 2. refund, card, trainee stopped
  -- 4 weeks x EUR 9 = 36 + 2 costs = 38 paid by card; week 1 released; ended now by the trainee:
  -- unreleased 27, the week in progress (9) kept for the coach -> 18 + its share of costs 1 = 19 back
  insert into offers (coach_id, trainee_id, title, pitch_video_path, status, rate_per_workout_cents, workouts_per_week_cap, length_weeks)
  values (c, tr, 'TEST money 2', 'test.mp4', 'accepted', 900, 3, 4) returning id into o;
  insert into engagements (offer_id, coach_id, trainee_id, goal_title, status, end_reason, deposit_at, deposit_amount, deposit_processing, deposit_currency)
  values (o, c, tr, 'TEST money 2', 'ended', 'trainee_stopped', now() - interval '20 days', 3800, 200, 'eur') returning id into e;
  insert into payment_releases (engagement_id, week_start, gross_cents, commission_cents, amount_cents, currency, status, sent_at)
  values (e, wk - 14, 900, 0, 900, 'eur', 'sent', now() - interval '3 days');
  v := public.queue_refund(e);
  select * into r from payment_refunds where engagement_id = e;
  insert into t_res values (5, 'refund (card): amount back', '1900', coalesce(v,0)::text, v = 1900);
  insert into t_res values (6, 'refund (card): rule', 'trainee_stopped', r.rule, r.rule = 'trainee_stopped');
  insert into t_res values (7, 'refund (card): week in progress kept', '900', r.breakdown->>'week_kept_cents', (r.breakdown->>'week_kept_cents')::bigint = 900);
  insert into t_res values (8, 'refund (card): paid = back + kept', '3800', ((r.breakdown->>'card_back_cents')::bigint + (r.breakdown->>'credit_back_cents')::bigint + (r.breakdown->>'kept_cents')::bigint)::text,
          (r.breakdown->>'card_back_cents')::bigint + (r.breakdown->>'credit_back_cents')::bigint + (r.breakdown->>'kept_cents')::bigint = 3800);
  v := public.queue_refund(e);
  insert into t_res values (9, 'refund: never twice for one goal', '0 and 1 row', v||' and '||(select count(*) from payment_refunds where engagement_id=e)||' row', v = 0 and (select count(*) from payment_refunds where engagement_id=e) = 1);

  ------------------------------------------------------------------ 3. refund, paid entirely with credit
  -- 36 price + 2 costs all from credit, nothing released: week in progress 9 kept; 27 + its costs share 1.50 back AS CREDIT, nothing to the card
  insert into offers (coach_id, trainee_id, title, pitch_video_path, status, rate_per_workout_cents, workouts_per_week_cap, length_weeks)
  values (c, tr, 'TEST money 3', 'test.mp4', 'accepted', 900, 3, 4) returning id into o;
  insert into engagements (offer_id, coach_id, trainee_id, goal_title, status, end_reason, deposit_at, deposit_amount, deposit_processing, deposit_credit_cents, deposit_currency)
  values (o, c, tr, 'TEST money 3', 'ended', 'trainee_stopped', now() - interval '2 days', 0, 200, 3800, 'eur') returning id into e;
  v := public.queue_refund(e);
  select coalesce(sum(amount_cents),0) into cr from trainee_credits where source_engagement = e;
  insert into t_res values (10, 'refund (credit): nothing to the card', '0', v::text, v = 0);
  insert into t_res values (11, 'refund (credit): returned as credit', '2850', cr::text, cr = 2850);

  ------------------------------------------------------------------ 4. comp goal (free code): no money either way
  insert into offers (coach_id, trainee_id, title, pitch_video_path, status, rate_per_workout_cents, workouts_per_week_cap, length_weeks)
  values (c, tr, 'TEST money 4', 'test.mp4', 'accepted', 900, 3, 4) returning id into o;
  insert into engagements (offer_id, coach_id, trainee_id, goal_title, status, end_reason, deposit_at, deposit_amount, deposit_credit_cents, deposit_currency)
  values (o, c, tr, 'TEST money 4', 'ended', 'trainee_stopped', now() - interval '2 days', 0, 0, 'eur') returning id into e;
  v := public.queue_refund(e);
  select * into r from payment_refunds where engagement_id = e;
  insert into t_res values (12, 'refund (comp): skipped, nothing back', 'comp / skipped / 0', r.rule||' / '||r.status||' / '||v, r.rule='comp' and r.status='skipped' and v=0);

  ------------------------------------------------------------------ 5. an ACTIVE goal is never refunded (GD backstop)
  insert into offers (coach_id, trainee_id, title, pitch_video_path, status, rate_per_workout_cents, workouts_per_week_cap, length_weeks)
  values (c, tr, 'TEST money 5', 'test.mp4', 'accepted', 900, 3, 4) returning id into o;
  insert into engagements (offer_id, coach_id, trainee_id, goal_title, status, deposit_at, deposit_amount, deposit_processing, deposit_currency)
  values (o, c, tr, 'TEST money 5', 'active', now() - interval '30 days', 3800, 200, 'eur') returning id into e;   -- paid before the weeks tested in 6
  v := public.queue_refund(e);
  insert into t_res values (13, 'refund: active goal refused', '0, no row', v||', '||(select count(*) from payment_refunds where engagement_id=e)||' row', v = 0 and not exists (select 1 from payment_refunds where engagement_id=e));

  ------------------------------------------------------------------ 6. weekly release to the coach
  -- a closed, delivered week past its hold -> one release of EUR 9 less commission; a neutral week -> none; never above the price paid
  update engagements set status = 'active' where id = e;   -- reuse goal 5 (paid 38: price 36)
  insert into week_closures (engagement_id, week_start, assigned_count, completed_count, neutral, closed_at)
  values (e, past, 3, 3, false, now() - interval '15 days'), (e, past + 7, 0, 0, true, now() - interval '15 days');
  perform public.queue_weekly_releases();
  select * into r from payment_releases where engagement_id = e and week_start = past;
  insert into t_res values (14, 'release: delivered week paid (gross)', '900', coalesce(r.gross_cents::text,'none'), r.gross_cents = 900);
  insert into t_res values (15, 'release: coach gets gross - commission', (900 - round(900*comm/100))::text, coalesce(r.amount_cents::text,'none'), r.amount_cents = 900 - round(900*comm/100));
  insert into t_res values (16, 'release: neutral week pays nothing', 'no row', (select count(*) from payment_releases where engagement_id=e and week_start=past+7)||' row', not exists (select 1 from payment_releases where engagement_id=e and week_start=past+7));
  -- cap: three more weeks of 9 already released = 36 in total -> a further closed week releases nothing
  insert into payment_releases (engagement_id, week_start, gross_cents, commission_cents, amount_cents, currency, status, sent_at)
  values (e, past - 7, 900, 0, 900, 'eur', 'sent', now()), (e, past - 14, 900, 0, 900, 'eur', 'sent', now()), (e, past - 21, 900, 0, 900, 'eur', 'sent', now());
  insert into week_closures (engagement_id, week_start, assigned_count, completed_count, neutral, closed_at) values (e, past + 14, 3, 3, false, now() - interval '15 days');
  perform public.queue_weekly_releases();
  insert into t_res values (17, 'release: never more than the price paid', '<= 3600', (select sum(gross_cents) from payment_releases where engagement_id=e)::text, (select sum(gross_cents) from payment_releases where engagement_id=e) <= 3600);
end $$;

------------------------------------------------------------------ 7. live data checks (read-only)
insert into t_res select 20, 'live: every weekly charge = reviewed + missed', '0 bad', count(*)||' bad', count(*) = 0
  from payment_cycles where total_cents is distinct from coalesce(reviewed_cents,0) + coalesce(noshow_cents,0);
insert into t_res select 21, 'live: releases never above the price paid', '0 goals', count(*)||' goals', count(*) = 0 from (
  select e.id from engagements e join payment_releases pr on pr.engagement_id = e.id and pr.status in ('queued','sent')
  where not e.goal_title like 'TEST money%'
  group by e.id, e.deposit_amount, e.deposit_credit_cents, e.deposit_processing
  having sum(pr.gross_cents) > coalesce(e.deposit_amount,0) + coalesce(e.deposit_credit_cents,0) - coalesce(e.deposit_processing,0)) x;
insert into t_res select 22, 'live: no refund above what was paid by card', '0', count(*)::text, count(*) = 0
  from payment_refunds rf join engagements e on e.id = rf.engagement_id where rf.amount_cents > coalesce(e.deposit_amount,0);
insert into t_res select 23, 'live: at most one refund per goal', '0', count(*)::text, count(*) = 0
  from (select engagement_id from payment_refunds group by 1 having count(*) > 1) x;
insert into t_res select 24, 'live: no trainee with a negative credit balance', '0', count(*)::text, count(*) = 0
  from (select trainee_id from trainee_credits group by 1 having sum(amount_cents) < 0) x;

insert into t_res select 25, 'live: no week charged above its weekly price', '0', count(*)::text, count(*) = 0
  from payment_cycles pc where pc.total_cents > pc.weekly_rate_cents;

select n, test, expected, got, pass from t_res order by n;
rollback;
