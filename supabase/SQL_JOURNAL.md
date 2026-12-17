# SQL journal

Every SQL command handed to the owner, newest at the bottom. **Both Claude accounts read
this at the start of every session.** When SQL is given: add a row with status
`given`. When the owner confirms: change to `run ✓` with the date and the result the
final `select` showed. Never mark `run ✓` without the owner's confirmation.

**Note:** the Supabase SQL editor shows only the LAST statement's result - give one `select` per check.

Statuses: `given` (handed over, not yet confirmed) · `run ✓` (owner confirmed) ·
`pending` (deliberately not run yet) · `unknown` (before this journal; check with the
query below).

## Check what is actually in the database
Run this when a status is `given` or `unknown`; each row says whether that migration's
signature object exists.
```sql
select * from (values
  ('connect_handles',        to_regclass('public.handle_shares') is not null),
  ('connect: set_my_handles',exists (select 1 from pg_proc where proname = 'set_my_handles')),
  ('push',                   to_regclass('public.push_outbox') is not null),
  ('end_goal_early',         exists (select 1 from information_schema.columns where table_schema='public' and table_name='engagements' and column_name='end_kind')),
  ('achievements',           to_regclass('public.user_achievements') is not null),
  ('achievements_v2 (27)',   (select count(*) from public.achievements) = 27),
  ('level_up approved',      exists (select 1 from public.achievements where code='level_up' and approved)),
  ('achievements_backfill',  exists (select 1 from information_schema.columns where table_schema='public' and table_name='user_achievements' and column_name='backfilled')),
  ('dismissals',             to_regclass('public.dismissals') is not null),
  ('streak_badge',           to_regclass('public.streak_badges') is not null),
  ('daily_digest',           to_regclass('public.daily_digest_log') is not null),
  ('daily_digest: pg_cron',  exists (select 1 from pg_extension where extname='pg_cron')),
  ('payment_tracker',        to_regclass('public.coach_payout_details') is not null),
  ('payment_way_out',        exists (select 1 from pg_proc where proname = 'request_payout_details')),
  ('pilot_settings (fees 0)',(select value from public.platform_rates where key='trainee_fee_pct') = 0)
) as t(migration, applied);
```
The two lines that read tables (`achievements_v2`, `level_up`, `pilot_settings`) error
if their table is missing - run the earlier rows first in that case.

## Journal
| Date | Item | SQL | Status | Result / note |
|---|---|---|---|---|
| ≤ 2026-09-19 | many | every `migrations_*.sql` from `schema` to `in_touch_week` (order in HANDOVER.md) | unknown (likely ✓) | The live app uses these features daily, so they are almost certainly applied. |
| 2026-09-21 | CT | `migrations_connect_handles.sql` | run ✓ | Handles saving confirmed working after the grant + `set_my_handles` fixes. |
| 2026-09-21 | CT | `grant update/select (whatsapp, instagram, snapchat, last_market_at) on profiles` | run ✓ | Did not fix the save on its own; the cause was the missing function. |
| 2026-09-21 | CT | `create function set_my_handles(...)` | run ✓ | "It worked now." |
| 2026-09-22 | CN-10 | `migrations_end_goal_early.sql` | run ✓ | Confirmed by the check query 2026-10-29. |
| 2026-09-22 | CY | `migrations_achievements.sql` | run ✓ | Prerequisite of v2, which ran. |
| 2026-09-22 | CY | `migrations_achievements_v2.sql` | run ✓ | catalogue v2: total 27, approved 26. |
| 2026-09-25 | CY | `update achievements set approved = true where code = 'level_up'` | run ✓ | Confirmed by the check query 2026-10-29. |
| 2026-09-25 | CY | `migrations_achievements_backfill.sql` (first version) | failed | `push_outbox` did not exist yet; whole script rolled back. |
| 2026-09-25 | CY | `migrations_achievements_backfill.sql` (guarded) | run ✓ | backfilled 18, trainees 2. Run once only. |
| 2026-09-25 | CN-11 | `migrations_dismissals.sql` | run ✓ | Confirmed by the check query 2026-10-29. |
| 2026-09-25 | BW | `migrations_streak_badge.sql` | run ✓ | Confirmed by the check query 2026-10-29. |
| 2026-09-25 | DI | `migrations_daily_digest.sql` | run ✓ | Confirmed by the check query 2026-10-29, pg_cron enabled. |
| 2026-09-25 | CE | `migrations_push.sql` (trigger-guarded) + `update push_config` with the VAPID public key | run ✓ | `vapid_public | BCtRlTVgGpgn…`. |
| 2026-09-25 | CE | test `insert into push_outbox …` | run ✓ | Notification arrived on Android; status-bar icon was a white box (fixed, DJ). |
| 2026-10-29 | DL | `migrations_payment_tracker.sql` | run ✓ | Confirmed by the check query 2026-10-29. |
| 2026-10-29 | DL | `migrations_payment_way_out.sql` | run ✓ | Confirmed by the check query 2026-10-29. |
| 2026-10-29 | DK | `pilot_settings.sql` | run ✓ | Fees 0 (trainee_fee_pct, trainee_fee_min, coach_commission_pct); launch values saved: 5.9 / 1.00 / 11.9. Founding part matched nobody (example emails). **Pilot pricing is live.** |
| 2026-10-29 | journal | the check query above | run ✓ | All 15 rows true, including pilot_settings (fees 0) - unexpected, see DK row. |
| 2026-10-29 | DK | `select key, value from platform_rates where key in (... fee keys and launch_* keys)` + Founding list | run ✓ (partly) | The editor shows only the last statement: Founding = Georgios Politakis since 2026-09-19 (granted before pilot_settings existed). Rates result not seen. |
| 2026-10-29 | DK | the platform_rates select on its own | run ✓ | Six rows - the script ran. |
| 2026-10-29 | DK | Founding grant by the pilot coaches' emails (`update profiles set founding_at …`) | pending | Run once the coaches have signed up. Current Founding: Georgios Politakis (since 2026-09-19). |
| after the pilot | BI | restore launch rates (`update platform_rates … from launch_*`, in pilot_settings.sql) | pending | Only when Stripe is live. |
| 2026-10-29 | DM | `migrations_stripe_checkout.sql` | run ✔ | Confirmed 2026-10-30 by check query (deposit_at exists). |
| 2026-10-29 | DN | push_outbox health query (kind, total, sent, errors) | run ✓ | offer 2/2, review 2/2, 0 errors; **no daily rows**. |
| 2026-10-29 | DN/DI | daily-digest diagnostic (job_active, last_run, last_status, users_with_tz, users_subscribed, digests_logged) | run ✓ | job active, last run 19:15 UTC succeeded; 1 user with tz, 1 subscribed, 0 digests (none due yet). |
| 2026-10-29 | DQ | `migrations_achievements_trigger_fix.sql` | run ✓ | 'goal updates fixed' - the self-test passed. |
| 2026-10-29 | DS | `migrations_journey_fix.sql` | run ✓ | weeks_check = 13. |
| 2026-10-29 | DT | `migrations_body_achievements_recheck.sql` | run ✔ | 2026-10-30: as expected (owner). |
| 2026-10-29 | DU | `migrations_stripe_connect.sql` | run ✔ | 2026-10-30: payments_via_stripe 0, accounts_table 1 (found missing during EG step 1 - the first onboarding attempt could not be recorded). |
| 2026-10-30 | EA/ED | `migrations_stripe_fees.sql` | run ✔ | stripe_rates 5, has_processing 1 (owner confirmed). |
| 2026-10-30 | DY | `migrations_weekly_release.sql` | run ✔ | table 1, job 1, hold 14 (owner). `release-send` deployed (JWT OFF) and the payment_releases webhook (Insert + Update) created. |
| 2026-10-30 | DY test | `update public.platform_rates set value = 0 where key = 'release_hold_days'` (sandbox test only) | run ✔ | Run during EG step 3 (after the diagnostic showed 14); restored to 14 at step 6. |
| 2026-10-30 | DY | `update public.platform_rates set value = 14 where key = 'release_hold_days'` | run ✔ | Hold restored to 14 after EG (owner). |
| 2026-10-30 | EG | delete simulated `week_closures` for Stripe test goals (closed today) | run ✔ | Owner. |
| 2026-10-30 | DZ | `migrations_refunds.sql` | run ✔ | Owner: refunds_table 1, trigger 1, cancelled_allowed 1; `refund-send` deployed (JWT OFF), webhook created. |
| 2026-10-30 | DZ-2 | `migrations_refunds_evidence.sql` | run ✔ | flagged_col 1, window 72 (owner). Superseded by DZ-3 below. |
| 2026-10-30 | DZ-3 | `migrations_refunds_business_days.sql` | run ✔ | ran fine (owner). |
| 2026-10-30 | DY test | simulated `week_closures` insert (this week) + `select public.queue_weekly_releases()` | run ✔ | 1 queued -> sent (tr_...). Rows deleted at step 6. |
| 2026-11-02 | EN | `migrations_first_call_push.sql` | run ✓ (owner reported 2026-11-02; result not shown) | Expected: goals_marked = number of existing goals, triggers = 2. |
| 2026-11-02 | EQ | `migrations_tab_badges.sql` | run ✓ (owner reported 2026-11-02; result not shown) | Expected: seen_column 1, functions 2. |
| 2026-11-02 | ER + DP | `migrations_payouts_prompt_liability_card.sql` | run ✓ | approval_trigger 1, stats_function 1. |
| 2026-11-02 | EK + EL | `migrations_coach_end_goal_fast_reviews.sql` (fixed version: function header on its own line) | run ✓ | functions 6, tables 2, fast_hold_days 7. |
| 2026-11-02 | FC | `migrations_credit_at_checkout.sql` | run ✓ | new_columns 3, functions 5. checkout-create, stripe-webhook, release-send redeployed (owner reported). |
| 2026-11-02 | FJ | `migrations_goal_badge_to_answer.sql` | run ✓ | has_to_answer = true. |
| 2026-11-02 | FD | `migrations_trainees_badge.sql` | run ✓ | has_new_counts = true. |
| 2026-11-02 | FG | `migrations_social_badge.sql` | run ✓ (implied) | The coach checklist migration reads social_seen_at and ran cleanly. |
| 2026-11-02 | FH | `migrations_coach_checklist.sql` | run ✓ | has_coach_counts = true. |
| 2026-11-02 | FH | `migrations_coach_checklist_targets.sql` | run ✓ | has_weekly_calls true, has_targets true. |
| 2026-11-04 | EJ | `migrations_disputes.sql` | run ✓ 2026-11-04 (1 | 7 | 2, as expected) | First run failed: 42601 "unexpected end of function definition" at line 159 - Claude's push-link edit put `);` inside a `--` comment; fixed in the file. Expect `table_ok 1 | functions 7 | triggers 2`. Then redeploy stripe-webhook and add the charge.dispute.* events in Stripe. |
| 2026-11-04 | FO | `migrations_refund_credit_fees.sql` | run ✓ 2026-11-04 (fixed = 2) | Expect `fixed = 2`. queue_refund + queue_end_choice: full-credit goals return the payout-cost share as credit. |
| 2026-11-04 | FO test | one-off: EUR 1,000 test credit to the owner's test trainee (insert into trainee_credits by email; email not recorded - public repo) | run ✓ 2026-11-04 (as expected) | Expect 1 row inserted; balance shown. |
| 2026-11-04 | FP | `migrations_refund_explain.sql` | run ✓ 2026-11-04 (as expected) | Expect `column_ok 1 | functions 3`. |
| 2026-11-04 | FQ | `migrations_ledger_refs.sql` | run ✓ 2026-11-04 (missing 0, unique_indexes 2, sample CR-F34A-FB5F-AF25-A99C) | Expect `missing 0 | unique_indexes 2 | sample CR-xxxx-xxxx-xxxx-xxxx`. |
| 2026-11-04 | FP push | diagnosis (read only): push_outbox rows + push_subscriptions for the test trainee | run (part) | Subscriptions: 1, newest 2026-10-29 19:43 (before the move to formtrace.ie, i.e. the old github.io app), last delivered 2026-11-04 15:48. Outbox rows not yet reported. | Look at result: muted / no subscription / codes / sent_at null. |
| 2026-11-04 | EJ | `migrations_three_ds.sql` | run ✓ 2026-11-04 (checkout-create redeployed by the owner) | Expect `three_ds_min_cents | 0`. Then redeploy checkout-create (Verify JWT ON). |
| 2026-11-04 | FU | one-off: delete push_subscriptions created before 2026-11-02 20:00 UTC (old github.io app) | run ✓ (verified by Claude via Supabase MCP 2026-11-04 23:15: old_left 0) | Expect old_left = 0. |
| 2026-11-04 | FV | `migrations_brand_name.sql` | run ✓ 2026-11-04 (functions_left 0; run without RLS - temp report table; data report: push_outbox.body 11 = already-sent pushes, left as history; platform_rates.note 1) | Expect `functions_left = 0`; report the data list (may be empty). |
| 2026-11-04 | FV | follow-up: platform_rates.note + unsent push_outbox rows -> Formtrace | run ✓ 2026-11-05 (notes_left 0, unsent_left 0) | Expect `notes_left 0 | unsent_left 0`. |
| 2026-11-04 | FP push | test: one refund-style push_outbox row to blisscrank@gmail.com (copy of the FP push) | run ✓ 2026-11-04 23:16 (row 61 sent 23:16:07, error null; owner saw it in Chrome on the phone) | Expect a buzz on the phone; check query shows `sent_at` filled and `error` empty. |
| 2026-11-04 | EJ part 3 | `migrations_dispute_cancels_goal.sql` (applied by Claude via Supabase MCP, migration `dispute_cancels_goal`) | run ✓ 2026-11-04 23:5x (end_kind_ok 1, evidence_fixed 1, open_disputes_on_active_goals 0; rolled-back test: a payout queued for the lost-dispute goal 3wg comes out `cancelled` / "dispute lost - the cardholder got the money back") | Expect `1 | 1 | 0`. |
| 2026-11-05 | EZ-6 | `migrations_exercise_notes.sql` | run ✓ 2026-11-05 (function_ok 1) | Expect `function_ok = 1` (returns no rows in the SQL editor - no signed-in user). |
| 2026-11-05 | EZ-6b | `migrations_exercise_notes_edit.sql` | run ✓ 2026-11-05 (functions_ok 2) | Expect `functions_ok = 2`. |
| 2026-11-10 | GD | `migrations_lock_internal_functions.sql` | run ✓ 2026-11-10 (anon_callable 0, internal_still_open 0, app_functions_locked 0) | Expect `anon_callable 0`, `internal_still_open 0`, `app_functions_locked 0`. Then click through the app (both roles). |
| 2026-11-10 | GE | refund status check (GE): `select status, count(*), min(created_at), max(created_at) from public.payment_refunds group by status` | given (read-only) | To tell whether `refund-send` ever ran: rows stuck at `queued` = never sent. |
| 2026-11-10 | GE | GE-T1 test notification: `insert into push_outbox (to_user, kind, title, body, url) select id, 'offer', 'Formtrace test', ..., '/#listings' from profiles where display_name = ...` + check select | run ✓ 2026-11-10 (row id 76) | Notification arrived on the phone. The check showed sent_at NULL only because it ran in the same instant as the insert. |
| 2026-11-10 | GF | `migrations_handle_rules.sql` | run ✓ 2026-11-10 (results as expected: rules 4) | Expect `rules = 4`; `profiles_to_correct` / `shares_to_correct` ideally 0 (older values the rule would refuse). |
| 2026-11-10 | GG | `migrations_offers_goals_write_lock.sql` | run ✓ 2026-11-10 (17, 3, 7, 5, 0, 2, missing empty) | Expect `offers_insert 17, offers_update 3, goals_insert 7, goals_update 5, table_level_writes 0, guards 2, missing` empty. Then test every offer / goal flow (GG-T1..T6). |
| 2026-11-10 | GH | `migrations_credit_reservation.sql` | run ✓ 2026-11-10 (column_ok 1, functions 6, open_to_users 0, cron_job 1); `checkout-create` + `stripe-webhook` redeployed | Expect `column_ok 1, functions 6, open_to_users 0, cron_job 1`. Run BEFORE redeploying `checkout-create` and `stripe-webhook`. |
| 2026-11-11 | GD step 4 | `migrations_refund_queue_state_check.sql` | run ✓ 2026-11-11 (guarded 2, open_to_users 0) | Expect `guarded = 2`, `open_to_users = 0`. |
| 2026-11-11 | GE | test notification after moving the `push_outbox` webhook from `smooth-service` (old push-send) to `push-send`: same insert as 2026-11-10 + check select | run ✓ 2026-11-11 (row id 77, sent_at 17:12:08, error null) | First test through the protected function. |
| 2026-11-11 | GI-1 | `migrations_write_rules.sql` | run ✓ 2026-11-11 (1, 1, 1, 4, 1, false) | Expect `reviews_insert 1, ratings_insert 1, submissions_insert 1, assigned_policies 4, fee_select 1, streak_editable false`. |
| 2026-11-11 | GI-2 | `migrations_payment_failure_alerts.sql` | run ✓ 2026-11-11 (functions 4, triggers 2, open_to_users 0, admins 1) | Expect `functions 4, triggers 2, open_to_users 0, admins >= 1`. Run BEFORE redeploying `stripe-webhook`. |
| 2026-11-11 | GI-2 | GI2-T1 alert test (borrow an old cancelled payout, mark it failed, restore it) | run 2026-11-11 - **no rows**: there is no cancelled payout to borrow, so nothing was tested | Replaced by the direct call below. |
| 2026-11-11 | GI-2 | GI2-T1 direct alert: `select public._admin_alert('Payout failed (test)', 'GI2-T1 - ...', '/#admin');` | given | The admin phone gets the push; tapping opens Review. Tests the helper and delivery, not the trigger. |
| 2026-11-13 | GQ / GR / GS | `migrations_review_send_withdraw.sql` (applied by Claude via Supabase MCP, migration `review_send_withdraw`) | run ✓ 2026-11-13 (columns 2, insert_policies 0, functions 2, push_link 1, notes_filtered 1; anon cannot call send_review; rolled-back test: withdraw -> submitted, send -> reviewed on the same row, push link /#review=...) | Expect `2 | 0 | 2 | 1 | 1`. |
| 2026-11-20 | GV | test: one push_outbox row to Alex Stinson ("Formtrace push test") - inserted by Claude via Supabase MCP | run ✓ 14:12:55 (row 83, sent 14:12:56, error null; owner 14:27: arrived on the phone, silently - phone on silent) | Owner to say whether the phone buzzed. |
| 2026-11-20 | GW | `migrations_digest_fix.sql` (applied by Claude via Supabase MCP, migration `digest_fix`) | run ✓ 14:3x (fixed 1, per_person_guard 1; compose for Alex Stinson -> "Rest day today", for Harvey Specter -> "7 reviews waiting") | Expect `1 | 1 | 1`. |
| 2026-11-22 | HX | `migrations_goal_teasers.sql` - listings.weeks / sessions_per_week, open_goal_posters(), demo lengths | run ✓ 2026-11-22 21:44 by the owner (2 | true | 12) |
| 2026-11-22 | HW | `demo_open_goals.sql` - 12 demo trainees + 12 open goals (removal lines in the file) | run ✓ by the owner 2026-11-22 (12 open demo goals seen in the database) - **remove before real coaches use Open goals** |
| 2026-11-22 | HU | `migrations_review_replies.sql` - review_replies + reply_to_review() | run ✓ 2026-11-22 19:55 by the owner (1 | true | true) |
| 2026-11-22 | HN | `migrations_exercise_note_current.sql` - coach_exercise_notes + set_exercise_note() | run ✓ 2026-11-22 13:22 by the owner (1 | true | true) |
| 2026-11-21 | HK | `migrations_weekly_quests.sql` - weekly_quests_sync(), coach action triggers, PB quest 30 | run ✓ 2026-11-21 23:39 by the owner (pb30 1, sync_callable true, triggers 7) |
| 2026-11-21 | HJ | `migrations_daily_task_points.sql` - claim_daily_task(task, day) | run ✓ 2026-11-21 22:05 by the owner (callable true) |
| 2026-11-20 | HI | `migrations_shop_levels.sql` - shop_items, shop_purchases, buy_shop_item() | run ✓ 2026-11-20 23:57 by the owner (2 | 2 | true) |
| 2026-11-20 | HH | `migrations_daily_bonus.sql` - claim_daily_bonus(day): 10 points once per local day | run ✓ 2026-11-20 21:11 by the owner (callable true) |
| 2026-11-20 | HG | `migrations_note_retain.sql` - exercise_notes() leaves out comments with retain:false | run ✓ 2026-11-20 21:01 by the owner (retain_filter 1) |
| 2026-11-20 | GZ | `migrations_points_pb_quest.sql` - points_ledger, pb_events, _pb_quest_step, recompute_personal_best with the quest step | run ✓ 2026-11-20 18:57 by the owner in the SQL editor (2 | 2 | true | true; Claude re-checked + rolled-back test: 3rd personal best -> completed, +10, balance 10) | Expect `2 | 2 | true | true`. |
| 2026-11-24 | IK | `migrations_call_availability.sql` - availability_blocks.tz, direct writes revoked, set_my_availability(blocks, tz) | run ✓ 2026-11-24 by Claude via Supabase MCP (tz_col 1, callable true, anon false, direct_insert false) | Expect `1 | true | false`. |
| 2026-11-25 | IO | `migrations_formtrace_events.sql` - formtrace_events + event_rsvps, set_event_rsvp, event_summary, Marina Walk meetup seeded inactive | run ✓ 2026-11-25 by Claude via Supabase MCP (events 1, rsvp callable, anon false, direct insert false) | Expect `1 | true | false`. Switch on: `update formtrace_events set active=true where place='Marina Walk';` |
| 2026-11-26 | IW | `migrations_video_muted.sql` - video_orientation.muted (default false, select grant only), set_my_video_muted(path, muted) security definer - recorder of the clip only | run ✓ 2026-11-26 by Claude via Supabase MCP (muted boolean default false) |
| 2026-11-26 | IB-2 | `migrations_claim_rewards.sql` - weekly_quests_sync pays a quest only when claimed; new claim_weekly_quest(key) | run ✓ 2026-11-26 by Claude via Supabase MCP (sync_waits_for_claim true, claim_fn true, EXECUTE to authenticated) |
| 2026-11-27 | JA | supabase/migrations_exercise_muscle_groups.sql - exercises.muscle_groups text[] + backfill + check | run ✓ (applied via MCP by Claude) - 40 with a group, 0 mismatched, authenticated can update |
| 2026-12-10 | JF | supabase/migrations_share_goal_friends.sql - share_goal_with_friends(uuid, uuid[]) | run ✓ (applied via MCP by Claude) - security definer, authenticated can execute, anon cannot |
| 2026-12-11 | JR | supabase/migrations_decline_reason.sql - offers.decline_reason / decline_note / declined_at, decline_offer(uuid,text,text), push_on_offer + "declined your offer" to the coach | run ✓ (applied via MCP by Claude) - 3 columns, authenticated can execute, anon cannot |
| 2026-12-11 | JS | supabase/migrations_my_daily_claims.sql - my_daily_claims(date) read-only | run ✓ (applied via MCP by Claude) - authenticated can execute, anon cannot; returned the owner's claimed keys for today |
| 2026-12-11 | JU | supabase/migrations_cycle_ceiling.sql - recompute_cycle: a week never costs more than its weekly price | run ✓ (applied via MCP by Claude) - re-tested in a rolled-back transaction: 7.50 / 9.00 (was 10.50) / 4.50; rights unchanged |
| 2026-12-11 | JW | supabase/migrations_counter_lock.sql - decline_offer / counter_offer refuse a countered offer | run ✓ (applied via MCP by Claude) - tested as the trainee (rolled back): countered refused x2, pending allowed; authenticated only |
| 2026-12-11 | JX | supabase/migrations_coach_points_claimed.sql - points_pending, _earn_points, coach triggers earn (not pay), my_pending_points, claim_pending_points, coach_todo_targets A-Z | run ✓ (applied via MCP by Claude) - rolled-back test: earn -> pending, claim +5, re-claim 0; rights ok |
| 2026-12-17 | KE | supabase/migrations_coach_application_v2.sql - coach_applications: tax_country/city, cert_title/body/year/path, languages, price_per_session, price_min, niche (<=300); submit_coach_application RPC; direct insert revoked from authenticated | run ✓ (applied via MCP by Claude) - 10 new columns; authenticated may execute, anon may not; no insert grant left; rolled-back test insert as a trainee succeeded |
