# Live database schema snapshot (public schema)

Generated 2026-12-11 from the live Supabase project (GJ part 2) - **a snapshot, not migrations**: it shows what exists today so the database can be understood (and, with the migration files, rebuilt). Regenerate with the query in `supabase/tests/schema_snapshot.sql` and replace this file.

**62 tables, all with row-level security on.** Tables with no policy are server-only (no client access): `connect_tokens`, `daily_digest_log`, `legacy_auto_grades`, `push_outbox`, `storage_policy_backup`.

## achievements
Columns: code text not null, family text not null, title text not null, blurb text not null, icon text not null, sort integer not null, approved boolean not null

Policies: anyone reads the catalogue (select)

## assigned_workouts
Columns: id uuid not null, engagement_id uuid not null, workout_id uuid, snapshot jsonb not null, due_date date, status text not null, created_at timestamptz not null, opened boolean not null, draft jsonb, postpone_to date, postpone_status text, postpone_note text, postpone_at timestamptz, postpone_seen_at timestamptz, week_start date, snap_name text, snap_items jsonb

Policies: assigned readable by parties (select); coach assigns sessions (insert); coach removes unstarted sessions (delete); parties update assigned (update)

## availability_blocks
Columns: id uuid not null, user_id uuid not null, day_of_week integer not null, start_time time not null, end_time time not null, created_at timestamptz not null, tz text

Policies: manage own availability (all); read availability of an active engagement partner (select)

## call_proposals
Columns: id uuid not null, engagement_id uuid not null, proposed_by uuid not null, proposed_date date not null, start_time time not null, end_time time not null, status text not null, parent_proposal_id uuid, created_at timestamptz not null, expires_at timestamptz not null, responded_at timestamptz, recur_every_days integer, meeting_url text, tz text

Policies: parties read call proposals (select)

## celebrations
Columns: id uuid not null, from_user uuid not null, to_user uuid not null, event_kind text not null, event_ref text not null, event_text text not null, created_at timestamptz not null, seen_at timestamptz

Policies: parties read celebrations (select); recipient marks seen (update)

## checkins
Columns: id uuid not null, trainee_id uuid not null, checkin_date date not null, photo_path text not null, created_at timestamptz not null

Policies: checkins coach reads (select); checkins own (all)

## client_errors
Columns: id uuid not null, user_id uuid, occurred_at timestamptz not null, kind text not null, message text, stack text, screen text, ua text, app_version text

Policies: admins clear errors (delete); admins read errors (select); report own errors (insert)

## coach_applications
Columns: id uuid not null, user_id uuid not null, status text not null, full_name text, qualifications text, experience text, specialties text, price_band text, note text, reviewed_by uuid, reviewed_at timestamptz, created_at timestamptz not null

Policies: admin updates applications (update); insert own application (insert); read own application or admin (select)

## coach_certifications
Columns: id uuid not null, coach_id uuid not null, title text not null, issuer text, cert_date date, file_path text, status text not null, note text, submitted_at timestamptz not null, reviewed_at timestamptz, reviewed_by uuid, seen_at timestamptz

Policies: admin reads all certifications (select); approved certifications are public (select); coach manages own certifications (all)

## coach_exercise_notes
Columns: id uuid not null, coach_id uuid not null, trainee_id uuid not null, exercise_key text not null, exercise_name text not null, note text not null, updated_at timestamptz not null

Policies: parties read exercise notes (select)

## coach_payout_details
Columns: coach_id uuid not null, details text not null, updated_at timestamptz not null

Policies: coach reads own payout details (select); their trainees read payout details (select)

## coach_streak_score
Columns: coach_id uuid not null, score integer not null, trainees integer not null, rank integer, of_coaches integer, top1 boolean not null, top1_last_at timestamptz, computed_at timestamptz not null

Policies: streak scores are public (select)

## coach_stripe_accounts
Columns: coach_id uuid not null, account_id text not null, livemode boolean not null, details_submitted boolean not null, payouts_enabled boolean not null, transfers_active boolean not null, requirements_due integer not null, created_at timestamptz not null, updated_at timestamptz not null

Policies: coach reads own stripe account (select)

## connect_tokens
Columns: user_id uuid not null, token text not null, expires_at timestamptz not null

Policies: _none - server-only_

## connections
Columns: id uuid not null, a uuid not null, b uuid not null, a_ok boolean not null, b_ok boolean not null, status text not null, via text not null, created_at timestamptz not null, confirmed_at timestamptz

Policies: parties read connections (select)

## daily_digest_log
Columns: user_id uuid not null, local_date date not null, sent_at timestamptz not null

Policies: _none - server-only_

## day_notes
Columns: id uuid not null, engagement_id uuid not null, coach_id uuid not null, note_date date not null, text text, video_path text, created_at timestamptz not null

Policies: day_notes parties (all)

## dismissals
Columns: user_id uuid not null, key text not null, dismissed_at timestamptz not null

Policies: own dismissals (all)

## engagement_pauses
Columns: id uuid not null, engagement_id uuid not null, triggered_by uuid not null, message text, starts_on date not null, ends_on date, created_at timestamptz not null

Policies: party reads own pauses (select)

## engagements
Columns: id uuid not null, offer_id uuid, coach_id uuid not null, trainee_id uuid not null, goal_title text, status text not null, outcome text, started_at timestamptz not null, completed_at timestamptz, created_at timestamptz not null, billing_active boolean not null, committed_weeks integer, committed_end_date date, level integer not null, ended_by uuid, end_kind text, end_reason text, end_note text, end_ack_at timestamptz, paid_at timestamptz, paid_note text, received_at timestamptz, refund_sent_at timestamptz, refund_received_at timestamptz, deposit_at timestamptz, deposit_amount bigint, deposit_currency text, deposit_livemode boolean, stripe_checkout_session text, stripe_payment_intent text, deposit_processing bigint not null, deposit_credit_cents bigint not null

Policies: parties manage engagements (all)

## event_rsvps
Columns: event_id uuid not null, user_id uuid not null, created_at timestamptz not null

Policies: read own rsvps (select)

## exercises
Columns: id uuid not null, coach_id uuid, name text not null, cues text, ref_video_path text, landmarks jsonb, created_at timestamptz not null, muscle_group text, kind text not null, muscle_groups text[]

Policies: coach manages own exercises (all); coaches can read shared exercises (select); trainee reads exercises of an active coach (select)

## fee_overrides
Columns: coach_id uuid not null, coach_commission_pct numeric not null, reason text, set_by uuid, set_at timestamptz not null

Policies: fee override visible to its coach and admins (select)

## formtrace_events
Columns: id uuid not null, title text not null, place text not null, starts_at timestamptz not null, perks text, maps_query text, active boolean not null, created_at timestamptz not null

Policies: read active events (select)

## goal_end_choices
Columns: engagement_id uuid not null, trainee_id uuid not null, coach_id uuid not null, price_cents bigint not null, processing_cents bigint not null, currency text not null, status text not null, default_at timestamptz not null, chosen_at timestamptz, chosen_by text, created_at timestamptz not null, credit_back_cents bigint not null

Policies: parties read goal end choice (select)

## goal_feedback
Columns: id uuid not null, engagement_id uuid not null, user_id uuid not null, role text not null, version integer not null, answers jsonb, dismissed_at timestamptz, submitted_at timestamptz not null, kind text not null

Policies: admin reads feedback (select); own feedback (all)

## handle_shares
Columns: id uuid not null, from_user uuid not null, to_user uuid not null, network text not null, handle text not null, created_at timestamptz not null, revoked_at timestamptz, seen_at timestamptz

Policies: parties read handle shares (select); receiver marks seen (update)

## knocks
Columns: id uuid not null, user_id uuid not null, received_at timestamptz not null, lat double precision, lng double precision, magnitude double precision, matched uuid

Policies: own knocks (select)

## legacy_auto_grades
Columns: id uuid not null, submission_id uuid not null, report jsonb not null, archived_at timestamptz not null

Policies: _none - server-only_

## listing_hides
Columns: coach_id uuid not null, listing_id uuid not null, created_at timestamptz not null

Policies: coach manages own hides (all)

## listings
Columns: id uuid not null, trainee_id uuid not null, title text not null, focus text, details text, pitch_video_path text, status text not null, created_at timestamptz not null, closed_reason text, weeks integer, sessions_per_week integer

Policies: coaches read open listings (select); trainee manages own listings (all)

## logs
Columns: id uuid not null, trainee_id uuid not null, log_date date not null, weight_kg numeric, kcal integer, protein_g integer, carbs_g integer, fat_g integer, created_at timestamptz not null

Policies: coach reads trainee logs (select); trainee manages own logs (all)

## macro_goals
Columns: id uuid not null, engagement_id uuid not null, week_start date not null, kcal integer, protein_g integer, set_by uuid not null, created_at timestamptz not null, updated_at timestamptz not null

Policies: coach writes macro goals (all); parties read macro goals (select)

## measurements
Columns: id uuid not null, trainee_id uuid not null, measured_on date not null, waist_cm numeric, chest_cm numeric, biceps_cm numeric, thighs_cm numeric, hips_cm numeric, created_at timestamptz not null, neck_cm numeric

Policies: coach reads trainee measurements (select); trainee manages own measurements (all)

## offers
Columns: id uuid not null, listing_id uuid, coach_id uuid not null, trainee_id uuid not null, kind text not null, title text not null, focus text, length_text text, start_text text, sessions_text text, price_text text, pitch_video_path text not null, voucher_cents integer not null, status text not null, expires_at timestamptz, created_at timestamptz not null, viewed_at timestamptz, rate_per_workout_cents integer, noshow_fraction_pct smallint, workouts_per_week_cap integer, coach_seen_at timestamptz, length_weeks integer, start_date date, counter_length_weeks integer, counter_sessions integer, counter_weekly_cents integer, counter_note text, counter_at timestamptz, counter_outcome text, counter_reply text, counter_resolved_at timestamptz, seen_at timestamptz, decline_reason text, decline_note text, declined_at timestamptz

Policies: coach creates offers (insert); parties read offers (select); trainee responds to offers (update)

## payment_cycles
Columns: id uuid not null, engagement_id uuid not null, cycle_start date not null, agreed_count integer not null, reviewed_count integer not null, missed_count integer not null, weekly_rate_cents integer not null, noshow_fraction_pct smallint not null, reviewed_cents integer not null, noshow_cents integer not null, total_cents integer not null, status text not null, payment_date date not null, created_at timestamptz not null, decided_at timestamptz

Policies: parties read own cycles (select)

## payment_disputes
Columns: id uuid not null, stripe_dispute_id text not null, stripe_charge_id text, stripe_payment_intent text, engagement_id uuid, amount_cents bigint not null, fee_cents bigint not null, currency text, reason text, status text not null, evidence_due_by timestamptz, livemode boolean not null, funds_withdrawn_at timestamptz, funds_reinstated_at timestamptz, last_event_at timestamptz, created_at timestamptz not null, updated_at timestamptz not null, closed_at timestamptz

Policies: payment_disputes_admin_read (select)

## payment_refunds
Columns: id uuid not null, engagement_id uuid not null, price_cents bigint not null, processing_cents bigint not null, amount_cents bigint not null, currency text not null, reason text, rule text not null, status text not null, stripe_refund_id text, error text, attempts integer not null, created_at timestamptz not null, sent_at timestamptz, flagged boolean not null, flag_note text, breakdown jsonb, ref text not null

Policies: parties read own refunds (select)

## payment_releases
Columns: id uuid not null, engagement_id uuid not null, week_start date not null, gross_cents bigint not null, commission_cents bigint not null, amount_cents bigint not null, currency text not null, status text not null, stripe_transfer_id text, error text, attempts integer not null, nudged_at timestamptz, created_at timestamptz not null, sent_at timestamptz, funding text not null

Policies: parties read own releases (select)

## pb_events
Columns: id uuid not null, trainee_id uuid not null, exercise_key text not null, reps integer, weight_kg numeric, first_record boolean not null, week_start date not null, created_at timestamptz not null

Policies: own pb events (select)

## personal_bests
Columns: id uuid not null, trainee_id uuid not null, exercise_key text not null, exercise_name text not null, reps integer not null, weight_kg numeric, assigned_id uuid, achieved_at timestamptz not null

Policies: coach reads trainee PBs (select); trainee reads own PBs (select)

## platform_rates
Columns: key text not null, value numeric not null, note text, updated_at timestamptz not null

Policies: rates are public (select)

## points_ledger
Columns: id uuid not null, user_id uuid not null, amount integer not null, reason text not null, ref text not null, created_at timestamptz not null

Policies: own points (select)

## profile_private
Columns: user_id uuid not null, date_of_birth date, consent_version text, consented_at timestamptz, updated_at timestamptz not null

Policies: own private profile (all)

## profiles
Columns: id uuid not null, role text not null, is_admin boolean not null, display_name text, bio text, city text, avatar_initials text, created_at timestamptz not null, streak_count integer not null, social_enabled boolean not null, name_style text not null, avatar_path text, country_code text, deleted_at timestamptz, milestone_ack integer not null, expertise text, pro_status text not null, pro_since timestamptz, certified_at timestamptz, colorblind_mode boolean not null, theme_pref text, languages text[], week_streak_count integer not null, referral_code text, referred_by uuid, referred_at timestamptz, founding_at timestamptz, verified_at timestamptz, pro_employer text, last_market_at timestamptz, streak_grace_until date, whatsapp text, instagram text, snapchat text, tz text, push_prefs jsonb not null, social_seen_at timestamptz

Policies: ft profiles scoped read (select); in touch connections read profiles (select); update own profile (update)

## push_config
Columns: key text not null, value text not null

Policies: anyone reads push config (select)

## push_outbox
Columns: id bigint not null, to_user uuid not null, kind text not null, title text not null, body text not null, url text not null, created_at timestamptz not null, sent_at timestamptz, error text

Policies: _none - server-only_

## push_subscriptions
Columns: endpoint text not null, user_id uuid not null, p256dh text not null, auth text not null, ua text, created_at timestamptz not null, last_ok_at timestamptz, fail_count integer not null

Policies: own subscriptions (all)

## ratings
Columns: id uuid not null, engagement_id uuid not null, rater_id uuid not null, ratee_id uuid not null, stars integer not null, text text, created_at timestamptz not null, r_professionalism smallint, r_communication smallint, r_motivation smallint, r_price smallint, r_instructions smallint

Policies: parties rate each other after the goal (insert); ratings readable (select)

## review_replies
Columns: id uuid not null, review_id uuid not null, author_id uuid not null, body text not null, created_at timestamptz not null

Policies: parties read review replies (select)

## reviews
Columns: id uuid not null, submission_id uuid not null, coach_id uuid not null, overall text, per_set jsonb, created_at timestamptz not null, sent_at timestamptz, withdrawn_at timestamptz

Policies: parties read reviews (select)

## set_labels
Columns: id uuid not null, submission_id uuid, assigned_id uuid not null, trainee_id uuid not null, coach_id uuid, item_index integer not null, set_index integer not null, exercise_name text, trainee_video_path text, coach_ref_video_path text, coach_feedback_video_path text, reps_counted integer, reps_label text, reps_corrected integer, form_grade integer, form_grade_source text, graded_at timestamptz, created_at timestamptz not null, weight_kg numeric

Policies: coach creates set labels on their engagements (insert); coach grades set labels on their engagements (update); coach reads set labels on their engagements (select); trainee manages own set labels (all)

## shop_items
Columns: id uuid not null, name text not null, description text, icon text, price_points integer not null, active boolean not null, sort integer not null, created_at timestamptz not null

Policies: shop items readable (select)

## shop_purchases
Columns: id uuid not null, user_id uuid not null, item_id uuid not null, price_points integer not null, created_at timestamptz not null

Policies: own purchases (select)

## storage_policy_backup
Columns: id bigint not null, policyname text, cmd text, qual text, with_check text, saved_at timestamptz not null

Policies: _none - server-only_

## streak_badges
Columns: user_id uuid not null, level integer not null, best_weeks integer not null, reached_at timestamptz, seen_level integer not null

Policies: friends read streak badge (select); own streak badge (select)

## submissions
Columns: id uuid not null, assigned_id uuid not null, trainee_id uuid not null, report jsonb not null, created_at timestamptz not null

Policies: parties read submissions (select); trainee submits own sessions (insert)

## trainee_credits
Columns: id uuid not null, trainee_id uuid not null, amount_cents bigint not null, currency text not null, source_engagement uuid, used_engagement uuid, note text, created_at timestamptz not null, ref text not null, reserved_until timestamptz

Policies: trainee reads own credits (select)

## user_achievements
Columns: user_id uuid not null, code text not null, earned_at timestamptz not null, seen_at timestamptz, backfilled boolean not null

Policies: friends read achievements (select); own achievements (select); owner marks seen (update)

## video_orientation
Columns: path text not null, rotation integer not null, updated_by uuid, updated_at timestamptz not null, trim_in numeric, trim_out numeric, muted boolean not null

Policies: read video orientation (select); set video orientation (all)

## week_closures
Columns: id uuid not null, engagement_id uuid not null, week_start date not null, assigned_count integer not null, completed_count integer not null, carried_count integer not null, bumped_count integer not null, neutral boolean not null, neutral_reason text, closed_at timestamptz not null

Policies: party reads own week closures (select)

## workouts
Columns: id uuid not null, coach_id uuid not null, name text not null, items jsonb not null, created_at timestamptz not null, level_scale jsonb

Policies: coach manages own workouts (all)
