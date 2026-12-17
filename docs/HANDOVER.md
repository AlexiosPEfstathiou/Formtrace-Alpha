# Formtrace Coach — Handover (as of 2026-11-10)

**2026-12-17 21:40 (personal account):** KE coach application v2 built, restyled to the approved sample and approved (SQL applied: new columns + submit_coach_application; direct insert revoked). **JZ done: all three landing loops live** (loop 3 = squat split screen, You | Your coach). Learned: Recreate Video can change the room too if the prompt pins the camera (low, whole body, nothing in the foreground) - still check each take. **KF proposed** (in-app split screen of the trainee's set beside the coach's reference; phase 1 player, no SQL) - awaits owner go. OpenArt: ~2,170 credits left, month ends ~23 Dec. Next code KG.

**2026-12-17 12:20 (personal account):** Built KA (+KA-2: profile row "Apply to become a coach"), KB session detail, KC replay player, KD confirm line icons. KE coach application redesign: OpenArt sample requested (Ireland, certification, languages, exact euro price per session) - building needs SQL for new application columns + admin view. JZ loop 3 waits for the owner's two squat clips. **OpenArt month ends ~23 Dec; credits do not roll over** (~3,380 left) - source clips saved in docs/brand/landing/src; the four cast stills still only on OpenArt. Next code KF.

**2026-12-14 11:50 (personal account):** JZ landing: copy, pitch race, benefit sections and **hero loops 1 (traced push-up) and 2 (coach feedback: pause, gold circle on the hips, "Maximise your squat depth", coach corner picture) live** in `img/lp/`, wired via `LP_VIDEOS`; owner tested in a private window - passed. Tracer pipeline (scratch, not in repo): @mediapipe/pose in headless Chromium + verbatim app `drawFigure`/`smoothPose`, frames extracted with ffmpeg (video seeking freezes in that Chromium). **Next:** loop 3 squat comparison - waits for the owner's two side-on squat clips (same angle), then two person-only Recreate Video swaps at 480p (~345 each, quote first), trace, side by side in code, slot 0. The landing only shows signed out in a browser - test in a private window. No SQL pending. Next code KA.

**2026-12-14 09:05 (personal account):** JZ landing hero loops in progress. Done: interview (trainees first; headline "Coaches compete for you"; button "Post your goal - free"; pitch race; sections "Form traced, coach sees it" + "Pay only for reviewed sessions"); stills approved (chubby man, middle-aged woman, ginger coach, Black reference coach); coach talking clip (Veo); RDL clip (Recreate Video, room swapped, owner approved); push-up clip (Recreate Video, **person only** - owner: exactly right). **New rule in CLAUDE.md: exercise video only via the owner's filmed rep + Recreate Video changing only the person.** Waiting on: the owner's two squat clips (side-on, same angle). Then: run our tracer on the clips, build the loops + pitch race + 2 sections. OpenArt balance 3,542. Next code **KA**.

**2026-12-11 22:55 (personal account):** Since 17:20: **GJ** finished (money tests `supabase/tests/money_rules.sql`, live schema `supabase/SCHEMA_CURRENT.md`, payment read failures reported, accessibility pass); **JU** a week never costs more than its weekly price (SQL); **JV** coach answers a counter on the Open goals card; **JW** a countered offer is locked for the trainee + actions re-check the offer (SQL); **JX** coach points are claimed (`points_pending`, SQL) + Calls / Calories tasks A-Z and centred; **JY** modern Weeks / Month calendar on the coach's view of a trainee. OpenArt: 5,257 credits, allocation proposed (not yet confirmed by the owner). Next code **JZ**.

**2026-12-11 17:20 (personal account):** Since 16:30: **JS** claimed points from the database (`my_daily_claims`, SQL applied) and **JT** exact per-session counter price - built; **IZ** inline call Accept on Home - IZ closed; **IA** phase 2 Home bento built, phase 3 superseded by Notifications; owner decisions logged (keep the 10-20 % tip, Review tab keeps ★, confirm line icons on the OpenArt list); **GJ part 1**: live DB checked against the app - all 96 RPCs and 46 tables present, RLS everywhere (`tools/db-check.mjs`). Next: GJ part 2 or the go-live path (owner security tests first). Next code **JU**.

**2026-12-11 16:30 (personal account):** Since 14:40: **JN-2** offer bar position fix; **JO** coach Library tab icon (open book); **JP** on-theme confirm dialog (all confirms; facts / ask / extra slots); **JQ** counter offer redesign (price hero, slider, chips); **JR** decline with a reason (SQL applied via MCP: `decline_offer`, push to the coach; owner approved). Logged, not built: **JS** claimed points from the database (no re-claim on another device), **JT** exact per-session counter price. New `docs/OPEN_ITEMS.md` = open items only (keep it in step with PRODUCT_LOG). Repo is still public (FT). Next code **JU**.

**2026-12-11 14:40 (personal account):** Built since 12-10: **JK** survey one question per screen (thin bar, no numbers, partial answers saved); **JL** quest card flips only after the Claim +10 burst; **JM** coach Send an offer redesign (pitch first, icon fields, sessions stepper, currency chip, one-line summary); **JN** trainee offer view (gold fact icons, Payment details toggle row, sticky Accept / Propose a change / Decline bar; concept docs/brand/journey/offer-view-concept.png). Coach-interface redesign with OpenArt continues screen by screen. **Open:** Measurements-tile position (owner screenshot awaited - order unchanged since 11-25), IY 5-6 (session detail / replay need screenshots), IZ inline call Accept on coach Home. No SQL pending. Gate = 5 checks incl. boot-check. Next code **JO**.

**2026-12-10 11:45 (personal account):** Built since 2026-11-28: JD New exercise; JE gold weight trend (also in Training -> Weight); IY-2/IY-3 (mirrored Claim fixed - it was appended to the flip card's rotating inner; all weight / macro entry points open the focused sheets); JF (check-in View / Replace / Delete, share image rebuilt with logo + formtrace.ie, "Tell my friends" push via `share_goal_with_friends` - SQL applied, measurement age line, After-goal card one button); JG (colour-blind glisten gold, check-in delete removes the row, survey openers in Review -> Goal feedback and `?survey=`); JH Your journey and JI Post a goal from adopted OpenArt concepts; Claim +10 coin-burst animation. **JJ outage 11:18-11:32:** a top-level TDZ read (PACK_SVG) hung boot - fixed; **new fifth gate check `tools/boot-check.cjs`** (real Chromium). **Open:** Measurements tile "moved below Personal bests" - order unchanged since 2026-11-25, owner screenshot needed; completed-goal survey redesign waits for the owner's survey screenshots; IY 5-6 (session detail, replay) wait for screenshots; IZ inline call Accept not built. No SQL pending.

**2026-11-28 00:45 (personal account):** Coach Library tab fully redesigned from approved OpenArt samples: **JA** Library (body map traced from a colour-coded sheet, sections per muscle group, missing example videos; **several muscle groups per exercise** - `exercises.muscle_groups` applied via MCP, journaled), **JB** Workouts (compact rows, chips, sort, assigned trainees, unused 60+ days -> Delete), **JC** Payments (next payment run hero, by trainee, why this amount, past payouts; euro from the offer). All code only, gate passed, not tested on a phone. Still waiting: IY 5-6 (session detail / replay - owner screenshots), trainee Post a goal sample (screenshot), IZ inline call Accept (not built). No SQL pending.

**2026-11-27 19:50 (personal account):** **IY** built except 5-6 (session detail + replay redesigns need the owner's screenshots): card height fits the visible side, quest taps open the matching Training card + streak pop-up, weight calendar, Goal-tab coach photo -> profile, weight-only and yesterday-macros sheets (save writes only the fields on show - `mlMode`), quest complete pop restyled. **IZ** coach Home built (Needs you, horizontal trainee cards, Activity, gold call card; icons traced from an OpenArt sheet in the bottom-bar style, docs/brand/coach-home/). Inline Accept on the call row not built. **Now:** coach Library redesign - one OpenArt sample requested (coverage by muscle group + missing example videos); waits for owner approval. Trainee Post a goal sample still needs a screenshot. No SQL pending. Nothing tested on a phone since the morning.

**2026-11-27 16:40 (personal account):** owner review day 1 saved as **PRODUCT_LOG IY** (12 fixes + 4 OpenArt asks listed in DESIGN_ASSETS); nothing built yet; the review continues 2026-11-28. Also: launch clip now plays every boot; icon files versioned (-v2) - iPhone needs remove + re-add to home screen.

**2026-11-26 20:45 (personal account):** IA started - Today | This week segmented switch and polished task / quest rows built from two OpenArt samples (docs/brand/home/). **Next for IA:** phase 2 bento layout (concept docs/brand/home-concept-b-dark.png), phase 3 Needs-you list. PRODUCT_LOG headings IE-IX corrected to BUILT (they still said LOGGED). Owner is low on Claude usage - keep steps small.

**2026-11-26 20:30 (personal account):** owner "build only, no tests". Built: top bar (traced gear + flame), **IN** notifications (variation 3), **IR** landing (A phones / C desktop, real logo, video slots `LP_VIDEOS`), **IB** daily-task Claim buttons, **IB-2** day bonus + weekly quests claimed by hand (`claim_weekly_quest`, SQL applied via MCP). Email templates pasted by the owner. **Waiting:** IA Home bento - the owner attaches the concept (OpenArt W1QObL8jFhirGEVUoBGb, shown again in chat); the owner's landing videos. Tests queued but not run (owner asked for build only).

**2026-11-26 13:00 (personal account):** **IV** camera = concept B (gold rail, gold record button). **IW** review after recording = concept B (filmstrip trimmer, mute, replay; `video_orientation.muted` + `set_my_video_muted` applied via MCP). **IX** asset pack cut (docs/brand/pack, img/badges, img/celebrate, og-image, email header) and wired; **HZ done** - lime is gone, brand gold + component states everywhere; **IP** Profile concept C built. **Owner to do:** paste supabase/email-templates into Supabase Auth email templates; attach the IN notifications icon sheet; full-resolution top-bar image. **Next:** IR landing (A mobile / C desktop, real logo and lines). Tests IJ-T1 to IP-T1 queued.

**2026-11-26 12:00 (personal account):** **IT** Start a session sheet built (concept B: week header, swipeable cards with Continue/Start, numbered week list, done dimmed). **IU** workout screen built = B1 "trace line" (gold line + nodes, current exercise open with the coach example video, inline rest with Skip / +30 s, one sticky Record set N button, **Can't train today removed**); 15 muscle-group icons traced (docs/brand/muscles/), snapshot now carries `muscle_group`. **IV** camera UI redesign: OpenArt concepts requested, waiting for the owner's pick. Not yet redesigned: Set complete screen, coach review. Owner tests IJ-T1 to IU-T1.

**2026-11-26 11:00 (personal account):** **IO** Social tab built (events table + RSVP functions applied; Marina Walk meetup seeded INACTIVE - switch on with `update formtrace_events set active=true where place='Marina Walk';`). **IQ** Settings built (concept C). **IP** Profile concept C chosen (Cork photo in img/city-cork.jpg; Dublin postponed) - not built. **IR** Landing chosen (A mobile, C desktop, must use our real logo and lines) - build on go. **IS** launch animation BUILT: owner's clip (img/launch.mp4) -> fade -> F drawn in code; installed app only, `?launch=1` previews. **Owner rule today: stop prompting OpenArt when takes keep failing - credits matter; ask before any paid generation if the brief is ambiguous** (I misread "perigram" and wasted a take). Next: IN needs the owner to attach the icon sheet; IP build; IR build on go; HZ recolour on go; owner tests IJ-T1 to IS-T1.

**2026-11-25 22:20 (personal account):** **IM** Goal tab built (progress ring, adaptive week strip / grid, past goals collapsed). **IN** Notifications: variation 3 (glow and depth) chosen; 7 icons traced, medal PNG in (`medal-192.png`); **waiting for the OpenArt icon sheet** (flame, palm, tape, euro, link, flag, speech bubble, calendar-clock, person-plus) before the build. **IO** Social tab built = concept B with every pressed state (knock sheet, "Is this Maya?" match, cheer deck, Pick one, profile, events); events SQL applied via MCP; the Marina Walk meetup is seeded **inactive** - owner turns it on. Tests waiting: IJ-T1 to IO-T1. Next code **IP**.

**2026-11-24 19:40 (personal account):** **IK** Calls built = concept B: shared weekly availability (`availability_blocks` + `set_my_availability`, SQL applied via MCP, journal row), shared-time chips -> propose / counter, incoming proposals, availability edit sheet (coaches get the card too). **IL** vacation sheet = sunset postcard, line art traced to SVG (`docs/brand/vacation/`). **IM** trainee Goal tab: 3 concepts, owner to pick. Tests waiting: IJ-T1, IK-T1, IL-T1 and earlier. Next code **IN**.

**2026-11-24 evening (personal account):** **IJ** Body measurements built = OpenArt concept B body map (figure traced from the concept, IJ-2), % per body part vs the previous quarter, generated comment; plus the reusable **tutorial button** (`TUTORIALS` / `tutorialBtn` / `openTutorial`; first: how to measure; macros and weighing next - see CLAUDE.md). **IK** Calls card redesign: 3 concepts generated (availability grid / both-free time chips / two-lane timeline, incoming proposals with Accept / Propose a new time) - owner to pick; needs an availability table + overlap function (SQL). Tests waiting: IJ-T1 and earlier. Next code **IL**. No SQL pending.

**2026-11-24 (personal account) - Training tab redesign, card by card (OpenArt concept -> owner picks -> built):** **IE** calendar Weeks (concept B) + Month (week rings, gold dots) views, past-day logging, reviewed vs awaiting review, Back from a review returns there (IE-4). **IF** Weight = goal journey + weekly pace gauge + weekly bars + missed-day bubbles. **IG** Macros = target rings for Week and Day, missed-days banner, glowing + Log columns. **IH** Check-ins = then and now (B&W, gold divider) with **automatic pose-based photo alignment** (same torso size and place; also the timelapse) - real-photo test is IH-T1. **II** Personal bests - 3 concepts made, owner to pick. All trainee-only; **coach views keep the old cards - the coach UI will reuse these designs** (DESIGN_ASSETS). Two yellows (#F0D231 old vs #E8B923) until **HZ**. OpenAI image models were down on 24 Nov - Nano Banana Pro used. Tests waiting: EW-T1/T2, IC-T1, ID-T1, IE-T1, IF-T1, IG-T1, IH-T1. No SQL pending. Next code **IJ**.

**2026-11-23 night (personal account) - brand + OpenArt month:** logo = Recraft traced-line F (outline), brand yellow **deep gold #E8B923** (light theme #B8960A); solid F only for favicon / notification badge. App icons, favicon, badge replaced (EW-T1). Wordmark **Montserrat ExtraBold**, live on landing + Home hero; landing headlines in Montserrat (EW-T2). Landing page + squat figure to be remade with OpenArt (brief step 4). **IA** Home bento redesign logged (waits for the concept PNG). **IB** daily task list narrower + gold "Claim +N" - owner rule: **every reward is claimed by hand** (daily, weekly, bonus, future monthly/yearly; weekly + bonus need SQL). **IC** tab bar motion-trace icons + gold counters touching the icon (IC-T1). **ID** Training tab redesign with motion-trace tile icons (ID-T1). Still open: **HZ** lime -> gold across the app (waits for go), icons for coach Library / Review and the Progress tile, Stripe icon upload (owner), OG share image, demo goals removal. Brand files: `docs/brand/`; OpenArt converter: `tools/icon-from-openart.py`. No SQL pending. Next item code: **IE**.

**2026-11-14 to 2026-11-20 (personal account):** GU goal-gradient effect logged (explore). **GV** push diagnosis - push works; nothing had been sent since 13 Nov. **GW** built + SQL applied: the 08:00 morning summary had crashed every day (`kcal` ambiguous) and never sent - fixed, with a per-person error guard; a shared phone now gets pushes for whoever is signed in (sign-out detaches it). Tests GW-T1, GW-T2. **GX** rest timer flashes on an early record; tapping it offers Skip break / Add 30 seconds (test GX-T1). **GY** weight field pre-filled with last time's weight (test GY-T1). **GZ** weekly quest "Personal Bests this week" (3 = 10 points) + points ledger + Profile points: built; SQL `migrations_points_pb_quest.sql` **run ✓ 18:57** - owner to test GZ-T1. **HA** logged: one points reward system across daily / weekly / monthly quests. **HB** automatic form match hidden from trainee and coach (still saved). **HC** unfinished workouts on Home + marked in Start a session (test HC-T1); **HD** pose lines rebuilt after the phone was locked (test HD-T1); **HE** sideways scrollers keep the tab swipe (HE-T1); **HF** voice-over back / forward while recording (HF-T1); **HG** retain-note checkbox + numeric More reps / More weight as next-time defaults - SQL run ✓ (HG-T1/T2); **HH** calorie budget card + 10-point daily bonus - SQL run ✓ 21:11 (HH-T1/T2); **HI** levels + Shop in Profile - SQL `migrations_shop_levels.sql` run ✓ 23:57; no SQL pending; level rule reading and shop items to confirm with the owner (HI-T1/T2). **HJ** daily task points + "+N" pop, level 2 = 375 exp (SQL run ✓); **HK** weekly quests + coach action points + flip card BUILT - SQL run ✓ 23:39 (HK-T1..T4); no SQL pending; streak quest = all-workouts quest today (flagged). **HL** quest celebration (Nice / Share) + lime flip pill top right (HL-T1/T2); HK-T1 passed. **HM** point pops wait until their Home row is visible (HM-T1). **HN** consolidated exercise note + undo skip - SQL run ✓ 13:22 (HN-T1..T3). **HO** built - weekly quest rows open their section (HO-T1). No SQL pending. **HP** calendar day options sheet (HP-T1/T2). **HQ** tab bar stays in workout and review (HQ-T1). **HR** 24-hour call time picker + coach weekly "Assign next week's sessions" (HR-T1); HP-T1 passed. **GA-2** camera second pass: new pose lines + upright landscape detection + smooth icon turns (GA-T7..T9; GA-T1..T6 untested). **HS** "Assign next week" on a completed week (HS-T1). **HT** quests always fresh + redraw after a check-in (HT-T1); HS-T1 passed. **HU** Close review + review replies - SQL run ✓ 19:55 (HU-T1/T2); no SQL pending. **HV** call proposal card redesign (HV-T1). **GK-2** live values on the Training-tab buttons (GK-T6). **GI** finished: webhook deployed (owner adds 4 Stripe events), payment functions origin-locked + fixed errors (deployed), CSP behind ?csp=1 (GI-T1..T3). **HW** sent offers pinned button + **demo goals SQL given (remove the demo data before real coaches use Open goals)**. **HX** Open goals teaser bars - SQL run ✓ 21:44 (HX-T1); no SQL pending; demo goals are live (remove later). **HY** requested length in the offer + Pitched / Counter stickers (HY-T1). **EW** OpenArt month started 2026-11-23 - plan in docs/OPENART_BRIEF.md (owner generates, sends files, I wire them in). **Logo chosen 2026-11-23:** traced-line F, brand yellow **deep gold #E8B923** on #0B0E11 until feedback suggests otherwise; six colour versions in docs/brand/logo/. **HZ** (replace the app's lime with the brand yellow) waits for the owner's go; next: app icons from the mark (solid-stroke version offered for 16 px). Next item code: **HZ**.

**2026-11-13 (personal account): GP fixed** - voice-over drawings were stored relative to the video's box, not the picture, so they replayed elsewhere; new voice-overs now store picture coordinates (old ones unchanged). Owner to re-test **GP-T1**. **GQ / GR / GS BUILT + SQL applied (MCP, journal run ✓):** review push opens that workout's review; coach confirms a summary before sending (reviews only via `send_review`, direct insert policy dropped); withdraw within an hour keeps everything and pre-fills the re-review (owner: no message to the trainee, no achievement roll-back, the hour restarts on each re-send). Owner tests GQ-T1, GR-T1, GS-T1..T3. **GP-2** (drawings missing on playback - the player's video overflowed) fixed. **GT** pinch-to-zoom during a voice-over, replayed for the trainee - tests GT-T1..T3. Next item code: **GU**. Next item code: **GT**.

## Session 2026-11-05 to 2026-11-10 (work account) - summary

**Start here (in this order):**
1. ~~`refund-send`~~ **closed 2026-11-11:** it lives at `/functions/v1/super-api` (auto-generated address) and is protected. **`smooth-service` was the original, unprotected `push-send`** and the `push_outbox` webhook was still using it - the owner moved the webhook to `push-send` (test row 77 sent) and **deleted `smooth-service`** (404 confirmed). Deployed functions = the six in the repo. **Lesson: redeploying must update the EXISTING function, not create a new one; test a function at the URL shown in the Edge Functions list.**
2. **Owner tests - `docs/TEST_QUEUE.md`** (about 45 lines). The security ones first: **GD-T1** (click through the app as trainee
   and coach - any "permission denied for function ..." means a function is missing from the keep list), **GF-T2..T4**,
   **GG-T1..T6** (every offer / goal flow with two accounts), **GH-T2..T5** (credit at checkout, sandbox). Then GK, GA, EZ, GC.
   **When the owner says he tested, interview him through the queue** (rule in CLAUDE.md).
3. ~~GD step 4~~ **run 2026-11-11** (`migrations_refund_queue_state_check.sql`, guarded 2 | open_to_users 0).
4. **GI** (medium hardening bundle), **GJ** (code health). Then back to product: FX sign-in emails, openart month, pilot.

**Security review (2026-11-10).** Whole repo reviewed; seven items GD-GJ in PRODUCT_LOG ("Security review 2026-11-10").
**The detailed report is NOT in the repo** (public until FT): `docs/private/CODE_REVIEW_2026-11-10.md` on the work laptop,
git-ignored. Done the same day, all SQL run:
- **GD** internal functions locked: `migrations_lock_internal_functions.sql` (0 | 0 | 0). Cause: 105 of 113 revokes said
  `from public` only - on Supabase `anon` and `authenticated` hold their own grants. 82 app-facing functions keep
  `authenticated`; everything else is owner / service role only.
- **GE** `push-send` and `release-send` require the header `x-webhook-secret` = the `WEBHOOK_SECRET` secret (set by the owner;
  both answer 401 without it; a real notification still arrives). `push-send` re-reads the outbox row. `sw.js` opens only
  in-app links. Setup in `docs/PUSH_SETUP.md`.
- **GF** `toast` is plain text; social-handle links encoded; `migrations_handle_rules.sql`; the settings fields validate first.
- **GG** `migrations_offers_goals_write_lock.sql` (17 | 3 | 7 | 5 | 0 | 2): column-level insert / update on `offers` and
  `engagements`, no delete, two guards (only the trainee accepts; a goal must match an accepted offer).
- **GH** `migrations_credit_reservation.sql` (1 | 6 | 0 | 1) + `checkout-create` + `stripe-webhook` redeployed: credit is
  reserved when a checkout opens and spent in one locked step; credit checkouts expire after 31 minutes.
**New rules (CLAUDE.md, "Security rules"):** every revoke names `public, anon, authenticated`; a new app-facing function gets
`grant execute ... to authenticated` (or add its name to the list in the lock migration and re-run it); user text is escaped;
new tables get column-level write access; exploit detail stays in `docs/private/` while the repo is public.

**Product work (2026-11-05 / 06 / 10).**
- **GK (2026-11-10, user feedback): the trainee's Training tab is a control panel** - a large Start a session button on top,
  then buttons (Calendar, Weight, Macros, Check-ins, Personal bests, Measurements, Calls, Vacation) that open one section at a
  time. Built as the last step of `renderEngagement` (`trainingControlPanel`); trainee view only. **Not yet seen on a phone.**
- **GA camera, first pass:** orientation follows the phone (motion sensor; the whole-recorder rotation and the toggle are gone),
  preview = recorded frame, one mirror decision for preview / lines / saved video (owner: saved video mirrored) + a Mirror
  button. **Unverified: which way each sideways direction turns** (GA-T4) - one line to swap in `startRec`.
- **EZ coach experience, building workouts:** unsaved-changes guard (back button passed), delete confirm, hold / type steppers,
  safe save, undo remove, estimate = rest x sets. **EZ-6 / EZ-6b:** cumulative dated coach notes per exercise for trainee and
  coach, replay of the latest voice-over, coaches edit / delete their own notes (`exercise_notes`, `edit_exercise_note`).
- **FZ** placeholder sounds + two Settings switches (**passed**). **GC** pull-to-refresh. **EW** `docs/OPENART_BRIEF.md` (style
  brief + L1 prompts). **FV** closed, **ED** done (code name kept out of the repo).
- `docs/TEST_QUEUE.md` holds every pending owner test.

**State.** No SQL pending. Edge Functions as deployed: `push-send`, `release-send` (with the secret), `checkout-create`,
`stripe-webhook`, `connect-onboard`; `refund-send` - see point 1. Stripe still sandbox, `payments_via_stripe = 0`.
**Before live keys (DW):** point 1, the security tests in point 2, GD step 4. **FT (private repo) is now more useful** - it lets
the detailed review be shared between the two accounts. Next item code: **GL**.

**Evening 2026-11-10 (personal account): GL fixed** - on the phone the GK panel slid the whole app up (`scrollIntoView` scrolled `#phone`), so the tab bar sat mid-screen and the session opened off-screen; `scrollInto()` + frame scroll guard + Start debounce. Owner to re-test **GL-T1**. **GM fixed:** the denied-camera / microphone help now gives the real Chrome for Android path (⋮ -> Settings -> Site settings), plus the phone-level Chrome permission; Try again button no longer clipped - re-test **GM-T1**. **GN fixed:** the rest stopwatch is now a small pill top-right in the streak badge's place; messages show in front - re-test **GN-T1**. Next item code: **GO**.
## Session 2026-11-04 night (personal account) - summary
- SQL journal: **FU** clean-up verified (old_left 0, via Supabase MCP). **FV follow-up still NOT run** (`platform_rates.note` still says FormTrace; unsent pushes 0).
- **FP refund push test PASSED** on the phone (Chrome) - test `push_outbox` row 61 sent 23:16:07, no error.
- **EJ dispute test:** walkthrough given (Alex Stinson trainee has 0 credit; `?stripetest=1`; card 4000 0000 0000 0259; close with `winning_evidence` / `losing_evidence` in Stripe sandbox). Not yet run.
- **New: GA** camera refine / restart in general (desktop: phone-shaped preview but landscape recording).
- **EJ tests:** test 1 (1-week goal) recorded the dispute but nothing to hold; test 2 (3-week goal) - refund held, then **cancelled** when the owner accepted (lost) the dispute. **EJ part 3 BUILT + SQL applied (owner decision): a dispute cancels the goal and all its payouts on opening; coach and trainee are pushed and see a notice on the goal; won restores, lost keeps everything cancelled (closes the payout-after-loss leak).** Test next with a fresh 0259 payment.
- **Session closed 23:56.** Owner to do / test next: (1) **EJ part 3 test** - new goal as Alex Stinson (`?stripetest=1`), pay with 4000 0000 0000 0259 -> goal ends by itself, coach + trainee pushes, notice on the goal; (2) close the still-open test dispute "Dispute test" (EUR 34) in Stripe when convenient (its goal already ended, so nothing else changes); (3) allow notifications on the coach test phone (Harvey Specter has no subscription); (4) FV follow-up SQL still not run (`platform_rates.note`).
- **Open EJ findings:** ToS consent "-" in evidence (waits on DX, postponed); EUR 0 refunds hidden in Profile; unused weeks after a WON dispute stay with Formtrace (manual refund).
- **Suggested next builds:** FZ placeholder sounds · openart style brief + L1 prompts · FX email templates · GA camera scoping.
- **GB logged after close (work account): weekly report by schedule (GitHub Actions vs pg_cron + Edge Function). Next item code: **GC**.**

## Session 2026-11-04 (work account) - summary
**Built / done (all pushed):**
- **EJ disputes** - `payment_disputes`, payouts/refunds held while a dispute is open, admin push, evidence pack, Review card; SQL run, `stripe-webhook` redeployed, 5 dispute events added in Stripe. **EJ part 2** - 3D Secure on card payments (`three_ds_min_cents` = 0; confirmed working); owner keeps **Radar Standard** (EUR 0.05 per screened transaction + EUR 1 per active connected account, from 22 Jan 2027).
- **FC-T1 / FC-T2 passed** (full and part credit). Deposit line worded per case.
- **FO** full-credit refunds return the payout-cost share as credit (SQL run). **FP** every partial refund explains itself (breakdown, push, Notifications card, panel; SQL run). **FQ** unique hash-derived references CR-/RF- + Profile **Credit and refunds** history, tap any line for its report (SQL run).
- **EU part 2** rest field per exercise in the builder. **EX landing page** live on formtrace.ie for signed-out visitors (SEO tags, structured data, robots.txt, sitemap.xml; squat figure with arms forward, gold hip + knee traces; "Optimize results" and "Pay for progress"). `_config.yml` keeps docs / SQL / tools **off the published site** (before: readable at formtrace.ie/<file>).
- **FV** Formtrace (not FormTrace) everywhere users see it - code, live DB functions (functions_left 0), 3 functions redeployed, Stripe public details. Rule in CLAUDE.md.
- **Repo history scanned** - no secrets (only the publishable key). **Design-assets list finalised for launch** (tiers L1 / L2 / Later / Code, specs, sounds section).
**Logged (new items):** FR admin.formtrace.ie panel · FS quests / points / shop / Events (**north star**, top of this file) · FT GitHub Pro + private repo (owner steps) · FU old push subscriptions clean-up · FW expense log (`docs/EXPENSES.md`) · FX refine sign-in emails · FY Stripe branding (interim: icon-512, #F0D231 / #0B0E11) · FZ sound effects · EW openart: **Plus monthly, the month before pilot invitations**.
**Owner to do / test:** run the FU clean-up SQL and the FV follow-up SQL (both "given" in the journal); re-allow notifications in the formtrace.ie app on test phones, then re-test the FP refund push (**passed on the phone, Chrome, 2026-11-04 23:16** via a test push_outbox row); EJ dispute test with a no-credit trainee (card 4000 0000 0000 0259); FT GitHub Pro switch; FY interim Stripe branding; Google Search Console + sitemap; fill VAT on the Claude / Supabase rows in EXPENSES.md.
**Suggested next builds:** FZ placeholder sounds (switches + no sound while recording) - openart style brief + L1 prompts - FX email templates.
**Next item code: GA** (now used - see the 2026-11-04 night summary below).

## North star (owner, 2026-11-04)
People use Formtrace to **increase their fitness and their social life**, and Formtrace becomes a **community brand that brings people together**. Quests, points, a shop and Events (PRODUCT_LOG **FS**) serve it; weigh new features against it.

## Session 2026-11-03 (personal account) - summary
- **EH DONE:** mailbox `contact@formtrace.ie` (Titan); owner decision: it is the **only public address** (no aliases) - terms.html and the app's "Contact support" link (`SUPPORT_EMAIL`) use it. DKIM verified, DMARC `p=none` added, Gmail check SPF/DKIM/DMARC PASS. `VAPID_SUBJECT` = `mailto:contact@formtrace.ie`.
- Titan admin panel for Blacknight: https://manage-euc1.titan.email/ (Email Reputation = DKIM).
- **DC custom SMTP DONE:** Supabase Auth emails now come from `contact@formtrace.ie` (Titan `smtp0101.titan.email:465`; the generic `smtp.titan.email` failed with 535). Reset email verified 20:28. Email rate limit 30/hour.
- Later: DMARC -> `quarantine` after a few weeks.
- **Owner decisions 20:36:** **DX** (terms, lawyer review) and **EI** (business bank account) **postponed**. **DP thresholds confirmed as proposed.**
- **FM built:** Profile shows the trainee's **credit balance** + last 5 movements. **FN fixed:** goal-end choice panel shows "Saving..." (the owner's tap had in fact saved: +EUR 25,553 credit at 20:42); all dates/numbers now `en-GB` (a Greek phone showed "Δευ 16 Νοε").
- **Tests queued (owner):** FC-T1 goal paid fully with credit, FC-T2 goal paid partly with credit (steps in PRODUCT_LOG FC).
- **No SQL this session.** Next item code **FO**.

## Session 2026-11-02 (evening) - summary
- **Domain (EF) DONE:** formtrace.ie live on GitHub Pages with HTTPS enforced (4 A, www CNAME, GitHub TXT at Blacknight; old github.io address redirects). Supabase Site URL + redirect `https://formtrace.ie/**`, `APP_URL` secret, Stripe sandbox website set by the owner. Edge Function defaults (`checkout-create`, `connect-onboard`) now `https://formtrace.ie/` (take effect on next deploy; the secret already applies). Phones: reinstall from formtrace.ie, allow notifications, remove the old icon. The Lilly laptop's Zscaler blocks the new domain - test from the phone.
- **2026-11-03:** first mailbox **`contact@formtrace.ie`** created (Titan). Owner decision: **contact@ is the only public address** (no aliases); terms.html and the app's support link now use it. DKIM verified and DMARC (`p=none`) added 2026-11-03. `VAPID_SUBJECT` set. **EH DONE 19:20:** Gmail Show original - SPF, DKIM, DMARC all PASS. Later only: DMARC -> `quarantine` in a few weeks.
- **Email (EH) IN PROGRESS:** Zoho dropped (no free plan here; Mail Lite demanded a UK phone). **Blacknight Titan Email 5GB bought** (EUR 1.85/month). MX + SPF in the zone; SPF tidied. **Next session: DKIM (Titan admin panel - owner could not find it), DMARC, Gmail test, aliases.** Titan servers for this account (corrected 2026-11-03): SMTP **`smtp0101.titan.email:465` SSL**, IMAP `imap0101.titan.email:993`, POP `pop0101.titan.email:995` (the generic `smtp.titan.email` gave 535 in Supabase).
- **EU rest timer BUILT:** 2:30 after each submitted set; blocks the next set/exercise ("Take a break to rest before the next set"); stopwatch ring depleting clockwise, neon green -> red; no rest after the last set. To do: a per-exercise rest field in the builder (the app already reads `rest_seconds`).
- **FI fix:** "Choose now" (coach-ended goal) opens the credit/refund choice in a panel instead of the Goal tab.
- **Decisions:** no native app until there is a userbase (web-reachable integrations first, ET/FK); living design-assets list `docs/DESIGN_ASSETS.md` is the openart brief (EW) - add a row for every new visual element.
- **No SQL this session.** Next item code still **FM**.

Written so any Claude session (or person) can continue without the original chat.
Refreshed every 5 owner prompts (see the session routine in `CLAUDE.md`).
Working rules: `CLAUDE.md`. Full history and every decision: `PRODUCT_LOG.md`.

## Where things stand
The app is **ready for a closed pilot**. Built and live: goals, offers, counter-offers,
acceptance, workout builder v2 (library in the builder, drag and drop, templates),
levels, recording, coach review with voice-over and drawing, check-ins (body-fitting
crop), macros/weight/measurements, streaks and the Consistency badge, achievements,
In Touch (knock to connect, congratulations, shared handles), referral by QR,
ending a goal early with reasons and surveys, forgot password, **push notifications
(live)** including a **morning summary at ~08:00 local time**, and the **pilot
payment tracker**.

**Not built: real payments (BI).** Stripe sandbox opened and integration plan made
(2026-10-29, PRODUCT_LOG "BI plan"); **build on hold** until three owner prerequisites
are done (loss liability, VAT advice, coach countries).

## The plan now — the coach pilot (PRODUCT_LOG DK, DL)
- 3–5 coaches in a group chat agree to pitch to every trainee goal for 4–6 weeks.
  Invitation drafted (see the chat or rewrite from DK).
- **Trainees pay a reduced pilot price, directly to the coach** (bank transfer /
  Revolut / PayPal). One price agreed with the coaches together — no bidding war.
- **Platform fee 0% during the pilot** (`supabase/pilot_settings.sql`; launch values
  saved as `launch_*` rows, restore statement in the file).
- Incentive: **Founding badge = 0% platform commission for life** (BQ). Keep the group
  small. Granted by email in `pilot_settings.sql` (no admin button).
- Before inviting: owner walks `docs/TEST_DAY.md` (v2) on two phones; the trainee joins
  through the coach's referral QR.
- In parallel: create the Stripe account so verification is done by the pilot's end.

## The payment model (owner decision — do not drift from it)
**Escrow.** Formtrace receives the trainee's payment as a **deposit**, **releases it to
the coach as the service is delivered**, or **refunds the trainee** if it was not.
Tracking is an **order-tracking steps map** (Accepted → Deposit → Paid → Training week
k of n → Complete; early end → Refund). In the pilot there is no escrow: the Deposit
step is drawn **skipped** ("paid directly to the coach") until `STRIPE_LIVE=true`.
The real implementation is Stripe Connect (BI). Pilot refund rule is provisional, in
one constant `PILOT_REFUND_REASONS` — change it to the agreed pilot terms.

## Stripe status (refreshed 2026-10-29 evening, Lilly account)
- Account and sandbox ready. Checkout Studio configured (PRODUCT_LOG **DM**). Plan:
  PRODUCT_LOG **BI plan**. **Hold lifted for sandbox-only work** (owner); ToS consent
  off until a Terms page exists.
- **DM part 2 BUILT (sandbox):** `checkout-create` + `stripe-webhook` Edge Functions,
  `migrations_stripe_checkout.sql` (journal: given), test-only "Pay by card" button
  (`?stripetest=1`). **Owner setup in progress:** deploy both functions (webhook with
  Verify JWT OFF), Stripe webhook endpoint, secrets `STRIPE_SECRET_KEY` and
  `STRIPE_WEBHOOK_SECRET` - steps in **`STRIPE_INTEGRATION_TODO.md`** (single source
  of truth). Then the first test payment.
- BI prerequisite 1 (loss liability) **set** 2026-10-29: Connect platform setup = buyers
  purchase from Formtrace, sellers paid individually, hosted onboarding, Express
  Dashboard, platform responsible for refunds/chargebacks (onboarding shown complete,
  Connect Platform Agreement accepted). Still open: **VAT advice**, **coach countries**.
- Next DM parts: coach onboarding (Connect Express), weekly release, refunds; fix the
  offer copy "per week reviewed, never a lump sum" before live.

## Latest (2026-11-02, Lilly account) - read with "Start here" below
- **formtrace.ie registered**; Blacknight order still *pending* - **EF blocked** (records to
  enter are in the EF entry).
- **Group 1 of the pending list is DONE and live** (all migrations run): EM between-goals
  card · EO payment map per goal · EN first-call push · EQ tab badges · ER pay straight after
  accept + payouts prompt for coaches · DP admin liability card (disputes/losses wait for EJ).
- **Decided:** EK refund fee = costs only · EL = "Reviews within a day" mark + 7-day release.
- **Built:** ES daily checklist on Home (app only) · **EK** coach ends a goal (trainee: credit or costs-only refund; default credit after 14 days) · **EL** "Reviews within a day" mark + 7-day release · **FC** credit used at the next Checkout (payouts credit-first from the balance; refunds return unused credit as credit; deposit_processing/credit now server-only). All migrations run; checkout-create, stripe-webhook, release-send redeployed. **Next: a sandbox test of the credit path.**
- **From the owner's tests (2026-11-02), built:** Goal tab - Answer-offers button, lands on Offers, refresh on return, badge = offers to answer (FJ) · checklist re-drawn after saving (FE) · coach-ended goal card in Notifications (FI) · weekly workout line + I'll take a rest day (FF) · Slept 8 hours first · coach Trainees badge = to assign + to review, Offer accepted / N to assign + glisten (FD). **Since then (all migrations run):** badges on every tab - Social (requests to answer + friends' new achievements + congratulations), Home (coach checklist items not done) · Trainees list: red = to assign this week, green = to review · **coach daily checklist** on Home (reviews, assign, counter-offers, weekly calls per trainee, calorie goals, payouts, open goals); tapping review / assign / calls / calorie goals opens the next trainee who needs it; calls item runs a walkthrough (this week's days glisten, then Propose a call) · Trainee activity rows open the goal page only.
- Owner skipped group 2 (owner tasks) for now; working through the backlog next.
- Logged: FA renewal reminder 30 Sep 2027 · FB management calendar (later).
- Always check the log's highest item code before allocating (both accounts write items).
## Start here next session (refreshed 2026-10-30 night, Lilly account)
**EG PASSED in the sandbox (2026-10-30 night):** coach onboarding (IE Express, transfers-only,
standard agreement), deposit with the EA line, weekly release (Transfer), refund (partial Refund,
trainee_stopped rule), free code. Hold back to 14. **Tooling: the owner connected the official
Supabase MCP connector on the PERSONAL Claude account** - from there Claude can run SQL and
deploy Edge Functions directly (still journal every statement; the Lilly account cannot use it).
**Stripe settings DONE (owner, 2026-10-30 18:19, personal account):** Adaptive Pricing off and
payment methods = cards + Apple Pay + Google Pay (Link optional) in sandbox **and** live; live code
`ALHATEST` deleted. `checkout-create` sets no payment methods in code - the Dashboard governs
(optional hardening offered: `payment_method_types: ['card']`). **Next (C):** EO (map
variant per goal), EM, EN, EQ, ER small items; **DP**; then **DW** live keys -> live EG with the
ED code -> **EB**. EF still waits for formtrace.ie to resolve; DX terms need the lawyer.
**Earlier on 2026-10-30:**
**2026-10-30 evening - the escrow loop is complete in code and deployed in the sandbox:** EA
(processing line), ED (free code, webhook), **DY** (weekly releases: `payment_releases`, cron 09:10
UTC, `release-send` + webhook), **DZ** (refunds: `payment_refunds`, trigger on ended, `refund-send`
+ webhook; evidence rule = submitted session unreviewed past **5 business days**; released weeks
are **final**; flagged rows for the owner). All migrations run (journal). `release_hold_days` is
**0 in the sandbox** - restore to 14 before go-live. Terms updated. New items: EI bank account,
EJ chargeback risk, EK coach-ends-goal (fee TBD), EL early review incentive (decision pending).
**Next: owner does EC (deploy `connect-onboard`, Connect branding, onboard the test coach), then
walks `docs/EG_TEST.md`.** Claude: fix the EG findings, then EK / EL once decided, DP, DW, EB.
EF (domain) still waits for formtrace.ie to resolve.
**Earlier today:**
**2026-10-30:** **EE decided and bought - ormtrace.ie at Blacknight** (1 yr EUR 5.99,
renewal ~EUR 28; registry Ireland-connection check pending - the name did not resolve in DNS
as of midday). **EF postponed by the owner until registration completes**; the step list
(GitHub Pages custom domain, Blacknight A/AAAA/CNAME, Supabase Site URL + redirect URLs +
APP_URL secret, Enforce HTTPS, Stripe public details) is in the chat and in EF; the app
needs **no code change** (all paths relative; EF verified). **EH** logged: Zoho Mail on the
domain. **DX drafted:** 	erms.html (ToS + Privacy Notice, 28 bracketed items for
owner/lawyer); not yet linked from the app, Stripe consent still off. formtrace.com declined
(premium ~EUR 6k), .app taken, GoDaddy dropped. Next: EF when DNS resolves; ED + EA; link
terms.html from the consent screen and Profile.
**Earlier (end of 2026-10-29):**
**The pending work is IN ORDER at the top of `PRODUCT_LOG.md` ("PENDING - IN ORDER").**
Begin with section A: **BJ** name → **EE** buy the domain →
**EF** point it at GitHub / Supabase / Stripe → **DX** Terms page → the three pending
migrations → the Stripe sandbox setup in STRIPE_INTEGRATION_TODO.md.
State at close: the pilot uses **Stripe escrow** (DU; supersedes DK's direct route); the
switch `payments_via_stripe` is **0**; Checkout deposit and coach onboarding are built for
the sandbox but not yet deployed or tested; EA (trainee pays Stripe costs, rounded up to
the whole euro) is decided, not built; DY / DZ / ED not built. BI prerequisites settled.
Tonight's fixes, already verified: goal completion (DQ), the journey recap (DR, DS);
awaiting the owner's migration run: weight plausibility and body-achievement re-check (DT).
## Recent fixes (2026-10-29) - re-test these
- **DQ:** an achievement trigger had blocked every goal status / level change since
  2026-09-22 (ending, completing, cancelling a goal; raising a level). Fixed and verified;
  all side-effect triggers now catch their own errors. Re-do any level raise from the
  last five weeks that did not stick.
- **DR:** the journey recap after completing a goal called a misnamed store function.
  Fixed; new gate check `tools/store-check.mjs` (gate is now four parts).
- BI prerequisite 1 (loss liability) done: Connect onboarding complete. Liability review
  triggers proposed in **DP** (owner to confirm the numbers).
## Push status (2026-10-29)
- Delivery healthy (DN): 4/4 sent, 0 errors. Only **one** user had push on → **DO**
  built: push on by default (silent if allowed, one explained prompt, sticky opt-out).
- Morning summary (DI): job active and succeeding every 15 min; none sent yet because
  timezones are recorded only since today - first send expected next morning ~08:00.
  Pending check: the user with a timezone is the one with push on (query given).
- DN code comparison waits for the owner to paste the deployed push-send code.
## Open decisions (owner)
- **Decided 2026-11-02: no native app until Formtrace has a userbase.** It stays a web app (PWA); integrations that need a native app (Apple Health, Health Connect) wait - explore web-reachable routes first (brand cloud APIs, aggregators, OAuth account linking).
- Pilot price, period and early-ending rule — to agree with the coaches.
- Streak rewards: 12-month reward TBD; cap on the €5 monthly credit (BW economics note).
- Branding / name (BJ) — final mark replaces `badge-96.png` and the placeholder colours.
- DE equipment tag (low priority).

## Blocked / waiting
| Item | On |
|---|---|
| BI payments (and BL, BR, BS, vouchers, fee discounts) | on hold: loss liability accepted, VAT advice, coach countries |
| CX iPhone install | no iPhone to test on |
| BJ branding | name shortlist |
| CZ scalable achievement tiers | a month of live data |

## Infrastructure
- **Repo:** `AlexiosPEfstathiou/Formtrace-Alpha` (public), branch `main` → GitHub Pages
  `https://alexiospefstathiou.github.io/Formtrace-Alpha/`. Deploy = push; verify by
  fetching the live page with a cache-busting query and checking for the new code.
- **Supabase:** Auth (email + password; redirect URL = the Pages URL), Postgres with
  RLS everywhere, Storage for videos/photos, **Edge Function `push-send`**
  (`supabase/functions/push-send/index.ts`; secrets VAPID_PUBLIC_KEY,
  VAPID_PRIVATE_KEY, VAPID_SUBJECT), **Database Webhook** `push_outbox_send` on
  INSERT into `push_outbox`, **pg_cron** job `formtrace-daily-digest` every 15 min.
- **Push:** triggers compose rows in `push_outbox`; the webhook calls `push-send`. Setup
  guide: `docs/PUSH_SETUP.md`. VAPID public key is in `push_config`.
- **Secrets:** the VAPID private key was generated on the owner's Lilly laptop into
  `C:\Users\L004281\formtrace-vapid-keys.txt` — move it to a personal password manager
  and delete the file. It also lives in the Edge Function secrets.
- **Rates:** `platform_rates` (fees, commissions, streak grace) — editable without a
  deploy.

## SQL status
**What has actually been run is in `supabase/SQL_JOURNAL.md`** (with a query that
checks the database). As of 2026-10-29 every migration is confirmed applied, and
`pilot_settings.sql` has run: **pilot pricing (0% fees) is live**, launch rates saved
for the restore. Open: grant Founding to the pilot coaches by email once they sign up
(only Georgios Politakis holds it today).

## Migrations — run order
All in `supabase/`, run in the SQL editor in this order (each is idempotent):
schema · streak · grading · measurements · setweight · postpone · account_deletion ·
storage_access · consent_age · profile_privacy · postpone_enforce · error_log ·
status_enforce · streak_localdate · postpone_notify · streak_redefine · milestones ·
video_rotation · coach_profiles · muscle_groups · age_public · payment_ledger ·
payment_ledger_v2 · offer_decline_seen · listing_cancel · journey · streak_reschedule ·
appearance_sync · personal_bests · form_tags · languages · vacation ·
vacation_trainee_bulk · admin_inactivity · exercises_trainee_read · wildcard_fill ·
workout_skip · interval_exercises · scheduled_calls · default_interval_exercise ·
week_model · week_start_trigger · calendar_rows · start_session · offer_cap_backfill ·
macro_goals · snapshot_lite · open_goals_hygiene · propose_any_time · recurring_calls ·
committed_length · video_trim · referrals · founding · call_meeting_url ·
offer_start_date · badges · cert_seen · referral_trainees_only · top1 ·
platform_rates · goal_feedback · exit_survey · direct_offers · counter_offers ·
counter_guard · coach_activity · streak_grace · workout_levels · in_touch ·
in_touch_fix · in_touch_feed_since · in_touch_profiles · call_tz · in_touch_week ·
connect_handles · push · end_goal_early · achievements · achievements_v2 ·
achievements_backfill (once) · dismissals · streak_badge · daily_digest ·
payment_tracker · payment_way_out — then `pilot_settings.sql` when the pilot starts.
(`schema.sql` first; names above omit the `migrations_` prefix. `diagnostic_*` files
are read-only checks.) Also: `update public.achievements set approved = true where
code = 'level_up';`

## Moving off the Lilly machine
This is a personal project. It has been built on a Lilly laptop with Lilly's Claude
account; continue on a personal computer and personal Claude account, and check
Lilly's outside-activity guidance before the pilot takes money. On a personal
machine: clone the repo, install Node (any LTS), run the three checks in `CLAUDE.md`,
and work with Claude Code in the repo folder — it reads `CLAUDE.md` automatically.
No Artifactory constraint applies there.

## Next code items once the pilot is running
1. Lock / prefill pitch prices to the agreed pilot price (DK, optional).
2. Change `PILOT_REFUND_REASONS` to the agreed terms.
3. BI: Stripe Connect escrow — deposit, weekly releases, refunds; then flip
   `STRIPE_LIVE`, restore the launch rates, enable vouchers (BW) and the voucher QR (DG).
