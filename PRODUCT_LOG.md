# FormTrace — Product Log

Opened 2026-08-07. Body is chronological (newest first) - a development
record, kept that way because it is what every bug hunt has been traced
through. The index below is the sorted view.

## PENDING - IN ORDER (statuses refreshed 2026-11-04)

The order to do things in, by dependency. **(O)** = owner, **(C)** = Claude. Items not in
the list below are done, superseded, or parked (bottom).

**A. Next session - foundations**
2. **BJ** Choose the name (O) - **settled by the domain: the name stays FormTrace** (logo / visual identity still open).
3. **EE** Buy the domain (O) - **DONE 2026-11-02: formtrace.ie registered** (registry); order activated, DNS at Blacknight.  3b. **EH** Email on the domain (O) - **DONE 2026-11-03**: Titan, `contact@formtrace.ie` only; SPF/DKIM/DMARC PASS. Supabase custom SMTP via Titan **DONE 2026-11-03** (DC). Later: DMARC -> quarantine.
4. **EF** Point the domain at GitHub Pages, Supabase, Stripe (O + C) - **DONE 2026-11-02: live at https://formtrace.ie/ with HTTPS** - before anyone
   installs for the pilot (new origin = reinstall, re-allow push).
5. **DX** Terms of Service page - **POSTPONED (owner, 2026-11-03)** - DRAFTED (	erms.html, 28 bracketed items for owner/lawyer); link from app + Stripe URL after EF (C draft → lawyer) - published on the domain; URL in Stripe.
6. **Pending SQL** - DONE 2026-10-30 (checkout, connect and body-achievement migrations confirmed run; SQL journal).
7. **Stripe sandbox setup** (O) - DONE 2026-10-30 (all functions deployed, all migrations run, coach onboarded in sandbox): STRIPE_INTEGRATION_TODO.md steps 1-9 - three Edge
   Functions, webhook endpoint, secrets, **EC** Connect branding.

**B. Build the rest of escrow (C)**
8. **EA** Processing line - BUILT and DEPLOYED 2026-10-30 (migration run); rates to confirm on Stripe IE pricing (O).
9. **ED** Zero-amount promo code - **DONE 2026-11-05**: owner created the 100%-off coupon + promotion code in Stripe (code name kept out of the repo while it is public - FT; owner to make sure it has a redemption limit and an expiry).
10. **DY** Weekly releases - BUILT 2026-10-30 (owner setup done).  11. **DZ** Refunds - BUILT 2026-10-30 (owner: migration, deploy `refund-send`, webhook).
12. **DP** Admin card - BUILT 2026-11-02 (migration run); **thresholds CONFIRMED by the owner 2026-11-03**; disputes/losses wait for EJ.

**C. Prove it, then go live**
13. **EG** Test payment, sandbox - PASSED 2026-10-30 (onboarding, deposit, release, refund, free code).
13b. **FC** Use the trainee's credit at the next Checkout - LIVE 2026-11-02; **FC-T1 PASSED 2026-11-04 (owner, while setting up the EJ dispute test):** a trainee with test credit accepted a goal - no Stripe page, deposit complete, tracker "Deposit of EUR 0 plus EUR X paid with your credit incl. EUR 11 payment processing" (the EUR 11 = payout costs, by design). Wording **changed 2026-11-04** (owner approved): the deposit line is now worded per case - all credit ("Paid EUR X with your credit on <date>, incl. EUR 11 payout costs, no card payment. Held by FormTrace"), part credit ("Paid EUR X by card and EUR Y with your credit ...; the card part includes EUR P card and payout costs"), card only and free code as before. **EJ test needs a trainee with no credit** (a card payment). **sandbox tests pending (owner, 2026-11-03): FC-T1 goal paid fully with credit; FC-T2 goal paid partly with credit** - steps in the FC entry.
14. **DW** Live keys and go-live (O + C).
15. **EG** Test payment, live, with the ED code.
16. **EB** Flip `payments_via_stripe` to 1.

**D. The pilot**
17. **DK** Agree the pilot price with the coaches; pilot terms (refund rule, transfer
    reversal clause) (O + C).
18. **BU / DF** Walk the test day (O) - before the invitations.
19. Coach invitations; coaches sign up; **Founding grant** SQL with their emails (O).
20. **BP** Seed trainee goals (O).  21. **BL** First successful real transaction.
22. **CB** Launch timeline - revisit with pilot learnings.

**Dated reminders:** **FA** 30 Sep 2027 - formtrace.ie renewal check (expires 30 Oct 2027). To be gathered into a management calendar - **FB** (later).
**From the 2026-11-02 tests (C, next):** ~~FJ, FI, FE~~ fixed 2026-11-02 · ~~FF~~ built 2026-11-02 · ~~FD~~ built 2026-11-02 · ~~FG~~ badges built 2026-11-02 except Home (needs FH) · ~~FH~~ coach checklist built 2026-11-02.
**Any time (small):** **ER** pay right after accept / Stripe setup right after approval · **EQ** tab badges for unpitched goals / unviewed pitches · **EO** tracker map variant per goal (EG finding) · **EN** first-call push after acceptance · **EM** stale "Post your next goal" card after posting (bug) · **DN** compare the deployed push-send code (owner pastes it) ·
**BH** marketplace polish feedback · **CN** remaining test-day findings.
**After EG (C):** ~~**EK**~~ coach-ends-goal part 1 built 2026-11-02 (credit at checkout = **FC**, before go-live) · ~~**EL**~~ fast-review mark + 7-day release built 2026-11-02.
**SECURITY (review 2026-11-10) - status 2026-11-11:** ~~GD~~ (lock + backstop) ~~GE~~ (all three webhook functions protected; the old unprotected `push-send` copy `smooth-service` found and deleted) ~~GF~~ ~~GG~~ ~~GH~~ - all built, all SQL run. **Left before live keys (DW): the owner tests GD-T1, GF-T2..T4, GG-T1..T6, GH-T2..T5.** Then GI hardening (~~GI-1 policies~~ run 2026-11-11, GI-2 Stripe events (built 2026-11-11: SQL given, webhook to redeploy, 4 events to add in Stripe), GI-3 library pin (built 2026-11-11) + CSP (next, behind a test switch), GI-4 Edge Function errors / origin), GJ code health.
**KF (2026-12-17, owner): split screen (trainee | coach reference) + coach labels placed during voice-over - BUILT.**
**KE (2026-12-17, owner): coach application v2 - tax residence, certification, languages (multilingual prioritised), exact price per session, niche - BUILT (SQL applied).**
**KA (2026-12-17, owner): apply to coach was hard to find - the card now leads the trainee's profile - BUILT.**
**KB (2026-12-17, owner): session detail redesign (IY 5, OpenArt sample approved) - BUILT.**
**KC (2026-12-17, owner): replay player redesign (IY 6, OpenArt sample approved) - BUILT.**
**KD (2026-12-17, owner): line icons for the remaining emoji confirms (sample approved) - BUILT.**
**JZ (2026-12-12, owner): landing page hero loops + benefits - interview done, plan agreed, OpenArt generation started one by one - IN PROGRESS. 2026-12-14: copy + sections built; loops 1 (push-up) and 2 (coach feedback) built and live; loop 3 waits for the owner's squat clips.**
**JY (2026-12-11, owner): the coach sees a trainee with the modern Weeks / Month calendar - Assign, calorie goal and call on the week - BUILT.**
**JX (2026-12-11, owner): coach points are claimed (Claim +N on Home), Calls / Calories tasks open trainees alphabetically and centre on the calls / nutrition goal - BUILT (SQL applied); modern calendar for coaches -> JY.**
**JW (2026-12-11, owner): a countered offer is locked for the trainee until the coach answers; Accept / Decline / Propose a change re-check the offer first - BUILT (SQL applied).**
**JV (2026-12-11, owner): the coach answers a counter offer on the goal's card in Open goals, not in Your sent offers - BUILT.**
**JU (2026-12-11, finding): a week with more sessions than agreed could be charged above its weekly price (EUR 10.50 on EUR 9) - FIXED (SQL applied).**
**JT (2026-12-11, owner): counter offer - type the exact price per session (e.g. EUR 2.6667), not limited to the slider steps - BUILT.**
**JS (2026-12-11, owner): claimed points must be marked in the database, so a claim never shows again on another device or after signing in again - BUILT (SQL applied).**
**JR (2026-12-11, owner): Decline asks for a reason that reaches the coach - BUILT (SQL applied).**
**JQ (2026-12-11, owner): counter offer (Propose a change) redesigned - price first, nudges a fair counter - BUILT.**
**JP (2026-12-11, owner): on-theme confirm dialog (all confirms) + Accept-offer facts - BUILT.**
**JO (2026-12-11, owner): coach Library tab icon = outline open book matching the bar - BUILT.**
**JN (2026-12-11, owner): trainee offer view - fact icons, Payment details toggle row, sticky Accept / Propose a change / Decline bar - BUILT.**
**JM (2026-12-11, owner): coach Send an offer on one screen, pitch first - BUILT.**
**JL (2026-12-11, owner): the daily card turns to the week only after Claim +10 - BUILT.**
**JK (2026-12-10, owner): goal survey one question per screen, no step count - BUILT.**
**JJ (2026-12-10): OUTAGE ~11:18-11:35 - the app hung on "Starting Formtrace" for everyone; fixed; boot check added to the gate.**
**JH (2026-12-10, owner): goal-complete "Your journey" rebuilt from the OpenArt concept - BUILT.**
**JI (2026-12-10, owner): trainee "Post a goal" rebuilt from the OpenArt concept - BUILT.**
**JG (2026-12-10, owner): bottom-bar glisten teal -> gold in colour-blind mode, check-in delete fixed, Measurements tile position (screenshot asked), OpenArt Your journey + Post a goal samples - IN PROGRESS.**
**JF (2026-12-10, owner): check-in replace / delete, goal share image rebuilt + tell friends, measurement age, After-goal card one button - BUILT; OpenArt list +4.**
**JE (2026-11-30, owner): weight trend chart in Training -> Weight too, trace in gold - BUILT.**
**JD (2026-11-28, owner): coach New exercise redesign - BUILT.**
**JC (2026-11-28, owner): coach Payments redesign - next payment run (amount, date, why, by trainee) - BUILT.**
**JB (2026-11-27, owner): coach Library -> Workouts redesign (compact rows, filters, sort, assigned trainees, unused -> delete) - BUILT.**
**JA (2026-11-27, owner): coach Library redesign - concept B approved (body map + sections by muscle group); built (body map, sections, missing-video filter, several muscle groups per exercise).**
**IZ (2026-11-27, owner): coach homepage redesign - OpenArt concept approved (Needs you / Your trainees / Activity); built (Needs you, trainee cards, Activity, gold call card, inline call Accept 2026-12-11) - BUILT.**
**IY (2026-11-27, owner): app review notes, day 1 - 12 fixes (daily-task sheets, card height, quest links, calendar session detail, weight calendar, coach photo) + 3 OpenArt asks - IN PROGRESS: 1-4, 7, 8 and the quest pop built; 5-6 and Post a goal wait for screenshots.**
**IB (2026-11-23/26, owner): daily tasks - gold Claim +N buttons, points never auto-paid - BUILT.**
**IR (2026-11-26, owner): Landing = A on phones / C on desktop, real logo, video slots - BUILT.**
**IN (2026-11-24/26, owner): Notifications = variation 3 (groups, gold icon tiles, medal) - BUILT.**
**IX (2026-11-26, owner): asset pack - 7 OpenArt sheets cut and wired (achievements, tiers, celebrations, empty states, icons, og-image, email templates); HZ lime -> gold + component states; IP Profile concept C - BUILT.**
**IW (2026-11-26, owner): Post-recording edit screen = concept B (filmstrip trimmer, mute, replay, gold check) - BUILT; SQL applied via MCP.**
**IV (2026-11-26, owner): Camera (recorder) UI = concept B (right-edge gold rail, gold record button, title pill) - BUILT.**
**IU (2026-11-26, owner): Workout session screen = concept B1 'trace line' with muscle-group icons; "Can't train today" removed - BUILT.**
**IT (2026-11-26, owner): Start a session sheet redesign = concept B (carousel + numbered week list) - BUILT.**
**IS (2026-11-26, owner): app launch animation - night-park push-up clip -> fade to black -> gold F drawn (in code) - BUILT (installed app only; ?launch=1 to preview).**
**IR (2026-11-26, owner): formtrace.ie landing page redesign - engaging, theme colours, the Try Formtrace button draws attention, space for 1-3 videos of the camera in use; A (mobile) + C (desktop) chosen; logo / traced lines to be ours - LOGGED.**
**IQ (2026-11-25, owner): Settings redesign = concept C BUILT. Finding: country and language names show in the device language (Greek) in an English app.**
**IP (2026-11-25, owner): Profile redesign - space preservation and UX, on theme with the Social artwork; concept C chosen; Cork / Dublin photos requested - LOGGED.**
**IO (2026-11-25, owner): Social tab (In Touch) redesign - knock is the main attraction; congratulating friends' small wins; space for Formtrace events; concept B BUILT with every pressed state; events SQL applied.**
**IN (2026-11-24, owner): trainee Notifications tab redesign - slick, light, no clutter; every notification type inventoried; 3 OpenArt concepts - LOGGED.**
**IM (2026-11-24, owner): trainee Goal tab (accepted goal) redesign - space management, weeks done / pending visualised, old pending / completed / rejected kept but minimal; concept B (progress ring) BUILT.**
**IL (2026-11-24, owner): Take a vacation sheet redesign - happy, on brand, reassures that streak, payments and training are paused, with a wish from Formtrace; concept A BUILT.**
**IK (2026-11-24, owner): Calls card redesign - weekly availability for trainee and coach; overlapping times become "Propose call" options; incoming proposals with Accept / Propose a new time; concept B + Edit availability sheet BUILT (SQL applied).**
**IJ (2026-11-24, owner): Body measurements card redesign - concept B (body map) BUILT; plus the reusable "How to ..." tutorial button (first: how to measure yourself).**
**II (2026-11-24, owner): Personal bests card - "your next PB is waiting": PB quest, 12-week trophy timeline, most overdue first / newest first, next target +1 rep or more kg, Try tonight - BUILT (II-T1).**
**IH (2026-11-24, owner): Weekly check-ins card - then and now with automatic photo alignment (one person split half and half), timelapse aligned too - BUILT (IH-T1).**
**IG (2026-11-24, owner): Macros card redesign - target rings (week average / day) vs coach targets, missed-days banner and glowing + Log columns - BUILT (IG-T1).**
**IF (2026-11-24, owner): Weight card redesign - goal journey + weekly pace gauge + weekly averages + missed days - BUILT (IF-T1).**
**IE (2026-11-23, owner): training calendar redesign - the current one is chaotic; 4 OpenArt concepts requested (week tokens, this-week agenda, clean grid + week ring, weekly pass) - LOGGED, concept chosen next.**
**ID (2026-11-23, owner): Training tab redesign - motion-trace tile icons from OpenArt, gold Start, vertical tiles, slim vacation row - BUILT (ID-T1).**
**IC (2026-11-23, owner): tab bar icons = OpenArt motion-trace set (style 3) + deep-gold counters - BUILT (IC-T1).**
**IA (2026-11-23, owner): trainee Home redesign to the OpenArt bento concept (B, dark) - phase 1 (look) and phase 2 (bento grid, 2026-12-11) BUILT; phase 3 ("Needs you" list) superseded by the Notifications tab (IN).** **IB (2026-11-23, owner): daily task list too wide; a gold "Claim" button per completed task where the points show, so points are claimed by hand - LOGGED.**
**HZ (2026-11-23, owner): lime #C8FF3D is excluded from the brand - black and yellow are the identity. Brief updated; replacing the app's lime (tappable colour, quests, stickers) is to do - LOGGED.** First OpenArt run: three simple logo marks (traced line, joint dots, FT monogram) as SVG with Recraft V4.1 in Personal Project / Formtrace.
**EW logo decision (2026-11-23, owner): the logo mark is Recraft's first traced-line F (the five image-to-image variations were rejected). Recraft made it in #FED885 on #141619, not the #F0D231 asked for - prompts cannot force an exact hex, so colours are set by editing the SVG (no credits). Six yellows saved in `docs/brand/logo/` (as generated #FED885, old token #F0D231, vivid #FFD400, warm gold #FFC41F, lemon #F5E663, deep gold #E8B923) with a comparison sheet. **Selected: deep gold #E8B923 on #0B0E11, until feedback suggests otherwise** (owner). Background reading given: Labrecque & Milne 2012 (saturation reads as exciting, black as sophisticated). Not done: the HZ app recolour (waits for the owner's go); the mark is a hollow outline that fades at 16 px - a solid-stroke version is offered.** **Small-size version built (2026-11-23):** `docs/brand/logo/traced-line-solid-icon-deep-gold.svg` - the F filled solid (outline cut-out removed) and cropped so the mark fills about 80% of the square; readable at 16 and 32 px (outline version is not). For favicon, notification badge and small app icons; the outline stays for large uses. **App icons replaced (2026-11-23, owner "aligned"):** `icon-192/512.png`, `icon-512-maskable.png` (mark in the safe zone), `apple-touch-icon.png` (no transparency), `badge-96.png` (white F on transparent), new `favicon.svg` + `favicon-32.png` linked from index.html and terms.html (there was no favicon before). Gate passed. Not done: Stripe icon upload (owner, Stripe → Branding), OG share image (step 3). Test EW-T1. **Wordmark (2026-11-23, owner):** Big Shoulders Display rejected by the owner; 8 free fonts compared; **chosen: Montserrat ExtraBold (800)**, FORM off-white #EEF3F6 + TRACE deep gold (light theme: black + #B8960A). Set saved as outlined SVGs (no font needed): `docs/brand/logo/wordmark-{horizontal,stacked}-{dark,light}.svg`. **Wired in (owner option 2, 2026-11-23):** the wordmark image (`wordmark.svg`, `wordmark-light.svg` at the site root, transparent) replaces the text logo on the landing page header and the Home hero (light theme swaps to the light version); landing headlines, step numbers and the main button switch from Big Shoulders Display to Montserrat 700/800 (Bunny Fonts, CSP unchanged), resized for Montserrat's wider letters (h1 36-66 px, h2 28-42 px, button 20 px). Gate passed; checked on 390 px and 1280 px screens. Not done: the landing button, step numbers and figure still use the old gold #F0D231 and lime dots - that is HZ. Test EW-T2. **Owner 2026-11-23: the landing page and its squat figure will be remade entirely with OpenArt** - added to the OpenArt list (brief step 4, design assets rows); no code change until the art exists. **Correction (owner, same evening): the brand mark stays the OUTLINE traced-line F; the solid F is only for small sizes.** Home-screen icons (192, 512, maskable, apple-touch) re-made with the outline; favicon and notification badge keep the solid F. My mistake: I used the solid F for every icon, beyond what was agreed (solid = small sizes only).
**EW (2026-11-23): OpenArt bought for one month - work plan `docs/OPENART_BRIEF.md` (logo mark first as the style reference, then icons, share image, landing hero, quest art, empty states, badges); expense row updated.**
**HY (2026-11-22, personal account): offer form shows "Trainee requested X weeks / Y sessions a week - try not to deviate" and starts from those values; the Open goals sticker reads Counter > Pitched > New - BUILT (HY-T1). HX SQL run ✓.**
**HX (2026-11-22, personal account): Open goals as teaser bars (photo/initials, posted x ago, "Total of Y sessions over Z weeks", category emoji, New for 12 h, tap to open), newest first; sent offers its own card under the list, not pinned over it; goals get weeks + sessions per week - BUILT; SQL `migrations_goal_teasers.sql` run ✓ 21:44 (HX-T1). Demo SQL (HW) was run.**
**HW (2026-11-22, personal account): BH - Open goals is the long list; "Your sent offers" is now a small button pinned above the tab bar that opens them in a sheet ("n to answer" when a counter waits); 12 demo goals from 12 demo trainees for the owner's aesthetic review - BUILT; demo SQL `demo_open_goals.sql` given (with its removal lines).**
**Correction 2026-11-22: ER, EQ, EO, EN and EM, listed by me as open small items, were already built or fixed on 2026-11-02 (they await owner tests only). DN closed (deployed push-send matches the repo, healthy).**
**GI (2026-11-22, personal account): security hardening finished - GI-2 webhook deployed (owner: add 4 Stripe events), GI-3 B Content-Security-Policy behind ?csp=1, GI-4 payment functions accept only the app's origin and return a fixed error - BUILT and DEPLOYED (GI-T1..T3).**
**GK-2 (2026-11-22, personal account): each Training-tab button shows a live value (sessions left, latest weight, latest macros, last check-in, records, last measurement, next call) - BUILT (GK-T6). HV approved by the owner ("very good").**
**HV (2026-11-22, personal account): the call proposal card redesigned - date tile, weekday and time, a full-width "✓ Accept call", "Suggest another time" and "Decline" as equal quiet buttons - BUILT (HV-T1).**
**HU (2026-11-22, personal account): a review had no back or close button - back arrow restored, "Close review" added; trainee (and coach) can reply under Overall feedback, with a push to the other side - BUILT; SQL `migrations_review_replies.sql` run ✓ 19:55 (HU-T1, HU-T2).**
**HT (2026-11-22, personal account): the check-in photo quest did not complete after a photo - weekly quests are now re-checked every time the Home card is drawn, and saving a check-in redraws it - BUILT (HT-T1). HS-T1 passed (owner misread; the session went into next week).**
**HS (2026-11-22, personal account): coach's "This week" card - when every session this week is done, the button reads "Assign next week" and assigns into next week - BUILT (HS-T1).**
**GA-2 (2026-11-22, personal account): camera second pass - new pose lines (all body joints, glow + core strokes, ring joints, angle arcs, smoothing) and landscape detection on an upright frame; icons turn smoothly in place - BUILT (GA-T7..T9; GA-T1..T6 still to test).**
**HR (2026-11-22, personal account): times in 24-hour form - the call time picker is now two 24-hour selects (the phone's own picker showed AM/PM); coach weekly quest named "Assign next week's sessions" - BUILT (HR-T1). HP-T1 passed (same-day call proposed).**
**HQ (2026-11-22, personal account): the tab bar stays visible inside a workout and a review - BUILT (HQ-T1).**
**HP (2026-11-22, personal account): tapping a calendar day with a workout offered only the workout (coach could not arrange a same-day call) - the day now offers workout / coaching call / nutrition - BUILT (HP-T1, HP-T2).**
**HO (2026-11-22, owner): weekly quest rows open the right section when tapped, like the daily tasks - BUILT 13:23 after the owner found check-in, call and friend rows still did nothing (HO-T1).**
**HN (2026-11-22, personal account): one consolidated coach note per exercise (shown every time, incl. the camera) separate from set notes (review only); a skipped set can be undone - BUILT; SQL `migrations_exercise_note_current.sql` run ✓ 13:22 (HN-T1..T3).**
**HM (2026-11-22, personal account): daily "+N points" pops showed in random places when the app opened from the macros notification - pops now wait until their Home row is really on screen - BUILT (HM-T1).**
**HL (2026-11-21, personal account): quest card flip button moved top right in lime; a completed weekly quest gets a celebration (what was achieved, +points, Nice / Share) shown only while Home is on screen - BUILT (HL-T1, HL-T2). HK-T1 flip passed.**
**HK (2026-11-21): weekly quests for trainees and coaches, coach per-action points, flip card on Home - spec confirmed by the owner 22:05, BUILT; SQL `migrations_weekly_quests.sql` run ✓ 23:39 (owner to test HK-T1..T4).**
**HJ (2026-11-21, personal account): trainee daily tasks pay points (Open 1 · Sleep 2 · Budget 2 · Weigh 3 · Macros 5 · Workout 10 / rest 3) with a "+N points" pop on each task; level 2 now needs 375 exp (one good week) - BUILT; SQL `migrations_daily_task_points.sql` run ✓ 22:05 (HJ-T1).**
**HI (2026-11-20, personal account): levels (exp bar under the profile photo; 50 exp to level 2, each next level 125% of all previous) and a Shop (button beside the profile photo; balance + items bought with points) - BUILT; SQL `migrations_shop_levels.sql` run ✓ 23:57; the shop is empty until the owner chooses items (HI-T1, HI-T2).**
**HH (2026-11-20, personal account): "See today's calorie budget" opens a card with the coach's kcal and protein + "Got it" (completes the task, numbers stay on the row); a complete daily checklist pays a 10-point bonus once per day - BUILT; SQL `migrations_daily_bonus.sql` run ✓ 21:11 (owner to test HH-T1, HH-T2).**
**HG (2026-11-20, personal account): coach note "Retain note when trainee performs this exercise again" checkbox; More reps / More weight take a number that becomes the trainee's target and weight default next time - BUILT; SQL `migrations_note_retain.sql` given (owner to run; tests HG-T1, HG-T2).**
**HF (2026-11-20, personal account): coach can move the clip back / forward while recording a voice-over (2 s buttons + position slider), replayed for the trainee - BUILT (owner to test HF-T1).**
**HE (2026-11-20, personal account): swiping sideways through the macros dashboard switched Training to Goal - tab swipe now ignores any sideways-scrolling box - BUILT (owner to test HE-T1).**
**HD (2026-11-20, personal account): pose lines did not come back after the phone was locked ~30 min - engine now rebuilt on return and when Lines is turned on with no figure - BUILT (owner to test HD-T1).**
**HC (2026-11-20, personal account): unfinished workouts stand out - Home card "Unfinished workout - Continue", marked first in Start a session, "your sets are saved" on reopening - BUILT (owner to test HC-T1). Owner also reported the camera lines (pose overlay) not showing - to ask about (see HC).**
**HB (2026-11-20, personal account): automatic form match hidden from trainees and coaches (still saved) - DONE (owner to check HB-T1).**
**GZ (2026-11-20, personal account): first weekly quest "Personal Bests this week" (3 = 10 points) + points ledger + Profile balance - BUILT, SQL run ✓ by the owner 2026-11-20 18:57 (owner to test GZ-T1).**
**HA (2026-11-20, owner): design one points reward system across daily, weekly and monthly quests - logged, not started.**
**GY (2026-11-20, personal account): the set's weight field is pre-filled with last time's weight - BUILT (owner to test GY-T1).**
**GX (2026-11-20, personal account): rest timer flashes when you try to record early; tapping it offers Skip break / Add 30 seconds - BUILT (owner to test GX-T1).**
**GW (2026-11-20, personal account): morning summary crashed every day (now fixed, SQL applied); a shared phone now gets the pushes of whoever is signed in. Owner to test GW-T1, GW-T2.**
**GV (2026-11-20, personal account): "not getting push notifications on my phone" - RESOLVED, no fault: push works (server test arrived); nothing was sent because there was no activity since 13 Nov, and the phone was on silent.**
**GU (2026-11-14, owner): explore the goal-gradient effect and how to use it - logged, not started.**
**GT (2026-11-13, personal account): pinch-to-zoom during a voice-over, replayed for the trainee - BUILT (owner to test GT-T1..T3).**
**GQ / GR / GS (2026-11-13, personal account) - BUILT, SQL applied: review push opens that workout's review; coach confirms a summary before a review is sent (server-only path); coach can withdraw a review for an hour with everything kept. Owner to test GQ-T1, GR-T1, GS-T1..T3.**
**GP (2026-11-13, personal account): voice-over drawings replayed in different places from where they were drawn - FIXED for new voice-overs (owner to re-test GP-T1).**
**GN (2026-11-10 evening, personal account): rest stopwatch covered buttons and its own message - now a small pill top-right (owner to re-test GN-T1).**
**GM (2026-11-10 evening, personal account): camera / microphone "access was denied" help gave a path that no longer exists in Chrome for Android - REWRITTEN (owner to re-test GM-T1).**
**GL (2026-11-10 evening, personal account): GK on the phone - whole screen slid up and Start a session seemed dead - FIXED (owner to re-test GL-T1).**
**GK (2026-11-10): trainee Training tab as a control panel - built; owner to look at it on the phone (GK-T1..T5); next: a live value on each button, the same panel for a trainee without a coach.**
**Tests queued (owner, 2026-11-05):** ~~**FZ-T1..T5**~~ sounds work (owner) · **GC-T1..T4** pull-to-refresh (steps in the FZ and GC entries).
**Brand consistency (owner, 2026-11-04):** ~~**FV**~~ Formtrace everywhere - DONE 2026-11-04 · **FZ** sound effects - placeholders BUILT 2026-11-05 (L1; designed files and L2 later) · **FX** refine the sign-in emails · **FY** Stripe branding (interim now, final after OpenArt).
**HIGH PRIORITY (owner, 2026-11-04):** **FP** explain every refund that is not full - BUILT 2026-11-04 (SQL run ✓; panel correct; push did not arrive - diagnosing) · **FQ** credit and refunds history with unique references - BUILT (SQL run ✓) · **FR** admin.formtrace.ie control panel (logged, to design) · **FT** make the repo private via GitHub Pro (owner steps; history scanned clean) · **FO** full-credit refund keeps payout costs - FIXED (SQL run ✓).
**Before go-live (owner):** **EI** business bank account - **POSTPONED (owner, 2026-11-03)** · **EJ** chargeback risk management - **disputes BUILT 2026-11-04** (SQL + webhook + admin card); Radar rules next.
**North star (owner, 2026-11-04):** people use FormTrace to increase their fitness and their social life; FormTrace becomes a community brand that brings people together - quests, points, shop and Events serve it (**FS**).
**Standing decision (owner, 2026-11-02): no native app until there is a userbase** - web-reachable integrations first (ET, FK).
**Product backlog (owner, 2026-10-30, unordered):** ~~**ES**~~ daily checklist built 2026-11-02 · **ET** macro-app connectivity · ~~**EU**~~ rest timer built 2026-11-02, per-exercise rest 2026-11-04 · **EV** onboarding walkthroughs · **EW** openart.ai exploration · **EX** domain / SEO / landing page (mail and domain done) · **EY** encouragement videos · **EZ** coach-experience refinement. - **FK** smartwatch steps and health metrics - **FL** points for Home tasks (owner 2026-11-02; ET and EW expanded the same day).
**After the pilot / later:** **BR** / **BS** rewards that need payments · **CZ** achievement
tiers (after a month live) · **DE** equipment tag (low) · **VAT** advice (postponed until
traffic grows). **Blocked:** **CX** iPhone (no device) · **AA** / **AH** (need a repro).
## OPEN ITEMS, EASIEST TO HARDEST (as of 2026-09-14)

Difficulty is about the work and risk to ship, not importance. Items
needing a decision first are marked (decision). Testing activities (BD,
BE) are not tasks and are left out.

**Priorities (owner, 2026-09-25):** decisions first (interview in progress); **externals second** - BI Stripe account, BJ branding, CX iPhone; low priority: DE.

| # | Item | Difficulty | Why |
|---|------|-----------|-----|
| 1 | **BG** Check-in photo days glisten - DONE 2026-09-14 | - | Camera badge on photo days; Saturday/Sunday glisten while the week's check-in is unmet. |
| 2 | **BM** Incentives brainstorm - DONE 2026-09-14 | - | Nine options; recommended free opening moves: seed goals, founding badge, 48-hour response promise, capped zero-commission for founders. |
| 3 | **BJ** Names, logo, branding, domain | waiting on shortlist | Project owner to send names; then domain / trademark / store / handle checks per name. |
| 4 | **BN** Referral links - part 1 DONE 2026-09-14 | - | Sign-ups and qualified (goal COMPLETED) counted; trainees can refer too; tiers on qualified. Part 2 (money) waits for BI. |
| 5 | **BH** Marketplace polish - two passes 2026-09-14 | awaiting reaction | Coach card: who + footer. Trainee: goal status line; offer card with badges + rating, precise terms, dates line, price format, whistle placeholder. |
| 6 | **AT step 5** Week-model cutover - DONE 2026-09-14; the dead-code excision is deferred to its own cleanup item after the alpha | - | Share image and milestones moved to weeks. Day-model paths stay behind the constant until testers are off live data. |
| 7 | **BC** Video trim - DONE 2026-09-14 (offsets) | - | Handles on the review step; frames sliced before grading; playback honours offsets. |
| 8 | **AA** Voice-over: no sound in preview - MITIGATED 2026-09-14 | blocked on repro | Earlier fixes confirmed present; low-level warning on the preview added. |
| 9 | **AH** Pose overlay sometimes missing - MITIGATED 2026-09-14 | blocked on repro | Rebuild retries with backoff + manual retry; pose-coverage number on every set. |
| 10 | **AE / F** -> superseded by **CM In Touch** (2026-09-18) | - | NFC phone-to-phone is impossible on the web; replaced by knock-to-connect. Challenges still out of scope. |
| 11 | **AY part 2** Google Meet link on accepted calls - DONE 2026-09-14 | - | Create/paste/Join on the card, calendar and homepage; OAuth auto-mint later once there is a server. |
| 12 | **BI** Commission plan + escrow payments | Hardest | Stripe Connect; rates DECIDED (5.9% trainee fee, 11.9% coach commission, 0/8.9/5.9 overrides). Sandbox open + integration plan done 2026-10-29; build ON HOLD (owner) pending 3 prerequisites - see BI plan entry. |
| 13 | **BL** First successful transaction | Follows BI | The milestone BI exists to reach; not separate work. |
| 14 | **BP** Seed trainee goals | ready to post | Five goals + pitch scripts in docs/TEST_DAY.md; post from the trainee account, log the three numbers. |
| 15 | **BQ** Founding coach badge - DONE 2026-09-14 | - | Admin-assigned from the Admin screen; badge on the public profile. |
| 16 | **BR** Founding coaches: zero commission, capped | Follows BI | Promise now, honour when BI exists; per-coach override in the rate table. |
| 17 | **BS** Referral bonuses at each tier | Follows BI | Tiers exist (BN); the rewards are per-user overrides in BI's commission table. |
| 18 | **BT** Background blur while recording - SCRAPPED 2026-09-21, see CW | - |
| 19 | **BU** Alpha end-to-end test day | pack ready | docs/TEST_DAY.md: plan, pre-flight, both tick lists, seed goals. Run it; one item per finding. |
| 20 | **BV** Referral tier requirements - DONE 2026-09-14 | - | Tiers count referred trainees only; coaches referred tracked separately (approved); rewards differ by referrer role. |
| 21 | **BW** Reward ladders - DECIDED; matrix + Consistency badge BUILT 2026-09-25 | vouchers, merch, fee discount need BI; 12-month reward TBD |
| 22 | **BX** Coach Top 1% badge - BUILT 2026-09-14 | rewards TBD | Min one holder; golden aura animation; Profile standing card. |
| 23 | **BY** Top 1% rewards - BUILT 2026-09-25 (pitches first + gold frame) | - |
| 24 | **BZ** Coach homepage "X new goals posted today" - DONE 2026-09-16 | - | Tappable line; weekly fallback; generic line at zero. |
| 25 | **CB** Launch timeline | plan | Alpha -> payments -> 3 daily-scanning coaches -> 30 trainees with a €30 first-goal voucher -> measure first goals and retention. |
| 26 | **CC** Goal-completion questionnaire - BUILT 2026-09-16 | - | 15 trainee / 13 coach questions, free text on each; homepage card per completed goal; admin NPS + responses. |
| 27 | **CD** Retention plan - DONE 2026-09-16 | push on CE, window on CI | Survey-linked next-goal offer; persistent trainee card; between-goals card with prefilled repost; admin scan activity. |
| 28 | **CE** Push notifications - LIVE 2026-09-25 | icon: DJ |
| 29 | **CF** Monday PBs + streak - card DONE 2026-09-16 | push on CE | "Your week in review" card: PBs last week + streak line; dismiss per week. |
| 30 | **CG** Workout levels - BUILT 2026-09-17 | - | Per-workout scale (+reps, +kg per level), optional target kg per exercise, level picked at assign and remembered per trainee, resolved numbers in the snapshot. |
| 31 | **CH** Exit survey - DONE 2026-09-16 | - | Seven questions; gentle card on ended goals; admin NPS for exits. |
| 32 | **CI** Protect streaks between goals - BUILT 2026-09-16 | - | 3-week window (editable in platform_rates), pauses while an offer is pending, streak function honours it; copy on card + recap. |
| 33 | **CJ/CK** Trainee counter-offers + safeguards - DONE 2026-09-16 | - | Propose a change; DB trigger prevents double acceptance and accepting during a live counter; 48 h timers both sides; other offers on hold. |
| 34 | **CL** Telestration during voice-over - BUILT 2026-09-17 | phone test | Red/green strokes, erase, pause/resume as marks on the audio clock; shared player replays them. |
| 35 | **CM** In Touch - BUILT 2026-09-18 | gym tuning + IP hour | Knock (motion match + face confirm), code fallback, wins feed with Congratulate, clap animation; homepage block for both roles. |
| 36 | **CN** Test day 2026-09-19 findings (CN.1-12) | mixed | Currency in accept dialog; call time zones + accept/decline both ways; admin cert alert; videos not playing (need device info); reviewed-workout access; terminated-goal sessions; recap dismissal; layout rule. |
| 37 | **CN-10 build** Trainee ends a goal early (achieved / cancel + reason) | Medium | Two buttons under the goal, reason list, exit survey on cancel, compensation rule per reason recorded now and applied when BI moves money. |
| 93 | **FL** Points for completing Home tasks, spent on privileges / looks - explore | Decision + medium | Non-cash; earning rules that resist gaming. |
| 94 | **FM** Credit balance in Profile - BUILT 2026-11-03 | - | Balance + last 5 movements from `trainee_credits`. |
| 95 | **FN** Goal-end choice: no visible reaction; Greek dates - FIXED 2026-11-03 | - | Saving state on the button; all dates/numbers en-GB. |
| 96 | **GA** Camera: refine / restart the recording camera in general (desktop shows a phone-shaped frame but records landscape) | Medium-large | Owner, 2026-11-04. Not started. |
| 92 | **FK** Smartwatch connectivity - steps and health metrics | Medium-large | Apple Health / Health Connect need a native app; or an aggregator API. |
| 91 | **FJ** BUG: Goal tab card stale after a pitch arrives (until reload); Goal badge = offers to answer | Small | Refresh on focus / push / tab open. |
| 90 | **FI** BUG: coach ended a goal right after acceptance - trainee saw nothing about credit/refund | Small | Check paid vs unpaid; in-app card either way. |
| 89 | **FH** Coach daily checklist on Home (+ Home tab badge) | Medium + decision | Items list to agree. |
| 88 | **FG** Badges on every tab (coach first): Home, Trainees, Social | Medium | Open goals and Review already built. |
| 87 | **FF** Checklist workout line weekly ("Perform 1/X workouts this week") + "I'll take a rest day" | Small | Either completes it. |
| 86 | **FE** BUG: checklist not refreshed after saving weight/macros | Small | Re-render after save. |
| 85 | **FD** Trainees tab badge: sessions to assign this week + sessions to review | Small-medium | Server count. |
| 84 | **FC** Use the trainee's credit at the next Checkout - BUILT 2026-11-02 | - | Migration + redeploy 3 Edge Functions. |
| 83 | **FB** Management calendar - every dated obligation in one place | Owner, later | First entries listed (FA, DP, DY, DX, BI, CZ, CE). |
| 82 | **FA** REMINDER 30 Sep 2027 - formtrace.ie renewal (expires 30 Oct 2027) | Owner | Auto-renew, card, registrant, lock. |
| 81 | **EG** Test payment between the owner's coach and trainee profiles (sandbox, then live with ED) | Owner + Claude | The end-to-end proof of escrow. |
| 80 | **EF** Point the domain at GitHub Pages, Supabase and Stripe | Small | New origin: installs and push must be redone - before pilot invites. |
| 79 | **EE** Buy the domain | Owner | After BJ (the name); personal account. |
| 78 | **ED** Secret 100%-off promo code for live testing (webhook must accept no_payment_required) | Small | Coupon + limited promotion code in Stripe; comp deposits skip money parts. |
| 77 | **EC** Coach onboarding - operate and test (build: DU) | Owner setup | Deploy connect-onboard, Connect branding, sandbox test; coaches all in Ireland. |
| 76 | **EB** Payment switch payments_via_stripe - operate (build: DU) | - | Flip to 1 only after DW. |
| 75 | **EA** Pilot fees at parity with Stripe costs | Small build | DECIDED: trainee pays all Stripe costs; processing line rounded up to the whole euro. |
| 74 | **DZ** Refunds of unreleased weeks | Medium | Partial refund on the deposit; transfer reversal for disputed released weeks. |
| 73 | **DY** Weekly releases to coaches | Medium | Scheduled transfers with source_transaction; waits for onboarding; optional hold. |
| 72 | **DX** Terms of Service page - POSTPONED (owner, 2026-11-03) | Draft + lawyer | URL in Stripe; re-enable ToS consent. |
| 71 | **DW** Live keys and go-live - TOMORROW | Owner + small | Live secret + webhook, branding, live test with ED, flip EB. |
| 69 | **DU** Payment switch + coach payouts (Connect Express, hosted) - BUILT in sandbox 2026-10-29; pilot moves to Stripe escrow (supersedes DK direct route) | release + refunds next; go-live checklist |
| 68 | **DT** BUG: 1600 kg typo kept "Bulk up" - weight 20-400 kg enforced; body achievements re-checked on weight changes - BUILT 2026-10-29 | run the migration |
| 67 | **DS** BUG: journey recap extract(unknown, integer) - FIXED 2026-10-29 (migration run, weeks_check 13) | owner re-opens the journey |
| 66 | **DR** BUG: journey recap "store.journeySummary is not a function" - FIXED 2026-10-29; new store-call check in the gate | - |
| 65 | **DQ** BUG: ending/completing a goal and level changes failed since 2026-09-22 (achievement trigger) - FIXED and verified 2026-10-29 | owner re-tries Mark achieved |
| 64 | **DP** When to rethink loss liability - review triggers (volume, coaches, open sign-up, disputes, losses, geography, quarterly) | Decision + small admin card | Thresholds CONFIRMED 2026-11-03; dispute/loss rows wait for EJ. |
| 63 | **DO** Push on by default (silent if allowed, one explained prompt, sticky opt-out) - BUILT 2026-10-29 | - |
| 62 | **DN** Review the push-send setup (owner doubts) | Small | Code vs repo, Verify JWT, secret names, webhook, outbox health, logs. |
| 61 | **DM** Embed Stripe - part 2 (Checkout deposit) BUILT in sandbox 2026-10-29 | see STRIPE_INTEGRATION_TODO.md; onboarding, release, refunds next |
| 60 | **DL** Payment tracker - pilot version BUILT 2026-10-29 (deposit skipped) | escrow version with BI; refund rule provisional |
| 59 | **DK** Coach pilot - paid direct to coach, 0% fee, one agreed price | ~1 day build + price agreement | Payment details, I've paid / Received, reminder; Stripe in parallel. |
| 58 | **DJ** Notification bar icon - placeholder BUILT 2026-10-29 | final mark with BJ |
| 57 | **DI** Morning summary push (~08:00 local) - BUILT 2026-09-25, LIVE with CE | - |
| 56 | **DH** Achievements on Profile collapsed by default - BUILT 2026-09-25 | - |
| 55 | **DG** Referral by QR - BUILT 2026-09-25 (referral half + BW matrix) | voucher QR after BI |
| 54 | **DF** Test-day checklist v2 - BUILT 2026-10-29 | run it before inviting coaches |
| 53 | **DE** Exercise equipment tag - LOW PRIORITY | Small | Second chip row + builder filter; exercises.equipment. |
| 52 | **DD** Builder library: group search, workout filter, PC scroll, toggle chips - BUILT 2026-09-25 | - |
| 51 | **DC** Forgot password / which email - BUILT 2026-09-25, working | **Custom SMTP DONE 2026-11-03** - auth emails from `contact@formtrace.ie` via Titan |
| 50 | **DB** Workout builder v2 - BUILT 2026-09-25 (three passes) | equipment tag not built |
| 49 | **DA** Achievement unlock animation - BUILT 2026-09-25 | colours are placeholders |
| 48 | **CZ** Scalable achievements (series + thresholds) | after a month live |
| 47 | **CY** Achievements - BUILT, catalogue v2 live, backfilled; level_up approved 2026-09-25 | run 1-line SQL |
| 46 | **CX** iPhone installation - BLOCKED (no iPhone to test on) | - |
| 45 | **CW** Portrait mode / background blur - DROPPED 2026-09-25 | closed |
| 44 | **CV** Goal video optional - BUILT 2026-09-25 | add the real offers ratio once data exists |
| 43 | **CU** Camera permission denied - BUILT 2026-09-21 | - | Detect denied, show how to re-enable for that browser, Try again; never cache denied. |
| 42 | **CT** Connect - BUILT 2026-09-21 | - | Handles on the profile; per-friend, per-network; receiver card with Open; revocable; empty handle = grey, disabled. |
| 41 | **CS** Check-in photo - BUILT 2026-09-25 | - | Max camera constraints, native-size still, body guide ~92% height, consistent crop for the timelapse. |
| 40 | **CR** Third batch - BUILT 2026-09-19 | - | No back arrows; Payment details collapsed; new trainee → Post a goal; Goal tab single view; swipe between tabs; legend collapsed; training header once. |
| 39 | **CQ** Second test-day batch (CQ-1…CQ-12) - BUILT | - | Goal sections order; deletable check-in photos; call-today expiry; header vs capture overlay; header avatar; Profile → identity + Settings screen; Social redesign (weekly uncongratulated counts, congratulate all). |
| 38 | **CP** Navigation v2 - BUILT 2026-09-19 | settings screen later | Five tabs per role (+Review for admins); header with profile / settings / streak; Notifications screen with count; Social tab. |
| 37 | **CO** Trainee homepage v2 - BUILT 2026-09-19 | - | Welcome → workouts remaining (View) → diet plan + 4-metric log → reviewed workouts (View) → weight trend. |
| 36 | **CN** Test day 2026-09-19 findings (CN-1…CN-21; CN-10 and CN-15 built) | Mixed | Videos not playing (first), reviewed-workout view for trainee, stale sessions after goal end, call Accept/Decline both ways, time zones, currency in accept dialogue, admin cert alert, streak flash, PB card dismiss; CN-10 trainee ends goal early (Goal achieved / Cancel goal + reasons) is a feature. |

Suggested next three, if going in order: BG, then BN part 1 once the
referral definition is decided, then AT step 5 once the alpha is quiet.

---

---

## CY. Achievements - BUILT 2026-09-22 (friends-only)

Requested 2026-09-22. A defined list of achievements, shown on the Profile
**greyed out until earned, colourful once completed**; earning one creates
an in-app notification (and a push on CE), and it appears in friends'
wins feeds in Social so they can congratulate it.

**What exists to build on:** the milestone celebrations (AT - first
session, first week, streak marks, goal complete), PBs (personal_bests),
week streaks, the badge model for coaches (BH/BQ - Verified / Certified /
Founding / referral tiers / Top 1%), and In Touch's wins feed (CM), which
today shows only PBs and completed goals. Achievements are the trainee-side
counterpart of the coach badges, and the feed's missing third event type.

**First set (propose ~16, mixed early / long-haul):**
- *Start:* First session · First week complete · First goal posted ·
  First review received
- *Discipline:* 4-week streak · 12-week streak · 26-week streak · Perfect
  month (every assigned session done)
- *Effort:* First PB · 10 PBs · 50 PBs · Level up (assigned at a higher
  level than before, CG)
- *Journey:* First goal completed · 3 goals completed · Weight check-ins
  12 weeks running · Macros logged 30 days running
- *Social:* First friend (knock) · First congratulation sent
Keep names short, one line of "how", one icon each. Hidden ones are a
later idea - not for the first set.

**Mechanics:**
- `achievements` (code pk, title, blurb, icon, sort, family) seeded from
  the list; `user_achievements` (user_id, code, earned_at, ref) unique per
  code; RLS own rows + friends read (`are_connected`), the same opening as
  In Touch profiles.
- **Awarding server-side** in one function `check_achievements(p_user)`
  that evaluates every rule against the data (PB counts, streak, closures,
  engagements, logs, connections, celebrations) and inserts what is newly
  earned - idempotent, cheap to run. Called after the events that can earn
  something: week close, PB insert, goal completion, knock confirm, clap
  sent (triggers), and once on sign-in as a catch-up.
- **Notification:** an outbox row (CE) plus an in-app "🏅 Achievement
  unlocked" card on Notifications with the icon in colour, until tapped;
  tapping plays a short unlock animation (reuse the clap overlay's
  pattern: icon pulse, title, one line).
- **Profile:** an Achievements card, a grid of icons - grey with a
  lock-free muted look until earned, colour + date when earned; tap shows
  the "how". Public coach profile stays badges-only; achievements are
  visible to friends via Social (friend's page gets a compact row).
- **Feed:** `in_touch_feed` gains kind 'achievement'; congratulate works on
  it like a PB; `congratulate_all` counts it.
Estimate: a day and a half (rules are the bulk; keep each a single SQL
predicate).

**Policy confirmed by the owner 2026-09-22: achievements are NEVER public -
visible to the owner and to In Touch friends only.**

**BUILT 2026-09-22** (`migrations_achievements.sql`). Catalogue of 18 in
five families (Start · Discipline · Effort · Journey · Social), each a
single SQL predicate in `check_achievements(user)` - idempotent, awards
only what the data justifies, writes a push-outbox row per unlock.
Triggers run it on week close, engagement status/level change, review
insert and connection confirmation; the client runs it once per sign-in
and after sending a congratulation. RLS: own rows + `are_connected`
friends. **Profile:** an Achievements card - a 4-column grid, grey and
faded until earned, colour with the date after, "N of 18 · visible to
friends only", tap for the how. **Notifications:** "🏅 Achievement
unlocked" chips until tapped; tapping plays the unlock (the clap overlay
pattern: icon, title, blurb, short buzz). **Social:** a friend's page
shows a compact 6-column grid of what they've earned; the wins feed
carries achievements as a third event type with the 🏅 icon; Congratulate
and Congratulate all work on them. Push copy ("🏅 Achievement unlocked ·
icon title - blurb") goes out via CE when switched on.
**Owner review 2026-09-22 → catalogue v2** (`migrations_achievements_v2.sql`,
run after v1): format everywhere is **Achievement Unlocked: <Name> -
<Explanation>**. Approved with names: First things first · Off to a good
start · The first step is the hardest · Newbie / Sizable / Substantial
gains (4/12/26) · Perfect month (every workout, plus macros and weight
logged every day, for a whole calendar month) · Personal Best · Well
rounded (10) · Cutting no corners (25, new) · Definition of athlete (50) ·
I said it, I did it · Goals are temporary, progress is forever (3) ·
Building a timelapse (12 check-ins) · Nothing unaccounted (30 macro days) ·
Knock Knock · Encourage. **Rejected:** first_review (removed). **Added
from the owner's suggestions:** Keeping tabs (first macros + weight) ·
Initiate transformation (first check-in photo) · The heart is the
strongest muscle (first measurements) · Hello Coach (first accepted video
call) · Not quite done yet (second goal posted and an offer accepted) · I
get it now (2 goals) · We are what we eat (7 macro days) · Weight cut /
Bulk up (−5% / +5% from the first weight logged after a goal started).
**level_up APPROVED (owner, 2026-09-25)** - earned when the coach assigns a workout at a higher level than before; run `update public.achievements set approved = true where code = 'level_up';`.
Total 27, 26 approved. The `approved` flag is the only switch; nothing
unapproved is awarded, shown or fed.
Not built: hidden achievements; a max-streak record (streak rules read the
current streak, so a streak broken before the check would not award - the
week-close trigger makes that window tiny).

---

## EH. Email hosting - Zoho Mail on the domain

**DONE 2026-11-03 19:20 (owner, personal account):** reply contact@ -> Gmail, Show original: **SPF PASS** (IP 18.198.78.245), **DKIM PASS** (formtrace.ie), **DMARC PASS**. Email on the domain is complete. Later (not blocking): DMARC `p=none` -> `p=quarantine` after a few weeks of clean reports; optional Supabase custom SMTP via Titan so auth emails come from `contact@` (DC postponed).

**DC attempt 2026-11-03 20:00-20:24:** owner enabled Supabase custom SMTP with `smtp.titan.email:587`; every password reset failed - auth logs: `535 5.7.8 authentication failed` from Titan (password confirmed correct). **Correction:** Blacknight's Titan cluster uses numbered hosts - **SMTP `smtp0101.titan.email` port 465 SSL/TLS; IMAP `imap0101.titan.email` 993; POP `pop0101.titan.email` 995** (Titan's setup guide; matches MX `mx0101`). The generic `smtp.titan.email` / `imap.titan.email` recorded below were wrong for this account. **DONE 20:28:** with `smtp0101.titan.email:465` the reset email arrived from "Formtrace <contact@formtrace.ie>". Supabase custom SMTP is live: sender `contact@formtrace.ie`, host `smtp0101.titan.email`, port 465, username = full address. Email rate limit now 30/hour (was 2/hour on Supabase's built-in sender). Mistake: Claude first gave the generic Titan host from earlier notes instead of checking the account's cluster.

**Progress 2026-11-03 (owner, personal account):** first mailbox created - **`contact@formtrace.ie`** (Titan). Not yet done: DKIM, DMARC, Gmail round-trip test, aliases. **2026-11-03 19:05 (owner): DKIM added and verified in Titan (manage-euc1.titan.email -> Email Reputation); DMARC TXT `_dmarc` = `v=DMARC1; p=none; rua=mailto:contact@formtrace.ie` (TTL 3600) added at Blacknight.** 19:13: `VAPID_SUBJECT` set to `mailto:contact@formtrace.ie` (owner); Gmail -> contact@ delivered. Remaining: reply contact@ -> Gmail and check Show original (SPF/DKIM/DMARC PASS), tighten DMARC to `quarantine` after a few weeks of passes.

**Owner decision 2026-11-03: one public address, `contact@formtrace.ie` - no aliases.** Done: terms.html `hello@` (3 links) and `privacy@` (2 links) -> `contact@`; `SUPPORT_EMAIL` set, so the forgot-password help shows "Contact support". Not done: `VAPID_SUBJECT` secret (push-send defaults to `mailto:hello@example.com`) - set it to `mailto:contact@formtrace.ie` in Supabase secrets.

**Progress 2026-11-02 (end of day) - IN PROGRESS:** Titan Email 5GB **bought** (EUR 1.85/month incl. VAT, 1 mailbox). Titan added to the zone: **MX** `10 mx0101.titan.email`, `20 mx0102.titan.email`; **SPF**; `mail` CNAME -> `pop0101.titan.email`. Owner **edited SPF** to `v=spf1 include:spf0101.titan.email ~all` (dropped `a`, which authorised GitHub's shared web servers). **Still to do:** (1) **DKIM** - enable in Titan's admin panel (owner could not find Blacknight's Titan section; next session: find it, screenshot if needed) and add its TXT (usually `titan1._domainkey`); (2) **DMARC** - TXT `_dmarc` = `v=DMARC1; p=none; rua=mailto:<mailbox>@formtrace.ie`, tighten to `quarantine` after a few weeks of passes; (3) test - Gmail -> mailbox and reply, "Show original" SPF/DKIM/DMARC all PASS; (4) aliases `support@`, `privacy@`, `hello@`; (5) later: Supabase custom SMTP via Titan for the app's emails, keeping two-factor on. **Owner decision 2026-11-02 - Zoho dropped, Blacknight Titan chosen.** Zoho's free plan is not offered in this region and Zoho Mail Lite demanded a UK phone number. Chosen instead: **Blacknight Titan Email 5GB** (about EUR 1.50/month excl. VAT, ~EUR 22/year incl. VAT) - one mailbox (e.g. `alex@formtrace.ie`), two-factor sign-in, web and phone apps; DNS already at Blacknight. Premium (50GB, send later, branding) not needed yet. Titan settings for later: **SMTP `smtp.titan.email` port 587 STARTTLS; IMAP `imap.titan.email` port 993 SSL**; username = the full address. SMTP is what lets Supabase send the app's sign-in / password emails from `@formtrace.ie` (separate later step). To confirm after purchase: email aliases (`support@`, `privacy@`, `hello@`); mail records (MX, SPF, DKIM) in the zone; add DMARC.

Owner, 2026-10-30. Host email separately from the registrar (GoDaddy's bundled mailbox
is portable only within GoDaddy). **Zoho Mail**: free tier (up to 5 users, 5 GB each,
web/mobile only) is enough for the pilot; Mail Lite (~EUR 1/user/month) adds IMAP/POP if
a desktop client is wanted. Needs the domain first (**EE**). Setup: verify the domain in
Zoho (TXT), point MX to Zoho, add SPF and DKIM, then DMARC; create hello@ / support@ as
the public addresses and keep the owner's own address private. Stripe, Supabase auth
emails and the ToS contact address (**DX**) should use the domain address once live.
Registered in the owner's personal name alongside the domain (see EE).

---

## FN. Goal-end choice panel looked dead; dates in the browser's language - FIXED 2026-11-03

Owner test 2026-11-03 20:45 (personal account, screenshot): on "Your coach ended this goal" the owner tapped **Keep EUR 25,553.00 as credit** and "nothing happened"; the deadline line read "No choice by Δευ 16 Νοε".
**Finding (database, via Supabase MCP):** the tap **worked** - `goal_end_choices` status `credit`, chosen by the trainee at 20:42:32, and `trainee_credits` gained +EUR 25,553.00 (note "coach ended the goal - kept as credit"); no client errors. So the fault was feedback: the buttons were disabled with no visible change while `choose_goal_end` ran.
**Fix:** the tapped button shows "Saving..." and all three dim until the answer; on failure the label and buttons are restored. **Dates and numbers:** 11 calls used the browser locale (`toLocaleDateString(undefined|())`, `toLocaleString(undefined)`), so a Greek-language phone showed Greek weekdays inside English copy; all now use `en-GB` ("Mon 16 Nov").
Not done: the amounts in the test data are oversized (EUR 25,000 goal) - test data, not a bug.

---

## FM. Credit balance in Profile - BUILT 2026-11-03

Owner, 2026-11-03: "We should record the available credits in the profile." **Built:** a **Credit** card in Profile (shown when the user has any `trainee_credits` rows - the ledger already existed, FC; RLS lets a trainee read only their own rows): the balance per currency (sum of the ledger: + kept as credit, - used at checkout) and the last five movements with note and date; copy "Available credit. It comes off your next goal automatically at checkout." No SQL, no new table. Not done: a full history screen; coaches see nothing (credit is a trainee concept).

---

## FL. Points for completing Home tasks - spent later on privileges or looks

Owner, 2026-11-02 - explore. Trainees (and coaches?) earn **points** for completing the
items on their Home checklist (ES / FH) - e.g. a point per item, a bonus for "Day complete",
more for streaks - and spend them later on **privileges** (e.g. priority on pitches, an
extra free postponement, a profile highlight) or **aesthetic add-ons** (avatar frames,
colour themes, badge styles, celebration animations). To decide: who earns (trainees only,
or coaches too), earning rules that cannot be gamed (self-reported ticks like sleep earn
little or nothing), whether points ever touch money (keep them non-cash - no value, no
transfer, no cash-out - to stay clear of e-money rules), and the first rewards catalogue.
Ties to achievements (CY) and the rewards plan (BW / BR / BS). Not started.

---

## FK. Smartwatch connectivity - steps and other health metrics

**Owner decision 2026-11-02: the native app is DEFERRED until FormTrace has a userbase** ("I know FormTrace needs a native app but we are not ready for that step yet. I want a userbase first."). So explore **web-reachable routes first**: brand cloud APIs and aggregator services that work from a web app, account linking by OAuth, CSV/export import - and keep the native-only routes (Apple Health / Health Connect) for when the app goes native.

Owner, 2026-11-02. Log **steps** and other health metrics (sleep, heart rate, active
calories, workouts, weight from a smart scale) from the trainee's smartwatch automatically.
Routes: **Apple Health** (iPhone, Apple Watch and most watches that sync to it) and **Google
Health Connect** (Android, Wear OS, Samsung, Fitbit, Garmin via their apps) - both are read
on the phone and **need a native app wrapper**; a plain web app (PWA) cannot read them.
Alternatives: brand cloud APIs (Fitbit Web API, Garmin Health API, Oura, Whoop, Polar) or an
aggregator service (e.g. Terra, Vital / Junction) that connects many at once from the web.
Uses: auto-tick "Slept 8 hours" and a steps item on the checklist (ES), the coach's view of
the trainee's activity, achievements. Decide with the native-app question; health data is
special-category under GDPR - explicit consent and the privacy notice. Not started.

---
## FJ. BUG: the Goal tab shows a stale card after a pitch arrives (until a reload) - FIXED 2026-11-02 (run the small migration)

**Cause found 2026-11-02:** not a stale cache - the Goal tab has two views, **My goals** and **Offers**; after posting a goal the app switches to My goals and stays there for the session, while a new pitch lives in Offers (a reload opens Offers, the default - the "pitched" look). **Fix:** a goal card with offers waiting shows **"Answer N offer(s)"** (and the card itself is tappable) → Offers for that goal; opening the Goal tab with offers waiting lands on **Offers** (except straight after posting); returning to the app refreshes the badges and, if on screen, the Goal list. **Goal badge = offers waiting for an answer** (`my_tab_badges()` gains `to_answer`; `migrations_goal_badge_to_answer.sql`). Gate green.

Owner, 2026-11-02 (screenshot): after a coach pitched, the trainee's Goal list showed the
goal as a plain OPEN card ("1 offer · 1 to answer · 7 days left", Cancel) and only after a
page reload did it show as a pitched goal. Fix: refresh the Goal list (and its badge) when
the app regains focus / becomes visible, when a push for an offer arrives while the app is
open, and when the tab is opened - not only on the first render. Also check the coach-side
equivalent (Open goals after a counter-offer). Small. Not started.

---
## FI. BUG: coach ended a goal right after acceptance - the trainee saw nothing about credit or refund - FIXED 2026-11-02

**Bug, owner 2026-11-02 - FIXED:** "Choose now" on the Notifications card opened the Goal tab, where the choice sat inside the ended goal's collapsed payment details, so it looked as if nothing happened. It now opens the choice in a panel (keep as credit / refund to my card / decide later), with the same amounts and server call as the Goal tab; the card updates once chosen.

**Fix 2026-11-02:** a **Notifications card** "Goal ended by your coach" for every coach-ended goal of the last 30 days - reason and note, then: unpaid → "ended before it was paid - nothing was charged"; paid → "Choose credit or a refund" (**Choose now** opens the goal; the card stays until the choice is made) or what was chosen; OK dismisses the others. The goal's payment card also says it for unpaid goals (coach and trainee). The push for unpaid goals was already sent - the test phone likely had push off. Gate green.

Owner, 2026-11-02 (test): goal posted → coach pitched → trainee accepted → coach ended it
immediately → the trainee received nothing about credit or a refund. **Two possible
causes, to check first:** (a) **the goal was not paid yet** (accepting does not pay; under
the switch at 0 the trainee pays later) - then there is no money to return and, by design,
no choice is created; but the trainee should still get a clear **in-app card** ("Your coach
ended <goal> before it started - nothing was charged"), not only a push (and push may be off
on that phone); (b) **it was paid** and no choice appeared - then a real fault in the
coach-ended path (`queue_end_choice` / `refund_on_end`). Diagnostic (read-only):
`select e.goal_title, e.status, e.end_kind, e.deposit_at, e.deposit_amount, e.deposit_credit_cents, g.status as choice, g.price_cents, g.credit_back_cents from engagements e left join goal_end_choices g on g.engagement_id = e.id where e.end_kind = 'coach_ended' order by e.completed_at desc limit 5;`
**Fix either way:** an in-app card for the trainee on every coach-ended goal (paid: the
choice; unpaid: "nothing was charged"), on the Goal tab and in Notifications. Not started.

---

## FH. Coach daily checklist on Home (and its tab badge) - BUILT 2026-11-02 (run the migration)

**Latency fix 2026-11-02 (owner: "clicking task lists has a lot of latency"):** a tap on review / assign / calls / calorie goals used to wait for a `coach_todo_targets` round trip before opening anything. Home now fetches the targets **in parallel** with the counts while drawing the checklist, and a tap opens the trainee from that list at once (fresh for 2 minutes; cleared on use so the next Home draw fetches afresh); instant visual feedback on tap.

**Owner, 2026-11-02 (screenshot):** a **Trainee activity** row on coach Home opened the goal **and** that day's sheet with "Propose a coaching call" - now it opens the trainee's goal page only. The call prompt belongs to the checklist's calls item only, as a **walkthrough**: it opens the first trainee without a call this week, **this week's remaining days glisten** (today to Sunday; the view scrolls there), tapping one makes **Propose a coaching call** pulse, tapping it ends the guide (20-minute limit). Reduced motion: a static outline.

**Owner refinement 2026-11-02 (`migrations_coach_checklist_targets.sql`):** "Arrange first calls with new trainees" → **"Arrange your weekly calls with each trainee"** - every active trainee with no call proposed/booked **this week**; the Home badge counts **one per trainee** for it. **Review / Assign / Calls / Calorie goals** now open the **first trainee who still needs it** (`coach_todo_targets()`: reviews by oldest submission, the rest by start date) instead of the Trainees tab; the item is crossed off only when no trainee needs it, so the next tap goes to the next trainee.

**Owner's items, 2026-11-02:** review submitted sessions · assign this week's sessions · answer counter-offers · arrange first calls with new trainees · finish Stripe payout setup · check Open goals for new opportunities · **assign this week's calorie goal to each trainee** (new). **Built:** `migrations_coach_checklist.sql` - `my_tab_badges()` gains `counters`, `first_calls` (goals started in the last 14 days with no call proposed/booked), `macros_missing` (no calorie goal for this week), `payouts_ready`. App: a "Today" card on the coach's Home (`renderCoachChecklist`, same look as the trainee's): each item ticks from data, taps go to the right tab; Stripe item only once Stripe is on; "Check Open goals" ticks when the tab was opened today or nothing is new; all done → Day complete once a day. **Home tab badge = items not done** (same function, `coachTodo`). Gate green.

Owner, 2026-11-02. The coach's Home needs its own daily checklist, like the trainee's (ES),
and the **Home tab badge** = the number of items not yet done. Candidate items (to agree):
review every submitted session (count) · assign this week's sessions for each trainee
(count) · reply to counter-offers · arrange first calls with new trainees · pitch new open
goals · finish Stripe payout setup (if not done). Auto-tick from data where possible; a
once-a-day "day complete". Not started - the items list is a decision for the owner.

---

## FG. Badges on every tab (coach first) - ALL BUILT 2026-11-02 (Home via FH)

**Built 2026-11-02:** `migrations_social_badge.sql` - `profiles.social_seen_at`, `mark_social_seen()`; `my_tab_badges()` gains **social** = friend requests waiting for my yes (they count until answered) + friends' achievements earned since I last opened Social + congratulations (`celebrations`) received since then. Everyone starts "seen now". App: the **Social** tab shows it for coach and trainee; opening Social marks it seen. Trainees badge built in FD; Open goals in EQ; Goal (trainee) in FJ. **Home** badge waits for the coach checklist (FH).

Owner, 2026-11-02. Every tab button shows a red count of what needs attention:
| Tab (coach) | Count |
|---|---|
| **Home** | pending items on the coach checklist (**FH**, not built yet) |
| **Library** | - (nothing pending) |
| **Open goals** | open goals not yet pitched or hidden - **already built (EQ)** |
| **Trainees** | sessions to assign this week + sessions waiting for review (**FD**) |
| **Social** | new friend requests + friends' new achievements + congratulations received, unseen |
| **Review** (admin) | already built (applications + certifications) |
Trainee tabs to decide in the same pass (Training: sessions left this week; Goal: unseen
pitches - built; Notifications: built; Social: as above). Needs "seen" markers for Social
(requests, achievements in the feed, claps received) - one server count like
`my_tab_badges()`. Not started.

---

## FF. Checklist: the workout line is weekly, with "I'll take a rest day" - BUILT 2026-11-02

**Built 2026-11-02:** the checklist's workout line reads **"Perform d/X workouts this week"** (this week's assigned sessions; tap → this week's calendar) with **"I'll take a rest day"** on the same line; it is ticked for the day by a session done today (the count rose since the first look today) or the rest-day tap; "week complete" when all are done. App only. Gate green.

Owner, 2026-11-02 (test): the checklist said "Do today's 2 workouts" though the sessions
were assigned **for the week**, not for today. Change the line to **"Perform 1/X workouts
this week"** (done / assigned this week) - tap opens the week's workouts - with a second
option on the same line, **"I'll take a rest day"**. **Either completes the item for today**
(a session submitted today, or the rest-day tap). Replaces the today-only due-date logic in
`renderHomeChecklist`. Small. Not started.

---

## FE. BUG: checklist stays unticked after saving weight / macros - FIXED 2026-11-02

**Fix 2026-11-02:** both saves (`saveMacroLog` - the sheet - and `saveHomeMacro` - the Home card) re-draw the checklist straight after a successful save (`refreshChecklistSoon`). Gate green.

Owner, 2026-11-02 (test): tapped "Weigh yourself", the weight & macros sheet opened, saved
it - the item stayed unticked until another tab was opened and Home re-rendered. Fix: after
`saveMacroLog` / `saveHomeMacro` succeed, re-render the checklist (`renderHomeChecklist`)
when Home is showing. Small. Not started.

---

## FD. Trainees tab badge (coach): sessions to assign + sessions to review - LIVE 2026-11-02

**Owner, 2026-11-02 (screenshot: tab 16 = 2 + 7 to assign + 7 to review):** each trainee on the Trainees list now shows a **red** count (sessions to assign this week) and a **green** count (sessions waiting for review, any week), with a legend above the list; the text badge is the goal's status again, except **"Offer accepted"** for a new trainee. The glisten stays while sessions are left to assign.

**Built 2026-11-02:** `migrations_trainees_badge.sql` - `my_tab_badges()` gains **to_assign** (per active goal: the offer's `workouts_per_week_cap` minus sessions assigned this week, never below 0; the coach's week from `profiles.tz`) and **to_review** (submitted, unreviewed). App: the coach's **Trainees** tab shows to_assign + to_review (one call now sets several tab badges); on the Trainees list a card with sessions left to assign **glistens** and its badge reads **"Offer accepted"** (new goal, nothing assigned yet) or **"N to assign"**. Also fixed: Home's "This week" read the cap from the goal (it lives on the offer). Gate green.

**Owner refinement 2026-11-02:** when an offer is accepted the coach's **Trainees** badge goes **up by the number of sessions agreed** (e.g. 2 sessions agreed → +2) and **down by 1 for each workout assigned** to that trainee, up to the agreed number (per week). On the Trainees list the new trainee shows an **"Offer accepted"** badge and **glistens**, so the coach taps it and assigns workouts; the glisten stops once the agreed sessions are assigned. Sessions waiting for review add to the same tab count.

Owner, 2026-11-02 (tests): after a trainee completed a workout, the coach's **Trainees** tab
should show a red **1** (one session to review); after a trainee accepted, it should show
the number of sessions the coach still has to **assign** for that trainee this week. Count
= Σ over active goals (sessions per week agreed − sessions assigned this week, not below 0)
+ submitted sessions not yet reviewed. Add both to `my_tab_badges()` (server count), shown
on the Trainees tab like the other badges; ideally also per trainee on the Trainees list.
Small-medium. Not started.

---
## FC. Use the trainee's credit at the next Checkout - LIVE 2026-11-02 (migration run 3/5; functions redeployed) - sandbox test pending

**Sandbox tests to run (owner, 2026-11-03).** Starting balance: +EUR 25,553.00 (test account, Profile -> Credit, FM).
- **FC-T1 - goal paid fully with credit.** Accept an offer whose total (price + service fee + payout costs) is **below** the balance. Expect: **no Stripe Checkout**; the goal shows "Paid with your credit"; the coach gets the "paid the deposit with credit (test)" push; Profile -> Credit shows a new **minus** line "Credit used for this goal (paid in full)" and the balance drops by exactly that total; weekly releases then run as for a card deposit.
- **FC-T2 - goal paid partly with credit.** With the remaining balance **lower** than the next offer's total (e.g. reduce it first with FC-T1, or use an offer above the balance), accept the offer. Expect: Stripe Checkout opens for the **rest only** (at least EUR 0.50); the goal line reads "less EUR X of your FormTrace credit"; the processing line is on the card part only; after paying with test card 4242..., Profile -> Credit shows a minus line "Credit used for this goal" and the balance is **0** (or what was kept back for Stripe's minimum). Also check: cancel Checkout -> **no** credit is taken (it is deducted only when the payment lands).
- Record the amounts seen in each step here.

**Built 2026-11-02 (Lilly account):** `checkout-create` reads the trainee's credit (same currency): covering price + payout costs → **no card payment**, the goal is paid at once (deposit_amount 0, deposit_credit_cents, processing = Connect costs only, ledger −credit, coach push, app shows "Paid with your credit"); otherwise the card pays the rest (Stripe's €0.50 minimum respected), the goal line says "less €X of your FormTrace credit", and the processing line is computed on the card part only. `stripe-webhook` records `deposit_credit_cents` and takes the credit off the ledger only when the deposit lands (an abandoned Checkout keeps it). `migrations_credit_at_checkout.sql`: payouts use **credit first** (`payment_releases.funding = credit`, paid by `release-send` from FormTrace's balance - no source_transaction), then the card charge; release cap and comp test include credit; **refunds** (`queue_refund`, copied + patched) return unused credit as credit and only card money to the card; the coach-ended choice (`queue_end_choice`, `_apply_end_choice`) keeps the credit part as credit in both options (`credit_back_cents`); a goal funded only by credit needs no choice. **Also closed a gap:** `deposit_processing` and `deposit_credit_cents` are now server-only like the other deposit fields. Gate green.

**Original plan:**

Follows EK part 1 (2026-11-02). Credit from a coach-ended goal sits in `trainee_credits` and
is shown to the trainee, but is **not yet applied**. To build: `checkout-create` reads the
balance (`my_credit_balance` / the ledger) and reduces the goal line by
min(balance, price) - Checkout cannot take both `discounts` and promotion codes, so reduce
the amount, not a coupon - with a "Credit applied" note; writes the matching negative
ledger row only when the deposit lands (webhook), so an abandoned Checkout keeps the
credit; if credit covers the whole price, skip Stripe and record a credit-funded deposit.
**Payouts:** the credited part is already in FormTrace's balance from the earlier charge,
so `release-send` must fund those weeks **without** `source_transaction` (or split per
week). Ledger and tracker show "Paid with credit". Medium; touches checkout-create,
stripe-webhook, release-send. Not started.

---
## FB. Management calendar - every dated obligation in one place

Owner, 2026-11-02: "We will make a management calendar later." The product log records
dates but sends no reminders. A calendar for FormTrace's dated obligations, on the
**formtrace.ie** account (Zoho, EH) so it stays with the business, not with a personal or
Lilly calendar. **First entries, gathered from the log:**
| When | What | Item |
|---|---|---|
| 30 Sep 2027 | formtrace.ie renewal check (expires 30 Oct 2027) | FA |
| Every quarter from go-live | Loss-liability review against the triggers | DP |
| Before go-live | Restore `release_hold_days` to 14 (0 for the sandbox test) | DY |
| Before go-live | Terms reviewed by a lawyer; 28 bracketed items resolved | DX |
| When traffic grows / before wider launch | VAT advice | BI |
| One month after go-live | Achievement tiers review | CZ |
| Yearly | Stripe and Supabase key review; VAPID key safe in the password manager | CE |
Decide later: the tool (Zoho Calendar with the email, or another), who is invited, and
whether the app's admin card (DP) links to it. Not started.

---
## FA. REMINDER 30 Sep 2027 - formtrace.ie renewal (expires 30 Oct 2027)

Owner, 2026-11-02: the domain **formtrace.ie** (Blacknight, Domain #257640) expires on
**30 October 2027**; reminder one month before, **30 September 2027**. Check then:
1. Auto-renew is still on and the card on the Blacknight account is valid (renewal about
   EUR 28 a year, EE).
2. The registrant details are still correct - if FormTrace has become a company by then,
   transfer the registrant to the company (the .ie registry allows it).
3. Registrar lock still on.
A lapsed domain takes the app, email (EH) and Stripe / Terms URLs down with it.
**This log does not send reminders** - the owner also sets one in a personal calendar.

---
## EZ. Refine the coach's experience: building workouts, recording exercises, reviewing
**2026-11-05 - building workouts, first pass (owner chose this flow first; C code review, owner decided each point):**
1. Unsaved changes asked about before leaving (app navigation, tab bar, the phone's back button, closing / reloading the page) - **BUILT**.
2. Delete asks first ("Workouts you have already assigned keep their own copy") - **BUILT**.
3. Hold +/- to repeat; tap a number to type it (weight like 82.5, empty = no target; rest as 2:30, 150 or 2.5) - **BUILT**.
4. Save shows "Saving...", cannot save twice, reports a failure - **BUILT**.
5. Removing an exercise (the x or dragging it out) shows "Removed ... Undo" for 5 s - **BUILT**.
6. **Notes for the trainee - BUILT 2026-11-05 (SQL given):** ``supabase/migrations_exercise_notes.sql`` - ``exercise_notes(trainee, exercise ids, names)`` returns every review comment (and voice-over) the trainee has had on those exercises, newest first, matched by exercise **id** (from the submission or the assigned snapshot; a renamed exercise keeps its history) with the **name** as fallback for older reviews; filtered inside the database (submissions carry the pose frames); only the trainee or one of their coaches gets rows. **Trainee workout player:** "Your coach's notes (N)" - dated list, 3 latest + Show all, and **"Replay the latest voice-over (date)"** (opens the voice-over player with the coach's drawings). **Coach review screen:** "Your notes on this exercise (N)" above the sets; the coach writes the next note in the set's comment box as before and it joins the history. Falls back to the old single previous note if loading fails. Previously: one note, only from the previous run of the same workout. **SQL run ✓ 2026-11-05 (function_ok 1).** **EZ-6b BUILT 2026-11-05 (owner: a coach may duplicate a comment when the trainee keeps making the same mistake - let them change the accumulated notes):** on the review screen each of the coach's **own** notes in "Your notes on this exercise" has **Edit** -> the note opens in place with **Save / Delete / Cancel** (Delete asks first; an emptied note counts as Delete). Only the coach who wrote the review can change it (``edit_exercise_note``, ``supabase/migrations_exercise_notes_edit.sql``); deleting removes only the comment text - the set's tags and voice-over stay; an edited note shows "edited" (the trainee sees it too). ``exercise_notes`` re-created to also return coach_id, entry position and edited time. ~~**EZ6b-T1**~~ SQL run ✓ (functions_ok 2); **EZ6b-T2** edit one of your notes -> "edited" shows, the trainee sees the new text; **EZ6b-T3** delete a note -> gone for both; tags / voice-over of that set unchanged; **EZ6b-T4** notes written by another coach show no Edit. **Tests queued:** **EZ6-T1** run the SQL (function_ok 1); **EZ6-T2** a trainee with 2+ reviewed sessions of one exercise sees all the comments, dated, newest first; **EZ6-T3** Replay plays the latest voice-over with its drawings; Close stops it; **EZ6-T4** the coach reviewing that exercise sees the same history, writes a new comment, and after sending it appears at the top for the trainee next time. **Owner spec:** the notes on each exercise are the **coach's comments from the reviews
   of that same exercise**, plus the trainee's ability to **replay the voice-over feedback video of the last review**. Text notes
   are **cumulative and dated** - e.g. the exercise performed 3 times with one new improvement each time shows all 3, each with
   its date - and the coach can **add to the previous notes** (sees them while reviewing).
7. "+ Add from library" renamed "+ Add several..." (the sheet that picks several at once) - **BUILT**.
8. The time estimate = each exercise's **enforced rest x its sets** (default 2:30; a wildcard counts as 3 sets; interval exercises as
   before) - the owner's 2.5 minutes was the rest, and sets run at the trainee's pace - **BUILT**.
9. "Target kg (L1)" now reads "Target kg (level 1)" - **BUILT**.
**EZ-T1 back button: PASSED (owner, 2026-11-05).** **Tests queued (owner):** **EZ-T1** edit a workout, tap back / the phone back button / a tab: "Discard your changes?" (Keep editing
stays; Discard leaves); an untouched workout leaves without asking. **EZ-T2** Delete asks; Keep it keeps. **EZ-T3** hold + on target kg:
it climbs fast; tap the number, type 82.5 / 2:30 for rest; Enter or tapping away saves. **EZ-T4** Save twice quickly: one workout, not two.
**EZ-T5** remove an exercise, tap Undo: it comes back in the same place with its settings. **EZ-T6** the header estimate changes when a
rest or a set count changes.

Owner, 2026-10-30. A pass over the three core coach flows - workout builder (library, exercise picker, sets/reps/notes), recording reference exercises (camera UX, retakes, audio), and the review flow (queue, player, tags/voice-over/drawing) - for speed and fewer taps. Gather the coaches' pain points first (CN-style test day with the pilot coaches), then fix in priority order. Not started.

---

## EY. Encouragement video - friends and coaches rally a trainee at risk of quitting

Owner, 2026-10-30. When a trainee looks like a quit candidate (signals: no session in N days, streak broken, no log-in for a week - reuse BL's re-engagement detection), notify their top 3 social contacts (friends by interaction + their latest coaches): "Record an encouragement video for <Name>". Each can send a few seconds of video ("come on, don't quit - let's go for a run together"); the trainee receives them as a push + a card on Home. Needs: candidate detection, contact ranking, a short-video record/send flow, consent (the trainee can opt out of being "rallied"), and the privacy-notice wording. Not started.

---

## EX. @formtrace.ie emails, connect the domain to the app, SEO - LANDING PAGE BUILT 2026-11-04

**Landing page built 2026-11-04 (owner brief: SEO-optimised, a short advertisement of what the app is and why it is special,
and a big bright button to try it).** Plain HTML inside `index.html` (search engines read it without running the app), shown to
signed-out visitors in a browser; skipped before anything is drawn for the installed app, a saved session, sign-in / reset /
payment returns, or a visitor who already tapped through this session. Hero: "A real coach for every rep you record", one
paragraph, gold **Try FormTrace** button (opens sign-up; "Sign in" top right), and an animated **pose-traced squat** (joints in
lime; owner 2026-11-04: **arms held out in front** - a bodyweight squat, so the barbell was removed; gold traces follow the **hips and the knees** (owner, 2026-11-04); still for reduced motion). Then "Why Formtrace is different" (form traced, a coach who watches, **optimize results** and **pay for progress** (owner 2026-11-04: "Optimize results" added, "Pay for progress" kept after all - its escrow claim is true once EB flips payments to Stripe),
replacing "pay for progress", better with friends), "How it works" (post your goal, choose your coach, train-record-improve), a closing button with a
coach line, and a footer (terms, contact@formtrace.ie). Type: Big Shoulders Display (Bunny Fonts - EU, no tracking) for headlines,
system font for text. SEO: title, description, canonical, Open Graph / Twitter tags (image = icon-512 until a designed share
image exists), WebApplication structured data, `robots.txt`, `sitemap.xml`. **Note:** "Pay for progress" describes the Stripe
escrow - true once `payments_via_stripe` is 1 (EB); during the manual pilot, trainees pay the coach directly.
**Next for SEO (owner):** Google Search Console - add `formtrace.ie` (DNS TXT at Blacknight), submit the sitemap; then a designed
share image (DESIGN_ASSETS).

Owner, 2026-10-30. Umbrella for the domain work once formtrace.ie resolves: (1) mailboxes hello@ / support@ / privacy@ on Zoho (**EH**); (2) point the app at the domain (**EF**) and move Supabase auth / Stripe / terms URLs; (3) SEO basics for a PWA: a public landing page (index for logged-out visitors) with title, description, Open Graph tags, sitemap.xml, robots.txt, Search Console verification, and a few content pages (what FormTrace is, for coaches, for trainees). Not started.

---

## EW. Explore openart.ai for the app's look, videos and an animated persona

**Style brief + L1 prompts drafted 2026-11-05 (C): ``docs/OPENART_BRIEF.md``** - the brief to paste (product, north star, personality, the "traced form" idea, colours, shapes, type, what to avoid - incl. no text inside generated images), the working method (logo first, then use it as a style reference; train a style model if the plan allows; vectorise; record each chosen file), prompts + negative prompts for the logo (3 directions: traced F / joint constellation / motion arc), app icon, share image, landing hero and section art, plus sound-effect prompts for ElevenLabs / CC0 search, and L2 prompt starters. **Recommendation in it: take the 13 tab / header icons from Lucide or Phosphor (MIT licence) rather than generating them** - consistent at 24 px and no credits. Prerequisites left before subscribing: pilot date roughly set, owner's free evenings that month. **List finalised for launch 2026-11-04 (C):** ``docs/DESIGN_ASSETS.md`` now gives every row a tier (**L1** before pilot invitations / **L2** same month if time / **Later** / **Code** = drawn by the app, theme colours only - no credits needed) and a deliverable spec (sizes, formats, SVG for icons, logo and badges), and adds **sounds** (section 9, FZ). L1 = logo + wordmark, app icons, notification icon, favicon, Stripe icon + logo, share image 1200x630, landing page look, the 13-icon tab / header family, the core workout sounds and the achievement-unlock sound. **Pricing and timing decided 2026-11-04 (owner + C).** Plans (late 2026): Free (40 trial credits, 7 days, no commercial use),
Starter USD 14/month (USD 13 yearly) 4,000 credits - **no commercial rights**, **Plus USD 34/month (USD 27 yearly) 12,000 credits
with commercial rights**, Pro USD 56 / 44, Wonder USD 240 / 175. Credits on monthly plans do not roll over. **Choice: Plus, paid
monthly, for one or two months** (the ~60-item list at ~50 tries each is about 3,000 images - a quarter of one month); yearly only
once art is needed every month (FS shop / Events). **When: the month just before the pilot coaches are invited**, once (1) the
name is Formtrace everywhere (FV), (2) `docs/DESIGN_ASSETS.md` is final for launch, (3) the owner has 2-3 free evenings or a
weekend that month, (4) the pilot date is roughly set. **Prepare first (free):** a one-page style brief, prompts per item (C can
draft them), sizes and formats per item. Check for a Black Friday deal (27 Nov 2026) on yearly Plus. Plan for: vector versions
(SVG) of the logo and icons; AI-only art may not be copyrightable - a designer should refine the final logo (trademark still
possible; check with the Terms lawyer, DX); OpenArt lists an "OpenArt MCP" integration worth trying from Claude. A **second paid
month** later for FS (shop, Events) art.

**Owner 2026-11-02: the brief is a living list - `docs/DESIGN_ASSETS.md`.** Every visual element that could be replaced by a designed asset (brand core, tab icons, badges and achievement icons, celebrations and motion, shareable images, empty states, camera UI, and items outside the app), with where it is and its status. When it is time, take the whole list to openart and ask for **one theme across all of it**. Whoever builds or changes a visual element adds or updates its row.

**Owner, 2026-11-02:** the aim is to make the app **look more professional and aesthetically pleasing** - explore what openart.ai offers for that (icons, illustrations, backgrounds, onboarding art, short animations, a brand persona), licence terms for commercial use, and how it fits the brand work (BJ) and the signature gold `#F0D231`.

Owner, 2026-10-30. Evaluate openart.ai (AI image/video generation) for: visual assets (icons, hero images, exercise illustrations, achievement art), short videos for onboarding / marketing, and an animated persona that talks the trainee through the day's checklist (**ES**). Check licence terms for commercial use, style consistency, cost per asset, and whether generated faces/bodies are acceptable for a fitness brand. Output: a short recommendation + sample assets. Not started.

---

## EV. Onboarding walkthroughs ("walk me") for new users

**Owner, 2026-11-02:** the **coach** walkthrough must tell coaches about the fast-review reward (EL): the "Reviews within a day" mark on their card and the faster payout (7 days instead of 14 for weeks where every review landed within 24 h).

Owner, 2026-10-30. First-run guided tours per role: a few coach-marks / spotlight steps showing where things are (Home, Training, Goal / Open goals, Notifications, Social, Review; recording a session; the payment tracker). Skippable, replayable from Profile ("Show me around again"), one tour per major screen on first visit. Not started.

---

## EU. Timed breaks between exercises - BUILT 2026-11-02; per-exercise rest field BUILT 2026-11-04

**Owner spec 2026-11-02, built the same day (app only):** a rest of **2:30 by default** after each set, starting when the set's video is submitted (after the take is accepted and analysed). Until it ends the trainee **cannot start the next set or exercise** (sets and interval exercises are both blocked); tapping the timer - or a set - says **"Take a break to rest before the next set"**. Visual: a **stopwatch** (crown and side button) with a **ring** around the time - full at the start, empty at the end, **depleting clockwise** from the top, colour **neon green → red** as it depletes, soft glow. No rest after the workout's last set. Kept per workout on the phone, so leaving the workout and returning keeps the countdown; it is shown only on the workout screen. At the end: a vibration and "Rest's over - on to your next set". Reads `rest_seconds` on the exercise if present - **Part 2 BUILT 2026-11-04:** a **Rest between sets** stepper on every exercise in the workout builder (15-second steps, 0:30 to 10:00; shows 2:30 when left at the default, stored as none), carried into the workout snapshot as `rest_seconds`, which the timer already reads. Workouts assigned before this keep the 2:30 default.

Owner, 2026-10-30. In the workout player: a rest timer between exercises/sets (coach sets the rest per exercise in the builder, default e.g. 60-90 s), count-down with vibration/sound at the end, skip and +15 s controls, works with the screen locked where the platform allows. Not started.

---

## ET. Macro logging once: connect MacroFactor or a popular alternative

**Owner decision 2026-11-02: the native app is DEFERRED until FormTrace has a userbase** ("I know FormTrace needs a native app but we are not ready for that step yet. I want a userbase first."). So explore **web-reachable routes first**: brand cloud APIs and aggregator services that work from a web app, account linking by OAuth, CSV/export import - and keep the native-only routes (Apple Health / Health Connect) for when the app goes native.

**Owner, 2026-11-02:** explore **food-logger apps that can give FormTrace an API**, so trainees keep using the app they like **through** FormTrace (their macros flow in, no double logging). Candidates: **Yazio**, **MacroFactor**, and others (Cronometer, MyFitnessPal, Lose It!, FatSecret). For each: public / partner API or none, what data (calories, macros, weight), how a user links their account (OAuth), cost and terms; fallback = the phone's health platform (Apple Health / Health Connect) which most of these write to - see FK.

Owner, 2026-10-30. Trainees should log macros in one place. Investigate: MacroFactor (no public API today - check; export/import via CSV or Apple Health / Health Connect as the bridge), Cronometer and MyFitnessPal APIs (partner programmes), and the platform route (Apple HealthKit nutrition + Google Health Connect) that any of these apps write to. Likely answer: read nutrition from HealthKit / Health Connect, which needs a native wrapper (not available to a plain PWA) - tie to the native-app decision. Not started.

---

## ES. Homepage daily checklist with a "day complete" celebration - BUILT 2026-11-02

**Owner, 2026-11-02:** "Sleep 8 hours" renamed **"Slept 8 hours"** and moved to the **top** of the trainee's checklist.

**Built 2026-11-02 (Lilly account), app only, no SQL:** a "Today" card on the trainee's Home under This week. Items: Open FormTrace (always ✓) · Weigh yourself (✓ when today's weight is logged; tap opens today's log) · Log yesterday's macros (✓ when yesterday has kcal or protein; tap opens yesterday's log) · See today's calorie budget (only when the coach set one; shows kcal / protein; tap to tick) · Do today's workout(s) (✓ when every session due today is submitted; tap → Training) or, on a rest day, "Rest day - focus on recovery" (tap) · Sleep 8 hours (self-reported tap). Counter "n of m"; all done → a once-a-day **Day complete** celebration (check pops, confetti, haptic; static under reduced motion). Self-reported ticks are kept on the phone for the day (not synced across devices). Not yet: feeding the streak / achievements, sleep from a health platform. Gate green.

Owner, 2026-10-30. Home shows a daily list that gets crossed off as the day goes: log in, weigh yourself, log yesterday's macros, view today's calorie budget, perform today's workout / focus on resting (rest days), get 8 hours of sleep (self-reported or from a health platform). Items are generated from the trainee's plan and auto-tick where the app can see completion (weigh-in, log, session submitted). When every item is crossed, an animated "day complete" celebration plays; feed the streak / achievements (BJ, DB). Not started.

---

## ER. Pay straight after accepting; Stripe setup straight after coach approval - BUILT 2026-11-02 (migration run)

**Built 2026-11-02 (Lilly account):** (1) **Trainee:** under Stripe (switch on, or a test phone) accepting an offer opens Checkout at once for the new goal; if that fails, a toast points to the goal's Payment card. (2) **Coach:** `migrations_payouts_prompt_liability_card.sql` - approving a coach application pushes "You're approved - set up payouts" (only while Stripe payments are on; never blocks the approval); and in the app a coach without a finished Stripe setup gets a one-time prompt after sign-in (re-asked after 3 days; never on top of the notifications prompt) that opens Stripe onboarding. Gate green.

Owner, 2026-10-30. (1) **Trainee:** accepting an offer should open the payment options at once (Pay by card -> Checkout), not leave the trainee on another screen looking for how to pay; under escrow the natural flow is accept -> Checkout in one tap, with the Payment card as the fallback. (2) **Coach:** when a coach profile is approved, send them straight to the Stripe payouts setup (`connect-onboard`) - a push + the Profile card opened, or a one-time full-screen prompt - so no release ever waits on onboarding. Not started.

---

## EQ. Tab badges: unpitched goals (coach) and unviewed pitches (trainee) - BUILT 2026-11-02 (run the migration)

**Owner change 2026-11-02:** the trainee's **Goal** badge should count **offers waiting for an answer** (pending pitches, to accept or refuse) and stay until each is answered - not only pitches not yet *seen* (today it clears when the tab is opened, so a goal with "1 to answer" shows no badge). To build with FJ.

**Built 2026-11-02 (Lilly account):** `migrations_tab_badges.sql` - `offers.seen_at`; `my_tab_badges()` returns both counts in one call (coach: open goals not their own, not hidden, not yet pitched; trainee: pending pitches not seen); `mark_my_offers_seen()` runs when the trainee opens the Goal tab. Existing pitches are marked seen (no sudden badge). Safe: the offers triggers act only on a change of status. App: red count on **Open goals** (coach) / **Goal** (trainee), same style as the Notifications dot; cached a minute, refreshed at once on those two screens. Gate green.

Owner, 2026-10-30. Coach: when open goals exist that this coach has not pitched (and not dismissed), the **Open goals** tab shows a red badge with the count. Trainee: the **Goal** tab shows a red badge with the count of pitches not yet viewed. Needs a "viewed" marker per pitch for the trainee (e.g. `offers.seen_at` set when the pitch card is rendered, via a security-definer function); the coach side can be computed from existing data (open goals minus own offers minus dismissals). Badge on the tab bar in `renderAppTabs`; refresh on the same cadence as notifications. Not started.

---

## EP. Push tap opened a GitHub 404 - FIXED 2026-10-30

EG step 3 finding. Tapping the "EUR 25 released" push opened `https://alexiospefstathiou.github.io/#coach` -> GitHub 404. Cause: every push url is written as `/#tab` and `sw.js` resolved it against the origin root; the app lives under `/Formtrace-Alpha/`. Affected every push since CE (any tap from the notification tray), masked when the app was already open. **Fix:** `sw.js` resolves the url against `self.registration.scope` (the app folder) - correct on github.io and on formtrace.ie. Takes effect when the phone next loads the app (new worker). Not changed: the `/#tab` convention in SQL and functions.

---

## EO. Tracker map: pick the escrow variant per goal, not from the global switch - FIXED 2026-11-02

**Fix 2026-11-02 (Lilly account):** the map variant now follows the goal: **escrow map** (Deposit is the payment, no manual Paid step, no "Deposit skipped" caption) when the goal has a Stripe deposit, or when Stripe is on and the goal was not paid another way; **pilot map** otherwise - so directly-paid goals stay right after the switch flips. Three places in the tracker; index.html, gate green.

EG step 2 finding, 2026-10-30. A Stripe-paid goal while `payments_via_stripe = 0` shows the pilot map: Deposit and Paid both ticked, caption "Deposit skipped during the pilot - paid directly to the coach", although the text below correctly says the deposit is held by FormTrace. Fix: the map variant should follow the goal (`e.deposit_at` present -> escrow map: Deposit = the payment step, no manual Paid step) with the switch only deciding what *new* goals offer. Small, index.html. Also log: Checkout settings changed by the owner 2026-10-30 - Adaptive Pricing off (EUR only; GBP had been offered to a UK browser), payment methods narrowed to cards + wallets. Not started.

---

## EN. After acceptance: push both parties to arrange their first call - BUILT 2026-11-02 (run the migration)

**Built 2026-11-02 (Lilly account), `migrations_first_call_push.sql`:** a goal "starts" when it is created active (manual route, Stripe off) or when its **deposit lands** (escrow) - acceptance alone is not a start while the deposit is unpaid. Then one push each, once (`push_once` ledger, no recursion): coach "You're on with <trainee> - arrange your first call" → `/#coach`; trainee → `/#listings`. Kind **call**, so the Video calls switch mutes it. Both triggers catch their own errors. Existing goals are marked so nobody gets a retroactive push. The 48 h follow-up stays optional (not built).

Owner, 2026-10-30. When a trainee accepts an offer (and, under escrow, once the deposit is paid), push the coach and the trainee: "You're on - arrange your first call" with a deep link to the engagement (the scheduling screen from G, if built; otherwise the chat/notes). One push each, once; a follow-up after 48 h if no call has been scheduled is optional. Hook: the acceptance / deposit trigger in SQL (push_outbox, catches its own errors). Not started.

---

## EM. Bug: "Post your next goal" card stays after a new goal is posted - FIXED 2026-11-02

**Fix 2026-11-02 (Lilly account):** the card (`renderHomeNextGoal`) hid only when the trainee had an **active** goal with a coach; a newly posted goal is an **open listing**, not an active goal. It now also hides while the trainee has an open listing. index.html, gate green.

Owner, 2026-10-30, found during EG step 1. Trainee Notifications: the card "AFTER '<goal>' - Take a breath - and when you're ready, the next one. [Post your next goal -> ] [See offers]" remained after the trainee had posted a new goal. Expected: the card disappears once an open goal exists (or once the new goal is posted). Check the card's condition in the notifications renderer (probably keyed on the ended goal, not on "has an open goal"). Queued by the owner; not started.

---

## EL. Early review incentive - rewarding reviews within 24 hours - DECIDED 2026-11-02 - LIVE 2026-11-02 (migration run)

**Built 2026-11-02 (Lilly account):** `fast_reviewer_coaches()` (>= `fast_review_share_pct` 80 % of sessions reviewed within 24 h over 30 days, at least `fast_review_min_reviews` 5; late unreviewed sessions count against) → **"⚡ Reviews within a day"** on the coach's card (`coachBadgesInline`, loaded at sign-in). `week_reviewed_fast()` + `queue_weekly_releases` (copied unchanged except the hold line) → a week whose every session was reviewed within 24 h is released after `release_hold_fast_days` **7** days instead of `release_hold_days` (never longer than the normal hold). The coach walkthrough (EV) explains both.

**Owner decision 2026-11-02 (pilot): options (1) + (3)** - a **"Reviews within a day" mark** on the coach's card and profile (last 30 days, >= 80 % of reviews within 24 h of submission) **and faster money**: a week in which every review landed within 24 h is released after **7 days instead of 14**. Ranking, achievement and commission step not now. Build pending.

Owner, 2026-10-30. The obligation is 5 business days (DZ part 3); the wish is reviews within 24 h.
Options to choose from, cheapest first: (1) **Fast reviewer mark** on the coach's Find-a-coach
card and profile (e.g. "Reviews within a day", computed from the last 30 days' median
submission-to-review time, needs a threshold like >= 80 %); (2) **ranking**: Find a coach sorts
fast reviewers first; (3) **faster money**: releases for a week in which every review landed
within 24 h skip part of the 14-day hold (e.g. 7 days) - money is the strongest lever and it
costs FormTrace nothing; (4) a coach **achievement / streak** ("7 days of same-day reviews"),
friends-only like all achievements; (5) **commission step**: -1 pt commission for a month of
>= 90 % same-day reviews (moot during the 0 % pilot, matters at launch). Data needed in all
cases: `reviews.created_at - submissions.created_at` per engagement (already there). Decision
pending; proposal: (1) + (3) for the pilot. Not started.

---

## EK. Coach ends the goal - trainee chooses credit or refund-less-fee - FEE DECIDED 2026-11-02 - PART 1 LIVE 2026-11-02 (migration run 6/2/7); credit at checkout = FC

**Part 1 built 2026-11-02 (Lilly account), `migrations_coach_end_goal_fast_reviews.sql` + app:** the coach's payment card has **End this goal** (reason chips, optional note; `coach_end_goal`, end_kind `coach_ended`; sessions not started removed). The existing `refund_on_end` trigger now routes coach-ended Stripe goals to `queue_end_choice` (queued releases cancelled; unreleased price + its processing share recorded in `goal_end_choices`; push to the trainee) - **no automatic refund**. The trainee chooses on the card (`choose_goal_end`): **credit** = the full unused amount into the new `trainee_credits` ledger; **refund** = a queued `payment_refunds` row with the unused price and **processing 0** (costs only), sent by the existing refund-send webhook. No choice in 14 days → credit (`apply_default_end_choices`, pg_cron daily 04:23). Goals paid directly: the trainee is just told. **Not yet: using the credit at the next Checkout - item FC, must be built before go-live.**

**Owner decision 2026-11-02: the refund fee is COSTS ONLY** - the processing share of the refunded weeks (Stripe's non-returned fee), **no fixed amount**: the coach ended the goal, so the trainee pays no more than the real cost. Credit stays the default after 14 days. Terms s.8 placeholder to fill accordingly. Build still pending (after EG).

Owner, 2026-10-30. Today only the trainee can end a goal (`end_goal_early`). **To build:** a coach
"End this goal" action with a reason; the trainee is then offered (push + tracker card) either
**credit**: the full unreleased remainder (price + its processing share) kept by FormTrace as a
balance applied automatically at the next Checkout (`checkout-create` deducts it; needs a
`trainee_credits` ledger and a Checkout line or coupon), or **refund** of the remainder less a
**fee covering costs** (owner 2026-10-30: amount undecided, to study; proposal: the processing share of the refunded weeks, i.e. Stripe's
non-returned fee, plus a fixed EUR amount to decide - terms s.8 placeholder). Default if the
trainee does not choose within 14 days: credit. Weeks already released are unaffected; queued
releases cancelled as in DZ. Build after EG. Not started.

---

## FO. Refund of a goal paid entirely with credit kept the payout costs - FIXED 2026-11-04 (SQL run ✓)

**Owner bug, 2026-11-04.** A goal paid entirely with test credit took EUR 2,511 (EUR 2,500 price + EUR 11 payout costs, no
card). The trainee ended it at once with "coach not responsive"; EUR 2,000 came back as credit. **EUR 500** = the week in
progress kept for the coach, **by design**: no evidence of coach failure (no session past its 5-business-day review window),
so the rule is trainee_stopped and the refund is flagged for the owner ("owner may top up the week in progress by hand").
**EUR 11** = a real gap: `queue_refund()` and `queue_end_choice()` treated `deposit_processing` as part of the card payment,
so for a full-credit goal the card part came out at -EUR 11 and no share of the payout costs was returned (about EUR 8.80
was due, 4 of 5 weeks). **Fix** `supabase/migrations_refund_credit_fees.sql`: for a full-credit goal (deposit_amount = 0)
the payout costs count as part of the credit; the unused share returns as credit with the rest (owner's case -> EUR 2,008.80;
coach-ended full-credit goal -> the whole unused amount incl. payout costs). Card-paid and part-credit goals unchanged.
Refunds already made are not changed (test money). Check `fixed = 2`.

## FX. Refine the sign-in emails (owner, 2026-11-04)

**Owner:** Supabase's sign-in emails carry no Formtrace branding at all (found during FV). Refine them: Supabase ->
Authentication -> **Email templates** - confirm sign-up, reset password, magic link, change email address, invite (and
reauthentication if used). For each: a subject line that names Formtrace ("Confirm your Formtrace account", "Reset your
Formtrace password"...), a short friendly body in the app's voice (en-GB), the action button, what to do if it was not them,
and a footer (Formtrace, Ireland, contact@formtrace.ie, link to terms). Simple HTML that survives every mail client (inline
styles, one column, the gold button), dark-mode safe, plain-text fallback. Sender name **Formtrace** (Authentication -> SMTP:
the sender is contact@formtrace.ie via Titan since DC). Logo in the email once OpenArt's logo exists (EW; add to
`docs/DESIGN_ASSETS.md` - "Sign-in / password-reset emails" row). C can draft all templates for the owner to paste.

## HV. Call proposal card redesigned - BUILT 2026-11-22 (personal account)

**Owner 20:11 (screenshot: the three buttons squashed - a round "✓ Accept", a round two-line "Different time", a long "Decline" running out of the card):** the call button looks terrible; improve it.
**Built (`renderCallScheduling`, pending proposal from the other side):** "📅 X proposed a call"; a lime-tinted date tile (month over day), the weekday in bold and the time (and repeat) underneath; a full-width primary **✓ Accept call**; below, two equal outlined buttons **Suggest another time** and **Decline** (muted). Same actions as before. Preview checked (dark theme). No SQL.

---

## HU. Close review and reply to a review - BUILT 2026-11-22 (personal account)

**Owner 19:50:** a trainee viewing a coach's review has neither a back button nor an OK button. Add a Reply button to the Overall feedback section for the trainee to answer if needed, and a "Close review" button.
**Cause of the missing back (my mistake in HQ):** making the review and the workout tab-level screens also switched on the rule that hides screen back arrows when the app header shows (CR-1). Fixed for both screens.
**Built:** back arrow back on the review and the workout; **Close review** at the bottom of a sent review (same as back); under Overall feedback a **💬 Reply** button opens a box -> **Send reply**; replies show as a short thread (yours on the right, dated). The coach sees the trainee's reply in the same place and can answer. Each reply pushes the other side ("💬 Alex replied to the review", opens the review). Table `review_replies` (parties read; written only through `reply_to_review()`; not on a withdrawn review). Tested in a rolled-back transaction: trainee and coach replies saved (2), both pushes queued, a stranger refused.

---

## HT. Quests update right after the action - BUILT 2026-11-22 (personal account)

**Owner 19:48:** tapped the Weekly check-in photo quest, added a photo, but the quest still looked unfinished and no points were paid. (Also: HS was fine - he misread it; the database shows the 19:46 session in the week of 23 Nov - **HS-T1 passed**.)
**Found:** the check-in was saved (19:47, dated 22 Nov, this week), but nothing asked the server again: (1) saving a check-in from Home redrew only the check-in card, not the quest card; (2) weekly quests were cached for 30 s on the phone, so a Home redraw soon after an action showed the old state. Quests are paid only when the card asks (`weekly_quests_sync`), so no points either.
**Built:** `loadWeeklyQuests` is always fresh (only simultaneous calls share one request); saving a check-in (camera or file) on Home calls `questsChanged()`, which redraws Home - the photo quest completes, pays 20 and shows its celebration. Other quests (macros, weigh-in, workouts, friend) complete the next time Home is drawn, which happens when you return to it. No SQL.

---

## HS. "Assign next week" once this week is complete - BUILT 2026-11-22 (personal account)

**Owner 19:44:** the "This week" card in the coach's view of a trainee says "Assign a session" and assigns into this week; when the trainee has x / x workouts finished, the button should assign sessions to next week.
**Built:** `thisWeekCardEl` - when this week has a target, all of it is done and nothing is left, the coach's button reads **Assign next week** and opens the assign sheet for next week's Monday ("Assign · week of …"). Otherwise unchanged. No SQL.

---

## GA. Camera - refine / restart in general (owner, 2026-11-04) - FIRST PASS BUILT 2026-11-05; SECOND PASS (GA-2) BUILT 2026-11-22

**GA-2 - owner 2026-11-22 19:33:** "This is the bread and butter of our app. We need the lines looking very slick and beautiful, as many joints incorporated without breaking the function, and a seamless switch between landscape and portrait as if you are in the native camera app."
**Built (index.html, no SQL):**
- **New figure** (`drawFigure`, drawing only - capture, rep counting and form comparison still use the raw landmarks): every BlazePose body landmark - shoulders, elbows, wrists, thumb / index / pinky, hips, knees, ankles, heels, toes - plus a head ring with eye and nose dots; a soft wide glow under a crisp gold core (no canvas blur, so it stays cheap on phones); ring joints with a white centre; knee and elbow angle arcs; a gradient torso panel; limbs nearer the camera slightly thicker (BlazePose depth); points fade with their visibility instead of popping. The old stylised hands / feet blocks and the waist triangle are gone. Screenshot checked on a sample pose.
- **Smoothing:** a One Euro filter on the drawn figure (`smoothPose`) - still when you are still, no lag when you move fast. Reset after a gap or an orientation change.
- **Landscape that works:** with the phone sideways the camera picture stays portrait, so the body lies on its side in it, and pose detection is much weaker on a sideways body. Detection now runs on an upright copy of each frame (`poseSource`) - the same quarter turn as the saved landscape recording, minus the mirror (the opposite quarter turn when mirrored) - and the figure is mapped back onto the preview. Checked with matrix tests for both sideways directions, mirrored and not: the lines land exactly on the preview, and the detection frame equals the recording frame (mirrored or not). Captured landmarks in landscape are now upright and unmirrored, like portrait ones - better for rep counting and the form comparison.
- **Native-camera feel:** the countdown, timer, status and side-button icons now turn in place with a short eased animation instead of snapping.
**Depends on GA-T4** (still untested): which quarter turn is right for each sideways direction. If a landscape recording comes out upside down, the lines will be missing in landscape too - one swap in `startRec` fixes both.
**Not done (from the original scope):** camera choice / resolution limits, switching apps mid-recording, iPhone motion permission (CX), trim (BC).



**Owner 2026-11-05 (work account):** "The lines work great. The landscape toggle is not good, and the camera preview is not mirrored."
Device: **Android phone, front camera, filming himself**. The toggle: it should **turn by itself** when the phone rotates, it **turned
the wrong way / felt confusing**, and **the preview shape did not match the recording**. Decision: the **saved video is mirrored**, as seen.
**Built (C, app only):**
- **Orientation follows the phone** (motion sensor - the installed app is locked to portrait, so the page never rotates). Turn the
  phone sideways: the countdown, timer, status message and side-button icons turn to face you; the camera picture stays as the phone
  shows it; the recording is saved upright in landscape. Fixed while recording or counting down. The whole-recorder rotation is gone.
  The Portrait / Landscape button only appears if the phone gives no motion sensor (fallback: "top to the left"). iPhone: motion
  permission asked when the recorder opens (CX - untested).
- **Preview = recording:** the preview and the pose lines show the whole recorded frame (bars rather than a crop) - also the
  desktop-webcam case logged here.
- **Mirroring:** one decision drives the preview, the lines and the saved video - mirrored for the front camera, judged from the
  camera the phone actually opened; a **Mirror** button in the recorder tools (front camera only) flips it and is remembered.
**Uncertain until tested:** which way each sideways direction must be turned (sensor conventions differ). Rule in the code: top to the
left -> -90 deg, top to the right -> +90 deg; if one comes out upside down, swap the two values in `startRec` (one line).
**Tests queued:** GA-T1..T6 in `docs/TEST_QUEUE.md`. Still open from the original scope: camera choice / resolution limits, switching
apps mid-recording, iPhone (CX), trim (BC) and pose reliability (AH) on landscape files.

Owner, 2026-11-04 23:23 (personal account): **"The camera needs to be refined / restarted in general."** Finding that prompted it: **on desktop the camera preview is drawn like a phone camera (portrait frame) but the recording comes out landscape** - what the user frames is not what is saved. To scope before building: (1) the orientation and aspect contract - preview, recording and pose overlay must use the same frame on phone portrait, phone landscape and desktop webcams (most are 16:9 landscape only); (2) camera choice (front / back / external), resolution and frame-rate constraints, and what happens when the device cannot meet them; (3) permission and restart behaviour (CU), switching apps mid-recording, iOS Safari specifics (CX - no iPhone to test); (4) the pose overlay reliability (AH) and trim (BC) on the new pipeline; (5) a short test matrix (Android Chrome, desktop Chrome, iPhone when available). Related history: CS check-in photo, CU permission denied, CW portrait mode scrapped, AH pose overlay. Not started.

---

## GN. Rest timer moved out of the way - FIXED 2026-11-10 (personal account)

**Owner report 21:24, Android (two screenshots):** the EU rest stopwatch (128 px, bottom centre) sat over the weight field on Set complete and over the set rows / **Record** button on the workout; tapping it showed "Take a break to rest before the next set" **behind** it (toast z-index 60, header 70). Owner: find a spot that gets no taps.
**Fix (`ensureRestTimer`, index.html):** the timer is now a **small pill in the top-right corner** (38 px high: a 30 px ring, same green -> red depletion, and the countdown), inside the app frame in the **streak badge's place** - the badge is hidden while the rest runs on the workout screen (`body.rest-on`) and comes back when it ends. Tapping the pill still gives the nudge; toasts now sit above everything (z-index 300). Sounds, vibration, blocking the next set and the per-workout memory are unchanged. Design-assets row updated. No SQL. **Not verified on the phone** - GN-T1. Trade-off: the streak badge cannot be opened during a rest.

---

## GM. Denied camera / microphone: the repair steps were wrong on Android - FIXED 2026-11-10 (personal account)

**Owner report 20:56, Android, Chrome browser tab (screenshot of the recorder):** "Camera access was denied" told him to tap the **lock icon** left of the address bar -> Permissions, and for the installed app to long-press the icon -> App info -> Permissions. Neither matches current Chrome for Android (the lock icon is gone; an installed web app's camera permission lives in Chrome's site settings). The **Try again** button was also clipped (label wider than the button).
**Fix (`permHelpHtml`, CU):** Android Chrome now reads: Chrome -> ⋮ -> Settings -> Site settings -> Camera (or Microphone) -> under Blocked tap formtrace.ie -> Allow (works for the installed app too); if still blocked, the phone may be blocking Chrome itself: phone Settings -> Apps -> Chrome -> Permissions -> Camera -> Allow only while using the app; then Try again. Samsung Internet (its user agent also says "Chrome") now gets the generic "open your browser's site settings" line instead of Chrome steps. Button: padding + no wrap. Same text serves the recorder, check-in photo and voice-over microphone. iPhone and desktop lines unchanged. No SQL. **Not verified on the phone** - GM-T1.

---

## HR. 24-hour times; coach weekly assigning task - BUILT 2026-11-22 (personal account)

**Owner 13:39:** the proposed call now works as intended (**HP-T1 passed**). All times in the app should be 24-hour, not AM/PM. "Assign next week's sessions" should also be a weekly task for coaches.
**Found:** every time the app writes itself is already 24-hour (HH:MM, en-GB). The AM/PM came from the native `<input type="time">` in "Propose a coaching call", which follows the phone's 12/24-hour setting and cannot be forced. **Built:** two selects - hour 00-23 and minutes in 5-minute steps - labelled "Start time (24-hour)", writing HH:MM into the same field, so nothing else changed.
**Weekly task:** the coach weekly quest already existed since HK ("Next week's sessions assigned for every trainee", 30 points, done when every active trainee has a session in next week); it is now shown as **"Assign next week's sessions"**. It is not on the daily list, which keeps "Assign this week's sessions". No SQL.

---

## HQ. Tab bar stays inside a workout and a review - BUILT 2026-11-22 (personal account)

**Owner report 13:35 (screenshot: the coach's Review submission screen without the bottom bar):** when going into a workout the bottom bar with the tabs disappears; it shouldn't.
**Cause:** by design since the bar was introduced - deep screens hid it so it would not cover their own bottom buttons (CSS list `#s-trainee-workout` / `#s-review ... ~ #app-tabbar {display:none}` and `TAB_TOPLEVEL`).
**Built:** `trainee-workout` and `review` are now tab-level screens (Training / Trainees tab lit); removed them from the hide list; their content gets 200 px bottom room and the review's **Send review** / withdraw row sits above the bar (same as the trainee calendar). Other deep screens (editors, offer, goal posting, rating, celebration) still hide it - say if any should keep it. No SQL.

---

## HP. A calendar day offers its options, not only the workout - BUILT 2026-11-22 (personal account)

**Owner report 13:33:** the coach could not set up a call for the same day - tapping the day block opened the already performed workout. When a day has a workout, going into the workout should not be the default; offer the other options too (macros, arrange call, workout).
**Cause:** `openEngDay` - a coach's day with workouts went straight to the workout (or the missed-day sheet); only an empty day offered "Propose a coaching call" (Item G / AT).
**Built:** `openDayOptions(iso)` sheet titled with the day: **Open workout - name** (or "Open workouts (n)" / the missed-day sheet, as before), **🎥 Propose a coaching call** (active coaching, today or later - glows during the weekly-call walkthrough), **🍽 Nutrition goal for this week** (coach) or **🍽 Log weight and macros for this day** (trainee, today or earlier). With only one option it opens directly. Same for the trainee's calendar (an empty day no longer just says "No workout scheduled" when there is something to do). No SQL.

---

## HO. Weekly quests open the right section when tapped - BUILT 2026-11-22

**Owner:** weekly quest items must redirect to the appropriate section when clicked, just like the daily ones.
**Built 13:23** (owner: "clicking the weekly quest items still does not redirect me - weekly check-in, attend a call, make a friend"): each row is a button with a › and opens (`openQuestTarget`): workouts / streak / Personal Bests -> this week's workouts; macros -> log yesterday's macros; weigh-in and calorie goal -> today's log; check-in photo -> the photo check-in camera for today; call -> the active coaching ("Arrange or join your call from here"); make a friend -> In Touch. Coach: review / calls / assign trigger the same action as the matching daily row (the next trainee who needs it); streaks -> trainees. **Targets as planned:** workouts / streak / Personal Bests -> this week's workouts (as the daily Workout task); macros, weigh-in, calorie goal -> the same logging the daily tasks open; check-in photo -> the photo check-in; coach call -> the call with the coach; make a friend -> Social. Coach: review -> sessions waiting for review; calls -> arrange a call; assign -> next week's planner; streaks -> trainees list.

---

## HN. Consolidated exercise note; undo a skipped set - BUILT 2026-11-22 (personal account)

**Owner request 11:52 (screenshot: a set comment from the last review shown over the camera on Hamstring Deep Stretches):** the coach comment on the camera is good, but it should be one consolidated comment for the exercise, not set-specific. The coach gets the option of one exercise comment: the **set comment shows in the review**, the **exercise comment shows every time the trainee does this exercise**; the coach is told which is which. Also: skipping a set by a misclick is irreversible - make it reversible.
**Built:** table `coach_exercise_notes` (one row per coach + trainee + exercise; read by both, written only through `set_exercise_note()`; `migrations_exercise_note_current.sql`; rolled-back test: save, edit in place (1 row), delete, a trainee cannot write). **Coach review:** an "Exercise note · shown every time they do X, also on the camera" box once per exercise, pre-filled with the current note; saved when the review is sent ("Review sent ✓ · 1 exercise note saved - shown every time"). Each set note now says "Set note - shown with this set's review only…". **Trainee:** the workout card shows "Your coach's note on this exercise" (the consolidated note) and the camera overlay shows the same note; earlier set comments no longer appear on later workouts (they stay in their reviews); the latest voice-over replay button stays.
**Changed from HG (owner's new model supersedes it):** the "Retain note…" checkbox is hidden - set notes are review-only for the trainee; the coach still sees the history of their set notes per exercise.
**Undo skip:** a skipped set (and a skipped interval exercise) shows "↶ Undo skip" until the workout is submitted; undoing makes it the next set to record. No SQL.
**Not done:** the exercise note is not editable outside a review; a trainee with several coaches sees the most recently updated note.

---

## HM. Point pops only on the Home daily card - BUILT 2026-11-22 (personal account)

**Owner report 10:21:** opened the app from the macros notification, logged macros, and the point animations appeared in random places of the screen; they belong on the Home daily quests. Ledger check: today paid opened 1, macros 5, weigh 3, sleep 2 (10:18-10:19) - no other payments.
**Cause (my mistake in HJ/HL):** inactive screens are not hidden - `.screen` is only faded (opacity 0, transformed), so a Home row keeps a position while another screen or a sheet is in front. HJ popped at that position; HL's guard (`getClientRects`) could not tell the difference.
**Built:** `isOnScreen(node)` - the node's screen is the active one, it is inside the viewport, and `elementFromPoint` at its centre lands on it (nothing in front). Daily pops are queued (`pendingPops`) and shown on their own row when it is visible (checked every 0.7 s while any are waiting, and on each Home render); on the weekly side of the card they rise from the card. Quest celebrations and coach pops use the same check. Tested in a browser: inactive screen false, active true, covered by a sheet false.

---

## HL. Quest celebrations and a findable flip button - BUILT 2026-11-21 (personal account)

**Owner test of HK (23:50):** the flip worked (**HK-T1 passed**). Findings: (1) the flip button should be top right of the card in a distinct colour; (2) he completed the macros, weigh-in and calorie quests and only saw "+30 +30 +50" - on the **Training tab** - with nothing saying which quest or where the points came from. Wanted: a small animation like "Streak in the making" naming the achievement and the points, with **Nice** and **Share**.
**Cause of (2):** the Home card also renders when another tab is open; the HK pops were anchored to the hidden card and showed over the Training tab, as bare numbers.
**Built:** (1) "⇄ Weekly" / "⇄ Today" - a lime outlined pill in the card header, top right, on both faces. (2) `showQuestCheer`: dark overlay with confetti, "Weekly quest complete", a lime ✓ badge, a headline per quest (On target, Fuel tracked, Steady on the scale, Every session done, Streak kept alive, Record breaker, Progress captured, Checked in, New training buddy; coach: Lightning reviewer, Always in touch, Week ahead, planned), one line on what was achieved, the quest name, "+N points" pop, **Share** (1080x1920 story image, share sheet or download) and **Nice**. Paid quests are queued on the phone and shown one after another, only when Home is on screen and the app is visible. Point pops (daily tasks) no longer show when their row is not on screen. Screenshot checked.
**Not done:** the coach "trainees kept their streak" (10 each) has no celebration - it pays per trainee; a level-up animation is still to come (DESIGN_ASSETS).

---

## HK. Weekly quests, coach points and the flip card - BUILT 2026-11-21 (spec confirmed by the owner 22:05)

**Owner answers:** trainee weekly quests: all workouts done, macros 5 days, weigh in 5 days, weekly check-in photo, make a friend, attend a coach call, meet the weekly calorie goal ±10%, maintain your streak (+ the existing Personal Bests 3). Coach weekly quests: review within 24 h, all calls arranged, all sessions assigned, trainee did not break their streak (per trainee). Coaches earn **per real action** (nothing for a task that is "done" because nothing was waiting): review a session 5 · assign a session 2 · answer a counter-offer 3 · arrange a call 3 · set calorie goals 2 · Stripe payout setup 20 once · check Open goals 1. Points: "by the end of a successful week the trainee should level up from 1 to 2"; a successful week = every daily task on 5+ days and about two-thirds of the weekly quests. Where: on Home, **in the same card as the daily tasks** - when all daily tasks are done the card **flips sideways** to reveal the weekly quests; a small discreet flip button switches between daily and weekly at any time.
**Conflict found and settled:** the daily points chosen (23 a full day + 10 bonus) reach 50 exp on day 2, so the owner chose to make **level 2 = one good week: 375 exp** (built in HJ), keeping the 125% rule.
**Quest points (confirmed):** big 50 - all workouts done, calorie goal ±10%, streak kept; medium 30 - macros 5 days, weigh 5 days, Personal Bests 3 (raised from 10); small 20 - check-in photo, coach call, make a friend. All = 300. Good week ≈ 190 daily + ≈ 200 quests ≈ 390 → level 2. Coach: review within 24 h 50, all calls arranged 30, all sessions assigned 30, each trainee who kept their streak 10.
**Built 2026-11-21 (after "I confirm"):** server `weekly_quests_sync()` (`migrations_weekly_quests.sql`) works out every quest for the caller from existing data, pays complete ones once per week (ref `quest:<key>:<user>:<week>`; coach streak quest per trainee) and returns the list; `_pb_quest_step` now pays 30; coach action points by triggers on reviews, assigned_workouts (only when the coach assigns), offers (counter answered), call_proposals (accepted), macro_goals (set by the coach), coach_stripe_accounts (ready, once), profiles.last_market_at (once a day) - each through `_award_points`, which catches its own errors (rule 7). Tested in a rolled-back transaction on real accounts: trainee 9 quests with sensible progress (e.g. workouts 1 of 2, PB 2 of 3, calories "Average 1455 of 1600 kcal"), coach 4 quests (review24 and assign_all complete and paid in the test, then rolled back). App: the Home "Today" card is now two faces in a 3D flip (`mountQuestFlip`); "⇄ Weekly quests" / "⇄ Today's tasks" at the bottom; flips by itself once when the day is complete; side remembered per day; a just-paid quest pops "+N points · weekly quest"; coaches get a pop on Home for each point earned since they last looked (`showNewCoachPoints`). Screenshot of the weekly face checked (dark theme).
**Found while building:** "Keep your streak" and "Do every workout this week" are the same condition today - a streak week is one where every assigned workout is done (`compute_week_streak`) - so both complete together (100 points). Built as confirmed; flagged to the owner.
**Definitions (as built):** calorie goal = the average of the days logged this week within ±10% of the coach's kcal, with at least 5 days logged; streak = this week counts towards the weekly streak; make a friend = a new confirmed connection this week; coach call = a call arranged for this week whose time has passed (attendance is not recorded today).

---

## HJ. Daily task points and the "+N points" pop - BUILT 2026-11-21 (personal account)

**Owner request:** every completed daily task shows a short animation with the points earned; then the interview (HK). **Owner's numbers:** Open Formtrace 1 · Slept 8 hours 2 · See today's calorie budget 2 · Weigh yourself 3 · Log yesterday's macros 5 · Workout today 10 (rest day or week already complete 3); the 10-point all-done bonus (HH) stays.
**Built:** `claim_daily_task(task, day)` (`migrations_daily_task_points.sql`): once per task per local day (workout and rest share one reference), today only; server checks weigh (today's weight), macros (yesterday's log) and workout (a set submitted today); sleep, budget, opening the app and rest day cannot be checked. App (`claimDailyTaskPoints`): after the Home checklist renders, each done task not yet claimed today is claimed; a paid one shows a lime **"+N points"** chip rising from its row (1.5 s, staggered, success sound; a fade only with reduced motion). Level 2 now needs **375 exp** (owner: level 2 = one good week): 375, 469, 1,055, 2,374 ...
**Not done:** coach points and weekly quests (HK). Tasks already done before this update are claimed the first time Home opens today.

---

## HI. Levels and the Shop - BUILT 2026-11-20 (personal account)

**Owner request 23:48:** the Home page is overloaded, so no quest card there (answer to my suggestion after "where is the weekly quest" - it was only visible as the after-PB animation and in Profile → Points once points existed). Instead, in Profile: a bar under the profile photo showing how far to the next level - start at level 1, 50 exp to level 2, one exp per point earned (points can be spent, exp cannot), each level needs 125% of the exp of all previous levels; and a Shop button aligned with the photo on the right, showing the points balance and items to buy with points.
**Reading of the rule (to confirm with the owner):** "125% of all previous levels" taken literally = 1.25 x the sum of all earlier level requirements: 50, 63, 141, 318, 715, 1,609, 3,620 ... (about x2.25 per level, so level 6 needs about 1,290 exp in total). The other reading, 125% of the previous level alone (50, 63, 78, 98, 122 ...), is a one-line change in `levelReqs`.
**Built (index.html):** exp = sum of positive `points_ledger` rows (computed in the app, no table); `#pf-level` under the profile header: "Level N", lime bar, "x exp to level N+1", "into / need exp". **🛍 Shop** button on the right of the profile header opens a sheet: balance, items (icon, name, description, price button - greyed when you cannot afford it), confirm "Buy X? n points will be taken" -> `buy_shop_item`. Empty state "Nothing in the shop yet". The Points card copy now mentions the Shop and exp.
**Server (`migrations_shop_levels.sql`):** `shop_items` (catalogue; users read active items only, write nothing), `shop_purchases` (own rows), `buy_shop_item(item)` - checks the balance under a per-person lock, writes the purchase and a negative points row (ref `shop:<purchase>`). Spending lowers the balance only; exp counts only positive rows.
**Not done:** what the items are and what a purchase does (owner to decide - nothing is stocked); a level-up animation (DESIGN_ASSETS row).

---

## HH. Calorie budget card and daily-checklist bonus - BUILT 2026-11-20 (personal account)

**Owner request:** the Home task "See today's calorie budget" completed instantly on tap; it should show the calories and protein the coach recommended with a "Got it" button that completes it, and the budget stays visible on the row. Completing all the daily tasks pays 10 bonus points.
**Built (index.html):** the row reads "tap to see what your coach set" until seen; tapping opens a card - "Today's budget · Set by your coach", a 🔥 kcal tile and a 🥩 protein tile (whichever the coach set), a line pointing to "Log yesterday's macros" - and **Got it** ticks the task; the row then shows "2,200 kcal · 150 g protein". When the list reaches Day complete, the app calls `claim_daily_bonus(today)`; if paid, the Day complete overlay shows "+10 points · daily bonus" (points join the GZ ledger and the Profile balance).
**Server (`migrations_daily_bonus.sql`):** pays once per person per local day (unique ref `daily:all:<user>:<day>`); refuses any day but today in the trainee's time zone; and requires today's weight and yesterday's macros in the logs (the tasks the server can see - sleep, budget and rest day are ticked on the phone only, so they cannot be verified). Not yet tested on the database: my rolled-back test call timed out waiting for an approval in the Supabase connector.
**Design:** two L2 rows added to DESIGN_ASSETS (budget card icons, bonus badge).

---

## HG. Retained notes and numeric More reps / More weight - BUILT 2026-11-20 (personal account)

**Owner request:** (1) a checkbox on a coach's set note: "Retain note when trainee performs this exercise again"; (2) when the coach taps More weight / More reps, let them say how many kg / reps, and make those numbers the default the next time the trainee performs the exercise.
**Found before building:** since EZ-6 every set note was already kept in the exercise's note history and shown each time the trainee does it. So the checkbox is **ticked by default** (today's behaviour); unticking keeps the note on that set's review only. *Owner may prefer unticked by default - one-line change.*
**Built:** (1) checkbox under the set note -> `retain:false` in the review entry; `exercise_notes()` leaves such comments out of the history (needs `migrations_note_retain.sql`; checked with a rolled-back test: filter 1). Older notes have no flag and stay. (2) On a lit directive pill a "Next time [ ] reps / kg" field appears (placeholder: this set's reps + 1 / weight + 2.5) -> `next_reps` / `next_weight_kg` in the entry. Trainee side (`loadCoachTargets`): the newest sent, not-withdrawn review with numbers for that exercise (any workout, matched by name and set number), until the trainee has performed the exercise since; then the set rows, the recorder subtitle and the result screen show the coach's target ("(coach)"), the exercise card shows "Your coach's targets for today: Set 1: 12 reps @ 25 kg", and the weight field is pre-filled with the coach's kg (ahead of last time's - GY), with "Your coach's target: X kg · Last time: ...". Without numbers, the old "Aim for more reps / more weight" reminder stays.
**Not done:** targets are per set number - a set the coach gave no number keeps the workout's own target.

---

## HF. Move the clip back or forward during a voice-over - BUILT 2026-11-20 (personal account)

**Owner request:** coaches could not move the video back or forward while recording a voice-over, so if they paused late they missed the moment.
**Built (index.html):** while recording, under the drawing tools: **⏪ 2 s**, a **position slider** (lime) and **2 s ⏩**. Works while the video plays or is paused. Each move is a new telestration mark `{t,kind:"seek",vt}` on the audio clock (slider drags throttled to about 8 marks a second), so the trainee's replay jumps exactly where the coach did. `teleVideoTime` rewritten as "video was at v0 at audio time a0", which gives the same result as before for pause/resume-only marks (checked) and handles seeks; the player now follows a jump within a frame (not up to 0.8 s) and restarts a clip that had reached its end when the coach went back. The "drawn by your coach" label shows only when there are drawings. No SQL.
**Not done:** a phone/browser that still runs the old app version replays a voice-over with seeks without the jumps until it updates (service worker refresh).

---

## HE. Sideways scrolling no longer switches tabs - BUILT 2026-11-20 (personal account)

**Owner report:** scrolling sideways through the macros dashboard in the Training tab switched to the Goal tab. **Cause:** the tab swipe (CR-5) skipped only a fixed list of known rows (`.mg-bar`, `.hm-row`, `.wk-slots`, `.strip`); the dashboard charts and check-in strips (`overflow-x:auto` boxes) were not on it. **Built:** the swipe is skipped when the touch starts inside any element that actually scrolls sideways (wider content than its box, overflow-x auto/scroll) - covers rows added later too. A swipe on the non-scrolling parts of the screen still changes tab. No SQL.

---

## HD. Pose lines missing after the phone was locked - BUILT 2026-11-20 (personal account)

**Owner report (follow-up to HC), phone:** locked the phone for about 30 minutes mid-workout; on return the camera worked but the pose lines never appeared, however often Lines was toggled - only an app restart fixed it.
**Diagnosis:** no error reached Client errors for that time, so `detectForVideo` was not throwing - it returned no figure silently (most likely the GPU context under the pose engine was dropped while the phone slept). The existing recovery (AH: rebuild after 15 failed detects) only counts throws, so it never fired; the Lines button only hid/showed drawing.
**Built (index.html):** (1) returning to the app after **20 s or more** in the background marks the pose engine stale; the camera loop rebuilds it on the next frame, and a camera track that ended while locked is restarted; (2) turning **Lines on** when no figure has been seen for 3 s rebuilds the engine ("Restarting the pose lines…"). No SQL. Not verified on a phone (cannot reproduce here) - HD-T1.

---

## HC. A workout left in the middle stands out and appears on Home - BUILT 2026-11-20 (personal account)

**Owner report 20:27:** he restarted the app (because the pose **lines were not showing on the camera** - *ask him about that later*, GA) and got a scare that his recorded videos and sets were lost; asked that a workout left in the middle stands out and appears on the homepage as an unfinished workout. **Finding:** nothing was lost - recorded sets are saved to the server as a draft after every set (`assigned_workouts.draft`); his "Lower Body" had 8 sets saved at 20:28. The app just never said so. Also found: older abandoned drafts from July - September on the same account.
**Built (index.html):** **Home** - a lime-bordered **"Unfinished workout"** card above the daily checklist: name, "N of M sets recorded and saved", **Continue** (opens the workout); only drafts saved in the **last 7 days**, newest first, at most 2. **Start a session** list - unfinished workouts first, lime border, "Unfinished · N of M sets saved - tap to continue". **Reopening** a workout with saved sets - toast "Welcome back - your N recorded sets are saved". Counts: sets with a result in the draft / sets in the workout. No SQL. Not done: clearing very old drafts (they stay on their workouts; Home ignores them).
**Open (owner, to ask):** the camera's pose lines not showing before the restart - device, screen, Lines on or off.

---

## HB. Automatic form match no longer shown - DONE 2026-11-20 (personal account)

**Owner:** "The form match information after a video is submitted is too technical and often wrong. Do not present this to the trainee or coach. We keep it to improve our Formtrace later." **Done (index.html):** a switch `SHOW_FORM_MATCH = false` hides the "Form match x% · at the turnaround y% · right knee 62° more open ..." line on the trainee's **Set complete** screen and the "🤖 ... auto-compared to your reference" line on the coach's review. The comparison is **still computed and saved** with every set (`r.form` in the submission), so nothing is lost for later training. Two related coach notes reworded so they no longer promise comparisons: "record one in your library so Formtrace can learn this exercise" and "Pose tracked on only x% of this set - the rep count may be unreliable here". Not changed: rep counting, the pose overlay ("Lines") and personal bests. No SQL.

---

## HA. One points reward system for daily, weekly and monthly quests (owner, 2026-11-20) - not started

**Owner:** "10 points for now but add to product log to work on a point reward system that combines the daily quests and weekly/monthly quests." **To design:** one table of point values for daily tasks (FL, the Home checklist), weekly quests (GZ is the first) and monthly quests; balance so a normal active week earns a predictable amount; caps per period; anti-gaming (self-reported numbers such as corrected reps); what points buy (FS shop) and whether any of it becomes money owed (credit -> DP liability). Builds on the `points_ledger` from GZ (one currency, server-written, unique reference per award).

---

## GZ. Weekly quest "Personal Bests this week" and the points ledger - BUILT 2026-11-20, SQL run ✓ (personal account)

**Owner:** when a set becomes a personal best (including after correcting reps / weight), (1) an animation shows the weekly quest going from x to x+1, "Personal Bests this week"; at 3 the quest completes with an extra animation and the trainee is rewarded points - make the point collection available now and plan the animations for openart; (2) the points are added to the trainee's balance. **Owner decisions:** **10 points** for the quest (for now - see HA); a **first record** of an exercise counts as a personal best; the week resets **Monday 00:00 in the trainee's time zone**.
**SQL - `supabase/migrations_points_pb_quest.sql`:** `points_ledger` (signed amounts, reason, **unique ref** per award; RLS: read own; no client writes) and `pb_events` (every personal best, with its quest week; read own). `_pb_quest_step` (internal, revoked from public / anon / authenticated) records the event, counts this week's personal bests and on the **3rd** pays 10 points once per week (`quest:pb3:<user>:<week>`); `recompute_personal_best` (existing, called after each set) now returns `quest: {name, before, after, goal, completed, points, balance}` - the quest step is wrapped so a failure never stops the personal best (rule 7). **Status:** applying it through Supabase MCP stopped at an approval prompt that got no answer (~18:5x); the owner then **ran it in the SQL editor at 18:57 with the expected `2 | 2 | true | true`** (re-checked by Claude: also `recompute_personal_best` contains the quest step). Rolled-back test as Alex Stinson: three first records -> quest 0->1 ... 2->3, **completed, +10 points, balance 10**.
**App (index.html):** after "New personal best" a **quest card** slides in above the tab bar: "Weekly quest - Personal Bests this week", a bar and count going from x to x+1 of 3; on completion a second step: **"Quest complete - +10 points - balance N"** with a spark burst, vibration and the unlock sound; reduced-motion users get no motion; tap to close; nothing shows once the week's quest is done. **Profile** shows a **Points** card (balance + last 3 awards) when the trainee has any. Code placeholders for the openart animations (design-assets rows added). Rendered in a test page (progress and complete states, no script errors). Before the SQL is applied the app simply shows no quest card and no points card.
**Gaming note:** reps / weight are self-reported and corrected reps count, so a trainee can raise a personal best by hand; the weekly cap (one award per week) limits it to 10 points a week - to revisit in HA.

---

## GY. Weight used: pre-filled with last time's weight - BUILT 2026-11-20 (personal account)

**Owner:** on the "Weight used" field, instead of only showing "Last time: 5 kg · Mon 2 Nov", also pre-fill the field with 5 kg. **Built (index.html, set complete screen):** when `lastWeightFor` finds an earlier weight for the exercise, the field is filled with it and saved to the workout draft like a typed value - **only** if this set has no weight yet, the trainee has not started typing, and last time was above 0 (bodyweight stays blank, as the label asks). The "Last time" hint stays. The trainee can change or clear it. No SQL. Not verified on a phone (GY-T1).

---

## GX. Rest timer: flash on an early record, then skip or extend the break - BUILT 2026-11-20 (personal account)

**Owner:** "When a trainee tries to record an exercise before break time is over, make the timer flash two times to draw attention. Then if the trainee clicks it it will say 'Break ends in X' and two buttons giving them the option to skip break or add 30 seconds."
**Built (index.html, EU / GN rest timer):** tapping **Record** (or the next exercise) during the break now **flashes the rest pill twice** (scale + lime ring, `rtflash`, 2 x 0.38 s) with a short vibration, instead of the "Take a break" message (the message stays as the fallback when the pill is not on screen). Tapping the pill opens a dialog **"Break ends in m:ss"** (counting down live) with **Add 30 seconds** (moves the end 30 s later; the ring re-scales), **Skip break** (ends the rest at once, quietly - no rest-over sound - and says "Break skipped - on to your next set") and **Keep resting**; the dialog closes by itself when the break ends. Verified in a test page: pill appears and blocks, flash runs twice, dialog text, +30 s exactly, skip clears the block, pill and dialog, no script errors. Not verified on a phone (GX-T1). No SQL.

---

## GW. Morning summary on quiet days; push follows the signed-in account on a shared phone - BUILT 2026-11-20 (personal account)

**Owner decisions 14:29:** "Morning summary should arrive on quiet days. Shared phones should receive push notifications for whichever account is currently signed in."
**1. Morning summary - a real bug, not a quiet-day rule.** `compose_daily_digest` already writes a message for quiet days ("Rest day today", "Good morning, coach - no reviews waiting"), but the 08:00 runs of `send_daily_digests` **failed every day**: `column reference "kcal" is ambiguous` (a variable and `logs.kcal` in one query); the error rolled back the whole run, so **no summary has ever been sent or logged** (`daily_digest_log` empty; cron shows 08:00-08:45 failed, other runs "succeeded" because nobody was at 08:00). **Fix** `supabase/migrations_digest_fix.sql` (applied via Supabase MCP, journal run ✓): the logs columns are qualified; `send_daily_digests` now catches each person's error separately (rule 7) and is revoked from `public, anon, authenticated`. Check: fixed 1, guard 1; composing today returns "Rest day today - Log yesterday's food and weigh in this morning." for Alex Stinson and "7 reviews waiting" for Harvey Specter. First real run: tomorrow 08:00 Dublin time. Note: a coach only gets it once the coach's phone has push on (Harvey Specter has no subscription).
**2. Shared phone (index.html).** On sign-in, `ensurePushDefault` now always re-attaches the phone's push connection to the signed-in account (it skipped this when the browser already had a subscription, so it stayed with the previous account); **Sign out** (Profile and the coach-gate screen) first removes this phone from the account's push list (`pushDetachDevice` - the browser keeps its permission), so a signed-out account gets nothing on that phone. An account that switched push off keeps it off. Not done: the switch-on "test buzz" still shows locally (GV follow-up).

---

## GV. Push notifications not arriving on the owner's phone - diagnosis (2026-11-20, personal account)

**Owner report 14:11 (screenshot: Profile -> Notifications, push and every kind switched on).** **Findings (Supabase, read 14:12):** (1) **nothing has been queued since 2026-11-13 15:23** - `push_outbox` newest row is the GQ review push; there has been no app activity since (last submission / review 13 Nov, last offer 4 Nov), and the 08:00 morning summary has never produced a push row (the digest job runs every 15 min and succeeds, so it appears to have had nothing to report); (2) **only one account has a push subscription: Alex Stinson** (2 phone endpoints, 4 and 6 Nov) - no coach account has one; a phone switching accounts keeps one browser endpoint, and `pushSubscribe` upserts it on the endpoint, so the subscription follows whoever turned push on last; (3) the "test buzz" on switching push on is shown **locally** by the app, so it does not prove the server path; (4) database permissions on `push_subscriptions` unchanged (own rows), no client errors about push in 8 days. **Server test:** a `push_outbox` row (id 83) to Alex Stinson at 14:12:55 was sent at 14:12:56 with no error (accepted by Google's push service). **Result 14:27 (owner):** the phone is signed in as Alex Stinson and the server test **arrived** - silently, as the phone was on silent mode. **Conclusion: no fault.** Push works end to end; no notifications came because nothing happened in the app since 13 Nov. Kept as follow-ups (not started): the switch-on "test buzz" should go through the server so it proves the real path; a phone shared by two accounts keeps one push connection (it follows whoever switched push on last) - worth handling before coaches and trainees share devices; check why the morning summary sends nothing on quiet days (by design or not).

---

## GU. Explore the goal-gradient effect and how to use it (owner, 2026-11-14) - not started

**Owner:** "Explore the goal-gradient effect and how we can use it to our advantage." **The effect:** people speed up their effort as they get closer to a goal (Hull's goal-gradient hypothesis; Kivetz, Urminsky & Zheng 2006 - coffee-card members bought faster as they neared the free coffee, and a 12-stamp card with 2 stamps pre-filled was completed faster than a 10-stamp blank card: the *illusion of progress*). The flip side: effort tends to sag in the middle of a long goal and drop after a reward is reached.
**Where it could apply in Formtrace (ideas to assess, nothing decided):**
- **Weekly sessions:** the Training card already says "0 of 4 done - 2 left" (GK); show the remaining distance more strongly as the week nears its end ("1 session left this week").
- **The goal as a whole:** a visible progress line towards the goal's end date / target; break long goals into sub-milestones (weeks, a mid-goal check-in) so there is always a near target - counters the middle slump.
- **Endowed progress:** count something already done at the start (e.g. the first check-in or the accepted offer as step 1 of N) so no one starts at zero.
- **Quests, points, achievements (FS / FL):** show "x of y" towards the next reward; make the next reward always close.
- **Coaches:** progress towards payouts, reviews this week, profile completeness (the coach checklist already does part of this).
- **After a goal ends:** offer the next goal or renewal at the moment of completion, before motivation drops.
**To decide:** which 2-3 places first, and how to measure it (e.g. sessions completed in the last 2 days of a week, goal completion rate, drop-off by week). **Care:** no artificial urgency that misleads, and no pressure that conflicts with rest days or safety.

---

## GT. Zoom in / out on the video during a voice-over - BUILT 2026-11-13 (personal account)

**Owner:** "Zoom in zoom out functionality for coach on the video during voice over." **Owner decisions (15:5x):** the zoom is **replayed** for the trainee at the same moments; control is **pinch only** (no buttons).
**Built (index.html, CL telestration):** the video sits in a zoom layer (`.tele-zoom`, translate + scale, origin top-left) in both the recording frame and the playback player; the drawing layer stays on top, unscaled. While recording: **two fingers pinch to zoom (1x - 4x) and drag to move around**, the point under the fingers stays under them; **one finger draws** as before; a second finger cancels the stroke the first one started and no drawing starts until all fingers are lifted; pinching back to 1x returns to the full picture. Each change is a mark `{t, kind:"zoom", s, u, v}` (scale + the picture point at the centre of the frame, at most every 80 ms, plus one when the fingers lift), so it does not depend on the frame's size; zoom resets at the start and end of each recording. `telePicRect` takes the zoom out and puts it back, so **drawings stay on the body whether drawn zoomed or not**. Playback: `teleZoomAt` + `teleZoomSet` apply the zoom on the audio clock every frame (`requestAnimationFrame` while playing, short transition), drawings drawn every frame instead of every 0.8 s. Verified headless: a 2.5x zoom recorded in a 360 x 280 frame replays in a 300 px player with the same picture point at the centre, and a mark drawn at the zoomed centre lands at the player's centre. **Not verified:** the touch gesture itself on a phone (GT-T1). Not done: zoom before recording starts (only while recording, so it can be replayed); mouse-wheel zoom on desktop; older voice-overs have no zoom. No SQL.

---

## GQ. The review notification opens the reviewed workout (owner, 2026-11-13) - BUILT 2026-11-13

**BUILT 2026-11-13 (personal account) together with GR and GS - `supabase/migrations_review_send_withdraw.sql`, applied via Supabase MCP (journal run ✓: 2 | 0 | 2 | 1 | 1; anon cannot call `send_review`).**
**Done:** `push_on_review` (and a re-send) links to `/#review=<assigned workout id>`; the app's notification routes (cold start, `hashchange`, the GO service-worker message) accept that link (validated as a UUID), go to the trainee's Training tab first (so Back works) and open that workout's review read-only - which also clears the unseen badge. Old pushes already delivered still open the Training tab. Not done: the same idea for offer / payment pushes.

**Owner:** "When pressing the notification as a trainee that a review is sent to me I go to the Training tab. I want to go directly into the workout reviewed." **Today:** `push_on_review` (migrations_push.sql) sends `url = '/#trainee-home'` for every review, so the app opens the trainee's Training tab. **To build:** put the reviewed workout in the link (e.g. `/#workout=<assigned_id>`, from `submissions.assigned_id`), teach the app's notification router (GO: the service worker posts the URL to an open app) to open that workout's screen with its review, and fall back to the Training tab if the workout is gone or belongs to another account. Same idea could later serve other pushes (offer, payment). SQL: one `create or replace function public.push_on_review` (journal it); app: router case. Test: tap the push with the app closed and with it open.

---

## GR. A review reaches the trainee only when the coach confirms it (owner, 2026-11-13) - BUILT 2026-11-13

**BUILT 2026-11-13 (personal account) together with GR and GS - `supabase/migrations_review_send_withdraw.sql`, applied via Supabase MCP (journal run ✓: 2 | 0 | 2 | 1 | 1; anon cannot call `send_review`).**
**Done:** **Send review** now first shows **"Send this review to <name>?"** with a summary (sets tagged out of total, notes, voice-overs, videos, overall feedback yes / no, "you can withdraw it for an hour") - **Send review** / **Keep editing**; the old separate "Send without tagging?" question is folded into the same dialog ("Send anyway"). The coach's direct insert policy on `reviews` is **dropped**: a review can only be written by `send_review(submission, overall, per_set)` (security definer: coach of that goal, workout `submitted`), which also marks the workout reviewed and fires the push - one server step instead of the old insert + `mark_reviewed`. Rolled-back test: send works, same row reused on re-send. Note: a phone still running the previous app version gets an error on Send review until it reloads. Not done: an autosaved draft while reviewing (leaving still loses unsent work - the existing "Leave this review?" warning stays).

**Owner:** "If a coach closes the app or stops reviewing without submitting the review we shouldn't send it to the trainee. Coach confirmation necessary." **What the code does today (read 2026-11-13):** the `reviews` row - and with it the trainee's push (`push_on_review`) and unseen badge (`mark_reviewed`) - is written **only** by the **Send review** button; tags, comments and voice-overs live in memory (`reviewState`) until then. So leaving mid-review should not send anything - **to confirm with the owner whether he saw a review arrive that was never sent** (if so, find the path). Two gaps found while reading: (1) **Send review** goes straight through (the only question is "Send without tagging?" when nothing is tagged) - no "Send this review to <trainee>?" confirmation; (2) leaving the review screen **loses** everything recorded so far (voice-overs are uploaded but only referenced from memory), which links to GS. **To build:** a confirmation step on Send review (summary: sets tagged, voice-overs, overall note -> **Send to <name>** / Keep editing); a server-side guard so nothing reaches the trainee without that explicit send; optionally a saved draft so leaving does not lose the work (shared with GS).

---

## GS. Coaches can withdraw a workout review within an hour (owner, 2026-11-13) - BUILT 2026-11-13

**BUILT 2026-11-13 (personal account) together with GR and GS - `supabase/migrations_review_send_withdraw.sql`, applied via Supabase MCP (journal run ✓: 2 | 0 | 2 | 1 | 1; anon cannot call `send_review`).**
**Done:** `reviews.sent_at` (back-filled from `created_at`) and `reviews.withdrawn_at`. On the coach's sent review (read-only view) a **Withdraw this review** button shows while less than an hour has passed since `sent_at` ("possible for N more min"); confirm -> `withdraw_review(review)` (coach of that review, not already withdrawn, within the hour) marks it withdrawn and puts the workout back to `submitted` with the trainee's unseen badge cleared. The trainee no longer sees it (select policy: trainee rows need `withdrawn_at is null`; `exercise_notes` skips withdrawn reviews). Opening the workout again pre-fills every set's tags, directives, notes, feedback videos, voice-overs + drawings and the overall feedback; the coach keeps or replaces each and sends; `send_review` updates the **same row** (`withdrawn_at` cleared, `sent_at` = now - the hour restarts) and pushes again. Rolled-back test: withdraw -> submitted; send -> reviewed, same row, row count unchanged, push link `/#review=...`. Not done: other server summaries that count reviews (fast-reviewer badge, daily digest, coach profile) still count a withdrawn row for the minutes it is withdrawn.

**Owner:** "Give coaches the ability to withdraw workout reviews within an hour of submission. When they do so each set review should still be available for reuse unless the coach replaces them. Withdrawing a workout review shouldn't lose all notes and videos recorded by the coach." **To design:** a **Withdraw review** button on the coach's sent review for 60 minutes after `reviews.created_at` (server-checked, `security definer`, coach of that review only); withdrawing hides the review from the trainee (row kept with `withdrawn_at`, or moved to a draft) and resets the workout to "awaiting review" (`mark_reviewed` undone, unseen badge cleared); the coach reopens it with **every set's tags, comments, voice-overs + drawings and coach grades pre-filled** and can keep or replace each one before sending again (GR's confirmation applies). **Owner decisions 2026-11-13 15:49:** (1) the trainee gets **no** message when a review is withdrawn (the original push stays as it was); (2) achievements / stats that counted the review are **not** rolled back; (3) the one-hour window **restarts** each time the review is sent again. Needs a migration (journal it) and RLS/grant care per the security rules; ties into EZ-6 / 6b (exercise notes) so withdrawn notes do not show as "latest" meanwhile.

---

## GP. Voice-over drawings replay in the wrong place - FIXED 2026-11-13 (personal account)

**Owner report 2026-11-13:** "The voice-over's drawings do not show in the same positions during playback as when they were drawn." **Finding (CL telestration):** stroke points were normalised to the **box** around the video, and the two boxes differ: drawing happens in a fixed-height box with `object-fit: contain` (black bars beside a portrait clip), playback in a box of at most 240 px with `object-fit: cover` (picture cropped and scaled differently). The same 0-1 numbers therefore pointed at different parts of the picture. Measured with a portrait test clip in both layouts: a mark drawn at 25 % / 30 % of the picture replayed at (117, 72) px instead of (49, 216) px.
**Fix (index.html):** `telePicRect(box, video)` works out where the picture actually is inside its box (object-fit, intrinsic size, the saved 90 / 270 rotation); new strokes carry `f: 1` and store points relative to the **picture**; `teleDraw` maps them back through the picture rectangle at playback (and live while drawing). Verified in a headless browser with the same test clip: the replayed point lands exactly on the drawn spot. **Old voice-overs** (strokes without `f`) keep the old box mapping, so their drawings may still be off - re-recording fixes them. No SQL.
Seen on the way, not changed: on playback a portrait clip is shown cropped (cover, max 240 px), so a drawing near the bottom of the picture can fall outside the visible part - candidate for GA (camera / player rework).
**GP-2 regression, 2026-11-13 16:00 (owner): after the fix, drawings did not show at all on playback.** Cause (reproduced in a headless browser): the playback frame had only `max-height: 240px`, so the video element itself grew to about **900 px** tall (`height: 100%` of an auto-height frame) and overflowed; the picture rectangle GP now maps to was therefore ~900 px tall and every mark landed below the 240 px drawing layer. The old box mapping had hidden this by squashing marks into the frame. **Fix:** the frame is `width: 100%`, `max-height: 240px`, `overflow: hidden`, black, and takes the clip's own shape (`aspect-ratio` from the video, or the saved rotation's); the video uses `object-fit: contain` (the whole picture, as while drawing). Re-tested headless: portrait clip unrotated (frame 360 x 240) and rotated 90 degrees (frame 360 x 203) - all test marks at 20 / 50 / 80 % land inside and are drawn. Mistake: GP was pushed after testing the coordinate maths only, not the real player layout.

---

## GO. A tapped notification opened the wrong tab when the app was already open - FIXED 2026-11-11 (work account)

**Owner report 2026-11-11:** the GI-2 test alert ("Payout failed (test)", link `/#admin`) arrived, but tapping it opened the
**Goal** tab instead of **Review**. **Finding:** the whole path was checked and is correct - the outbox row's link is forwarded by
`push-send`, the service worker resolves it to `.../#admin`, `admin` is a valid tab, and nothing in the app redirects to Goal.
With the app already open, the service worker brought it forward and asked the browser to navigate the page
(`client.navigate`); on the owner's phone that left the app on the screen it was already on. Why the navigation did not take
effect could not be determined from the code (the worker does claim its pages) - **not guessed**. The 2026-11-10 notification
test linked to Goal, so the same failure looked like success. It affects every notification, not only admin alerts.
**Fix:** `sw.js` now sends the open app a message (`{type:"ft-nav", tab}`) and brings it forward; `index.html` listens and goes
to that tab (if the app is still starting, the tab is left in the address for the start-up code). Opening from closed is
unchanged (the link in the address). **Owner 2026-11-11: "it opened in Review tab" - the fix works on the phone** (which of the two cases - app open / app closed - was tried is to be confirmed; GO-T1 / GO-T2 in the test queue).
## GL. Training tab on the phone: the whole screen slid up; "Start a session" seemed dead - FIXED 2026-11-10 (personal account)

**Owner report 20:38, Android phone (screenshot):** after opening a Training section the whole app had moved up - the tab bar sat in the middle of the screen with black below it - and after **Start a session** the session never appeared. **Finding:** `trainingControlPanel` (GK) scrolls the tile grid into view with `element.scrollIntoView()`, which scrolls **every** scrollable ancestor - including `#phone` (`overflow:hidden`, but still scrollable by script). The app frame was left shifted, so the tab bar moved up and anything at the bottom (the session sheet, the session screen) opened below the visible area. Database / logs: `start_session` answered 200 **about 30 times in three minutes** (ten in one second at 20:37:19) - the taps reached the server; one client error "Failed to fetch" was a duplicate request cut off. Same pattern existed in two older places (`goToCalendarWeek`, the weekly-call walkthrough's calendar cell).
**Fix (index.html):** `scrollInto(el, block)` scrolls only the nearest real scroll area (`overflow-y: auto/scroll`); all three `scrollIntoView` calls replaced; a capture-phase scroll guard puts `#phone` / `#frame` / the page back to 0 if anything else ever scrolls them; `startSession` ignores repeat taps while one start is running. No SQL. **Not verified on a phone yet** - GL-T1 in the test queue. Mistake: GK was pushed without a phone check of the scroll (the gate cannot see layout).

---

## GK. The trainee's Training tab as a control panel - BUILT 2026-11-10 (owner, from user feedback); GK-2 BUILT 2026-11-22

**GK-2 (owner 2026-11-22: "Let's do GK" - the logged next step):** a small live value under each button label (`fillTileValues`): **Calendar** "2 sessions left this week" / "2 done this week ✓" / "Nothing this week yet"; **Weight** "82.4 kg · today"; **Macros** "1,450 kcal · 120 g protein · yesterday"; **Check-ins** "Last photo 22 Nov"; **Personal bests** "12 records · latest Squat"; **Measurements** "Last 15 Nov"; **Calls** "Next Tue 18:30" / "Proposal waiting" / "None arranged"; **Progress** "n days logged". Each value is fetched on its own and fails quietly (the label alone). No SQL.
**Fix 20:26 (owner screenshot: the right column pushed off the screen):** my mistake - the grid used `1fr 1fr`, so a long value ("8 records · latest Bulgarian Split Sq") widened its column. Now `minmax(0,1fr)` columns, tiles clip, labels and values end in "…"; values shortened ("1,490 kcal · today", "8 records · 20 Nov"). Rendered and checked at phone width. **Still open from GK's next steps:** icons from the icon family (design list), the same panel for a trainee without a coach (`renderSoloTraining`) and for the coach's view of a trainee.


**Feedback received (owner, 2026-11-10):** the trainee's Training tab is too busy - too much scrolling up and down, too much
information for a new user. **Owner's direction:** make it a control panel with buttons; **Start Session at the top and
prominent** so it is not skipped; everything else below as buttons - one for Calendar, one for Weight history, one for Macros,
etc. - all minimised until opened.
**Before:** one long scroll - the This-week card (with a small "Start a session" button), the whole month calendar and its
legend, a Dashboard of five cards (macros, weight, weekly check-ins, personal bests, body measurements), call scheduling per
coach, and "Take a vacation" at the very bottom.
**Built (C, app only):** trainee view only (the coach's view of a trainee is unchanged).
- **Top:** a large full-width **Start a session** button, with this week's progress under it ("2 of 3 done", days left, bar).
  With nothing assigned it reads "No session to start yet" (disabled). A streak-at-risk warning stays above it.
- **Below:** a two-column grid of buttons - **Calendar, Weight, Macros, Check-ins, Personal bests, Measurements, Calls,
  Take a vacation / Resume training**. A trainee with no logs yet gets one **Progress** button instead of the five chart buttons.
- **Closed until tapped:** a button opens its section under the grid and is highlighted; tapping it again closes it; one
  section open at a time; the choice is kept across re-draws (changing the calendar month, logging something, switching
  Goal / Week / Day does not close it). The Goal / Week / Day switch travels with Macros and Weight. Vacation is an action:
  its button does what the old bottom button did.
- **How:** the screen is drawn exactly as before, then one last step (`trainingControlPanel`) moves each part into its
  section - nothing inside the sections changed, and if that step fails the old layout remains.
**Tests:** GK-T1..T5 in the test queue. **Possible next steps:** a small value on each button (latest weight, sessions left,
next call), icons from the icon family instead of emoji (design list), the same idea for a trainee without a coach
(`renderSoloTraining`) and for the coach's view.
## Security review 2026-11-10 (work account) - items GD to GJ

Whole-repo code review (app, store, service worker, 6 Edge Functions, 118 migrations). **The detailed findings are kept out of
this public repo** - they are in `docs/private/CODE_REVIEW_2026-11-10.md` on the work laptop (git-ignored). The items below say
what to fix. **GD, GE, GF and GG must be done before live keys (DW).** Order: GD -> GE -> GF -> GG -> GH -> GI -> GJ.
**What the review found solid:** row-level security on all 53 tables; payouts, refunds, disputes, credits and end choices are
read-only for users; profile updates limited to named harmless columns; every security-definer function sets search_path; Stripe
webhook signature checked, transfers and refunds idempotent, deposit columns frozen, 3D Secure on every payment; private video
bucket; no secrets in the history.

## GD. Lock the internal database functions - CRITICAL - DONE 2026-11-11 (lock + backstop run; owner click-through GD-T1 left)

**Finding:** most `revoke execute ... on function` statements in the migrations name only `public`. On Supabase the `anon` and
`authenticated` roles hold their own grants, so internal functions (money, notifications, digests, streak and cycle maintenance)
stay callable from outside. The owner's live check confirmed it.
**Fix (C, one migration + owner runs it):**
1. For every security-definer function in `public`: `revoke execute ... from public, anon, authenticated`.
2. `grant execute ... to authenticated` only for the functions the app calls through `rpc()` (list taken from
   `store.supabase.js` and `index.html`); nothing to `anon` unless the landing page needs it.
3. ~~Change the default privileges so new functions start locked~~ **dropped 2026-11-10:** that default can only be changed for the whole database role, and it would also strip functions created later by extensions. Instead: the CLAUDE.md rule (every revoke names all three roles), and this migration is **safe to re-run** as a safety net with its check query.
4. Defence in depth: the refund queue also checks the goal's state itself.
**SQL written and RUN ✓ 2026-11-10: `supabase/migrations_lock_internal_functions.sql`** (anon_callable 0 | internal_still_open 0 | app_functions_locked 0 - the internal functions are no longer callable from outside; owner still to click through the app as trainee and coach: GD-T1 in `docs/TEST_QUEUE.md`) - loops over every security-definer function in `public`, revokes from public / anon / authenticated, grants back to `authenticated` for the 82 functions the app calls or policies use (list built by script from `index.html`, `store.supabase.js` and the policies, including the six called through the `rpc()` helper), keeps `service_role`. Non-definer functions untouched. Expect `anon_callable 0 | internal_still_open 0 | app_functions_locked 0`. **Step 4 written and RUN ✓ 2026-11-11 (guarded 2 | open_to_users 0): `supabase/migrations_refund_queue_state_check.sql`** - `queue_refund` acts only on a goal that has ENDED and not through a dispute; `queue_end_choice` only on a goal the COACH ended; each is otherwise its current definition with one guard line (generated from the latest definition, not retyped). Expect `guarded 2 | open_to_users 0`. **Check:** the read-only query from the review (security definer, no caller check, executable by anon / authenticated) returns no
row that is not deliberately public. **Test:** every screen still loads (the gate's store check + a click-through), cron jobs still run.
**Rule for both accounts from now on:** write `from public, anon, authenticated` in every revoke.

## GE. Notifications can only come from Formtrace - CRITICAL / HIGH - DONE 2026-11-11

**Built 2026-11-10 (C):** `push-send`, `release-send` and `refund-send` require the header `x-webhook-secret` to equal the
`WEBHOOK_SECRET` Edge Function secret - **the check is off while that secret is not set**, so the roll-out cannot interrupt
notifications or payouts. `push-send` no longer trusts the request body: it takes the row id, re-reads the notification from
`push_outbox` and does not send a row twice. `sw.js` opens a notification's link only if it stays inside the app (else the app's
home). The database side (the internal notification writer) was closed by GD.
**Owner steps, in this order:** (1) redeploy the three functions (Verify JWT stays OFF); (2) Database -> Webhooks: on each of the three
webhooks add the HTTP header `x-webhook-secret` with a long random value; (3) Edge Functions -> Secrets: add `WEBHOOK_SECRET` with
the same value - this switches the check on. Steps also in `docs/PUSH_SETUP.md`.
**Owner 2026-11-10: redeployed, header added, secret set. GE-T2 checked from the laptop: `push-send` and `release-send` answer 401 with no header and with a wrong one - PASS. `refund-send` answers 404 "function not found": no function is deployed under that name - owner to check the Edge Functions list and the `payment_refunds` webhook target (another name = still the old code; not deployed = queued refunds were never sent; SQL journal has the status query).** **GE-T1 PASSED 2026-11-10 (owner): a test row inserted into `push_outbox` (id 76) arrived on the phone - the webhook header, the secret check and the outbox re-read all work end to end.** **RESOLVED 2026-11-11 (owner screenshot of the Edge Functions list): `refund-send` exists - its display name is `refund-send` but its URL is `.../functions/v1/super-api`** (Supabase's auto-generated address from when it was created; renaming a function does not change its address). The webhook picks the function from a list, so it always reached it; only C's test address was wrong. Updated a day ago (new code); tested at its real address: **401 with no header and with a wrong one - protected.** **New finding:** a seventh function, **`smooth-service`** (13 days old, 9 deployments, Verify JWT on), is not in the repo and the app never calls it - **identified 2026-11-11 (owner pasted its header): it is the ORIGINAL `push-send`** (first deployment, auto-named; the function now called `push-send` was created on 2026-11-10). **The `push_outbox` webhook was still pointing at it** - so the 2026-11-10 "GE-T1 passed" went through the OLD, unprotected code. Its sign-in check accepts any valid key, including the public one, so notifications could still be spoofed through it. **Owner 2026-11-11: webhook switched to `push-send`; test row 77 sent at 17:12 with no error - the real GE-T1 pass, through the protected function (the secret header survived the switch).** **`smooth-service` DELETED by the owner 2026-11-11 - confirmed from the laptop: its address answers 404 "function not found"; `push-send`, `release-send` and `refund-send` (`super-api`) all answer 401 without the secret. GE is complete: the deployed functions now match the repo one to one (six).** **Tests:** ~~GE-T1~~; ~~GE-T2~~ a call without the header is refused (C can check
from the laptop once the secret is set); GE-T3 a weekly release / a refund still goes out (next real one, or the sandbox).

**Finding:** the three webhook-driven Edge Functions (push-send, release-send, refund-send) run with sign-in checking off and do
not verify who is calling; the service worker opens a notification's link as given.
**Fix:** (1) a shared secret - an Edge Function secret, sent as a header by the three Database Webhooks, required by the functions
(owner: add the secret + the header in the dashboard; C: the code); (2) push-send re-reads the row from the outbox instead of trusting
the request; (3) `sw.js` opens only links inside the app, otherwise the app's home. The database side is covered by GD.
**Test:** a real notification still arrives and opens the right tab; a call without the secret is refused.

## GF. User-written text is always shown as text - HIGH - BUILT, SQL RUN 2026-11-10 (owner tests GF-T2..T4 left)

**Built 2026-11-10 (C):** (1) `toast` shows **plain text** (no message used HTML or entities - checked all 314 calls); (2) the
Instagram and Snapchat link builders **encode** the handle and both link attributes are escaped; (3) database rule
`supabase/migrations_handle_rules.sql` - what a handle may contain, on `profiles` and `handle_shares` (applies to new and changed
values; the check counts older values that would be refused); (4) the Social settings fields use the same rules before saving -
silent while typing, a hint when leaving the field (they save as you type, so half-typed values are simply held back);
(5) the workout-delete confirmation no longer double-escapes the name (EZ-2). **Checked and clean:** no raw server text is placed
into the page as HTML; the 17 local values inserted into markup are fixed wording; the video player and badge texts escape.
Raw server messages in toasts stay (they are the app's own user-facing sentences) - now harmless as plain text.
**Tests:** ~~GF-T1~~ SQL run ✓ 2026-11-10 (as expected); GF-T2 set a display name and an exercise name containing `<b>bold</b>` and a quote - they
appear literally in every message; GF-T3 Social settings: a link typed into Instagram is held back with a hint, a username saves;
GF-T4 a shared handle's Open button goes to the right profile.

**Finding:** the message bubble (`toast`) inserts HTML, and some messages contain names written by other users or raw server text;
social handles are placed in links without encoding and are not validated in the database.
**Fix (C, app + a small migration):** `toast` shows plain text (no message needs HTML); handle links are encoded and escaped;
a database rule limits what a handle may contain; unexpected server errors show a fixed sentence and log the detail to `error_log`.
Also fix the workout-delete confirmation (EZ-2), which escapes a name the dialog already shows as text.
**Test:** a display name, an exercise name and a handle containing `<b>` and quotes appear literally everywhere.

## GG. Offers and goals: only the app's own fields can be changed - HIGH - SQL RUN 2026-11-10 (17 | 3 | 7 | 5 | 0 | 2 | missing empty; owner flow tests GG-T1..T6 left)

**Written 2026-11-10 (C): `supabase/migrations_offers_goals_write_lock.sql`.** Inventory first (every write the app makes, the
store helper, every database function touching the two tables): the app inserts an offer with 17 fields and updates only
`status` / `viewed_at` / `coach_seen_at`; it inserts a goal with 7 fields and updates only `status` / `completed_at` /
`outcome` / `billing_active` / `level`; it never deletes either. **Also found: inserts were unguarded** - a goal could be created
with the deposit fields already filled (the deposit guard only fires on update).
**The migration:** (1) column-level access for signed-in users - insert and update only those columns, no delete (read from the
live tables; a missing column is reported, not fatal); (2) two guards for direct writes from the app (database functions and the
service role pass through): a new offer starts pending; only the trainee accepts, only from pending; an accepted offer's status
is frozen; a declined offer is the only other change; a new goal must match an accepted offer (same coach and trainee, created by
that trainee, one goal per offer), starts active and takes its length from the offer; a goal's status is active / completed / ended.
Price and length change only through the counter-offer functions. **Expect:** `offers_insert 17 | offers_update 3 | goals_insert 7 |
goals_update 5 | table_level_writes 0 | guards 2 | missing` empty.
**Tests (owner, GG-T1..T6 in the test queue):** post a goal, send an offer, counter and answer it, accept and pay, change level,
complete / reopen, cancel, decline, renew. **Still open (follow-up):** who may set which goal status and when (e.g. a trainee
marking a goal completed); `assigned_workouts` writes (GI).

**Finding:** either party can update any column of an offer, and insert, update or delete a goal on every column; only the deposit
columns are guarded. The price charged at checkout and the weekly payouts are read from those rows.
**Fix (C, migration - same pattern as `profiles`):** revoke update on `offers` and `engagements` from signed-in users and grant
it back only for the columns the app writes (offers: status, viewed_at, coach_seen_at; goals: status, outcome, completed_at,
billing_active, level); no deletes on goals; a check on insert that a new goal matches an accepted offer (same coach and trainee,
one goal per offer). Price and length change only through the counter-offer functions. Review who may set which status.
**Test:** every offer and goal flow end to end - post, offer, counter, accept, pay, level change, pause, complete, end early, renew.

## GH. Credit is reserved in one step - HIGH - BUILT, SQL RUN, FUNCTIONS REDEPLOYED 2026-11-10 (sandbox tests GH-T2..T5 left)

**Built 2026-11-10 (C):** `supabase/migrations_credit_reservation.sql` + `checkout-create` + `stripe-webhook`.
- **Full credit:** `pay_goal_with_credit()` - one transaction locks the trainee's credit (advisory lock per trainee), re-checks the
  balance, marks the goal paid and writes the ledger line, or changes nothing ("insufficient" -> the card pays the rest).
- **Part credit:** `reserve_credit()` when the Checkout starts - a ledger line with `reserved_until` (new column), so a second
  checkout sees the reduced balance at once; it returns what was actually set aside. `confirm_credit()` (webhook) makes it final
  when the payment lands; a checkout started before this change is still recorded as before.
- **Abandoned checkout:** the credit comes back - at once if Stripe refuses the session, otherwise when the reservation expires
  (credit checkouts now expire after 31 minutes - Stripe's minimum is 30; reservations after 40; a job every 10 minutes sweeps them).
  A retried checkout for the same goal replaces its own reservation.
- All five functions are internal (service role only; revoked from public, anon, authenticated - the GD rule).
**In the app:** while a credit checkout is open, Profile -> Credit shows a line "credit reserved while you pay for this goal".
**Order:** run the SQL first, then redeploy `checkout-create` and `stripe-webhook` (the new code calls the new functions).
**Tests (sandbox, ?stripetest=1):** ~~GH-T1~~ SQL run ✓ 2026-11-10 (1 | 6 | 0 | 1), both functions redeployed; GH-T2 part-credit checkout:
the reservation line appears, pay -> it becomes "credit used for this goal", balance correct; GH-T3 start a part-credit checkout
and abandon it -> the credit is back within ~40-50 minutes; GH-T4 full-credit goal -> paid at once, ledger line written once;
GH-T5 (the point of GH) with credit for one goal only, start checkouts for two goals -> only one gets the credit.

**Finding:** checkout reads the credit balance and spends it in separate steps, so two payments at the same moment could both use it.
**Fix (C):** one database function that locks the trainee's credit, re-checks the balance, writes the ledger line and stamps the
goal in a single transaction; `checkout-create` calls it; an abandoned part-credit checkout releases the reservation
(`checkout.session.expired` added to the webhook). **Test:** two checkouts started together - only one gets the credit.

## GI. Security hardening - MEDIUM (bundle)

**Split into four parts (2026-11-11):** GI-1 write rules (SQL) - GI-2 Stripe events - GI-3 library pin + CSP - GI-4 Edge Function errors / origin.

**GI-1 WRITTEN and RUN ✓ 2026-11-11 (1 | 1 | 1 | 4 | 1 | false): `supabase/migrations_write_rules.sql`.** Inventory first (live policies replayed from the
migrations, every write the app makes): the app writes a review once per submission, a rating once per goal, a submission per
assigned workout; **only the coach ever adds or removes assigned workouts** (trainees save a draft / mark opened; everything else
goes through database functions); the app never reads `fee_overrides` directly and never writes `streak_count`.
- **reviews:** only for a submission from one of the coach's own goals. **ratings:** only a party of the goal, about the other
  party, once it is completed or ended. **submissions:** only against the trainee's own assigned workout.
- **assigned_workouts** (the one policy "for all, either party" is replaced by four): read both; **add: the coach, as 'assigned'**;
  change: both (columns already limited to draft / opened); **remove: the coach, only a session not yet started**. New finding
  while reading: either party could delete any session - including a **submitted** one, which is the evidence the refund rules use
  ("coach unresponsive": a submitted session left unreviewed past its deadline). The app only ever removed unstarted ones.
- **fee_overrides:** readable by the coach concerned and admins. **profiles.streak_count:** no longer user-editable.
- Existing policies of those kinds are dropped by reading the live catalog (policies add up - a looser one left behind would defeat
  the new one). **Expect:** `reviews_insert 1 | ratings_insert 1 | submissions_insert 1 | assigned_policies 4 | fee_select 1 |
  streak_editable false`. **Tests:** GI1-T1..T4 in the test queue.

**GI-2 BUILT 2026-11-11 (C): `supabase/migrations_payment_failure_alerts.sql` - SQL RUN ✓ (4 | 2 | 0 | 1) + `stripe-webhook` (owner: redeploy the existing function, add 4 events in Stripe).**
- **Any payout or refund that becomes `failed` alerts the admins by push** (amount, goal, reason) - a trigger on both tables.
  Before, the row was marked failed and nobody was told.
- **A refund that fails later** (accepted by Stripe, rejected by the bank): `record_refund_failure()` marks the row failed, clears
  "received" on the goal, alerts the admins, and tells the trainee it is being sorted out. Webhook events: `refund.failed`,
  `refund.updated`, `charge.refund.updated` (status failed / canceled).
- **A payout reversed in Stripe** (`transfer.reversed`): noted on the payout, admins alerted.
- **Not handled on purpose: `checkout.session.expired`** - a restarted checkout has a second session, and releasing the credit
  reservation when the first expires would cancel the one in use; GH's 40-minute expiry already returns the credit.
**Owner steps, in order:** (1) run the SQL (expect `functions 4 | triggers 2 | open_to_users 0 | admins >= 1`); (2) redeploy
`stripe-webhook` - **update the existing function, do not create a new one**; (3) in Stripe -> Developers -> Webhooks -> the
endpoint -> add events `refund.failed`, `refund.updated`, `charge.refund.updated`, `transfer.reversed` (sandbox now; the same
list on the live endpoint at go-live, DW). **Test GI2-T1:** in the SQL editor mark one old test payout failed -> the admin gets
the push (SQL in the journal).

**GI-3 part A BUILT 2026-11-11 (C, app only): the libraries are pinned with integrity hashes.**
- **Supabase library:** was `@supabase/supabase-js@2` (floating - whatever the newest 2.x is, no check). Now
  `@2.119.0/dist/umd/supabase.js` (the version `@2` resolved to that day, so nothing changes for users) with
  `integrity="sha384-..."` and `crossorigin`. The **published** file is used, not jsDelivr's generated default (that one
  carries a banner and can change). Hash taken from jsDelivr's metadata and verified against the real bytes (219,856 bytes,
  sha256 matches). **To upgrade: change the version and the hash together.**
- **QR-code library** (cdnjs, already pinned to 1.0.0): integrity hash added (cdnjs's published sha512, verified).
- **If the Supabase file cannot load** (offline, CDN down, integrity refused) the app now shows "Formtrace could not load a
  file it needs. Check your connection and reload the page." instead of a blank screen.
- Not covered: MediaPipe is loaded as a module import (already pinned to 0.10.14; browsers have no integrity attribute for
  imports yet) and its models come from Google's storage.
**GI-3 part B (Content-Security-Policy) - next, staged:** the page's inline scripts mean the policy must allow inline script,
so its value is limiting where the page may load from and send to. It cannot be tried in report-only mode on GitHub Pages (that
needs a header), so it will ship behind a test switch (`?csp=1`) for the owner to try before it becomes the default.
**Test GI3-T1:** after the update the app opens and signs in as usual; Profile -> the QR code still appears.

- **Policies:** a review can only be written for a submission from one of the coach's own goals; a rating only by a party of that
  goal, about the other party; a submission only for the trainee's own assigned workout; review which columns of an assigned workout
  a trainee may change; `streak_count` leaves the user-editable profile columns; fee overrides readable only by the coach concerned
  and admins.
- **Supply chain:** pin the Supabase library to an exact version with an integrity hash (or host it with the app); add a
  Content-Security-Policy.
- **Stripe events:** handle a refund that fails after being sent, a reversed transfer, and an expired checkout; alert the admin on a
  failed release (no silent `failed` rows).
- **Edge Functions:** return a fixed error sentence (detail to the logs); allow only the app's origin.

**GI completed 2026-11-22 (personal account; owner: "Let's do GI then the small items"):**
- **GI-2 deployed:** the Edge Functions list showed `stripe-webhook` last deployed 2026-11-10 20:01 - before GI-2 (11-11) - so the refund-failure / reversed-transfer handlers were not live. Deployed now from the repo (version 12, same function, Verify JWT off as before). **Owner step still open:** Stripe -> Developers -> Webhooks -> the endpoint -> add `refund.failed`, `refund.updated`, `charge.refund.updated`, `transfer.reversed`.
- **GI-4 (Edge Functions):** `checkout-create` and `connect-onboard` (the two the app calls from the browser) now answer only the app's own addresses (formtrace.ie, www, the GitHub Pages address, localhost for development; more via an `ALLOWED_ORIGINS` secret) - a call from any other website is refused (403) and gets no CORS permission; headers are worked out per request. A server error now returns a fixed sentence ("Something went wrong on our side - please try again in a minute.") with the detail in the function log; messages our database functions raise on purpose (P0001, e.g. not enough credit) still pass through. Both deployed (versions 13 and 6, same functions, Verify JWT on as before) and the deployed code read back and compared. The four server-to-server functions already returned fixed texts - unchanged, not redeployed. The deployed set still equals the six folders.
- **GI-3 part B (Content-Security-Policy):** behind a test switch - open the app once with **`?csp=1`** (remembered on that phone; `?csp=0` turns it off). A meta tag added first thing in the page: scripts only from the app, jsDelivr and cdnjs (inline allowed - single-file app; WebAssembly allowed for the pose engine); data only to the app, the Supabase project (https + wss), jsDelivr and Google storage (pose models); styles / fonts from the app and Bunny Fonts; images from anywhere https; no frames, objects or foreign form posts. Anything blocked is reported to Review -> Client errors as **csp**. **When the owner has used the app with it for a day without csp errors, it becomes the default.**
**Not verified here:** the sandbox cannot reach supabase.co or the CDNs, so the live CORS answer and the CSP were not exercised - GI-T1..T3.

## GJ. Code health - DONE 2026-12-11 (parts 1-3)

**Part 1 done 2026-12-11 17:20 (personal account):**
- **Live database vs the app - all clear:** every one of the **96 RPCs** the app calls exists and `authenticated` can execute it; every one of the **46 tables** it queries exists; **no public table without row-level security**. New `tools/db-check.mjs` prints that check as one SQL query (expected four empty arrays) - run it after big SQL changes or before go-live.
- Root tidy: the duplicate `migrations_default_interval_exercise.sql` (identical to the copy in `supabase/`) removed. `check.ps1.txt` is already gone. `smoke-test.html` kept (documented backend verifier in PORT-BRIEF; excluded from the published site by `_config.yml`).
- Duplicate element ids: none left in the page; `au-toggle` appears twice only because the sign-in switch rewrites its own text (not a real duplicate).
**Part 2a done 2026-12-11 17:45 - money-rule tests:** `supabase/tests/money_rules.sql` runs the real `recompute_cycle`, `queue_refund` and `queue_weekly_releases` on made-up goals inside one transaction and rolls everything back (the two Stripe webhook triggers are switched off inside it too; checked afterwards: no test rows left, both triggers on). 17 scenario tests (weekly charge, card refund with the week in progress kept, credit-funded refund back as credit, comp goal, no second refund, active goal refused, weekly release, neutral week, release cap) + 6 read-only checks on live data. **Result: all pass except one rule finding - JU** (a week with more sessions than agreed can cost more than the weekly price; test 4 now fails on purpose until fixed). No live week has been overcharged (check 25 = 0).
**Part 2b done 2026-12-11 18:05:**
- **Live schema snapshot:** `supabase/SCHEMA_CURRENT.md` - all **62** public tables with columns (not null marked) and their row-level-security policies, generated from the live project; regenerate with `supabase/tests/schema_snapshot.sql`. RLS is on everywhere; 5 tables have no policy at all and are server-only by design (connect_tokens, daily_digest_log, legacy_auto_grades, push_outbox, storage_policy_backup). The old `schema.sql` (12 tables) stays as the original first migration.
- **Silent payment reads now report:** Supabase reads do not throw - they return `{ error }` - so a failed read next to money showed an empty history or a zero balance as if true. `payRes` / `payCatch` now send those failures to Review -> Client errors and the console: the payment tracker (goal + offer), the trainee's credit and refunds history (credits, goals, refunds) and the Home payment card. Display unchanged when reads succeed.
**Part 3 done 2026-12-11 18:15 - accessibility (GJ closed):** screens are HTML strings drawn in hundreds of places, so one pass (`a11yPass`, re-run after every change to the page via a MutationObserver, started after the module evaluates) labels what is drawn: tappable divs (all 22 back arrows, data-go tiles, coach links) get `role="button"` + `tabindex` and answer Enter / Space; icon-only buttons get a spoken name from their title or symbol plus what they change ("Increase weight", "Decrease reps", "Close", "Previous"); pictures without alt text get `alt=""`. Checked in Chromium (labels set, Enter on a tile fires it, buttons added later are labelled too). Text buttons and existing labels are left alone. Not done: a full screen-reader walk-through on a phone.

- `supabase/schema.sql` describes 12 of 53 tables and the 118 migrations have no order outside `SQL_JOURNAL.md`: number them or
  generate a current schema, so the database can be rebuilt from the repo.
- The gate proves nothing throws; add tests for the **money rules** (refund amounts, weekly releases, credit) and run the GD query
  as a standing check (fits the weekly report, GB).
- 176 empty `catch` blocks: log the ones next to payments. 14 tappable elements without a button role; few accessibility labels.
- Tidy the root: a duplicate migration file, `smoke-test.html`, `check.ps1.txt`; 6 duplicate element ids in templates.
## GC. Pull-to-refresh on phones - BUILT 2026-11-05 (owner request)

**Tests queued (owner, 2026-11-05 - not yet done):**
- **GC-T1** on Goal or Notifications, at the top, pull down: the gold arrow follows, flips past the threshold with a tiny buzz, spins on release; the list updates; the refresh sound plays (if Sounds is on).
- **GC-T2** release before the arrow flips: it slides away, no refresh.
- **GC-T3** in the workout builder, the workout player, Settings, or with a panel open: pulling down does nothing.
- **GC-T4** a sideways swipe, or a pull inside a list that is itself scrolled down, does not refresh; the back button behaves as before after a refresh.

**Owner:** refresh the app / page on phones by pulling down when the screen is scrolled to the very top. Chrome's own
pull-to-refresh was already off for the app (`overscroll-behavior: none`) and the installed app never had one. **Built (C, app
only):** at the top of a screen, pull down - a round gold arrow follows the finger, flips past the threshold (tiny buzz), and on
release spins while the screen re-draws its data (the same as opening it again, without a new back-button step), the tab badges
update, and the placeholder **refresh** sound plays (FZ). **Where:** Home, Notifications, Social, Library, Open goals, Training,
Trainees, Goal, Profile, Review. **Never:** editors and the workout builder (unsaved edits), the workout player, the recorder,
Settings, the landing page; with a panel / sheet open, a countdown running, a recording on, or a field in focus; sideways swipes and
pulls that start inside a list that is itself scrolled are ignored. Touch only (no mouse).
## GB. Weekly report by schedule - examine GitHub scheduled triggers (owner, 2026-11-04)

**Owner request:** examine using **GitHub scheduled triggers** to receive a **weekly report** of: **new users**, **money traffic**,
**fees collected**, and **users inactive for more than 3 days**.
**Notes for the examination (C):**
- **How it would work on GitHub:** a GitHub Actions workflow with `on: schedule: cron` (e.g. Mondays 07:00 UTC) runs a small
  script that reads the numbers from Supabase and emails the report (Titan SMTP, contact@formtrace.ie) to the owner. Needs
  GitHub Actions secrets for a Supabase key and the SMTP password. Private repositories get a monthly Actions allowance
  (more on GitHub Pro, FT) - a weekly run of a minute or two is far inside it. Caveats: scheduled runs can start late at busy
  times, and GitHub disables schedules in **public** repositories after 60 days without activity (another reason for FT).
- **Alternative already in place - compare before choosing:** Supabase **pg_cron** (already used: the daily 04:23 job) can call an
  Edge Function each week that builds the report and sends it with the same Titan SMTP. Everything stays in Supabase - no
  second copy of the secrets on GitHub, no key with broad database access outside Supabase, and it runs on time.
  Leaning: **pg_cron + Edge Function**, unless the owner wants the report kept in GitHub (e.g. as a weekly file or issue).
- **Report contents (to define with the owner):**
  - **New users:** sign-ups in the last 7 days by role (trainees, coaches; coach applications), with the week before for comparison.
  - **Money traffic:** deposits (count, total, by card / credit), releases to coaches, refunds (card and credit), open disputes,
    credit balance outstanding - live vs test kept apart.
  - **Fees collected:** coach commission and trainee fee (both 0 in the pilot), processing line charged vs Stripe's actual card,
    payout and Radar costs, net to Formtrace.
  - **Inactive more than 3 days:** trainees with an active goal and no submitted session, sign-in or check-in for 3+ days (and
    coaches with unreviewed sessions or unassigned trainees) - define "activity" precisely; useful for nudges (and FS quests).
- **Privacy:** the report contains personal data (names, activity) - send only to the owner / admins, keep it short (counts plus
  names where action is needed), and do not store copies outside Formtrace's systems.
- Relates to: DP admin liability numbers (`admin_liability_stats`), FR admin panel (the same numbers on screen), FS / EV nudges.
## FZ. Sound effects (owner, 2026-11-04) - PLACEHOLDERS BUILT 2026-11-05

**Owner 2026-11-05: "The sounds work" - FZ tests passed** (switches appeared once the cache cleared). Steps kept for reference:
- **FZ-T1** Settings -> Appearance shows **Sounds** and **Workout sounds** below Colorblind-safe colors; turning each on plays a sample.
- **FZ-T2** a button tap clicks softly; a confirmation with a check mark plays the two-note sound; an error (e.g. tapping a set during a rest) plays the thud.
- **FZ-T3** hands-free start: 3-2-1 ticks and "go"; the recorded set's video has **no** app sounds in it; stop plays the falling chirp after recording.
- **FZ-T4** rest timer: three quiet ticks in the last 3 seconds, a bell at the end; interval exercise: a two-tone cue at each change, before the spoken announcement; submitting the workout plays the fanfare; an achievement unlock plays the sparkle.
- **FZ-T5** with each switch off, its sounds stop (Sounds off: taps / confirmations / unlocks silent; Workout sounds off: countdown / rest / intervals / complete silent). Note how the phone's silent mode behaves.

**Built 2026-11-05 (C, app only):** one small sound engine (Web Audio, synthesised tones - no files yet, so nothing to load;
each kind is one short recipe that a designed file replaces later). **Settings -> Appearance:** two switches, **Sounds**
(taps, confirmations, errors, achievement unlocks) and **Workout sounds** (countdown, recording start / stop, rest timer,
interval changes, workout complete), both on by default, kept on the phone. **Never while a video is recording** (the engine
checks `rRecording` first; the Stop tap is silent too). Hooks: every button tap; success / error from the app's own messages
(a check mark = success; "couldn't", "failed", "take a break"... = error); the 3-2-1 countdown ticks + "go" (the agreed
exception, before recording starts); recording start (skipped right after a countdown's "go") and stop (after it has stopped);
the rest timer's last 3 seconds and its end; interval changes (with the spoken cue); workout complete (instead of the plain
success sound); achievement unlock. Vibration unchanged. **Not yet (L2):** refresh, sheets, tab switch, in-app notification,
day complete, streak / tier up, goal complete, personal best, offer accepted, coin, social.

**Owner:** add sound effects for button clicks, refreshes, timers during workouts, achievement unlocks and other events.
The app has **none today** (cues are vibration and the spoken interval announcements). Full list, tiers and file spec in
`docs/DESIGN_ASSETS.md` section 9. **L1 (launch):** button tap, success, error, recording countdown 3-2-1 + go, recording
start / stop, rest timer last-3-seconds ticks, rest over, interval change, workout complete, achievement unlock. **L2:** refresh,
sheet open / close, tab switch, in-app notification, day complete, streak / tier up, goal complete, personal best, offer
accepted, deposit / payout coin, social. **Rules (C to build):** Settings -> **Sounds** (on) and **Workout sounds** (on), so
timers can stay when the rest is off; **never while a video is recording** (it would be in the coach's review video) - the
pre-recording countdown is the exception; quiet by default; vibration stays; unlock audio on the first tap; one small sound
engine (Web Audio, preloaded, one volume). **Sources:** openart if its audio tools make SFX, else ElevenLabs Sound Effects
(commercial on paid plans) or CC0 libraries (Kenney UI Audio, Freesound CC0). **Interim:** synthesised placeholder sounds in
code, so the behaviour can ship and be tested before the designed files exist.
## FY. Stripe branding (owner, 2026-11-04)

**Owner:** Stripe -> Settings -> Business -> **Branding** needs work - the **icon**, **logo**, **brand colour** and **accent colour**
used on Stripe Checkout, receipts, invoices, customer emails and the coaches' Connect onboarding (Connect branding was a
prerequisite for hosted onboarding - EC). **Interim (now):** icon = `icon-512.png`, brand colour **#F0D231** (gold), accent
**#0B0E11** (the app's background) so Checkout matches the app. **Final:** after OpenArt (EW) delivers the logo and icon - square
icon (at least 128 x 128, no transparency issues on white), logo (horizontal wordmark), both checked on Stripe's light pages.
Repeat on the **live** account at go-live (DW). Already listed in `docs/DESIGN_ASSETS.md` ("Stripe Checkout and Connect
branding").
## FW. Expense log (owner, 2026-11-04)

**Owner request:** keep an expense log of everything Formtrace costs - GitHub, Supabase, Stripe, Blacknight, the Claude
subscription, etc. **Started 2026-11-04 (C):** `docs/EXPENSES.md` - one table of running costs (vendor, what, price, VAT,
billing cycle, renewal date, paid by, receipt) plus a dated list of one-off payments. Amounts not yet known are marked "to
confirm". Keep it current: whoever records a new cost or a price change adds a row (CLAUDE.md rule). Useful later for the
business bank account (EI), reimbursing pre-trading costs, tax, and pricing (EA / DK). The file is excluded from the published
site (`_config.yml`: `docs/`); the repository itself stays public until FT (GitHub Pro + private).
## FV. The name is Formtrace, not FormTrace (owner, 2026-11-04) - DONE 2026-11-04

**Owner confirmed 2026-11-04:** brand-name SQL run (``functions_left = 0``; data report: 11 already-sent pushes left as history, 1 settings note - follow-up SQL **run ✓ 2026-11-05**, notes_left 0 / unsent_left 0); ``checkout-create``, ``release-send`` and ``stripe-webhook`` redeployed; Stripe public details updated. Supabase sign-in emails had no brand name at all - refinement moved to **FX**. Stripe branding (icon, logo, colours) - **FY**.

**Sweep 2026-11-04 (C):** 151 replacements - app (`index.html`, incl. the Settings section matched by its heading), `terms.html`, `manifest.json` (home-screen name), `sw.js` (fallback notification title), `store.supabase.js`, `config.js`, `smoke-test.html`, `tools/check.mjs`, the six Edge Functions and the current docs (the rule text "not FormTrace" kept). The product log and old migration files are history and stay as written. Live database: `supabase/migrations_brand_name.sql` re-creates every function containing the old spelling from its live definition and reports stored data that still has it. **Owner:** run the SQL; redeploy `checkout-create` (JWT ON), `release-send` and `stripe-webhook` (JWT OFF) - the other three changed in comments only; Supabase -> Authentication -> Email templates; Stripe -> Settings -> Business -> Public details (business name, statement descriptor). Installed apps pick up the new home-screen name when the phone refreshes the manifest (Android: within a day; iPhone: remove and re-add).

**Owner 2026-11-04 - the full sweep is APPROVED, to do:** the name must be **consistent everywhere**. Count on 2026-11-04: ``index.html`` **48** (screens, toasts, panels), ``terms.html`` **54**, ``manifest.json`` **2** (home-screen name and description), Edge Functions **16** (push titles, Stripe Checkout line names and descriptions - redeploy after), SQL push / email texts in the functions that write ``push_outbox`` (re-run as a migration), Supabase Auth email templates (Dashboard, owner) and the Stripe public business name / statement descriptor (Dashboard, owner). Leave code identifiers, file names and the repository name as they are (not user-visible); the wordmark keeps its design (FORM / TRACE).

**Owner:** the brand is written **Formtrace**. Done on the landing page and in the search / share text (title, description, Open
Graph, structured data) on 2026-11-04. **Still spelled FormTrace** elsewhere - the app's own screens and toasts, `terms.html`,
`manifest.json` (the home-screen name), Edge Function texts (pushes, Stripe line names) and SQL push texts - to sweep when the
owner says go. The wordmark stays as designed (FORM / TRACE in capitals). From now on new text uses **Formtrace** (CLAUDE.md rule).

## FU. Push subscriptions from the old github.io app (2026-11-04)

Subscriptions created before formtrace.ie went live (evening of 2 Nov 2026) belong to the old github.io app: pushes to them are
"delivered" but reach no phone (the FP test). The app already re-subscribes on the new address (`ensurePushDefault`: silent if
allowed, else the prompt). One-off clean-up SQL given: delete subscriptions created before 2026-11-02 20:00 UTC (count first).
## FT. Make the repository private - GitHub Pro (owner decision, 2026-11-04)

**Owner decision:** a public repository is a security risk - move to **GitHub Pro** (about USD 4/month), which keeps GitHub
Pages working for a **private** repository, then make `Formtrace-Alpha` private. (On the free plan, making it private would
switch Pages off and take formtrace.ie down.) Alternatives considered: a split private/public repo (free, extra copy step on
every release) and moving hosting to Cloudflare Pages / Netlify (free, new DNS) - not chosen.
**What going private protects:** the product log, handover, SQL migrations, Edge Function code and business notes. The app
itself stays public (any website's code can be viewed), and its data stays protected by row-level security.
**History scan 2026-11-04 (C), all 517 commits:** no Stripe secret / restricted / webhook keys, no `sb_secret_` or service-role
keys, no JWTs, private keys, passwords, AWS or GitHub tokens. The only key ever committed is the Supabase **publishable** key in
`config.js` (public by design). **Nothing to rotate.**
**Found 2026-11-04 while building EX:** GitHub Pages publishes **every file** in the repository - the product log, handover, SQL and Edge Function code were readable at formtrace.ie/<file> - and **making the repository private does not change that**. Fixed with ``_config.yml`` (``exclude:`` the docs, ``supabase/``, ``tools/`` and the Markdown files), so only the app's own files are served. **Owner confirmed 2026-11-04: https://formtrace.ie/PRODUCT_LOG.md shows 404** - the docs are no longer published.
**Owner steps:** (1) GitHub -> Settings -> Billing and plans -> upgrade to **Pro**; (2) the repository -> Settings -> General ->
Danger Zone -> **Change visibility -> Private**; (3) Settings -> Pages: check the custom domain `formtrace.ie` and Enforce
HTTPS are still set; (4) open https://formtrace.ie/ to confirm it still loads. Both Claude accounts keep access (same GitHub
user). After the switch, raw.githubusercontent.com / github.com links to the repo stop working for anyone not signed in.
## FS. Quests, points, a shop and Events - the north star (owner, 2026-11-04)

**Owner, 2026-11-04 - the north star of the app:** people use FormTrace to **increase their fitness and their social life**,
and FormTrace becomes a **community brand that brings people together**.
**Non-daily quests:** goals FormTrace sets for its users so they become stronger users and get the best out of the app -
e.g. **install FormTrace**, **turn on push notifications**, **earn achievements**, and similar. Users set their eyes on them
and are **rewarded with points**. (Daily tasks stay the Home checklist; points for those are **FL** - one points currency.)
**Shop (later):** points redeemable for **credit / merch / digital swag**.
**Events (later in the adventure):** users collect points by completing **solo or team quests**, ranked on a **leaderboard**.
These are **not fitness-check quests** (owner: no ethics concern) - they rank **engagement** and **incentivise social behaviour**.
**Notes for the design (C):**
- Candidate quests: install the app (standalone display mode), allow notifications, complete the profile, post a first goal,
  first session submitted / reviewed, first achievement, first friend (In Touch), first congratulations, share a handle,
  refer a friend (QR - points when the friend completes a first week), a 4-week streak, a first check-in photo.
- One **points ledger** like `trainee_credits` (signed movements, reason, FQ-style unique reference) so every point has a
  report; quests completed by server-side triggers where possible (not the client), so points cannot be claimed by hand.
- **Anti-gaming:** referral and social quests are the ones to protect (fake accounts, self-congratulations) - award on real
  activity (the friend's first week, a mutual friendship) and cap per period.
- **Shop for credit:** points turned into FormTrace credit become money owed - decide the rate, a monthly cap, and how it
  shows in the liability numbers (DP) before opening it; merch / digital swag carry no such liability.
- Coaches: quests for coaches too (payout setup, first review, fast reviews) - FH's checklist is the daily side.
- Relates to: **FL** points for Home tasks, **CZ** achievement tiers, **BR / BS** payment-based rewards, **EV** walkthroughs,
  **EW** / `docs/DESIGN_ASSETS.md` (quest badges, points icon, shop and leaderboard art).
## FR. admin.formtrace.ie - a control panel for everything FormTrace (owner, 2026-11-04)

**Owner request:** an **admin.formtrace.ie** address with a control panel for everything FormTrace-related, **password
protected**, **replacing the Review tab** for admins. Use a **template** rather than reinventing the wheel.
**Notes for the design (C, to decide with the owner):**
- **Hosting:** GitHub Pages gives one custom domain per repository, so the panel needs its own site - e.g. a second
  repository (`Formtrace-Admin`) with `admin.formtrace.ie` as its custom domain (one CNAME at Blacknight). Keeping it
  **private** (not the public app repo) also keeps admin screens out of public view.
- **Protection:** the real protection is the database - every admin read/write already checks `profiles.is_admin`
  (security-definer functions, RLS). The panel signs in with the same Supabase accounts (email + password), refuses
  non-admins, and should add **two-factor** (Supabase Auth MFA / TOTP) for admin accounts. A password alone on a static page
  would not be real protection.
- **Template options:** **Refine** (open source, React, has a ready Supabase data provider - lists, forms, filters, auth
  out of the box) is the closest fit; alternatives: React-Admin (Supabase adapter), AdminLTE / Tabler / TailAdmin (visual
  templates only - wiring is ours). Licence and the Artifactory rule (packages only via Lilly's JFrog on the work laptop)
  to check before choosing; building from the personal account avoids that constraint.
- **Scope (first pass):** everything in Review today (coach applications, certifications, loss-liability card, card
  disputes with evidence packs), plus payments (deposits, releases, refunds with their breakdown and FQ references,
  flagged refunds to top up by hand), credits (with manual adjustments - e.g. test credit - logged with a reason), users
  and goals lookup, push outbox health, platform_rates switches (with confirmation), and the SQL-journal-style audit log
  of every admin action.
- Then remove the Review tab from the app for admins (or leave a link to the panel).
## FQ. Credit and refunds history with unique references - BUILT 2026-11-04 (SQL given)

**Owner, 2026-11-04 (FP test feedback):** FP's panel was correct and the Notifications card arrived, but (1) the report tells
people to write to contact@formtrace.ie without a reference to look up; (2) tapping OK on the card loses the report - the
owner prefers the Profile credit history, in every trainee's profile, where every change opens its report; (3) every
transaction needs an ID that is unique across all profiles, not sequential (cannot be guessed), and hashed.
**Built:** `supabase/migrations_ledger_refs.sql` - `_new_ref(prefix)` = prefix + 16 hex characters of a SHA-256 of random
input (built-in `sha256()`, no extension), grouped `CR-xxxx-xxxx-xxxx-xxxx` / `RF-...`; column `ref` on `trainee_credits`
and `payment_refunds` (existing rows filled, default for new rows, NOT NULL, unique index). App: refund panel shows
**Refund reference** and the support address opens an email with it in the subject; Profile **Credit and refunds** card for
every trainee - balance, full history (credit added / used / returned and refunds to the card), each line with its reference,
first 5 then Show all, **tap any line** for its report (credit line: amount, date, what, reference, "See the refund report"
when it came from a goal that ended); the Notifications card says the report stays in Profile and its button reads Got it.
**Push diagnosis 2026-11-04:** the test trainee has **1** push subscription, created **2026-10-29** - before the move to formtrace.ie, so it belongs to the old github.io app; the formtrace.ie app has not subscribed on that account yet (re-allow notifications there). **Push did not arrive** in the FP test (owner, 2026-11-04) - diagnosis query given (push_outbox result + subscriptions for
the test trainee); push-send records muted / no subscription / delivery codes.
## FP. Every refund that is not full explains what was kept and why - HIGH PRIORITY (owner, 2026-11-04) - BUILT 2026-11-04 (SQL given)

**Built 2026-11-04 (C):** `supabase/migrations_refund_explain.sql` adds `payment_refunds.breakdown` (jsonb: paid by card / by
credit, card and payout costs, weeks released and their amount, week in progress kept + rule + reason + flagged, costs kept,
back to card, back as credit, kept total, full yes/no), filled by `queue_refund()` (trainee ended) and `_apply_end_choice()`
(trainee chose a refund after the coach ended it), and kept by `_apply_dispute_state()` when a refund is re-issued after a
dispute. A refund that is not full pushes the trainee at once ("EUR X back ...; EUR K not refunded - tap to see why", opens
Notifications). App: panel **"Why not the full amount?"** (You paid / Coming back to you / NOT REFUNDED: weeks already delivered,
the week in progress - with the evidence explanation when a coach-failure claim had none - and card and payout costs), opened
from a new **Notifications card** (each partial refund of the last 60 days until OK), the **payment tracker** line, and the
**Profile credit movement** ("Why?"). Also fixed on the way: the tracker read exactly one refund row - after a dispute re-issue
there are two (it now takes the latest not cancelled); a fully credit-funded refund showed "No unused weeks left to refund" -
now "EUR X returned to your credit". Not yet: the admin view of flagged refunds; refunds made before this have no breakdown.

**Owner request:** any refund that is not a full refund must come with a **detailed explanation** of how much was not
refunded and why. Covers trainee-ended goals (week in progress kept, weeks already delivered and released, a coach-failure
claim without evidence), coach-ended goals (refund to card less Stripe's unreturned card fee), and payout / card costs.
To design (C): record the breakdown with each refund (`payment_refunds`) and credit return, line by line - paid, by card /
by credit, released to the coach (weeks), week in progress kept (rule + reason), costs kept, returned to card, returned as
credit - and show it to the trainee (Notifications card, goal tracker, Profile credit movements) and in the refund push, in
plain words with the amounts; also on the admin card for flagged refunds. Builds on FO.
## EJ. Risk management for chargebacks - BUILT 2026-11-04 (SQL run ✓ 1|7|2; webhook redeploy + Stripe events + test + Radar to do)

**Sandbox test 1, 2026-11-04 23:26-23:36 (owner, personal account):** 1-week goal "Dispute test", EUR 30 + EUR 4 = EUR 34, card 4000 0000 0000 0259 (3DS). **Passed:** `payment_disputes` row (fraudulent, needs_response, EUR 34), admin push "Card dispute opened (test)", Review -> Card disputes card with Stripe's deadline (12 Nov), evidence pack copied. **Hold not exercised:** the goal had no queued payout (no week closed; 14-day hold) and no refund; the owner then ended the goal (reason coach_unresponsive, treated as trainee_stopped, flagged) - refund row `RF-1A60-2D9E-3003-00A7` **skipped, EUR 0** (the week in progress EUR 30 + costs EUR 4 kept), so again nothing to hold. Claude's walkthrough wrongly promised "held" in step 4, and then suggested ending a 1-week goal, which can never produce a refund. **To exercise the hold:** a multi-week goal (e.g. 3 weeks) paid with 0259, dispute open, then end it in week 1 -> the refund for the unused weeks should be **held**; close with `winning_evidence` (refund re-issued) or `losing_evidence` (refund cancelled).
**Findings:** (1) the goal shows **no dispute state** to coach or trainee - the coach is not told payouts are paused (decision pending: what each side sees); (2) evidence pack says **"over 1 weeks"** (plural bug in `admin_dispute_evidence`); (3) **"Agreed to the terms: -"** - ToS consent is off until DX (postponed), which weakens real dispute evidence; (4) Profile -> Credit and refunds hides EUR 0 refunds (`amount_cents > 0`), so a fully kept refund appears nowhere in Profile - the push and Notifications card ("Nothing to refund; EUR 34.00 not refunded - tap to see why") did go out; (5) the coach test account (Harvey Specter) has **no push subscription** ("no subscription" on the goal-ended push).
**Sandbox test 2, 2026-11-04 23:38-23:41 (owner) - HOLD PASSED, LOST PATH PASSED:** 3-week goal "3wg", EUR 50/week, EUR 156 paid with 0259; dispute opened 23:39:22 (admin push); owner ended the goal 23:40 -> refund `RF-969E-F566-B744-C151` EUR 104 created **held** (never sent: no Stripe refund id); owner **accepted the dispute in Stripe** -> status `lost` 23:41:06, admin push "Card dispute lost (test)", refund **cancelled** ("dispute lost - the cardholder got the money back"). Test 1's dispute ("Dispute test", EUR 34) is still `needs_response`.
**Further findings:** (6) the trainee's refund push said **"EUR 104.00 back to your card"** although the refund was held and then cancelled - the FP push fires when the refund is queued, before the hold; it should say the refund is on hold while the bank's dispute is open (or not be sent); (7) **money leak after a lost dispute:** the hold only applies while a dispute is *open*; `queue_weekly_releases` does not look at disputes, so a payout queued **after** the loss (e.g. the coach's kept week in progress, EUR 50 here, due after week close + 14 days) would still be paid out although the cardholder already got the whole EUR 156 back. Decision needed: after a lost dispute, are later payouts for that goal cancelled (platform bears no further loss) or paid (coach delivered the week; the platform absorbs it)? Fix either way: make the rule explicit in `_hold_if_disputed` / `queue_weekly_releases`.
**Part 3 BUILT 2026-11-04 (personal account) - owner decisions: a dispute cancels the goal and its payouts the moment it OPENS; coach AND trainee are told.** `supabase/migrations_dispute_cancels_goal.sql` (applied via Supabase MCP, journal run ✓): new `end_kind` **'disputed'**; on open, `_apply_dispute_state` cancels every queued/held payout and refund of that goal ("cancelled: card dispute open"), ends the goal (status ended, end_kind disputed, end_reason card_dispute) and pushes the coach ("Payment disputed - goal cancelled ... payouts have stopped") and the trainee ("Your bank disputed a payment ... contact contact@formtrace.ie"); `refund_on_end` skips disputed goals (the bank handles the money); `_hold_if_disputed` now **cancels** anything queued while a dispute is open **or after it was lost** (closes finding 7 - the kept-week payout leak); **won / inquiry closed** -> payouts and refunds the dispute cancelled are restored (payouts re-queued, refunds re-issued), the goal stays ended; evidence pack says "over 1 week" (finding 2). App: the goal tracker shows a dispute notice to each side; the coach's "Goal ended by your trainee" card skips disputed goals. Findings 1, 2, 7 closed; 6 (refund push before a hold) largely moot - a goal ended by a dispute queues no refund; a refund queued before a dispute opens may already have announced itself. Not done: pushes only when the dispute itself cancels an active goal (if the goal had already ended, only the admin is told); unused weeks after a **won** dispute stay with Formtrace (owner can refund by hand in Stripe); findings 3 (ToS consent, waits on DX), 4 (EUR 0 refunds hidden in Profile), 5 (coach test phone push) open. **To test:** a new goal paid with 0259 -> on the dispute the goal should end by itself, both pushes arrive, the tracker shows the notice.

**Built 2026-11-04 (C):** `supabase/migrations_disputes.sql` - table `payment_disputes` (one row per Stripe dispute, linked to the goal by its payment intent; an older event never overwrites a newer state); new status **'held'** on payouts and refunds - while a dispute is **open** that goal's queued payouts and refunds are held (also any queued later); **won / inquiry closed** -> payouts back to queued (the Insert+Update webhook sends them) and held refunds re-issued as fresh rows (refund-send fires on Insert only); **lost** -> held payouts and refunds cancelled (the cardholder already has the money); push to every admin when a dispute opens (with Stripe's deadline) and when it closes, opening the Review tab; `admin_disputes()`, `admin_dispute_evidence()` (plain-text pack: what was bought, customer and consent, workouts, sessions, reviews, calls, weeks paid, refunds, policy) and `admin_liability_stats()` (keeps every earlier key; adds disputes open / this month, losses this quarter, largest loss, revenue). `stripe-webhook`: every `charge.dispute.*` event -> `record_dispute()` (Stripe's dispute fee from the balance transactions; a DB failure returns 500 so Stripe retries). App: admin card's **Dispute rate** and **Losses** lines now real; new **Card disputes** card (amount, trainee -> coach, reason, deadline in red, payouts held, **Copy evidence**, **Open in Stripe**). The SQL was first written by a session whose reply never reached the owner; reviewed against the schema before use (columns, status checks, webhook events, push link corrected to `/#admin`).
**Owner steps:** (1) run the SQL, check `1 | 7 | 2`; (2) redeploy `stripe-webhook` (Verify JWT OFF); (3) Stripe -> Developers -> Webhooks -> the endpoint -> add events `charge.dispute.created`, `.updated`, `.closed`, `.funds_withdrawn`, `.funds_reinstated`; (4) test with Stripe's dispute test card `4000 0000 0000 0259`; (5) Radar rules - next. **Part 2 BUILT 2026-11-04 - 3D Secure + Radar decision:** ``checkout-create`` requests 3D Secure ("any", frictionless preferred) on card payments at or above ``platform_rates.three_ds_min_cents`` (0 = all, -1 = Stripe decides; ``supabase/migrations_three_ds.sql``) - an authenticated payment shifts fraud-dispute liability to the issuer; the choice is in the payment metadata (``three_ds``). **Radar:** Stripe restructured it in 2026 into Lite (free on standard pricing: AI card-fraud and card-testing protection) / Standard / Plus / Pro; custom rules need Plus (paid) - **3D Secure confirmed working by the owner 2026-11-04.** ~~stay on Lite~~ **owner decision 2026-11-04: keep Radar Standard** - price (owner screenshot): **EUR 0.05 per screened transaction + EUR 1.00 per monthly active connected account**, pay as you go. Not covered by the EA processing line yet; to decide: add it to ``platform_rates`` and the line, or absorb it (paid from 22 Jan 2027; includes default rules and risk levels); accounts that had Radar before 29 Jul 2026 are on a Standard trial that **auto-continues as paid from 22 Jan 2027** - owner checked and keeps it. SQL run and checkout-create redeployed 2026-11-04. **Still open in EJ:** the terms s.8 "ask us before your bank" wording (DX postponed); a reserve sized to released-but-disputable weeks (DP numbers).

Owner, 2026-10-30. FormTrace is merchant of record and responsible for refunds and chargebacks
(DU / BI prerequisite 1). To decide and build: Stripe **Radar** rules (block high-risk scores,
require 3DS above a threshold - 3DS shifts liability to the issuer); evidence pack per
engagement (accepted offer, deposit receipt, week closures, reviews, pushes) exported for
Stripe's dispute form; a dispute webhook (`charge.dispute.created`) that freezes releases on
that engagement and alerts the owner; policy in terms s.8 ("ask us before your bank"); a reserve
(DP liability numbers) sized to the exposure = released-but-disputable weeks. Not started.

---

## EI. Business bank account - POSTPONED (owner, 2026-11-03)

Owner, 2026-10-30. Open a dedicated account for FormTrace before live payments: Stripe payouts
(platform balance: processing lines, commissions, refund float), the domain / Zoho / Supabase
bills, and the reimbursement of pre-trading costs (DX notes). As a sole trader an Irish
business current account or a fintech business account (Revolut Business, Fire, N26 Business)
works; once a company exists, open it in the company's name and move Stripe's payout account.
Keep it separate from personal money from day one for the accounts and VAT advice. Not started.

---

## EG. Run a test payment between the owner's coach and trainee profiles - SCRIPT WRITTEN 2026-10-30 (`docs/EG_TEST.md`)

**EG finding 1 (step 1, 2026-10-30):** Stripe refused the account: "The recipient ToS agreement is not supported for platforms in IE creating accounts in IE" - the **recipient** service agreement is for cross-border payouts only. **Fixed:** `connect-onboard` sends `service_agreement: recipient` only when the coach's country differs from the platform's (`PLATFORM_COUNTRY`, default IE); same-country accounts use the standard agreement, still transfers-only. DU's open question is answered. Owner: redeploy `connect-onboard` (JWT ON) and tap Set up payouts again (the failed attempt created no account row).
**EG COMPLETE 2026-10-30 - sandbox loop passes end to end.** Step 5: free code applied (total 0) once the coupon was created in the **sandbox** (the first three were created in live mode - `livemode: true` in the log; a live 100% code `ALHATEST` exists: add max redemptions + expiry or archive before DW). Step 6: `release_hold_days` back to 14, simulated closures deleted. Findings fixed on the way: EG-1 recipient agreement (connect-onboard), missing Connect migration, EP push 404. Queued: EO map variant, EM, EN, EQ, ER. Still to do in Stripe sandbox settings: Adaptive Pricing off, payment methods narrowed; the same in live at DW. **Update 2026-10-30 18:19 (owner, personal account): all done in sandbox and live - Adaptive Pricing off; payment methods cards + Apple Pay + Google Pay only (SEPA Direct Debit, bank transfers, BNPL, PayPal, Revolut Pay and local methods off - delayed or reversible methods would let a weekly release go out before the payment is final, and partial refunds and fees differ); live `ALHATEST` deleted.** Note: the webhook handles `async_payment_succeeded` but not `async_payment_failed` - add before any delayed method is ever enabled. Next: **DP**, then **DW** (live keys), live EG with the ED code, **EB**.
**EG step 4 PASSED 2026-10-30:** 3-week EUR 75 goal (EUR 80 with processing), ended "no time" with nothing released -> `5000 | 333 | 5333 | trainee_stopped | false | sent | re_...` = EUR 53.33 back, week in progress kept by the coach, processing refunded pro rata. The flagged no-evidence case not yet exercised (optional).
**EG step 3 PASSED 2026-10-30:** hold set to 0 (it had still been 14 - journal corrected), closure simulated for this week, `queue_weekly_releases()` = 1, row `2026-10-26 | 2500 | 0 | 2500 | sent | tr_...`, pushes received. Finding: push tap -> 404 (EP, fixed).
**EG step 2 PASSED 2026-10-30:** Checkout EUR 50 + EUR 4.00 processing = EUR 54.00 as computed; `deposit_amount 5400`, `deposit_processing 400`, livemode false, PaymentIntent recorded; tracker text right, map variant wrong (EO).
**EG step 1 PASSED 2026-10-30:** after the fix and the missing `migrations_stripe_connect.sql`, the test coach onboarded (one "Finish setup" round - Stripe re-shows the whole test flow for a new Account Link, expected); card now "Open Stripe dashboard" = Payouts ready. **DU question answered: IE Express, transfers-only, standard agreement works.** EC done except live-mode branding (DW).
**2026-10-30:** the full sandbox walk is in **`docs/EG_TEST.md`**: EC prerequisites, coach onboarding (answers the DU open question), deposit with the EA line (expected EUR 4.00 on EUR 25 x 2 wk, total EUR 54), a simulated week close + `queue_weekly_releases()` for DY, an early end for DZ (incl. the flagged no-evidence case), the ED free code, and the restore of `release_hold_days` = 14. Waiting on the owner to walk it.

Original note:

Owner, 2026-10-29. The end-to-end proof that escrow works, run twice:
1. **Sandbox** (after STRIPE_INTEGRATION_TODO steps 1-9 and the EA/ED/DY/DZ builds): coach
   profile → Get paid with Stripe → test onboarding → Payouts ready ✓; trainee profile →
   accept a pitch → Pay by card with `4242 4242 4242 4242` → Deposit ✓ → coach push; close
   a week → release appears on both sides; end the goal early → refund of unreleased weeks.
2. **Live** (after DW): the same journey with the **ED** 100%-off code - nothing charged,
   every step real.
Record each result in the SQL journal / log; anything that fails becomes its own item.

---

## EF. Point the domain at GitHub Pages, Supabase and Stripe - DONE 2026-11-02

**Status 2026-11-02 (later) - UNBLOCKED: the owner reports the domain active at Blacknight; setup started (GitHub verification → DNS → Pages custom domain → HTTPS, then the app, Supabase and Stripe).** **DONE 2026-11-02 - owner confirmed: Supabase Site URL + redirect URL `https://formtrace.ie/**`, `APP_URL` secret, Stripe sandbox public website.** Note: the Lilly laptop's Zscaler blocks formtrace.ie (newly registered domain); test from the phone or a personal device - recategorisation request suggested. **2026-11-02: HTTPS enforced - the app is live at https://formtrace.ie/** (the old github.io address redirects). App side: Stripe return links (`checkout-create`, `connect-onboard`) default to formtrace.ie; owner to set the `APP_URL` secret, Supabase Auth URLs and Stripe public details. Installed apps: reinstall from formtrace.ie and allow notifications again. **Progress:** DNS at Blacknight done (4 A → GitHub Pages, www CNAME, TXT verification; NS untouched); GitHub domain **verified**; Pages custom domain set, **DNS check successful**; waiting for GitHub's HTTPS certificate before Enforce HTTPS and the app / Supabase / Stripe changes. **Status 2026-11-02 - BLOCKED at Blacknight:** DNS Manager shows the zone (formtrace.ie, Domain #257640) but refuses edits: "You cannot edit this DNS zone because the order has not been activated". Owner checking the order status / unpaid invoice; else Blacknight support. Records to enter once it opens: A `@` → 185.199.108.153, .109.153, .110.153, .111.153; CNAME `www` → alexiospefstathiou.github.io; TXT from GitHub's domain verification (profile → Settings → Pages → Add a domain - can be done now). Keep any Zoho MX/SPF/DKIM records.

Owner, 2026-10-29. After EE. **GitHub:** repo Settings → Pages → Custom domain (adds a
`CNAME` file) + DNS records at the registrar + **Enforce HTTPS**. **Supabase:** Auth → URL
Configuration → Site URL and redirect URLs (password reset, sign-in) to the new domain;
Edge Function secret **`APP_URL`** = the new address (Checkout and Connect return there).
**Stripe:** Settings → Public details (website, support URL; ToS URL from DX), Connect
branding, webhook endpoints unchanged (they point at Supabase). **App:** manifest
`start_url` / scope, any hard-coded github.io links, the referral QR base URL.
**Consequence to plan for:** a new domain is a new origin - installed apps, local settings,
**push subscriptions and notification permission do not carry over**. Everyone reinstalls
and allows notifications again (DO prompts them), so do this **before** the pilot invites
go out, and keep github.io redirecting to the domain.

---

## EE. Buy the domain - DONE: formtrace.ie registered and ACTIVE

**Owner, 2026-11-02:** confirmation received - formtrace.ie is registered and active (the registry's Ireland-connection check passed). Next: **EF**.

**Decision, owner, 2026-10-30:** the domain is **formtrace.ie**, registered at **Blacknight**
(Irish registrar), 1 year at EUR 5.99 (renewal ~EUR 28/yr), auto-renew on, in the owner's
personal name. formtrace.com is a premium resale (~EUR 6,000) - declined; formtrace.app is
taken; .co rejected (EUR 40 renewal, .com typo leakage). GoDaddy abandoned (ZAR-market
account). .ie needs the registry's Ireland-connection check (photo ID + Irish proof of
address) before activation, usually 1-2 working days. **Implications:** formtrace.ie is the
app origin for EF (DNS at Blacknight), the Stripe/ToS URL (DX) and the Zoho mail domain
(EH). It is the pilot domain; a move to a global TLD later means a reinstall for all users.
Registrant transfer to the company after incorporation is allowed by the registry.

Original note, 2026-10-29. Depends on **BJ** (the name - still waiting on the shortlist): the
domain should match the final name, so decide the name first, then check the .com / .ie
and social handles together. Register in the owner's **personal** name and account, with auto-renew and registrar lock on. `.ie` needs a connection to Ireland (easy for
an Irish resident).

---
## ED. Secret 100%-off promo code - test in live mode without moving money - webhook part BUILT 2026-10-30

**BUILT 2026-10-30 (steps 1-2):** `stripe-webhook` accepts `payment_status` `paid` **or**
`no_payment_required`; `deposit_amount = amount_total ?? 0` (0 = comp), `deposit_processing = 0`,
no PaymentIntent; coach push says '(free code)'; tracker shows 'Deposit of EUR 0 (free code)'.
**Owner (steps 3-4):** create the 100% coupon + promotion code (max redemptions, expiry) in
sandbox and live; test on EG. Needs the webhook **redeployed**.

Original note:

Owner, 2026-10-29: a secret code that makes the whole payment zero, to test on production
with the owner's own coach and trainee accounts. **Supported by Stripe:** a 100%-off coupon
plus a promotion code makes a Checkout Session free, and Checkout then collects no payment
method (Stripe docs "No-cost orders"). Checkout already allows promotion codes
(`allow_promotion_codes: true`). **To build:**
1. **Webhook fix (required):** a free order completes with `payment_status =
   no_payment_required`, not `paid` - accept both; record `deposit_amount = 0`; no
   PaymentIntent. Without this the Deposit step never turns ✓ on a free order.
2. Mark zero deposits as **comp** (e.g. `deposit_amount = 0`) so weekly release (DY) and
   refunds (DZ) skip the money parts but still move the steps.
3. **Owner, in Stripe (live and sandbox):** create the coupon (100% off, once) and a
   promotion code on it with a hard-to-guess code, **max redemptions** (e.g. 10) and an
   **expiry** - every Stripe code works in this Checkout, so codes must stay few and secret.
4. Test-day step: pay a real goal with the code on production → Deposit ✓, nothing charged.

---

## EC. Coach onboarding (Stripe Connect) - operate and test

The build is **DU** (BUILT 2026-10-29, sandbox): `connect-onboard` Edge Function, Express
accounts with the transfers capability, Stripe-hosted onboarding, the Profile card "Get
paid with Stripe" (Set up payouts → Finish setup → Payouts ready ✓ → Open Stripe
dashboard), private `coach_stripe_accounts`. **To do:** deploy `connect-onboard` (Verify
JWT ON); **Connect branding** (name FormTrace, icon, colour #F0D231) - required before
hosted onboarding opens; test with a coach phone (`?stripetest=1`) and Stripe's test
onboarding values. All coaches are in Ireland (owner, 2026-10-29), so accounts are created
with country IE - the transfers-only + recipient-agreement combination still needs the
sandbox test to confirm Stripe accepts it.

---

## EB. The payment switch `payments_via_stripe` - operate

The build is **DU**. `platform_rates.payments_via_stripe`: **0** = the manual
direct-to-coach route (today); **1** = Stripe escrow for every new goal (Pay by card,
Deposit as the payment step, payouts card for coaches; goals paid directly keep their
record). Flip with `update public.platform_rates set value = 1 where key =
'payments_via_stripe';` - **only after the go-live checklist (DW)**: in the sandbox, 1
means test cards only.

---

## EA. Pilot fees at parity with Stripe's costs - FormTrace loses nothing - BUILT 2026-10-30 (sandbox; redeploy needed)

**BUILT 2026-10-30:** `checkout-create` adds a **Payment processing** line = ceil-to-euro of
`G - base`, `G = (base + payouts + account + f) / (1 - p)`, base = price + service fee,
payouts = weeks x (payout % of a week + fixed), account = ceil(weeks/4) x monthly fee. Exact
parity on the gross (slightly above the log's approximation; EUR 100 / 4 wk -> EUR 5.00 as in
the example). Rates: five `platform_rates` keys in **`migrations_stripe_fees.sql`** (journal:
given); zero them to switch the line off. The split travels in session + PaymentIntent
metadata (`processing_cents`, `base_cents`); the webhook stores **`engagements.deposit_processing`**
so DY/DZ work on `deposit_amount - deposit_processing`. Tracker: 'Deposit of EUR 105 incl. EUR 5
payment processing'. **Not done:** rates not yet confirmed on Stripe's Irish pricing page
(owner); both functions need **redeploying**; no sandbox test yet (EG). Fixed fees assumed in
euro for every pitch currency - fine while all coaches pitch in EUR.

Original note:

Owner, 2026-10-29: "bring the pilot at parity with Stripe fees so we don't lose any money
during pilot." Pilot rates are 0% today, so FormTrace would pay every Stripe cost.
**Stripe's costs for an Irish platform** (to confirm on Stripe's Irish pricing pages):
cards - standard EEA 1.5% + €0.25, premium EEA 1.9% + €0.25, UK 2.5% + €0.25,
international 3.25% + €0.25 (once per deposit); Connect Express - about €2 per monthly
active coach account + 0.25% + a fixed fee per payout (each weekly release).
**Proposal:** a pass-through **"payment processing" line** on the trainee's Checkout,
computed in `checkout-create` so the platform nets the full price:
`fee = (total × p + f) / (1 − p)` with p = 1.9 %, f = €0.25 (premium EEA - covers every
Irish card), **plus** the expected Connect cost (weeks × payout fee + months × €2).
Worked example, €100 over 4 weeks: card ≈ €2.19, payouts ≈ €0.65, account ≈ €2.00 →
≈ €4.84 (≈ 4.8 %). Rates in `platform_rates` (`stripe_card_pct`, `stripe_card_fixed`,
`stripe_payout_pct`, `stripe_payout_fixed`, `stripe_account_monthly`) so they change
without a deploy. **Decision needed:** trainee pays it all (proposal), or Connect costs
from the coach's side (note: Founding coaches pay 0% commission forever, so the coach
side cannot carry it for them). Context: pilot money traffic is expected under €100, so
the absolute amount is small - the point is the principle and the mechanism for launch.
**Owner, 2026-10-29: the TRAINEE covers all Stripe costs** (the proposal). **Rounding DECIDED (owner, 2026-10-29): the processing line is rounded UP to the whole euro** - the exact sum gives totals like €104.84, so (€4.84 → €5.00, total €105.00; never down, so parity always holds; the small surplus absorbs the fixed fee Stripe keeps on refunds and costlier non-EEA cards).

---

## DZ. Refunds - unreleased weeks back to the trainee - BUILT 2026-10-30 (sandbox; owner setup pending)

**BUILT 2026-10-30:** `migrations_refunds.sql` (journal: given) - table **`payment_refunds`** (RLS:
parties read), `queue_refund(eng)`, trigger **`trg_refund_on_end`** on `engagements` (status ->
ended, Stripe deposits only; catches its own errors), `payment_releases` gains status
`cancelled` (queued releases are cancelled before the refund). **Rule implemented** (DK proposal,
terms s.8 - confirm with the coaches): end reason `coach_unresponsive` / `quality` /
`no_payment_details` = **coach_failed** -> every unreleased week incl. the week in progress;
any other reason = **trainee_stopped** -> every unreleased week except the week in progress.
Unreleased = (deposit - processing) - released (sent + skipped); the EA processing line is
refunded pro rata. Comp deposits -> `skipped` row. Edge Function **`refund-send`** (Verify JWT OFF;
Database Webhook on INSERT of `payment_refunds`): partial Stripe **Refund** on the deposit's
PaymentIntent, idempotency key `refund_<id>`; stamps `refund_sent_at` / `refund_received_at` so
the old tracker state resolves; pushes both parties. Tracker (Stripe goals): "Refund of EUR x
returned to your card <date>", skipped / failed states; the manual flow stays for direct-pay
goals. **Owner setup DONE 2026-10-30** (migration run, `refund-send` deployed, webhook created).
**Part 2, owner 2026-10-30 ("safeguard against trainees lying?"):** `migrations_refunds_evidence.sql`
(journal: given) - a coach-failure reason is honoured only with **evidence**: a submitted session
unreviewed for > `review_window_hours` (72) at the moment of ending. Without it the refund is
computed as trainee_stopped (unused weeks still refunded; the week in progress stays with the
coach) and the row is **flagged** (`flagged`, `flag_note`) for the owner, who can top up by hand.
**Released weeks are final** (owner): the 14-day hold is the only window to raise a concern;
no dispute path after release; transfer reversal kept only for chargebacks / fraud / error.
Terms s.6 and s.8 updated to match; "coach ends" row now points to EK.
**Part 3, owner 2026-10-30: review window = 5 business days** (not 72 h) - `migrations_refunds_business_days.sql`
(journal: given): `review_window_business_days` = 5, helper `add_business_days()` (Mon-Fri, holidays
ignored), `queue_refund` evidence = a submitted session past its 5-business-day deadline
unreviewed. Terms s.6 / s.8 say 5 business days. Part 2 (72 h) ran and is superseded. **Not done:** disputes on released weeks (terms s.8: by hand +
transfer reversal, no UI); the coach cannot end a goal in the app, so "coach ends" refunds are
by hand; no sandbox test yet (EG).

Original note:

Part of DM. When a goal ends early (CN-10): refund the deposit share of every week not yet
released, per the pilot refund rule (`PILOT_REFUND_REASONS`, to finalise in the pilot
terms) - Stripe Refund on the deposit's PaymentIntent, partial amount. Released weeks are
not refunded automatically; a disputed released week is recovered from the coach by
**transfer reversal** (clause in the coach terms). Ledger rows for every refund; the
tracker's Refund step shows amount and date; push to the trainee. Stripe keeps its fixed
fee on a refund - part of EA's parity sum. Not started.

---

## DY. Weekly releases - each delivered week paid to the coach - BUILT 2026-10-30 (sandbox; owner setup pending)

**Decisions (owner, 2026-10-30):** a week is **delivered** when it has closed and the coach has
reviewed **every** session the trainee submitted in it (no `assigned_workouts` left in status
`submitted` with a due date in that week); release after a **14-day hold** from the close
(`platform_rates.release_hold_days`, changeable without a deploy). Claude's choices to confirm:
neutral weeks (no sessions / paused) are **not released** - the money stays in the deposit for
DZ; releases never exceed the price part of the deposit (`deposit_amount - deposit_processing`).
**BUILT:** `migrations_weekly_release.sql` (journal: given) - table **`payment_releases`**
(queued / sent / failed / skipped, RLS: parties read), `queue_weekly_releases()` (security
definer; weekly rate less `coach_commission_pct`, 0 for Founding; comp deposits -> `skipped`
rows so the steps move without money), pg_cron **formtrace-weekly-release** daily 09:10 UTC,
which also re-fires queued rows waiting on onboarding once a day. Edge Function
**`release-send`** (Verify JWT OFF; called by a Database Webhook on INSERT + UPDATE of
`payment_releases`, the push_outbox pattern): re-reads the row, needs the coach's connected
account `transfers_active` in the matching live/test mode, else leaves it queued and nudges the
coach daily; creates the Stripe **Transfer** with `source_transaction` = the deposit's charge,
`transfer_group eng_<id>`, idempotency key `release_<id>`; pushes coach and trainee; failures
land as `failed` with the reason (retried by hand). Tracker: "k of n weeks released to your
coach (EUR x)". **Owner setup:** run the migration; deploy `release-send` (JWT OFF); create the
Database Webhook (table payment_releases, INSERT + UPDATE -> release-send); then EG.
**Not done:** per-week list in the tracker (one summary line for now); admin view of failed
releases (DP); no sandbox test yet.

Original note:

Part of DM. A scheduled job (pg_cron → Edge Function) transfers each **delivered** week's
share of the deposit to the coach's connected account: Transfer with `source_transaction`
= the deposit charge (so it succeeds even before the funds settle), `transfer_group =
eng_<id>`, amount = weekly price less commission (0% for Founding coaches). "Delivered" =
the week closed with its sessions reviewed (rule to confirm; the payment-ledger design
already has `rate_per_workout_cents` and `noshow_fraction_pct`). Coach not onboarded yet
→ the release waits and the coach is nudged. Optional hold of 7-14 days before release
(DP). Ledger rows, the tracker's Training step shows each release, push to the coach.
Not started.

---

## DX. Terms of Service page - DRAFTED 2026-10-30 (	erms.html), lawyer review pending - POSTPONED (owner, 2026-11-03)

**DRAFT 2026-10-30 (Claude, Lilly account):** 	erms.html beside the app - static page, both themes,
same tokens as the app. 15 sections (who we are, definitions, 18+ eligibility, platform /
merchant-of-record role, trainee terms incl. 14-day withdrawal, coach terms incl. delivery
window, Stripe onboarding, Founding 0%, **transfer reversal**, no circumvention, trainee-data
duty; payments: deposit / weekly release / EA processing line / fees; early-end **refund table**
matching PILOT_REFUND_REASONS (coach failed -> unused weeks refunded) with the trainee-stops
case marked for the coaches to confirm; dispute window; pilot section; content licence; health;
conduct; deletion; liability cap; Irish law) + a **Privacy Notice** (GDPR table incl. art. 9
consent for health data, processors Supabase/Stripe/GitHub/Zoho/Blacknight, retention, rights,
DPC). **28 red [bracketed] items** for the owner/lawyer: entity name and address, effective
date, delivery window (72 h?), dispute window (7 d?), retention periods, VAT line, Supabase
region, pilot price, trainee-stops refund rule, no-circumvention during pilot.
**Linked 2026-10-30:** consent screen (agree line) and Profile footer open 	erms.html in a new tab; gate passed. **Still not done:** (consent screen + Profile - small index.html edit,
needs the gate); Stripe consent_collection stays off until the page is live on formtrace.ie
(EF) and reviewed; URL for Stripe Public details = https://formtrace.ie/terms.html.

Original note:

Owner, 2026-10-29 - work tomorrow. A public Terms page for FormTrace (trainee and coach
terms, escrow and refunds, the pilot rules, transfer reversals, liability, privacy link),
hosted with the app; its URL set in Stripe (Settings → Public details) and
`consent_collection: { terms_of_service: "required" }` re-enabled in `checkout-create`.
Draft by Claude, **review by a lawyer** before live. Not started.

---

## DW. Live keys and go-live

**Owner decision 2026-11-13 16:24 (personal account): go live now for the first coach and tester; the tester skips payment with a live 100%-off promotion code `ALPHATEST`.** A 100% code makes the Checkout total EUR 0 (ED: `no_payment_required` -> deposit 0 = comp, no PaymentIntent, weekly releases skipped), so no money moves and the coach does not need live payouts for that goal. Steps given to the owner (live coupon + `ALPHATEST`, live webhook endpoint with the 9 events, live `STRIPE_SECRET_KEY` + `STRIPE_WEBHOOK_SECRET`, live Connect branding, one owner test, then `payments_via_stripe` = 1). Checked 2026-11-13: `release_hold_days` 14 / `release_hold_fast_days` 7 (restored), pilot fees 0 %, `payments_via_stripe` still 0. **Still open from the checklist (owner told):** offer wording describes the old weekly-charge model (untrue under escrow); terms page / consent (DX postponed); VAT advice; anyone paying **without** the code is charged for real and their coach then needs live payouts set up.

Owner, 2026-10-29 - work tomorrow. Switch from the sandbox to live Stripe: live activation
complete; **live** secret key replaces the test key in Supabase secrets (one secret per
mode - never in chat or repo); a **live** webhook endpoint with its own signing secret;
Connect branding in live mode; coach accounts re-created live (the function discards
test-mode accounts automatically); one live test with the ED promo code; then flip
`payments_via_stripe` (EB). Checklist in STRIPE_INTEGRATION_TODO.md. Not started.

---

## DU. The payment switch and coach payouts - the pilot moves to Stripe escrow

Owner, 2026-10-29: "The app still has the manual 'ask for details' route. Let's use Stripe
now that we have it." **Decision: the pilot uses Stripe escrow; go live before the pilot
starts.** This **supersedes DK's direct-to-coach route.** Consequences accepted: FormTrace
pays Stripe's card fee on every deposit while pilot fees are 0%; the remaining go-live
items come back into scope (see STRIPE_INTEGRATION_TODO.md checklist).
**BUILT 2026-10-29 (sandbox):**
- **Switch** `platform_rates.payments_via_stripe` (0 until go-live). On: the manual route
  disappears for unpaid goals, **Pay by card** for every trainee, the map's Deposit step is
  the payment (the manual Paid step drops out), coaches see the payouts card. Goals paid
  directly keep their record.
- **Coach payouts** - Edge Function `connect-onboard`: Express connected account with the
  **transfers** capability only and the **recipient** service agreement (coaches receive
  transfers, do not take card payments), created in the coach's profile country (default
  IE); Stripe-hosted onboarding via Account Links; status refresh; Express Dashboard login
  link. Accounts made with test keys are discarded automatically under live keys.
- **Private table** `coach_stripe_accounts` (coach reads own; written by the server only);
  others may ask only `coach_payouts_ready(coach)`.
- Profile card **Get paid with Stripe**: Set up payouts → Finish setup (items due) →
  Payouts ready ✓ / Open Stripe dashboard; return and expired-link handling.
- Gate: the render check's stand-in Supabase client gained `functions.invoke`.
**Deviation from the BI plan:** Accounts v1 Express with transfers (standard, simpler) in
place of Accounts v2 recipient accounts. **Risk to verify in the sandbox:** whether Stripe
accepts transfers-only + recipient agreement for the coach's country - the error, if any,
shows on the card. **Next:** weekly release and refunds; then the go-live checklist.

---
## DT. BUG: a typo (1600 kg) earned "Bulk up", and correcting it kept the achievement

Owner, 2026-10-29. Two flaws: no plausibility check on body weight, and achievements were
permanent once earned - right for "First session", wrong for achievements that depend on
data that can be corrected. **FIX** (`migrations_body_achievements_recheck.sql` + app):
- **Weights outside 20-400 kg refused** - in the app (homepage card and log sheet, a clear
  message) and in the database (`logs_weight_plausible`, NOT VALID so history is untouched).
- **Body achievements re-checked on every weight change** (`recheck_body_achievements`,
  trigger on logs insert / weight update / delete, error-guarded): "Bulk up" / "Weight cut"
  removed when the corrected data no longer supports them, awarded again if it does.
  Removal also takes them out of friends' feeds (the feed reads `user_achievements`).
- **One-time re-check** for everyone holding one today - fixes the 1600 kg case.
Not covered: a push already sent cannot be recalled; other achievements stay permanent
(counts only grow - a deleted log cannot un-earn "30 days logged"), which is intended.

---
## DS. BUG: "Your journey" - function pg_catalog.extract(unknown, integer) does not exist

Owner screenshot, 2026-10-29, on the next completed goal after the DR fix: the recap now
reaches the database and fails there. **Cause:** `journey_summary` computed weeks as
`extract(epoch from (d_to - d_from))`; in Postgres `date - date` is already an integer
number of days, so `extract` has no interval to work on. It has been wrong since the
function was written (migrations_journey.sql) - hidden because no goal could be completed
(DQ) and then the call itself was misnamed (DR). **FIX:** `migrations_journey_fix.sql` -
the same function with `round((d_to - d_from) / 7.0)`. Swept every other `extract(...)`
in the migrations: all take timestamps or intervals - fine. Third bug in the same
completion path; the path has never run end to end before tonight.

---
## DR. BUG: "Your journey" failed after completing a goal - store.journeySummary is not a function

Owner screenshot, 2026-10-29, straight after the DQ fix let a goal complete: the recap
screen showed "Couldn't load your journey. store.journeySummary is not a function".
**Cause:** `journeySummary` is defined in the store's `auth` section
(`store.auth.journeySummary`); the journey screen called `store.journeySummary`. It could
only fail at the very end of a completed goal - which DQ had made impossible for five
weeks, so nobody reached it. **Why the gate missed it:** the render check's stand-in
store answers any name, so a misnamed store call can never fail there.
**FIX:** the call is `store.auth.journeySummary`. **New gate check
`tools/store-check.mjs`:** loads the real `store.supabase.js` with a stand-in Supabase
client and verifies every `store.<name>()` / `store.<ns>.<method>()` the app calls
exists. Proof: run before the fix it found exactly this one of 68 distinct calls, and
nothing else. `tools/gate.ps1` now has four parts (smoke · top-level · renderers ·
store calls).

---
## DQ. BUG: ending or completing a goal failed - "record new has no field engagement_id"

Owner screenshot, 2026-10-29: "Goal achieved" → toast `record "new" has no field
"engagement_id"`; nothing saved. **Cause (mine, CY 2026-09-22):** one achievement
trigger function, `_ach_trainee_of_engagement`, served both `week_closures` (which has
`engagement_id`) and `engagements` (which does not) and read `new.engagement_id`
directly. Every **goal status change** (achieved, cancelled, completed) and every
**level change** (CG) has been rejected since 2026-09-22. Rolled back each time - no
data damaged, but those actions did not work for five weeks.
**It broke a written rule** (CLAUDE.md 7: every trigger catches its own errors) - applied
to push triggers, not to achievement triggers. **Why the gate missed it:** the checks run
the client; database triggers only fail at run time on the server.
**FIX** (`migrations_achievements_trigger_fix.sql`): the id is read via `to_jsonb(new)`
for both tables; **all achievement and Consistency-badge triggers now catch their own
errors** (a reward can never block the action); the migration proves the fix by running a
rolled-back no-op status update on a real goal - it fails loudly if the bug remains.
**Run 2026-10-29: "goal updates fixed"** - the self-test passed. **Follow-up:** add a server-side smoke test to the test day: end a goal, raise a level,
close a week, confirm a friend - each must save.

---
## DP. When and why to rethink the loss-liability plan - ADMIN CARD BUILT 2026-11-02, THRESHOLDS CONFIRMED 2026-11-03

**Owner decision 2026-11-03 (personal account): the review triggers below are accepted as proposed** (volume > EUR 10,000/month or > EUR 5,000 three months running; > 25 coaches or the first unknown coach; before open coach sign-up; disputes > 0.5 %/month; any loss > EUR 500 or losses > 2 % of quarterly platform revenue; a new country or currency; every quarter). Still open: dispute-rate and loss tracking (EJ); the transfer-reversal clause in the coach terms waits with DX (postponed).

**Built 2026-11-02 (Lilly account):** Review screen card **Loss-liability review** from `admin_liability_stats()` (admins only; live money only, test deposits shown separately): volume this month and the last three months, coach count, coaches outside Ireland, refunds this quarter (context - not losses). **Dispute rate and losses show "not tracked yet"** - they need the chargeback item (EJ: dispute webhook). Any tracked number over its line turns the card red. Thresholds as proposed; owner to confirm.

Owner, 2026-10-29, right after accepting platform liability for refunds and chargebacks
(BI prerequisite 1): plan WHEN and WHY the decision must be revisited, and what scale
would demand it.
**Why the decision is right now:** a handful of coaches the owner knows personally,
≤ 30 users, weekly releases (little money out at once), funds held until delivered.
**What changes the risk:** volume (more money exposed), distance (coaches and trainees
nobody knows), and time (chargebacks can arrive months after a week was released).
**The fraud to design against - collusion:** a "trainee" pays with a stolen card, a
"coach" marks weeks delivered, the money is released, the real cardholder disputes it
later and FormTrace pays. Weekly release limits it; a hold before release stops most of it.
**Review triggers (proposed numbers - owner to confirm; any ONE triggers a review):**
| Trigger | Threshold | Why |
|---|---|---|
| Payment volume | > €10,000 a month, or > €5,000 for 3 months running | Losses scale with volume |
| Coaches | > 25, or the first coach the owner does not know personally | Personal trust no longer covers the risk |
| Open sign-up | Before coach sign-up opens to the public | The pilot's closed-group assumption ends |
| Dispute rate | > 0.5 % of payments in any month | Well below the card networks' ~1 % monitoring level - act before Stripe or the networks do |
| Losses | Any single loss > €500, or losses > 2 % of platform revenue in a quarter | The risk is becoming a cost |
| Geography | A new country or currency | Cross-border fraud patterns, transfer rules, VAT |
| Calendar | Every quarter, regardless | Nothing should go unreviewed for long |
**Options to weigh at a review:** keep platform liability, adding (a) a **hold period**
(release a week's share 7-14 days after it is delivered), (b) a **reserve** (keep a % of
the last 60 days' releases), (c) **stronger coach checks** before payouts, (d)
**insurance**; or change model - (e) Stripe-managed risk where it applies to the funds
flow, (f) **direct charges** (Stripe/coach liable, but no escrow - only if the escrow
promise is dropped).
**Now, before go-live:** a dashboard number for each trigger (admin card: monthly
volume, dispute rate, losses, coach count) so the review is prompted by data, not
memory; transfer-reversal clause in the coach terms. Not started.

---
## DO. Push notifications on by default, opt-out in Settings

Owner, 2026-10-29, after the DN health check showed **only one user with push on**:
"Let's make push notifications on by default and then users can opt out."
Browsers require the person to allow notifications, so "on by default" is as close as
the platform permits. **BUILT same day:**
- **Already allowed** (`Notification.permission = granted`) → subscribed silently on
  sign-in, no test buzz.
- **Not asked yet** → 1.5 s after sign-in, one explained card ("Turn on notifications?",
  coach / trainee wording, "you can turn any of it off in Settings") → **Turn on**
  triggers the phone's prompt; **Not now** re-asks after 7 days.
- **Opted out in Settings** → `push_prefs.all = false` on the account; never
  re-subscribed automatically (push-send already honours `all: false`). Turning push
  back on clears it. The per-type switches keep the opt-out flag.
- **Blocked in the phone** → left alone; Settings explains how to re-enable.
All notification types stay on by default. Both Settings / Profile wiring copies
updated. No SQL. Process: the anchor counter caught a miscount (7 edits, not 8) and
duplicates (two wiring copies) and reverted before anything was written.

---
## KF. Split screen: your set beside your coach's reference - BUILT (personal account)
**Owner 2026-12-17 21:35:** loop 3 "is a very nice design that we should incorporate in our app. Can we have the videos of the trainees merged half and half with the coach video? Estimate feasibility." **What exists:** library exercises keep the coach's reference video (`ref_video_path`) and its pose frames (`landmarks`: frames, fps, reps); a trainee's set keeps its video and a form score from `gradeForm` (trainee pose frames are used once and not stored). **Feasibility:** phase 1 - a "Compare with coach" button in the KC replay player when the exercise has a reference: two halves, You | Your coach, played in step (the reference stretched to the trainee's rep time, from the rep counts), loop, pause and frame-step both; no SQL. Phase 2 - gold circles and a label on the body part that differs most at the bottom of the rep, which needs the trainee's pose frames saved with the set (a small, down-sampled set of key joints; SQL for one column) or re-tracked on playback. Phase 3 (optional) - the coach can add it to a review. Risks: camera angle and side must roughly match the reference; older references without pose frames get the split screen without the highlight.
**Owner 21:39:** "What if the labels like 'heels lift' are set by the coach during voice-over feedback?" **Answer / revised plan:** yes - it fits the rule that the coach's judgement is the grade (BO: the automatic comparison is only an assist). The voice-over already records timestamped marks on the audio clock (CL: stroke, erase, pause, resume, seek; GP: positions relative to the picture), so a coach label is one more mark: `{t,kind:"label",text,x,y}` (plus a ready-made gold circle). In the review, the coach can switch to the split screen (trainee | reference), pause, tap the spot and pick a tag (from the set's tags or typed); the trainee's replay shows the gold circle and label at that moment, as in loop 3. The automatic highlight (old phase 2) becomes an optional suggestion the coach accepts or ignores - so no trainee pose data needs storing at first. Estimate: split screen in the replay player ~1 day; split screen in the review + label marks + replay ~1-2 days; no SQL (marks live with the existing voice-over data). Awaiting go.
**Owner 21:47: "yes go ahead". Built:**
- **Voice-over recorder** (coach review): when the set has a coach reference (`set_labels.coach_ref_video_path`, else the snapshot item's `ref_video_path`), a gold "Compare with your reference" button before recording turns on the split screen - trainee left (drawings and zoom stay relative to the trainee's picture), reference right, gold divider, You / Coach tags; the reference follows the trainee's clock, stretched so both reps take the same time (`kfSyncRef`). New tool **"◎ Label"**: a row of label chips (the set's tags first, then Heels lift, Go deeper, Knees cave in, Back rounds, Keep your chest up, Full range, Good depth, Type…); pick one, tap the video - the clip pauses there (a pause mark) and a gold circle with the label is placed (`{t,kind:"label",f:1,x,y,text}`). Erase all clears labels too. A split recording starts with `{t:0,kind:"split",ref}`.
- **Voice-over replay** (trainee's review, session detail's full review, the recorder preview, exercise notes): a split recording replays in split screen with the reference in step; labels appear at their moment (`kfDrawLabels` in `teleDraw`).
- **Replay player (KC):** "Compare" button when the exercise has a reference - You | Coach split screen in step; from session detail and the workout's set rows.
Not done: the automatic suggestion of a label from the form comparison (optional, later); the split choice cannot change mid-recording. Checked: gate; replay with a split mark and a label in Chromium (docs/brand/journey/kf-split-voiceover-preview.png). Not tested on a phone or in the recorder with a microphone.

## KE. Coach application redesign - BUILT (personal account)
**Owner 2026-12-17 12:14 (screenshot of the current form: name, qualifications, experience, specialties, a £ / ££ / £££ price band, note):** refine the application. What matters at launch: **the coach is in Ireland, is certified in some way, enough data to prioritise bilingual and trilingual coaches, and an accurate figure for what they want to earn per session** - to shape the platform's price range at launch. Finding: the price band is in pounds and vague. **Sample requested** (Nano Banana Pro, 40): four sections - Where you coach (lives and coaches in Ireland, county, town), Certification (main certification, awarding body, year, certificate upload), Languages you coach in (chips, bi- / trilingual badge), Your price per session (exact euro amount, lowest acceptable amount, online / in person / both). Building it will need new columns on the applications table (SQL) and the admin review screen to show them.
**Owner 12:20 on the sample:** Where you coach -> **tax residence: country and city only**; certification and languages good - **tooltip: coaches with several languages are prioritised**; price per session must say it is **not a commitment - pitches can change to fit the trainee**; **in-person sessions are out of scope** (removed); **add a niche question, 300 characters max**. Built straight from these notes (no second sample).
**Built:** screen "Apply to coach" in five gold-bordered sections - Tax residence (country list, Ireland first; city), Certification (main certification with suggestions such as Level 6 Personal Trainer (QQI), awarding body, year, certificate upload to storage, years of experience), Languages you coach in (chips + Other, "i" tooltip, "Bilingual / Trilingual or more - prioritised" badge), Your price per session (ideal and minimum, euro, to the cent; the not-a-commitment line), Your niche (300 characters, counter); optional note. The £ price band is gone. **SQL** `supabase/migrations_coach_application_v2.sql` (applied): 10 columns, niche and price checks, `submit_coach_application` (security definer: validates, forces status pending, keeps only the caller's own upload path); **direct insert revoked** - the old client insert could set `status` / `reviewed_by` itself (found while building; the admin update policy was already admin-only). **Admin:** applicants sorted by number of languages, then price; each card shows tax residence, languages with a bi- / trilingual badge, ideal and minimum price, certification with "View certificate", niche; a summary card "Asked price per session: median, range" for launch pricing. Preview docs/brand/coach-apply/apply-v2-preview.png (dark theme, real app in Chromium). Not tested on a phone; the admin view was not rendered with data.
**KE-2 - owner 12:25:** "ask openart for a new design based on this" - sample (40 credits) approved 12:27 (docs/brand/coach-apply/apply-v2-concept.png). **Restyled:** centred gold title with a gold progress line that fills as the six required answers are given; each section a gold-bordered card with a large ringed line icon on the left; fields with the label inside the box; gold outlined language chips (filled when chosen), gold "i" with a pale-gold tooltip, "Trilingual - prioritised" badge; upload strip shows the file name and a tick; gold niche counter. Kept beyond the sample: an "About you" card for the full name and an optional "Anything else" note. Fields, SQL and admin view unchanged. Rendered in Chromium (dark), not on a phone.
- 2026-12-17 20:35 owner: "approved design" (on the rendered preview). KE closed apart from the phone test KE-T1.

## KA. Apply to coach at the top of the profile - BUILT (personal account)
**Owner 2026-12-17 12:02:** "it's very hard for a user to find where to apply for being a coach. We should add an apply for coach button in the profile section." **Finding:** the card existed but was rendered last, below the Danger zone. **Built:** `applyCoachCardHtml()` - for trainees it now sits right under the level bar: gold whistle line icon, "Are you a coach?", one line on what coaches do, gold "Apply to coach" pill (opens the existing application screen); a declined applicant reads "you can apply again"; a pending application shows "Coach application sent" with the pending badge. The old block at the bottom is removed. Not done: a link from other screens (the landing page already has one).
**KA-2 - owner 2026-12-17 12:14:** the card was still hidden - the restyled profile (`styleProfileC`) folds every loose card into an accordion row, and an unknown one becomes "More". My mistake: KA was checked in code, not in the restyled profile. Fixed: the row now reads **"Apply to become a coach"** and opens the application directly; a pending application shows "Coach application · pending".

## KB. Session detail (trainee calendar) - BUILT (personal account)
**Owner 2026-12-17:** OpenArt sample approved (docs/brand/session/session-detail-concept.png, IY item 5). **Built:** `openSessionDetail(a)` - a full-screen overlay opened from the trainee's calendar for a submitted or reviewed session (was: the locked workout screen / the review screen). Back, gold Replay pill (first set with a video), title, date and "Reviewed by coach" seal (or "Waiting for your coach's review"), three stat tiles (exercises, sets, notes), the coach's summary, then one card per exercise with its muscle-group icon and a chip per set ("10 × 16 kg"; gold = the coach tagged or commented; dashed = skipped). Tapping a chip opens the set: video thumbnail (opens KC), the coach's tags and note. "Open the full review" keeps voice-overs and drawings one tap away. The coach's paths are unchanged. Checked in a harness with sample data (not on a phone).

## KC. Replay player - BUILT (personal account)
**Owner 2026-12-17:** sample approved (docs/brand/session/replay-concept.png, IY item 6). **Built:** `openReplay(path,title,tags)` - full-screen: close, title, "Traced" badge (the lines are baked into the clip, so it is a label, not a switch - differs from the sample's toggle), filmstrip of 8 frames with a gold playhead (tap or drag to seek), time, speed 1× / 0.5× / 0.25×, one frame back / forward, large gold play / pause, mute, and the coach's tags. Used by KB and by the done set rows on the workout screen. The old player (`playSetVideo`) stays for the coach's reference clips and library thumbnails, where its rotate button is needed.

## KD. Confirm dialog line icons - BUILT (personal account)
**Owner 2026-12-17:** sheet approved (docs/brand/icons/confirm-icons-sheet.png). **Built:** four 64-px line icons in `CF_IC` - goal (target and arrow), reopen, review (page and pen), star - replacing 🎯 / ↩ / 📝 / ⭐ in Mark complete (trainee and coach), Reopen, Send review and Leave a review. Drawn as clean SVG paths from the sheet rather than potrace (simple geometry).

## JZ. Landing page: hero loops and benefits - IN PROGRESS (personal account)

**Interview 2026-12-12 16:13-16:57 (owner answers):**
- **Audience:** trainees first (coaches keep their lower section).
- **Lead benefit / headline:** "Coaches compete for you"; hero button **"Post your goal - free"**.
- **Hero loops: AI mood shots (OpenArt), three themes:**
  1. **Home:** a chubby 30-year-old white man doing incline push-ups on his kitchen counter, looking at his phone for real-time form feedback; the Formtrace lines exactly as in the app.
  2. **Coach feedback:** like a video call - the middle-aged woman trainee's set is the main picture, the young ginger (Irish) woman coach on the phone's front camera bottom right; the video pauses and the coach circles an area while explaining (to read as the app's coach feedback recording, not a live call - Claude's note).
  3. **Comparison:** side by side - the chubby man's bodyweight squat next to a young Black man's reference squat (coach), both traced.
- **People:** ordinary people, as cast above.
- **Under the hero:** an animated **pitch race** (a goal card, three coach offers slide in with price + pitch video, the trainee taps one).
- **Further sections:** "Form traced, coach sees it" and "Pay only for reviewed sessions".
- **Lines:** OpenArt makes clean clips with no lines; the app's own tracer is run on them so the lines are genuinely ours; pause, circle and side-by-side composed in code.
- **Model:** owner: no Vivix; **Veo 3.1 lite, 1080p, 9:16, 4 s, no sound (120 credits a clip)** - chosen over Kling 3.0 (same price, sharper); a clip can go to 6 s (180) if a rep does not fit.
- **Order:** character stills first (~40 each) as start frames for consistent faces, then **one video at a time** so the owner can correct early. Estimate 800-1,400 credits.
**Progress:** 16:57 still 1 requested (the chubby man, kitchen, incline push-up start, phone's point of view).
- 16:59 owner: no phone in frame -> still 1 redone; 17:01 approved. Clip 1 (Veo 3.1 lite, push-up, same still as first and last frame) made; owner moved on 17:07.
- 17:07 still 2 (middle-aged woman, dumbbell Romanian deadlift, living room, side-on) - exercise chosen by Claude; 17:13 owner: build the video; clip 2 made (Veo).
- **17:18 owner finding: OpenArt does not understand fitness movements - "embarrassing for the fitness community"; everything else looks great.** Same problem seen on the loading video. **Decision:** motion from a real reference clip via OpenArt **Recreate Video** (video-swap): the owner films the correct rep, OpenArt swaps in the approved cast and room, keeping the motion; our tracer then runs on it.
- 17:22 owner's RDL reference (15 s, 4K portrait); trimmed to one rep 9.0-13.2 s, 1080x1920, no sound (docs-free, sent to the owner, uploaded through the picker). Claude noted the rep bends the knees a lot (reads closer to a deadlift) and has no dumbbells.
- **Price (quoted by OpenArt for 4.2 s, 9:16):** 1080p 1,580 / 720p 675 / **480p 345** credits; Claude recommended 480p (landing frames ~300 px wide; lines drawn in code at full sharpness). Four movement clips at 480p ~1,380. **17:27 owner: go** - RDL Recreate Video at 480p running (345).
- 17:31 owner: RDL swap "very good". 17:32-17:35 coach still (young ginger woman) redone twice - no phone in the shot (the phone IS the camera), eye contact with the lens; coach talking clip made with Veo (no exercise). 17:38-17:40 reference coach still (young Black man), moved to a home kitchen similar to the trainee's (owner: the coach demonstrates where the trainee will copy it).
- 17:46 owner's incline push-up reference (20.5 s); trimmed to one rep 9.2-13.4 s; Recreate Video at 480p with the man **and** the kitchen swapped (345) - **owner 17:54: movement messed up**. Cause: replacing the room too makes the tool repaint almost everything, and it smooths the movement towards a "typical" one. Re-run (345) changing **only the person**, prompt "recreate exactly, frame for frame ... do not change, smooth or reinterpret the movement" - **owner 17:58: "exactly as I want it". Owner: this is the only method from now on** (rule added to CLAUDE.md Conventions). Consequence: movement clips keep the owner's own room as background; the earlier Veo push-up and RDL clips are superseded (the RDL swap, room changed, was approved by the owner and stays unless he says otherwise).
- **2026-12-14 09:20 - page copy and sections BUILT (no videos needed):** H1 "Coaches compete for you", new lead, every CTA "Post your goal - free" (header button "Post your goal"); new **pitch race** section ("Post once. Coaches pitch. You choose.": a goal card, three example coach offers slide in with rating, pitch-video icon and weekly price, one glows "You chose", 9 s loop, static for reduced motion, marked "Example for illustration - names and prices are not real offers"); **"Your form, traced. Your coach sees it."** (three ticks); **"Pay only for sessions your coach reviews"** (three ticks with the app's own rules + an example week: 2 reviewed at EUR 1, 1 missed at EUR 0.50 = EUR 2.50 of EUR 3). Preview docs/brand/landing-jz-preview.jpg.
- **Blocked for the loops:** this workspace cannot download from OpenArt's file server (cdn.openart.ai refused by the network allowlist) - the owner sends the finished clips (push-up person-only, RDL, coach talking) or allows the host; the two squat references are still to be filmed. Then: run our tracer on the clips, compose the coach loop (pause + circle + corner picture) and the side-by-side, wire LP_VIDEOS and the captions.
- **2026-12-14 09:10-09:30 - loops 1 and 2 BUILT.** The owner attached the three clips. Tracer: @mediapipe/pose (local models) in headless Chromium, drawing with a verbatim copy of the app's `drawFigure` / `smoothPose` - the lines are the app's own. Mistake on the way: the first run seeked the video element, which this Chromium cannot decode (H.264), so frames froze; fixed by extracting frames with ffmpeg and feeding images. **Loop 1** `img/lp/lp-pushup.mp4` (4 s, traced push-up). **Loop 2** `img/lp/lp-coach.mp4` (7 s): traced RDL, coach clip in a gold rounded corner frame, pause at the bottom ("Paused" chip, picture dimmed), gold circle drawn round the hips. **Owner 09:23: coaching point "Maximize your squat depth", circle on the bottom** - written "Maximise" (British English rule); owner approved 09:28. Corner picture moved inward so the side phone's crop (40% position) keeps it whole. Wired: `LP_VIDEOS=[null, pushup, coach]` with webp posters, `aria-hidden`; slot 1 caption "Your form, traced", slot 2 "Your coach's feedback"; slot 0 keeps the workout still until loop 3. 540x960, 133 KB + 319 KB, lazy (load when on screen). **Not done: loop 3 (squat comparison)** - waits for the owner's two side-on squat clips (same angle), then two person-only swaps at 480p (~345 each, quote first).
- 2026-12-14 11:48 owner tested the live landing page (private window): "It looks good" - JZ-T1 passed. Mistake: the handover-refresh commit was pushed with the CLAUDE.md anchor missed (the edit script and the git commands were not chained); docs only, fixed in the next commit.
- 2026-12-17 owner: make sure no value is lost when the OpenArt month ends (about 23 Dec, unconfirmed). OpenArt's help: monthly credits reset and do not roll over; history is kept only with an active subscription. Saved the three approved source clips (push-up and RDL swaps, coach talking) to `docs/brand/landing/src/`. Still only on OpenArt: the four cast stills (needed for loop 3). Balance 3,542.
- 2026-12-17 11:29 owner: start the three ~40-credit samples (session detail, replay player, confirm icons) - made (120 credits), all approved 12:02 and built as KB-KD. Owner will film the two squat clips for loop 3.
- 2026-12-17 20:57-21:15 **JZ loop 3:** owner filmed two squats in one spot; **1000030110 (heels lift at the bottom) = trainee, 1000030112 (feet flat) = coach** (checked on cropped stills of the feet). Trimmed to one rep each (4.7 s / 4.2 s, 1080x1920, no sound). **Owner asked to change the environments too** - against the person-only rule (the room change made the push-up drift), so agreed plan: trainee first, check the movement, then the coach. Take 1 (kitchen, 415 credits): movement held but the camera rose and a worktop hid him below the waist - rejected by the owner. Take 2 (living room, 415; prompt: low floor camera, whole body head to feet, nothing in the foreground): **approved by the owner 21:15** - full body, depth and heel lift kept; traced with our tracer (foot line shows the heel rise). Saved as docs/brand/landing/src/squat-trainee.mp4. Coach take (studio, 345): **approved by the owner 21:23** - feet flat, full depth; saved as docs/brand/landing/src/squat-coach.mp4. Both traced and composed side by side (You | Your coach, gold circles on the feet at the bottom, "Heels lift" / "Heels down", caption "Same squat, traced"; 5 s, 540x960) - preview sent; **owner approved 21:35** - wired into landing slot 0 (`img/lp/lp-compare.mp4` + poster, caption "You vs your coach"). **All three JZ hero loops are live.** Rule refinement: an environment change can hold the movement **if the prompt pins the camera (same low position, whole body visible, nothing in the foreground)** - still check every take frame by frame.

## JY. Modern calendar on the coach's view of a trainee - BUILT (personal account)

**Owner 2026-12-11 (answer to the JX question): "Build it for coaches".**
**Built:** on the coach's page for one trainee, the old month grid becomes the hidden backing of the Month view (other code still reads it) and the same **Weeks / Month** switch as the trainee's own tab sits above (`cvCoach` flag, set only for that view). **Weeks:** this week's sessions with a ring; assigned-but-not-done rows say "Assigned · any day" (no Start); every empty slot has a gold **Assign** (`assignWorkoutFlow`); under the week two coach jobs - **Calorie goal** (shows the goal or "Set this week's", opens `openMacroGoalSheet`) and **Call this week** (shows the call day or "Arrange it", centres on the Calls card); when the week is complete, **Assign next week**. **Month:** tapping a week shows its sessions ("Assigned" instead of Start) plus Assign and Calorie goal for the current and future weeks. The old "This week" card is hidden in this view (the Weeks view has the same numbers and the Assign button). JX's centre-on for the calorie task now lands on the Weeks view's Calorie goal button. If the new view fails to draw, the old grid stays (logged to the console). Preview docs/brand/journey/coach-calendar-preview.png (sample data); not tested on a phone (JY-T1).
**Not done:** the "Upcoming" week lines in the Weeks view have no Assign button yet (use Month or the week's slot).

## JX. Coach points claimed; Calls / Calories tasks land on the right trainee - BUILT (personal account, SQL applied via MCP)

**Owner 18:28:** "The coach's tasks do not have a claim button, they get auto-claimed. The 'arrange weekly calls' task on coach home redirects to the old calendar. It should redirect alphabetically to the first trainee's (with unassigned weekly call) calendar (the modern one) and center on the calls. Same logic for the set this week's calorie goals home task."
**Cause (points):** the coach-action triggers (`_coach_action_points`: review 5, assign 2, counter 3, call 3, calorie goals 2, Stripe setup 20, Open goals 1) wrote straight into `points_ledger` - against the rule that rewards are claimed (IB); Home only showed "+N" pops for points already paid.
**Built:** `migrations_coach_points_claimed.sql` - new `points_pending` (RLS, own rows readable, server-written); `_earn_points` records an earned reward (skipped if already paid); the triggers now call it; `my_pending_points()` (grouped by kind) and `claim_pending_points(reason)` (pays through `_award_points`, marks claimed; a second claim pays 0) for `authenticated`. App: `coachClaimRows` puts a "Points to claim" block on the Needs you card - one row per kind ("Reviewed a session ×3") with a gold **Claim +N** and the claim burst; the old auto-pop (`showNewCoachPoints`) is no longer called on Home. Points already paid stay paid. Verified (rolled back): earn -> pending only; claim -> +5 in the ledger; claim again -> 0; rights authenticated only, `_earn_points` internal.
**Tasks:** `coach_todo_targets` now orders Calls and Calories targets by the trainee's name (A-Z). From Home the coach lands on that trainee and the page centres on the **Calls card** (`#eng-calls`) or **this week's nutrition goal** row, with a short gold flash.
**Not done - question to the owner:** "the modern calendar" - the Weeks / Month calendar (IE) exists only on the trainee's own Training tab; the coach's view of a trainee still uses the older month grid. Building the coach version is a separate piece of work (asked 18:40).

## JW. Counter offer locks the offer for the trainee - BUILT (personal account, SQL applied via MCP)

**Owner 17:57:** "I accepted a counter offer but it doesn't show up in trainee Goal." **Investigated:** offer "Weight loss" (Harvey -> Alex): the coach accepted the change at 17:56:20 (offer back to pending at EUR 2.50 / week, trainee pushed "Your change was accepted"); at 17:56:37 the trainee account declined it through `decline_offer` (no reason; coach pushed "declined your offer"), so it left the pending list. **Owner 17:59:** "When a trainee counteroffers a goal, it shouldn't be possible for them to accept or decline it on top of that. The goal should be locked. I rejected a goal I had sent a counter offer for."
**Cause:** (1) JR's `decline_offer` accepted a `countered` offer as well as a pending one (my choice when building JR - a mistake against the counter rule); (2) the app has no live sync, so a trainee screen drawn before the coach answered still offered Decline, which then acted on terms the trainee had not seen.
**Built:** `migrations_counter_lock.sql` - `decline_offer` and `counter_offer` refuse a countered offer ("your proposed change is waiting for the coach"); Accept was already pending-only. App: `offerFresh(o)` re-reads the offer before Accept, Decline and Propose a change; if its status or terms changed (counter waiting, coach accepted / kept, terms changed) it says so and redraws instead of acting. The countered offer card now says "This offer is locked until your coach answers". **Verified as the trainee (rolled back):** decline on countered - refused; counter on countered - refused; decline on pending - allowed; rights unchanged (authenticated only). The declined "Weight loss" offer was left as is (owner's own tap; can be restored on request).

## JV. Coach answers a counter on the goal card - BUILT (personal account)

**Owner 17:46** (screenshots: the Your sent offers sheet with the counter box; the Open goals card): ask OpenArt to redesign counter offers to draw attention and show them in the Goal (Open goals) tab, not the sent-offers sheet. One sample from the owner's two screenshots (uploaded through the picker) + the approved dialog style; **owner 17:52: approved, get the SVGs** (docs/brand/journey/coach-counter-concept.png).
**SVG:** the arrows-over-balance icon traced from the concept (docs/brand/icons/counter-scale.svg, no credits). The concept's own tab bar and stray labels ("Inter", "Montserrat") were not copied - the app's bar stays.
**Built (`coachCounterPanel`):** the goal with a counter opens by itself in Open goals with a gold glow; on its card a gold-bordered panel: icon, "{first name} proposed a change", "{h} to respond" chip, "You offered" vs "{name} proposes" rows (Weeks, Sessions / week, Price / week - changed values in gold with ↓ / ↑), "Total X → Y" when it changes, the trainee's note if any, "After {h} your original terms stand and the trainee decides.", gold **Accept the change** and outline **Keep my terms**. Both open the on-theme confirm with an optional note back (replaces the browser `prompt`), then the same `respond_counter` rpc. The goal card no longer offers "Send an offer" while a counter waits. **Your sent offers** no longer lists counters on open goals (so its "n to answer" chip goes); a counter on a goal the coach hid still shows there. Preview docs/brand/journey/coach-counter-preview.png; not tested on a phone (JV-T1).

## JU. Weekly charge can exceed the weekly price - FIXED 2026-12-11 (found by the GJ money tests)

**Found by** `supabase/tests/money_rules.sql` test 4. `recompute_cycle` caps the reviewed sessions at the agreed number, but adds the missed-session charge on top without a cap: EUR 9 / week, 3 agreed, 50 % for a missed session; a week holding 4 reviewed + 1 missed is charged 9.00 + 1.50 = **10.50**. The trainee's Payment details says the committed total "is the ceiling: you pay only for sessions actually reviewed".
**How likely:** low - `close_week` moves extra sessions to the following week when it is over the cap, and coaches assign up to the cap; but the charge function itself has no ceiling. **Live data: no week charged above its weekly price** (check 25 = 0).
**Proposed fix (needs owner go - money rule):** count missed sessions only up to the agreed sessions left after the reviewed ones: `missed_billable = least(missed, agreed - least(reviewed, agreed))`, so a week never exceeds the weekly price. Then test 4 passes.
**Owner 17:25: go. Fixed 17:50** (`supabase/migrations_cycle_ceiling.sql`, applied via MCP): `recompute_cycle` charges missed sessions only up to the agreed sessions left after the reviewed ones, and caps the week's total at the weekly price after rounding; `missed_count` still records every missed session. Re-tested (rolled back): 2 reviewed + 1 missed = 7.50 (unchanged); 4 reviewed + 1 missed = 9.00 (was 10.50); 4 missed of 3 agreed = 4.50; execute rights unchanged (internal function - neither `authenticated` nor `anon`). Weeks already recorded are untouched (none was over).

## JT. Counter offer: exact price per session - BUILT 2026-12-11 (owner, 2026-12-11 16:23)

**Owner:** "Counter offer should have the ability to select the exact amount per session, not limited by the bar. If I wanna do 2.6667 euro per session I should be able to do it."
**Current state (JQ):** the price is per **week**, changed by − / + steps (EUR 0.50 / 1 / 5 by price size) or the slider (50-120 % of the coach's price); no typed entry, no per-session view.
**To decide when building:** let the trainee type a per-session amount (and keep per week in step: weekly = per session × sessions / week); how many decimals to store - `counter_weekly_cents` is whole cents, so EUR 2.6667 × 3 = EUR 8.0001 / week rounds to EUR 8.00 (store per-session in a new column, or round and show the rounded figure). Slider and steppers stay as shortcuts.
**Built 16:45:** an exact "per session" box under the weekly price (`#co-per`, decimal keyboard, comma accepted, up to 4 decimals shown). Typing it sets the week = per session × sessions, rounded to the cent (money moves in cents; `counter_weekly_cents` unchanged, no SQL): EUR 2.6667 × 3 = EUR 8.00 / week = EUR 2.6667 a session. The typed figure is kept as the source while sessions change (4 sessions -> EUR 10.67 / week, box still 2.6667); the − / + price steps and the slider clear it and work on the week again. Typed values are not limited to the slider range. Checked in a browser mock (2.6667 -> EUR 8; +1 session -> EUR 10.67, 2.6667 kept); not tested on a phone.

## JS. Claimed points recorded in the database - BUILT 2026-12-11, SQL applied (owner, 2026-12-11 16:23)

**Owner:** "Claiming points for tasks should be marked in the database so a user does not have to reclick / reclaim points when they log again through a device or computer."
**Current state (first look, to verify when building):** the claims themselves go through server functions (`claim_daily_task`, `claim_daily_bonus`, `claim_weekly_quest`), but parts of the "already claimed / day complete" state on Home are read from the browser's local storage (e.g. `ft-dcdone-<user>-<date>` for the day bonus and the card flip), so a new device or a cleared browser can show a Claim button again for points already paid.
**To do:** the Home card reads claimed state for every daily task, the day bonus and weekly quests from the server (points ledger / claim records) on load; local storage only as a cache; check the claim functions refuse a second claim (no double pay).
**Built 16:40:** server `my_daily_claims(day)` (read-only, security definer, own rows only, authenticated execute) returns today's claimed keys from `points_ledger` refs `daily:<task>:<user>:<day>` (workout vs rest told apart by the reason; `all` = the day bonus). Home's checklist calls it before drawing (`syncDailyClaims`, cached 30 s) and writes the result into the local cache keys the card already reads, so a claimed task shows "✓ +N", the day bonus shows no Claim and the card may flip; claimed tick tasks (Slept 8 hours, budget, rest day) show done on every device. The claim functions were already safe against double pay (`on conflict (ref) do nothing`). Verified as the owner's user: today = all, login, macros, sleep, weigh. Weekly quests already came from the server (`weekly_quests_sync`). Not tested on a second device yet (JS-T1).


## JR. Decline with a reason - BUILT (personal account, SQL applied via MCP)

**Owner 14:59:** a confirmation window for Decline with a reason that reaches the coach, similar to the Accept UI. No OpenArt sample (owner asked for it built, same dialog).
**Built:** `openDeclineDialog` on the shared confirm (red-orange border, line X icon): "Decline this offer?", "Let {coach} know why - it helps coaches pitch better next time.", one-choice chips Price / Schedule / Chose another coach / Not the right fit / Other (optional), optional note (500 chars), red "Decline offer", grey "Keep the offer". Both trainee decline buttons (normal and on-hold) use it. `openConfirm` gained an `extra` slot.
**Server:** `migrations_decline_reason.sql` - offers.decline_reason (checked list) / decline_note / declined_at; `decline_offer(offer, reason, note)` security definer, trainee only, pending or countered only; execute for authenticated only. `push_on_offer` gains "{trainee} declined your offer · {reason}" to the coach (only for decline_offer declines, so auto-declines on accept stay silent).
**Coach sees it:** reason and note under the "Not selected" row in Open goals → sent offers, and on the Home "Offer declined" card when one is unseen.
**Owner 15:01: approved** as built (docs/brand/journey/decline-dialog-approved.png). **Fix on the way (JP bug):** the empty facts / question blocks showed on every confirm without facts - `display:flex` beat the `hidden` attribute; now forced hidden. Static render checked; not tested on a phone.

## JQ. Counter offer redesign - BUILT (personal account)

**Owner 14:55** (screenshot of the old sheet): reimagine it to encourage negotiating on price for better terms without losing the coach's interest; on theme, like the Accept dialog. One sample; **owner 14:57: approved, iterate** (docs/brand/journey/counter-offer-concept.png).
**Built:** `openCounterSheet` - the sheet becomes a floating gold-bordered card (`#sheet-lib.co-mode`, removed in `closeSheet`): balance-scale line icon, "Propose a change", lead line; **price as the hero** (big value with − / + steps of €0.50 / €1 / €5 by price size, a gold slider from 50 % to 120 % of the coach's price, "Coach asked X / week · You propose Y / week"); a hint that turns red-orange past a 25 % cut ("may lose the coach's interest"); Weeks and Sessions / week steppers (1-104, 1-14); optional note plus Budget / Schedule / Longer commitment chips (sent as "Budget · Schedule - note"); live summary "N sessions over W weeks" and "You would pay at most X - Y less / more" (incl. service fee vs the original offer); gold Send proposal, grey Cancel. Same `counter_offer` rpc and validation. Static render checked; not tested on a phone.
**Note:** the "10-20 % off" advice was my placeholder in the brief (flagged to the owner at 14:55), not data; change the copy if real acceptance data says otherwise. **Owner 2026-12-11 16:40: keep the 10-20 %.**

## JP. Confirm dialog on theme - BUILT (personal account)

**Owner 14:48** (screenshot of "Accept this offer?"): redesign on theme, 1 sample. **Owner 14:52: approved** (docs/brand/journey/confirm-dialog-concept.png).
**Built:** the shared `openConfirm` dialog (every confirm in the app): gold hairline border with a soft gold glow, 24 px corners, Montserrat title, traced-line icon instead of the filled circle (default check-in-circle; danger = red warning triangle and red-orange border / button; emoji icons passed by older callers still show as text), flat gold pill Accept with glow, Cancel as quiet grey text. New optional `facts` (icon + text rows in a bordered block) and `ask` (closing question). Accept-offer uses them: handshake icon traced from the concept (docs/brand/icons/confirm-handshake.svg), "8 weeks" and "At most €24 in total - charged only for sessions that get reviewed", then "Would you like to proceed?". Text set with textContent. Checked in a static render; not tested on a phone. **Owner 2026-12-11 16:40:** the confirms that still show an emoji (goal complete 🎯, reopen ↩, send review 📝, leave a review ⭐) get line icons via the OpenArt shopping list (DESIGN_ASSETS) - not generated yet. First attempt at the handshake was hand-drawn and looked wrong - replaced with the trace before pushing.

## JO. Coach Library tab icon - BUILT (personal account)

**Owner 2026-12-11 16:40:** no OpenArt icon for the admin Review tab - it keeps the ★ glyph.

**Owner 14:39** (screenshot): the Library tab still used the text glyph ✎, unlike the traced icons. One OpenArt sample (open book, outline, grey / gold active); **owner 14:41: approved** (docs/brand/icons/library-book-concept.png). Built as `TAB_ICONS.library`, a stroked 24-px SVG (currentColor, 1.3 stroke) rather than a traced fill - geometric enough to draw exactly. Review (admin) still uses ★.

## JN. Trainee offer view redesign - BUILT (personal account)

**Owner 14:13** (two screenshots of an expanded offer on the Goal tab): feed the fields to OpenArt, apply space management, make Accept / Decline / Propose a change draw attention; Payment details is an on/off area - design both states; 3 samples. Three samples (one prompt, both states side by side; fields listed verbatim, nothing else). **Owner 14:24: approved** (docs/brand/journey/offer-view-concept.png).
**Built (code, not tested on a phone):** the offer facts (Length, Sessions, Dates, Price) get gold line icons (hourglass, list, calendar, euro - drawn in code; `offerDetailRows` is shared, so coach-side offer views get them too); Payment details is a plain toggle row inside the card with a gold chevron (down closed, up open), the explainer title in gold; the pending-offer actions become a decision bar - **Accept** (solid gold, glow, first), **Propose a change** (gold outline), **Decline** (red-orange outline) - sticky at the bottom of the screen above the tab bar while the offer is open; the "+ Post a goal" button hides meanwhile (restored on close, on navigation and when the list re-renders). Same handlers (accept confirm, counter sheet, decline). **JN-2 (owner screenshot 14:29):** the bar floated mid-card over the video - a sticky offset counts from inside the list's 120 px bottom padding, so 76 px put it ~200 px up; now `bottom:-110px` (checked in Chromium: 10 px above the tab bar). My mistake: I pushed without rendering the open offer. The on-hold variant (another offer's counter pending) is unchanged.

## JM. Send an offer redesign - BUILT (personal account)

**Owner 13:47:** redo Send an offer with OpenArt: the whole setup on one screen without scrolling; exciting for the coach, reminding them that a carefully crafted pitch is the recipe for a good acceptance ratio. First sample was generated from a text brief and showed content that is not on this screen (exercises) - owner: base it on the screenshots. Second sample used the owner's two screenshots as references (uploaded through the OpenArt picker); **approved 14:02** (docs/brand/library/send-offer-concept.png).
**Built (code; layout checked in a desktop mock at 390x844 - fits with Send offer visible):** the pitch video is the dashed gold hero at the top with the owner's line; Goal (read-only, gold) and Focus as icon fields; Length and Sessions / week side by side with up / down buttons (Sessions is now a 1-7 number field instead of a select); Start date and Price / week (currency chip, **euro first**, owner 2026-11-28 "Euros will be used 99.99% of the time"); "If a session is missed (%)" as one row; the payment explanation collapses into one line ("€40 / week · €13.33 per reviewed session · missed: 50%") that expands to the full explainer on tap. Ids, validation, the recorder and sending are unchanged; the requested-length / sessions hints (HY) stay, under the fields. Two cost-of-credits notes: ~72 credits (the first, text-only sample was wasted - I should have used the screenshots from the start).

## JL. Flip after the day-bonus claim - BUILT (personal account)

**Owner 2026-12-11 13:27:** when all daily tasks are done the card flipped to the weekly side before "Claim +10" was tapped; flip after the claim animation instead. **Built:** `mountQuestFlip` takes the trainee's day-bonus key; while the bonus is unclaimed the card stays on (and returns to) the daily side, and the auto-flip is handed to `el._qfAfterClaim`, which the claim calls 1.4 s after the coin burst ends and the Day complete celebration starts. Once claimed, later visits behave as before (remembered side). Coach checklist unchanged (no claim button there).

## JK. Goal feedback survey redesign - BUILT (personal account)

**Owner 11:42:** completion survey (screenshots docs/brand/survey/old-1..6.png: 15 questions in one long scroll, a text box under each): optimise space, make it easier to complete than skip. One OpenArt sample requested (one question per screen, big tap targets, "Add a note" link, Back / Skip; progress "Question 5 of 15 · about 1 minute left"). **Owner 11:45:** showing the number of steps may lead people to skip everything - will it survive a change in the number of questions? Answer: yes, it is built from the question list. Options offered: bar without numbers / front-loaded bar / no indicator. **Owner 11:52: option 1 - a thin bar, no numbers or time.**
**Built (code, all survey kinds - trainee, coach, exit):** `openFeedbackSheet` rewritten - thin gold bar (share of questions passed, no numbers), the question large, answers as full-width rows (1-5 scales show number + word; choices the text; 0-10 as a 6-column grid with "Not at all / Definitely"); one tap answers and moves on after 0.2 s; "Add a note (optional)" opens a small text box for that question; Back / Skip question (Next once answered); the last question shows Send feedback. Closing part-way saves what was answered (submitted_at left empty) so it is not lost. Same table, same upsert, same coach hand-off after sending.

## JJ. Outage: app stuck on "Starting Formtrace" - FIXED (personal account)

**Owner 11:25 / 11:27:** formtrace.ie (with or without ?survey=) stayed on "Starting Formtrace". **My mistake (JI, pushed ~11:18):** a new top-level line filled the Post a goal focus icons with `packSvg(...)`, which reads `PACK_SVG` - a `const` declared ~900 lines further down. In a real browser that threw "Cannot access 'PACK_SVG' before initialization" while the module loaded, so nothing after it ran and the loading screen never cleared. The gate missed it: its stub DOM returns no elements, so the callback never ran. I first blamed a second open tab (wrong guess, stated as unconfirmed). Reproduced in real Chromium (Supabase and MediaPipe stubbed), fixed by filling the icons inside `openListingNew`, verified the app now leaves the loading screen.
**Prevention:** `tools/boot-check.cjs` - loads the app in real Chromium and fails on any load error or a loading screen that never clears; added to the CLAUDE.md gate as the fifth check, with the rule: top-level code must not read a const declared further down.

## JI. Post a goal redesign - BUILT (personal account)

**Owner 2026-12-10 11:18:** OpenArt sample adopted (docs/brand/journey/post-goal-concept.png) - "take all SVGs from OpenArt and build it". No new sheet was needed: the focus icons are the goal-category set already traced from OpenArt (IX `icons-goal-shop`), the camera is the coach-home camera.
**Built:** Goal / Plan / Video strip at the top (each fills gold with a tick once its part is done: title + focus, weeks + sessions, a recorded video); "What do you want to achieve?" large gold title field; Focus as a 3-column grid of icon tiles - Fat loss, Strength, **Muscle gain (new option)**, Mobility, Technique, Rehab; "How long and how often" as two -/+ steppers around the existing inputs (1-52 weeks, 1-14 sessions); "Details for coaches"; Goal video as a dashed gold frame with a camera and the hint under it. Ids, saving and the recorder are unchanged. **Not built:** the concept's "Coaches usually reply within 24 hours" line - I put it in the brief myself and it is not a measured fact.

## JH. Your journey (goal complete) redesign - BUILT (personal account)

**Owner 2026-12-10 11:18:** OpenArt sample adopted (docs/brand/journey/journey-concept.png). **Built:** hero "GOAL COMPLETE" / "Your journey" / goal - n weeks with the gold seal (the quest-complete seal SVG); transformation card with a gold border, the first and last check-in photos of the goal labelled with their week, "Play your timelapse" (the existing player); weight change with "x kg now", "Started at", a gold pill with the change and a gold curve of the goal's weigh-ins; three stat tiles (best streak, check-ins, personal bests) with gold line icons; the PB list with gold values; Continue (gold outline) / Share. Same data sources as before (journeySummary, personal_bests_in_range) plus check-ins and logs for the photos and curve.

**Also 2026-12-10 (JF list):** the **Claim +10 animation**, built in code as the owner asked (`claimBurst`): the pill flashes, a gold ring expands, twelve F-coins burst and fall, "+10" rises, then the Day complete celebration plays; reduced motion skips it. **Survey for screenshots:** open the app with `?survey=completion` (or `?survey=exit`) and the feedback card shows on Home again for the latest completed (ended) goal, answered or not. **Owner 11:25: both links stayed on "Starting Formtrace".** Not reproduced here (the sandbox cannot load the Supabase script). The loader only hides after the auth session and profile load, which do not read `survey`; my best guess is the auth session lock held by an already-open Formtrace tab or the installed app while a second copy starts - unconfirmed. Replaced as the way to get screenshots: **Review -> Goal feedback -> "Open completion survey" / "Open exit survey"** opens the sheet for your own latest completed / ended goal (the URL parameter is kept). Asked the owner whether plain formtrace.ie loads.

## JG. Owner report 2026-12-10 11:08 - IN PROGRESS (personal account)

- **"Bottom bar icons became light blue":** not a change from this week - the attention glisten on tabs (Training, Goal) uses `--attn`, which colour-blind mode still set to teal (#2BD4A0 dark, #0A7A5C light) on purpose (an old note: it had to differ from the accent). Owner: the whole app is one colour. Now gold in colour-blind mode too (#FFE08A dark, #8A6D00 light), as in normal mode.
- **Deleting a check-in photo failed** ("null value in column photo_path violates not-null", docs/brand/journey/bug-checkin-delete-2026-12-10.png): every delete path set `photo_path` to null, which the table refuses. All three (Training check-ins, the engagement page, the day sheet) now delete the check-in row (RLS "checkins own" allows it). The stored file is left in storage, as before.
- **Measurements tile "now below Personal bests":** the tile order (TR_TILES) has not changed since 2026-11-25 and the grid is 2 columns (Calendar Weight / Macros Check-ins / PBs Measurements / ...). Asked the owner for a screenshot to see what moved.
- **OpenArt:** one sample each for the goal-complete "Your journey" screen and the trainee "Post a goal" screen (described from the owner's screenshots; style refs = coach home / library concepts). The survey and the Claim +10 animation were not requested (no screenshot / an animation, which is better built in code).

---

## JF. Owner list 2026-12-10 - BUILT (personal account)

**OpenArt shopping list (logged in docs/DESIGN_ASSETS.md, not generated yet - one sample each when the owner says go):** (1) "Claim +10" day-bonus animation when all daily tasks are done; (2) the goal-complete "Your journey" screen, still pre-OpenArt (docs/brand/journey/journey-current.png); (3) the survey on completed goals, to polish; (4) the trainee "Post a goal" screen, to reimagine (docs/brand/journey/post-goal-current.png).
**Built (code; not tested on a phone):**
- **Check-ins:** tapping a week's photo in Training -> Check-ins shows a bar "Week n · date" with View / Replace photo / Delete. Replace opens the camera for that date (the save updates the same check-in); Delete is the existing confirm (long-press still works). Before, the first photo opened the viewer and others only switched the comparison.
- **Goal share image** (`drawJourneyStory`) rebuilt: "GOAL COMPLETE", title up to 3 lines with an ellipsis (was cut at 2 and could overlap), weeks, three stat cards with gold line icons instead of emoji (scale drawn in code, flame and camera from the coach-home set), traced-line F + FORMTRACE + **formtrace.ie** (was formtrace.app, old text logo). Preview: docs/brand/journey/share-image-preview.png. The streak share image (`sbState`) also loses its emoji and gets the same logo / formtrace.ie footer.
- **Share -> tell friends:** the journey Share button now asks "Share as an image" or "Tell my friends on Formtrace": pick friends (all ticked) -> `share_goal_with_friends(p_eng, p_to[])` (new, security definer, applied via MCP, journaled) pushes "<name> completed a goal / \"<title>\" - send your congratulations" to each confirmed friend (kind achievement, opens Social), once per friend per goal; only the goal's trainee, only completed goals. Friends already see the goal in their In touch feed with Congratulate.
- **Measurements:** "Last measurement: n days ago" under the card title; red with "- time to update" once a new quarter has started without one (the card's quarterly cadence).
- **After "<goal>" card:** the "See offers" button is gone; only "Post your next goal".

---

## JE. Weight trend in the Training weight card, in gold - BUILT (personal account)

**Owner 2026-11-30 21:33:** "The weight trend chart should be in the training weight UI as well but in golden for trace color."
**Built:** `weightJourneyEl` (Training -> Weight) shows the same `weightSparkline` as Home (last 30 weigh-ins, kg change, entries / latest) right under its title, when there are 2+ weigh-ins. The weight colour token `--ch-weight` is now gold in every theme (dark #E8B923, light #B8960A, colour-blind #E8B923), so the Home trend is gold too - and so are the measurement mini-charts (`measureMini`), which share the token. Say if measurements should keep their own colour.

---

## JD. Coach New exercise redesign - BUILT (personal account)

**Owner 2026-11-28 00:42:** redesign the coach's Add new exercise screen. One OpenArt sample; **owner 00:50: approved** ("You already have the SVG for the body with the muscles") - docs/brand/library/new-exercise-concept.png.
**Built (code; layout checked in a desktop mock):** the example video moves to the top as a 16:9 dashed gold hero ("Record example video" / "Show one clean rep with correct form - this is what trainees see"); tapping it starts the existing reference recorder; once a video exists the hero shows it with the state caption, and "Review recording" / "Re-record" links sit under it. Exercise name: large gold-outlined field. Type: a two-option segmented control with dumbbell / stopwatch icons and a one-line hint for the chosen type. Muscle groups: the JA body map beside the chips, selected groups glowing gold (Full body lights everything), "main" tag on the first pick, hint line. Gold section labels; "Note: sets and reps are chosen when you add it to a workout". Save & add another / Save to library unchanged. All element ids kept, so saving, recording and the interval type work as before.
**Not built:** "Upload from gallery" from the concept - the reference needs pose landmarks extracted from a recording made in the app; uploading a gallery video would need that extraction run on a file. Logged as a possible follow-up.

---

## JC. Coach Payments redesign - BUILT (personal account)

**Owner 2026-11-28 00:16:** completely redesign Library -> Payments for coaches: the whole picture of the next payment run - how much, its date, from which trainees, and why. One OpenArt sample; **owner 00:36: "Euros will be used 99.99% of the time anyway. I like this layout a lot. Copy it faithfully."** (docs/brand/library/payments-concept.png).
**Built (code; checked in a desktop mock with sample data, not on a phone):** `renderCoachPayments` rewritten. Data: `coach_payment_summary` (unchanged) + the coach's `payment_cycles` (RLS lets parties read), engagements, offers (currency from `price_text`, euro by default), trainee profiles and the week's `assigned_workouts` (status `submitted` = waiting review). The run = every pending / payable cycle paid on the next payment date (plus payable cycles from before it). Hero card: amount, long date, "in n days" pill, segmented bar (earned gold / waiting striped / to train grey / missed red-orange tick), legend, colour key, and a gold "n sessions waiting for your review - €x" strip with Review (opens the trainee). By trainee: avatar, name, "€96 / week · 2 workouts · €48 each", chips (tick n reviewed, clock n waiting, cross missed, empty per session still to train), amount ("so far" when nothing earned yet), chevron expands the week's sums and an Open button. Why this amount: reviewed × per session, waiting review ("add €x if reviewed before Sun 23:59"), missed (not paid, or "part paid" when the offer pays a no-show fraction), still to train. Past payouts: earlier payment dates with their totals and Paid / Due / Processing.
**Notes:** the per-session amount is the cycle's weekly rate / agreed sessions (as before). "Review before Sun 23:59" mirrors the concept's copy; the actual cut-off is whatever the weekly close job uses - not changed here. New helpers `moneyC` / `moneyS`; the old `money()` ($) is still used elsewhere and was not changed.

---

## JB. Coach Workouts library redesign - BUILT (personal account)

**Owner 2026-11-27 21:23:** redesign Coach -> Library -> Workouts: the coach's premade workouts, ready to assign. Easy to filter; show which trainees they are regularly assigned to and the muscle groups; save space so big libraries need little scrolling; several easy sorts; underused workouts flagged with a recommendation to delete. One OpenArt sample, **approved 21:25** (docs/brand/library/workouts-concept.png). No new SVGs needed: the row icons are the existing muscle-group set (`mgIconSvg`), the bin icon is drawn in code.
**Built (code, not tested on a phone):** `renderWorkoutsInto` rewritten - search (name or any exercise name), chips All / Upper / Lower / Full body / Cardio (only those present; category from the exercises' groups: upper-only, lower-only, both or full_body = Full body) and "Unused n"; a Sort select (Most assigned, Recently used, Name A-Z, Newest, Length; remembered on the device); compact ~62 px rows: up to 3 muscle icons, name, "n exercises · n sets · groups", the trainees it is assigned to (up to 3 avatars, +n) and "Assigned n×". Stats load after the list from `assigned_workouts.workout_id` across the coach's engagements. **Unused** = last assigned (or never) more than 60 days ago AND the workout itself is over 60 days old (new workouts are never flagged); unused rows sit at the bottom under "n workouts unused for 60+ days - review and delete" (Review = Unused filter), dimmed, with "Not assigned in 60 days" / "Never assigned" and a Delete button (same confirm as the builder's delete; assigned copies are kept). Tap a row = open the builder as before.

---

## JA. Coach Library redesign - BUILT (personal account)

**Owner 2026-11-27 19:48:** redesign Coach -> Library -> Library. It holds every exercise the coach made; the coach must browse and find them easily; each should have an example video of the coach showing correct form and muscle-group tags. Focus: let the coach see at once if the library lacks variety in some muscle groups and which example videos are missing.
Sample 1 (coverage tiles + "8 missing example videos" chip): owner liked the coverage idea and the missing-video notice, but the layout was cramped and too close to the current screen - asked for 2 more. Sample A (ring chart + 2-column grid) and **sample B (gold front/back body map shaded by exercise count, "n exercises have no example video - Show", then one section per muscle group with a sideways carousel of large video cards, dashed "Record example" cards, "Calves · 1 - add variety") - owner 20:09: approved B** (docs/brand/library/library-concept-b.png). "We will need the SVG and to add every single muscle group."
Requested a colour-coded body map (front + back, each of the app's 11 body groups in its own flat colour) to trace each region into its own SVG path; groups that are not body regions (Full body, Cardio, Mobility) will be listed as chips next to the map. ~36 credits per image; 4 images so far for JA.
**Built 2026-11-27 (code; checked in a desktop mock, not on a phone):** body map traced from the colour-coded sheet (docs/brand/library/body-map-source.png) into one SVG path per group + the outline (`BODY_MAP`, ~70 KB inline). `renderLibraryInto` rewritten: search field; map with each group's gold fill scaled by its exercise count (zero = dashed outline), tap a region to filter, tap again for all; "Add variety: Shoulders 0 · Biceps 1 ..." for groups with 0-1 exercises; chips for Full body / Cardio / Mobility / No muscle group; "n exercises have no example video - Show" (= no `ref_video_path`, intervals excluded); then one section per group in MUSCLE_GROUPS order ("Chest · 6", " - add variety" at 0-1) with a sideways row of 16:9 video cards (gold play badge) and dashed "Record example" cards; every card opens the exercise editor as before.
**Owner 21:16:** smaller thumbnails so a screen fits 4 muscle groups - cards 38% wide (max 150 px, ~85 px tall), smaller play badge, headers 17 px, sections 14 px apart (one section ~ 135 px).
**Owner 21:18: yes to several muscle groups per exercise.** `exercises.muscle_groups text[]` added and backfilled from `muscle_group` (supabase/migrations_exercise_muscle_groups.sql, applied via MCP; check constraint: known keys only, at most 6; verify: 40 with a group, 0 mismatched, authenticated can update the column). `muscle_group` stays as the main group (= the first one picked), so workout icons and older readers are unchanged. App: `exMGs(ex)` / `exHasMG(ex,k)`; the editor's chips are now multi-select (first tapped = "main", hint line under the chips); saves write both columns; the library map counts an exercise in every group it has and lists it in every matching section; the workout builder's group tabs, counts, search, the add-exercise sheet (shows "Quads + Glutes") and wildcard picks all match any of an exercise's groups.
**Limits:** The old "correct form set / no reference" (pose landmarks) status is no longer shown on the cards - the editor still shows it. Map labels with leader lines (as in the concept) were replaced by the "Add variety" line, which lists every thin group.

---

## IZ. Coach homepage redesign - BUILT (personal account)

**2026-12-11 16:40 - last piece built:** the Home call card answers a call proposal in place - each proposal row has a gold **Accept** (`respond_to_call_proposal` accept, same as the goal's call card; the card redraws and the Needs-you targets cache is cleared) and an outline **Suggest a time** (opens the goal's call card, as the whole row did before). Works for coach and trainee Homes (same card). Static render checked; not tested on a phone (IZ-T1).

**Owner 2026-11-27 17:04** (screenshots of the current coach Home): ask OpenArt to redesign the coach homepage. It is detail-focused: every pending task shows so nothing is missed, plus a summary of the coach's trainees, each a shortcut to that trainee.
One sample (Nano Banana Pro 2K, ~36 credits), style refs = trainee Home concept + workout B1 sheet. **Owner 17:06: approved** (docs/brand/home/coach-home-concept.png). Layout: greeting "Welcome back, Coach Harvey" + one-line summary of today's counts; **Needs you** card (gold border) - one row per pending task with icon tile, title, detail, count chip / inline actions (call proposal: Accept / Suggest a time), Today | This week toggle, done tasks collapsed into one line with ticks; **Your trainees** - horizontal cards (initials, name, goal + week n of N, progress bar, streak / sessions this week / kcal avg, gold pill for what waits from them), "See all trainees"; **Activity** - compact timeline with line icons; coach tab bar unchanged.
Requested the icon sheet (12 icons). **Owner 17:09:** it repeated the bottom bar, which is already established - ask only for the homepage icons, in the bottom bar's style. Re-requested with the owner's two coach Home screenshots as the style reference: 8 icons (review, call, calendar, target, fork and knife, dumbbell, camera, flame), docs/brand/coach-home/icon-sheet.png; traced to docs/brand/coach-home/*.svg (`CH_IC_D`, `chIc(k)`). The first sheet cost ~36 credits and is not used (a mistake: I should have asked which icons were missing before asking for the tab icons too).
**Built 2026-11-27 (code, not tested on a phone):** greeting "Welcome back, Coach X"; `coachSummary(D)` writes one line under it from the badge numbers ("Today: 1 session to review · 1 call to arrange · 11 new open goals"); the checklist card becomes **Needs you** (gold border, open tasks first as rows with an icon tile and a count chip, shorter titles, done tasks collapsed into "n done today: ..." that opens on tap; taps unchanged; the Today | This week flip unchanged); **Your trainees** = horizontal scroll-snap cards (avatar, name, goal title + week n of N from `committed_weeks` / `started_at`, progress bar, streak / sessions this week done/total / average kcal this week, a "n to review" pill that opens the trainee, or an outline "Assign sessions" when nothing is scheduled and the last assignment is 4+ days old), "See all trainees" -> Trainees tab when there are more than two; **Activity** with the new icons in gold circles. The call card (shared with trainees) moved from blue to brand gold with the new icons. **Not built:** Accept / Suggest a time inline on the call proposal row (it still opens the trainee's page, where the existing flow is) - a later step if wanted.

---

## IY. Owner app review, day 1 (2026-11-27) - IN PROGRESS (personal account)

**Owner 2026-11-27 16:31** (screenshot: docs/brand/home/review-2026-11-27-today-card.png). Saved as given; the review continues tomorrow. Nothing built yet.
**Daily tasks / quest card (Home)**
1. **"Weigh yourself"** opens the full log sheet (weight + macros). Keep it simple: **weight only**. -> OpenArt asset (see below).
2. **"Log yesterday's macros"** does the same. It must ask **only for macros**, and they must be saved to **YESTERDAY** (verify the date written).
3. **Card height:** the daily side takes the height of the weekly side (the flip card is a CSS grid of both faces), leaving dead space. The card must be as short as its visible side: short on Today, grow when flipped to This week, shrink again when flipped back.
4. Quest taps (weekly side):
   - "Do every workout this week" -> Training -> Calendar -> **Weekly** view.
   - "Keep your streak" -> a small animated pop: "Perform {workouts left} workouts in the next {days left in the week} to maintain your streak".
   - "Personal Bests this week" -> Training -> Personal bests -> **Newest**.
   - "Log your macros on 5 days" -> Training -> Macros -> **Week**.
   - "Weigh in on 5 days" -> Training -> Weight.
   - "Hit your calorie goal" -> Training -> Macros -> **Day**.
   - "Arrange a call with your coach" (the call quest) -> Training -> Calls.
**Training**
5. **Calendar -> a submitted session** shows the overview of exercises and sets; opening a set shows graphics in the **old Formtrace colours** - the whole section must be brought to the new design. -> OpenArt asset.
6. In that section the **Replay** button opens a camera / player UI that is **not the new design** (IV / IW). -> OpenArt asset.
7. **Weight -> "Log an earlier day"** (date field) becomes a **button** that opens a calendar-like view showing which days have a weight and which do not; tap a day to log an empty day or edit a logged one.
**Goal tab**
8. Tapping the **coach's photo** maximises it and, on closing, goes to their profile. Change: go **straight to the coach's profile**, with a **Back** button that returns to the Goal tab.
**Owner 2026-11-27 16:37 (3 screenshots: weekly quest complete pop, Goal tab, Social tab):** add the trainee **Post a goal** UI and the **weekly quest complete** pop to the OpenArt list; the quest pop, the + Post a goal button and the Social initials were still the **old yellow**. **Cause:** the owner's account has **colour-blind mode** on, which set `--lime` to the Wong yellow #F0E442 (HZ only changed the normal tokens); plus 18 leftover glows in rgba(240,210,49). **Fixed 2026-11-27:** colour-blind mode now uses the brand gold (#E8B923 / #F2CC55 / #B8901A, ink #0B0E11) - its other CB colours (blue, vermilion, teal attn) unchanged; light-theme colour-blind mode moved from olive #A69400 to the light brand gold #B8960A as well; every rgba(240,210,49) glow -> rgba(232,185,35).
**Built 2026-11-27 (code only, not tested on a phone):** item 3 - the flip card's height follows the side on show (measured, animated; ResizeObserver keeps it right as rows change). Item 4 - `openTrainingTile(key,after)` opens a Training card and picks its view: workouts -> Calendar Weeks + this week; streak -> `streakQuestPop()` ("Perform n workouts in the next d days to maintain your streak", n = quest goal - progress, d = days left to Sunday incl. today; "See this week" button); PBs -> Personal bests Newest; macros5 -> Macros Week; calories -> Macros Day; weigh5 -> Weight; call -> Calls (falls back to the coaching page when there is no Calls card). The pop reuses the tutorial sheet style (fade-in), not a bespoke animation. Item 7 - `openWeightCalendar(pts)`: month grid, gold tick + kg on logged days, "+" on missing ones, future disabled, month arrows; tap opens the log for that day. Item 8 - the Goal tab's coach photo no longer opens the lightbox; it opens the profile, and Back returns to the Goal tab. **Waiting:** items 1-2 (weight-only and yesterday-macros sheets, OpenArt samples generating), 5-6 and Post a goal (need the owner's screenshots).
**Owner 16:51: the three samples approved** (docs/brand/home/weigh-sheet-sample.png, macros-sheet-sample.png, quest-complete-sample.png). **Built:** items 1-2 - `openWeighSheet(iso)` (scale icon, large kg input with -/+ 0.1 kg steppers, date line, "Last: x kg on Thu", "Save weight") and `openMacrosSheet(iso)` (plate icon, date chip, Calories (calculated, read-only - the app derives kcal from protein / carbs / fat, so it is not typed) + Protein / Carbs / Fat boxes, calorie bar against the coach's goal, "Save yesterday's macros"). Home's "Weigh yourself" opens the first for today; "Log yesterday's macros" opens the second for yesterday (`addDaysISO(today,-1)` - the date written is `macroLogDate`, i.e. yesterday). Both reuse `saveMacroLog()`; a new `mlMode` makes it write **only the fields on show**, so a weight-only save no longer blanks the day's macros (and vice versa); `closeSheet()` resets the mode. Elsewhere (calendar, Training cards) the full log sheet is unchanged. Weekly quest complete pop restyled from the sample: gold-bordered card with a warm gradient, letter-spaced eyebrow, gold seal + ribbons drawn in SVG, gold squiggles and dots, gold title, coin pill, outline Share / solid Nice; confetti now gold shades only.
**IY-2 - owner report 2026-11-30 21:30 (phone screenshot docs/brand/home/bug-claim-mirrored-2026-11-30.jpg):** (1) on the weekly side of the flip card the day-bonus "Claim +10" showed mirrored, under the card. Cause: the front side's Claim button has its own glow layer, which on Android ignores the face's backface-hidden; since the card height now follows the shorter weekly side (item 3), it hung below. Fix: the hidden side gets `visibility:hidden` once the turn is half done (0.38 s), the shown side becomes visible at the same moment. (2) "the weight task and yesterday's macros still ask for both". The Home daily tasks already opened the focused sheets, but other entry points still opened the combined log: the Home "Please log your current weight and yesterday's macros" card (one 4-field form, which also **saved the weight on yesterday's date** - a bug), the Weight card's day buttons and calendar, the Macros card's log buttons, the "Log weight / macros for a day" chips and the missed-macros chips. All now open `openWeighSheet` / `openMacrosSheet`; the Home card shows two buttons (Yesterday's macros; Weigh yourself, hidden once today's weight is in). `saveHomeMacro` removed. The calendar day sheet's "Log weight and macros for this day" keeps the combined form on purpose (it edits a past day in full) - say if that should split too.
**IY-3 - owner 2026-12-10: the mirrored "Claim +10" was still there.** My IY-2 diagnosis was wrong (I guessed at a backface rendering quirk without reading where the button is inserted). Real cause: the day-bonus code appends the button to `el.firstElementChild`, read AFTER `mountQuestFlip` has moved the card into its faces - so that child is the rotating `.qf-inner`, and the button sat outside both faces: always visible, mirrored when flipped, below the shorter weekly side. Fix: insert into the front face's header (`.qf-front` first child). The IY-2 visibility CSS is kept (harmless).
**OpenArt asks to add** (one sample each, owner credit rule): (a) the simple weight-only log sheet; (b) the macros-only sheet for yesterday; (c) the submitted-session detail (exercise and set overview + set detail graphics) in the new design; (d) the replay player opened from there (to match IV/IW). Listed in docs/DESIGN_ASSETS.md.

---

## IX. Asset pack for the app-wide restyle - BUILT (logged 2026-11-26) (personal account)

**Owner 12:13:** the trainee tabs redesign is done; next, apply it to the whole app. Before that: which OpenArt assets would make the restyle complete (pressed buttons, animations, sounds)? I proposed 8 groups; **owner 12:20: items 1-8 approved except 5** (5 = the notifications icon sheet, already generated - owner to attach).
Submitted one batch of 7 Nano Banana Pro sheets (2K, ~36 credits each, ~252): (1) component states - primary / secondary / text / icon buttons, toggle, chip, input, tab bar, card in default / pressed / disabled / loading; (2) 27 achievement badges, one frame shape per family (names and families from the `achievements` table); (3) Consistency badge Bronze-Diamond + referral tiers (Ambassador, Partner) + Founding coach seal; (4) celebration artwork - streak, achievement unlocked, level up, personal best, quest complete, day complete, points coin + confetti pieces (animated in code, not video: video cannot be transparent and is too heavy); (6) 8 empty-state spot illustrations; (7) goal-category icons, shop icons (shop_items is empty, so generic: bag, voucher, t-shirt, cap, bottle, streak freeze, profile frame, gift), video placeholders; (8) share preview image 1200x630 and a branded email header + button (with the real logo as reference).
**Sounds:** OpenArt has no audio models - stay with the synthesised placeholders (FZ) or CC0 libraries (Kenney UI Audio); a paid tool only with the owner's go.
Next: owner attaches the sheets; trace / cut them in; then the app-wide restyle (HZ: lime -> gold, these components everywhere, coach screens).
**Owner 12:28: sheets attached (6 + component states); "start working on the product log items logged throughout the OpenArt asset creations".** Built, in order:
1. **Cut (docs/brand/pack/):** 53 line icons traced to SVG (27 achievements, 8 empty states, 8 goal categories, 8 shop, 2 video placeholders - `docs/brand/pack/svg/`, in the app as `PACK_SVG`); consistency Bronze-Diamond, Ambassador, Partner, Founding coach as transparent WebP 256 (`img/badges/`); 7 celebration pieces as transparent WebP 384 (`img/celebrate/`; the confetti strip is drawn in code); `img/og-image.jpg` 1200x630 from the share artwork; `img/email-header.png` rendered from OUR wordmark SVG (not the generated one).
2. **HZ - lime out:** `--lime` #E8B923 (light #B8960A kept), `--lime-light` #F2CC55, `--lime-ink` #0B0E11, `--attn` light gold #FFE08A (light theme #8A6D00), every lime-green hex and glow (#C8FF3D, #C6F432, rgba 200/255/61 ...) and the old yellow #F0D231 -> brand gold; rest-pill ring gold -> red. **Component states** from the sheet: primary gold pill (pressed darker + 3% smaller, disabled 35%, `.btn.loading` spinner), default `.btn` = gold outline (pressed faint gold fill), `.btn.ghost` quiet, input focus gold, active tab on a gold pill, switch glow. Kept on purpose: the coach drawing tool's green, status greens (review-ready pill), colour-blind palette.
3. **Wired:** achievement grid, home chips and unlock overlay use the traced icons (`achIcon`); the Consistency card and its level-up use the tier art (`sbImgSrc`); empty states get their illustration automatically by their text (`brandEmptyStates`, a MutationObserver - warning / error states keep their glyph); Open goals bars use the category icons (`goalEmoji` now returns SVG); Day complete uses the day-complete art and brand confetti; the quest card uses the quest art; video placeholders use the video icon; `og:image` / `twitter:image` -> og-image.jpg.
4. **IP - Profile concept C** (`styleProfileC`, runs after the profile renders; nodes are moved, not rebuilt): city banner (Cork photo, gold horizon lines elsewhere) with PROFILE and a Shop pill, gold-ringed photo, name in gold, role - city, bio, rating; level bar in a gold frame; Points and Credit gold tiles and Invite a friend gold card (tap opens the full card, Share = the existing share); accordion rows: Edit profile, Social handles, Achievements x/y, Consistency badge, Notifications, Completed goals n, other sections, Sign out. Preview: docs/brand/profile/profile-c-preview.png.
5. **Email templates** (`supabase/email-templates/`: confirm signup, reset password, magic link, change email) - **owner to paste** into Supabase -> Authentication -> Email templates (not settable from here).
**Owner 18:07:** (1) email templates pasted into Supabase ✓; (2) he does not have the notifications icon sheet - surfaced again from OpenArt for download; (3) full-resolution top-bar image attached.
**Top bar BUILT:** gear and flame traced from it (docs/brand/social/topbar-gear.svg, topbar-flame.svg; source top-bar-source.png): avatar in a gold ring with glow, the gear as a plain gold line icon (no circle), the streak badge as a gold flame + count on a dark-gold tile (danger red and zero grey kept; light theme pale gold). Preview: docs/brand/social/topbar-preview.png.
**Not done yet:** IR landing (A mobile / C desktop) - next; IN notifications (needs the icon sheet attached); coach-only screens not individually redesigned (they get HZ + components); sounds stay synthesised.

## IW. Post-recording edit screen redesign - BUILT 2026-11-26 (personal account)

**Owner 12:04 (screenshot of the review after recording: two grey range sliders Start/End, Use this take, Retake, Replay):** remake the post-recording edit UI - very smooth and intuitively easy: cropping the video, muting the video, etc.
Today (`#rreview`, BC): trim = start/end offsets on two range inputs (not a recut); no mute (sets are recorded with audio). Requested one Nano Banana Pro sheet (~36 credits): filmstrip trimmer with gold handles, mute toggle, play / scrub, Retake, gold Use this take, optional Lines toggle. A: glass toolbar under the preview; B: full-bleed with a right rail like the camera; C: bottom sheet with large rows and switches. **Open question for the build:** "cropping" read as trimming the start / end; framing crop (cutting the picture) not included unless the owner wants it. Mute is new - needs the audio dropped or flagged before upload. Waiting for the owner's pick.
**Owner 12:05: design B.**
**BUILT (index.html `#rreview`, store.supabase.js):** tap the video to play / pause (big play mark while paused; native controls off during review, back on after); **filmstrip trimmer** - 8 frames drawn from a hidden copy of the clip, a gold frame with drag handles for start and end (min 0.5 s), the cut parts dimmed, a white playhead, drag anywhere on the strip to scrub; "Start x s · Clip y s · End z s"; playback stays inside the kept part. Right rail: **Mute** (gold; dark with a crossed speaker when muted, toast "your coach will not hear this clip") and **Replay** (from the trim start). Bottom: **Retake** left, round gold check **Use this take** centre. Same trim contract as BC (`trimState` -> `applyTrimToCapture`, offsets persisted per path). Also fixed: MediaRecorder WebM reporting duration Infinity (the trimmer used to vanish) - the end is read once to get the real length.
**Mute (new):** `lastCapture.muted` -> after upload `persistTrim` calls `store.setVideoMuted(path,true)` -> rpc `set_my_video_muted` (migrations_video_muted.sql, applied via MCP, journal row): `video_orientation.muted`, writable only by the person who recorded the clip (first path segment = their id), no column grant - a coach cannot switch it back on. Every player that reads video meta (`hydrateVideos`, `wireRotation` -> `wireTrim`) plays a muted clip muted and keeps it muted.
**Not done / honest limits:** the file itself keeps its audio (no re-encode, same as trim - the flag is applied at playback in the app); the concept's **Lines** toggle in the review was left out - the recorded pose frames are not time-stamped closely enough to redraw the lines in sync. Preview: docs/brand/camera/review-b-preview.png.

## IV. Camera (recorder) UI redesign - BUILT 2026-11-26 (personal account)

**Owner 11:54 (screenshot of the recorder):** ask OpenArt to redesign the camera UI and make it more on theme (today: orange record button, lime Mirror chip, chips 3s timer / Portrait / Mirror / Touchless, Flip and Lines beside Record).
Requested one Nano Banana Pro sheet (2K, ~36 credits) with every control kept: close, title + set/aim, gold Record, Flip, Lines, 3 s timer, Portrait/Landscape, Mirror, Touchless; gold traced-line pose overlay; live rep counter and recording time. A: frosted bottom tray with chips; B: right-edge rail, record ring fills with reps; C: record button inside F-logo lines, toggles behind one settings chip. Waiting for the owner's pick.
**Owner 11:57: concept B ("minimalistic and beautiful"); ask for any files needed.** No files were needed - the six rail icons are simple line glyphs drawn as inline SVG in code (no OpenArt credits).
**BUILT (index.html, recorder `#rec` only - same ids and handlers):** full-bleed preview; the bottom deck is now a transparent gradient with one gold record button (gold ring + glow, gold disc; while recording a gold stop square and a pulsing glow) and a RECORD / STOP label; the exercise title is a gold pill at the top (set and aim beneath it), the close button gold, the timer a dark pill. **Flip, Lines, 3 s timer, Portrait/Landscape, Mirror, Touchless** moved into a slim vertical rail on the right edge (`#r-tools`): gold outline icons, gold-filled when on (Lines and Touchless now show their state as a fill instead of lime text); rail icons turn with the phone like before. `syncOrientBtn` / `syncCaptureTools` keep the icons (they only change the label and the portrait/landscape glyph).
**Not done:** the concept's live rep counter ("3 / 8") and the record ring filling with reps - reps are counted after the set, not live, so showing them would be invented; the check-in photo camera (`#photocap`) is unchanged. Preview: docs/brand/camera/camera-b-preview.png.

## IU. Workout session screen redesign - BUILT 2026-11-26 (personal account)

**Owner 11:24 (screenshots: Set complete, workout list with PB callout, Can't train today):** remake the workout session UI - the most important part of the app; easy to understand and comfortable for trainees. Explain to OpenArt the stopwatch, the coach example video, and that **"Can't train today" is no longer needed** (sessions are flexible within the week).
Requested one Nano Banana Pro sheet (2K, ~36 credits): briefed the coach example video per exercise, recording with automatic rep count and later coach review, replay / skip / undo / locked sets, the rest stopwatch (2:30 default, per exercise; blocks recording; skip or +30 s - EU, GN, GX), the PB callout, session progress. A: one exercise at a time with a large rest ring; B: vertical timeline with a sticky rest bar; C: split view, video top and set card bottom, floating rest ring. Waiting for the owner's pick.
**Owner 11:29:** likes B but it looks very similar to another app he does not want to copy - asked for 3 variations of B. Requested (~36 credits): B1 'Trace line' (a gold line like the F logo links the exercises as nodes; the rest fills the line to the next node), B2 'Set ladder' (each set a bar filling with reps; rest built into the Record button, draining), B3 'Deck' (done exercises stacked at the top, current card in front with the coach video, rest as a gold sweep round its border).
**Owner 11:34: B1 chosen.** Each exercise in the concept has its own icon, which cannot work - coaches compose their own exercises - so: **a library of icons per muscle group**, the exercise's group picks the icon. Verified: `exercises.muscle_group` already exists with 14 groups (`MUSCLE_GROUPS`: chest, back, shoulders, biceps, triceps, forearms, abs, glutes, quads, hamstrings, calves, full_body, cardio, mobility) set by the coach in the library; wildcard slots carry `wildcard_mg`. Requested a 5x3 icon sheet in B1's line style: the 14 groups + 'Other' (dumbbell) for unlabelled exercises (~36 credits). Next: trace to SVG, then build B1.
**Owner 11:39: icon sheet attached.** Traced the 15 icons to SVG (docs/brand/muscles/*.svg, source PNG kept), held in `MG_ICON_D`.
**BUILT (index.html):** `renderAssignedWorkout` still builds the same cards (sets, skip / undo skip, replay, PB, coach notes and targets, wildcards, intervals all unchanged); `tlTimeline()` then rearranges them: header "Exercise x of n · d of t sets" (the old Progress card is hidden), a gold line down the left with a node per exercise - done = gold tick, current = glowing F (our logo path), upcoming = its muscle-group icon - solid before the current exercise, dotted after. Done and upcoming exercises fold to their title line (tap to open); the current one is open with the **coach example video wide at the top** ("Coach example", tap to play - `previewReference`). The **rest countdown** sits on the line under the current exercise (big m:ss, **Skip rest**, **+30 s** - the same `restSkip` / `restAdd`; the line fills as the rest runs); the corner pill is hidden on this screen and an early Record flashes the inline bar (GX). One large sticky **Record set N** button (or Start for an interval, Choose an exercise for an unfilled wildcard) replaces the per-set Record buttons. **"Can't train today" removed** (`renderPostponeRow` no longer called).
Muscle group: new assignments freeze `muscle_group` into the snapshot; older ones look it up once from `exercises` (`loadItemMuscleGroups`; trainees can read their active coach's exercises - RLS checked). Interval = cardio icon; no group = "other" (dumbbell). Preview: docs/brand/muscles/workout-b1-preview.png.
**Not done:** the Set complete screen (first screenshot) is unchanged; coach review screens unchanged.

## IT. Start a session sheet redesign - BUILT 2026-11-26 (personal account)

**Owner 11:08:** ask OpenArt to redesign the Start a session sheet; it can hold up to 7 sessions, the whole week's.
Today (`openWeekPool`): one row per remaining session - name, exercise count, goal; unfinished first with a lime border and "Unfinished · x of y sets saved - tap to continue"; carried-from-last-week tag. Requested one Nano Banana Pro sheet (2K, ~36 credits after discount): A numbered compact list, B carousel + list, C 2-column tiles with a recommended-next Start button; all with the unfinished session on top, the carried tag, done sessions dimmed with a tick, header "This week · 2 of 7 done". Waiting for the owner's pick.
**Owner 11:14: concept B; "request necessary SVGs".** B needs no art - only a close X, chevron, tick, bars and dots - so **no OpenArt request was made** (credit rule); the chevron and tick are inline SVG in code.
**BUILT:** `openWeekPool(pool,wk)` rewritten; the Training tab call passes `{done, target}` from `thisWeekCardEl`. Sheet: "This week · x of y done" + bar + x/y; a scroll-snap carousel of the sessions still to do (unfinished first with "Unfinished · x of y sets saved" mini bar and **Continue**; carried ones tagged; others "Up next" and **Start**), page dots; then the whole week numbered 1-7 - remaining rows tap to start, done rows dimmed with a gold tick (not tappable). Every start still goes through `startSession(a)`. Gold #E8B923 (light theme #B8960A for text). Concept: docs/brand/session/start-session-concepts.png; preview: docs/brand/session/start-session-preview.png.
**Not done:** coach side unchanged (the coach button assigns, it does not open this sheet).

## IS. App launch animation - BUILT 2026-11-26 (personal account)

**Owner 00:33:** the loading animation when the app is opened on a phone, from tapping the app icon to the homepage: **5 seconds, our logo, our Formtrace lines, a "social fitness" feeling.**
**Plan:** step 1 a start frame from our real logo (OpenArt resource of the original traced-line F, recoloured to #E8B923, centred on #0B0E11, 9:16; Nano Banana Pro ~40 credits) - generated. Step 2, after the owner approves the frame, image-to-video 5 s 9:16 (Veo 3.1 ~120 credits, or Kling 3 ~175): the F draws itself as a gold traced line, the line flows into motion trails of several people training side by side (squat, run, high-five), trails converge back into the F, wordmark fades in.
**Notes for the build:** a PWA cannot replace the phone's own splash (Android shows the manifest icon on #0B0E11 for a moment; iOS a static image); our animation plays as the first in-app screen. 5 s on every launch would delay the homepage - suggested: full 5 s on first launch / after an update, a 1-1.5 s cut on normal launches, always skippable with a tap, and still for reduced motion. Video kept small (muted MP4 / WebM, ~1 MB).
**Owner 00:40: start frame approved, "animate it".** Submitted Veo 3.1 image-to-video (lite, 1080p, 9:16, no audio, 2 takes): start AND end frame = the logo frame, so it opens and closes on the F; 6 s (Veo offers 4 / 6 / 8 - trimmed to 5 s in the build). The F unravels into a gold line -> gold motion trails of people training together (squat, run, high-five) -> trails redraw the F with a glow pulse. Owner to pick a take and attach it (the sandbox cannot download from OpenArt).
Both takes finished (~240 credits; balance 8,563 on 2026-11-26).
**Owner 09:54 - second idea ("night park"):** a young man doing push-ups in a park at night, filmed from the side; mid-animation his body gets the Formtrace lines; the camera tilts up to the sky where constellations show; our F logo forms by connecting the stars, then fades into the original logo frame. Palette dark blue + dark green, gold lines as the contrast. Step 1: start frame (night park, side view, blue / green, starry upper half; Nano Banana Pro ~40) - generating; step 2: Veo 3.1 image-to-video, 8 s, end frame = the logo frame.
**Owner 09:57: "Proceed"** - submitted Veo 3.1 (lite, 1080p, 9:16, 8 s, no audio, 1 take, ~120 credits): push-ups -> gold lines and joint dots on his body -> tilt up to the stars -> stars connect into the F -> settles into the logo frame (end frame).
**Owner 10:00 feedback:** (1) push-ups need full range of motion - way up to way down; (2) the constellation must be real stars in a real sky, not animated yellow stars. Re-submitted (Veo 3.1, 8 s, ~120 credits): arms locked out to chest almost on the grass; photographic starfield (natural white / pale-blue stars, faint Milky Way), gold lines drawn between existing stars as a chart overlay, stars stay white.
**Owner 10:20:** v2 stars still look fake and the sky is too full. Use an actual sky photo - **no fake stars**; the owner supplied two acceptable real night-sky photos (uploaded to OpenArt). Re-done as **two clips** so the real photo is a fixed keyframe: clip 1 (6 s) park push-ups -> tilt up, END frame = the real sky photo (the blue one); clip 2 (4 s) START frame = the same photo, gold lines join existing stars into the F, then settle on the logo frame. Stitched in the build. ~240 credits. Note: the photos are landscape and low-resolution, so the 9:16 crop may be soft; a higher-resolution real photo would fix that.
**Owner 10:28:** clip 2 good; clip 1 had sparkles and faded instead of tilting - re-submitted 2 takes (~240 credits). **Owner 10:34: results keep coming back bad, stop wasting credits - drop the sky.** New brief: the man doing push-ups in the night park, every rep low, he never stops; the video fades to black and the F is drawn in our gold lines. **Decision (Claude):** OpenArt makes ONLY the push-up clip (6 s, static camera, no end frame, 1 take, ~120 credits); the fade to black and the F drawing are done in the app with our real traced logo SVG (stroke-dashoffset), so the logo is exact and costs nothing.
**Owner 10:36-10:44:** clip approved apart from the gold outline round the body (I misread "perigram" as all gold lines and ordered a take without any - **my mistake, ~120 credits wasted**); a skeleton-lines take was right; one more take for deeper push-ups did not fix the form (~120 credits).
**Owner 10:51: stop prompting OpenArt.** Final: sample_0 (owner's file, docs/brand/launch/night-park-sample_0.mp4) -> fade to black -> Formtrace logo drawn -> end.
**BUILT 2026-11-26:** inline script + style right after `<body>` (`#ft-launch`). Installed app only (display-mode standalone / iOS standalone); never on the website; `?launch=1` forces it for testing. First open on a device: the clip (img/launch.mp4, 720x1280, 620 KB, muted, playsinline, poster img/launch-poster.jpg), fading to black over its last 0.8 s, then the real traced-line F (docs/brand/logo deep gold, one even-odd path) is drawn as a gold outline (1.5 s) and fills; ~8 s in all. Later opens: the logo draw only (~2 s). Tap skips. Reduced motion: still logo 0.7 s. Autoplay refused or video error -> straight to the logo; 9 s safety timer. Seen-flag `ft-launch-seen-IS1` in localStorage (rename the suffix to replay it for everyone after a change). Preview: docs/brand/launch/launch-preview.png.
**Not done:** the push-up form is still not deep enough (owner accepted sample_0 as it is); the phone's own splash (manifest icon on #0B0E11) still shows for a moment before ours.

**Owner 21:04 (finding):** on desktop the animation is sized wrongly; in the installed app the push-up boy does not show. **Causes / fixes:** (1) by design the clip played only on the FIRST launch, later launches showed only the F - now the clip plays on every launch (tap still skips); (2) the service worker passed the video through `fetch`, which iOS does not play reliably (range requests) - `sw.js` now leaves .mp4 / .webm and video requests to the browser; (3) on wide screens the 9:16 clip was cropped by `object-fit:cover` - from aspect 3:4 and wider it is shown whole (`contain`) on black. Not verified on the phone yet (needs a reinstall / reload so the new service worker takes over).
**Owner 21:06:** the boy on every boot (done above) and the phone's app icon updated. The icons were already the gold traced F (since 2026-11-23); phones keep the icon they saved at install. New file names force a fresh fetch: icon-192-v2.png, icon-512-v2.png, icon-512-maskable-v2.png, apple-touch-icon-v2.png (manifest.json and the apple-touch-icon link point to them; manifest linked as manifest.json?v=2). **iPhone:** the home-screen icon only changes when the app is removed and added again (Share -> Add to Home Screen). **Android:** Chrome refreshes the installed icon by itself within about a day.
---
## IR. Landing page redesign - BUILT 2026-11-26 (personal account)

**Owner 00:13:** redesign the formtrace.ie landing page in our theme colours; make it engaging; **draw attention to the "Try Formtrace" (or equivalent) button**; **reserve space for 1-3 videos of users using our camera software**, showing the audience how it looks. (This is the landing redesign queued in the OpenArt list on 2026-11-23 - the figure is remade too.)
**Today's copy reused in the brief:** "A real coach for every rep you record"; Try Formtrace; "Free to join. You only pay for a goal when you accept a coach's offer"; the five feature cards; How it works 1-2-3; "Are you a coach?".
**Done:** 3 concepts (Nano Banana Pro, ~120 credits, Social style): A mobile, video-first (glowing pulsing gold CTA, "See the camera in action" with three phone video frames, sticky bottom CTA); B mobile, full-bleed tilted phone hero with a traced squat + live overlay, shimmer CTA, "Real sessions, traced" carousel of up to three videos; C desktop split hero (CTA left, video wall of three phones right).
**For the build:** the videos are the owner's recordings of the app (traced sets) - to be supplied; until then the frames show the current animated figure / a poster. Keep the page in index.html (landing section) and light (videos lazy-loaded, muted, playsinline).
**Owner 00:21: A (mobile) and C (desktop) liked** (`docs/brand/landing-concept-a-mobile.png`, `landing-concept-c-desktop.png`) - one responsive page: A's layout on phones, C's split hero + video wall on wide screens.
**Note (owner): OpenArt did not use our logo, nor our traced lines, on the desktop version (C)** - its "F" mark is a generic outline and the figures carry a generic glowing skeleton. **Adjust in the build:** the real logo and wordmark from `docs/brand/logo/` (traced-line F, Montserrat ExtraBold wordmark) on both widths, and the video frames show our own camera's tracing (the owner's recordings, or our animated figure until then) - never the concept's skeleton art. Also from C: its "How it works" body text is garbled - use today's copy (Post your goal / Choose your coach / Train, record, improve).
**Next:** owner's go to build; videos to be supplied.
**Owner 19:38: "proceed with product log - no tests, build only".** **BUILT (`#landing`, one responsive page):** header with OUR wordmark (wordmark.svg), desktop nav How it works / For coaches / Sign in / gold Try Formtrace; hero H1 in a gold gradient, lead, a pulsing glowing CTA "Try Formtrace - it's free ->" and the pay-only-on-accept note; **"See the camera in action"** - three gold-framed phones (C's video wall on wide screens, beside the copy; A's row under the hero on phones): left the real workout screen (IU), centre our own animated traced squat (the EX figure, never the concept's skeleton art), right the real notifications screen (IN); **video slots** - `LP_VIDEOS=[null,null,null]` in the landing script: add the owner's recordings and they replace the stills (muted, looped, playsinline, loaded only when on screen); gold-framed feature band (5 features with line icons; one column on phones); How it works with gold step circles joined by a gold line (horizontal on desktop, vertical on phones) and today's copy; end CTA + "Are you a coach? Apply"; on phones a sticky Try Formtrace bar appears once the hero button scrolls away. Reduced motion stops the pulse. Previews: docs/brand/landing-desktop-preview.png, landing-mobile-preview.png.
**Not done:** the owner's videos (slots ready); "For coaches" scrolls to the end section (no separate coach page).

---
## IQ. Settings redesign - BUILT (logged 2026-11-25) (personal account)

**Owner 23:58:** Dublin photo postponed (IP builds with Cork; other cities get the line-art skyline). **Reimagine the Settings section** (two screenshots: Social profile - community feed toggle, name display Full / Initial / First only, signed-in email, profile photo Change / Remove, Country, Languages you speak; Appearance - theme Light / Dark / Auto, colourblind-safe colours, sounds, workout sounds; Install Formtrace help; Danger zone - delete account, see what's stored; coaches also have trainees' streaks and certifications).
**Finding (from the screenshot):** Country reads "Ιρλανδία" and the language chips "Αγγλικά", "Ελληνικά" - `Intl.DisplayNames` uses `navigator.language` (the phone is Greek) while the app is in English. Fix with the Settings build: use "en" for display names.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits, Social style): A grouped list (Profile / Appearance / App / Account rows with icon, value, chevron or toggle); B category tiles (Profile, Privacy, Appearance, App) + "how others see you" preview + quick toggles; C profile card as others see you (camera badge, name chooser, feed toggle) + "Look and sound" with phone-thumbnail theme picker + install banner + quiet account links.
**Owner 2026-11-26 00:03: concept C favoured** (`docs/brand/settings/concept-c.png`); asked for the full top-to-bottom view. Requested 2 screens (~80 credits): top (with the new top bar - profile photo, gold gear, gold flame - title, profile card incl. "Others will see ...", Look and sound start) and bottom (install banner + help line, Account card: signed in as, See what's stored, Sign out, Delete account with its note, version line).
**Owner 00:05: "We are keeping this layout"** (`docs/brand/settings/concept-c-bottom.png`).
**Built (Settings screen, both roles - it is shared):** `styleSettingsC` runs after the CQ-6 move and **moves the existing controls** (inputs, switches, buttons - listeners intact) into the new layout, so no save logic was rewritten: profile card (photo in a gold ring + gold camera badge = Change photo; name in gold; Full / Initial / First only as a gold pill chooser; "Ireland - English, Greek" summary with a pencil that opens Country, Languages and Remove photo; "Others will see ..."; "Show me in the community feed" switch); **Look and sound** (theme as three phone thumbnails driving the old Light / Dark / Auto buttons; Colourblind-safe colours, Sounds, Workout sounds as compact rows - the long descriptions moved to the row tooltip); gold **Install** banner (drives the existing install button; "Not offered here? See how to install" opens the old diagnostic card; hidden once installed); **Account** card (Signed in as ..., See what's stored -> the old preview, Sign out, Delete account outlined with its note - same functions and confirmations); version + Terms line. Icons traced from the concept (`docs/brand/settings/*.svg`). Copy now British ("Colourblind-safe colours").
**Fix (finding above):** country and language names now always in English (`Intl.DisplayNames(["en"])`, 5 places).
Checked in a mock (dark / light, pencil panel, theme switching, every button's hand-off). Gate passed. Mistake on the way: my edit script asserted 2 language anchors where there were 3 - it stopped after the first two edits (nothing pushed); re-run for the rest with correct counts.
**Not done:** the top bar (profile photo / gold gear / gold flame) - with HZ; coach-only sections (streaks ranking, certifications) stay on Profile.

---
## IP. Profile redesign - BUILT (logged 2026-11-25) (personal account)

**Owner 22:12 (six screenshots of today's Profile - one long scroll):** reimagine the Profile area; **focus on space preservation and user experience; on theme with the Social artwork.**
**Inventory (today, top to bottom):** avatar, name, Trainee / Admin badges, rating, Shop, Sign out; Level + exp bar; Display name / City / Bio form + Save; Your handles (WhatsApp, Instagram, Snapchat); Consistency badge; Achievements 16 of 27; Notifications (push + morning summary, offers, coach reviews, video calls, friend requests, congratulations, shared handles); Invite a friend (QR, Recruiter / Ambassador / Partner tiers, Share, Copy link, stats); Points 367 + recent rewards; Credit and refunds (balance + ledger, Show all); Completed goals list.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits, style = the chosen IO Social design): A hero + 2x3 tiles (points, credit, achievements, goals, badge, invite) + settings rows, each opening a sheet; B identity card (level ring, Edit profile, Shop) + tabs Overview / Wallet / Invite / Settings; C line-art Cork banner + points / credit cards + invite card + accordion rows.
**Owner 23:51: concept C chosen** (`docs/brand/profile/concept-c.png`). The banner behind the photo should be **a photo of the member's city, like Kiwi.com's app** - for now **Cork and Dublin only**. Requested from OpenArt (Nano Banana Pro, 2 options each, 21:9, ~160 credits): original photographic dusk scenes - Cork: River Lee, quays, Shandon bell tower; Dublin: River Liffey, Ha'penny Bridge - dark with gold lights so the title and gold ring read on top. (Original generated scenes, not copies of any real photographer's picture.) Icons traced from the concept (`docs/brand/profile/*.svg`: edit, trophy, badge, bell, target, sign-out, chevron, points, card, share); the concept's handles icon shows Facebook / Twitter / TikTok logos, which the app does not use - the build uses the Instagram / phone icons already traced. The sandbox cannot download from OpenArt: the owner attaches the chosen Cork and Dublin photos, then the build. Other cities fall back to a gold line-art skyline (the concept's).

---
## IO. Social tab (In Touch) redesign - BUILT (logged 2026-11-25) (personal account)

**Owner 2026-11-25 19:25 (screenshot: In Touch - Add friends button, Friends list with Kimia, Connect, win count):** brief OpenArt on the functions and redesign the Social tab. **The knock is the main attraction.** People should spend time here **congratulating friends for small achievements and getting motivated by them**. Reserve space for **Formtrace events** (e.g. "Formtrace meetup at Marina Walk, Sunday 10:00 - knock to make friends and drink coffee, share feedback with the dev team, get limited edition Formtrace swag").
**Functions briefed (verified in code, CM and later):** friends only in person by knocking phones (motion jolt + location pairing, then both confirm faces; 60-second code fallback); friends' wins (PBs, achievements - friends-only, finished goals, weekly progress) with Congratulate / Congratulate all; congratulations received; sharing Instagram / Snapchat handles; disconnect.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits, style = the chosen IN variation 3): A knock hero + event card + friends' wins feed with Congratulate pills; B friends ring (stories-style avatars, "+ Knock" first) + one-friend-at-a-time cheer card ("Congratulate all") + event banner; C squad board (friends ranked by wins this week, clap buttons, "your squad trained 23 times") + ticket-style event card.
**Notes for the build:** events need a small table (title, place, time, perks, RSVP) - new SQL; IN (notifications) is still waiting for the icon sheet.
**Owner 2026-11-25 21:56: concept B chosen** (`docs/brand/social-concept-b.png`, "looks very good"); asked for the whole page top to bottom and how each button looks when pressed. Requested 8 screens (~320 credits): page top (header + ring + cheer card), page bottom (event, Cheers you received, All friends, "Use a code"), Knock sheet (listening, live meter), knock matched ("Is this Maya?" confirm), Congratulate all pressed (confetti, Congratulated, next card peeks), Pick one sheet (per-win Congratulate, shared Instagram handle), friend profile (stats, wins, share handle, Disconnect), I'm going pressed (You're going, Add to calendar, Directions).
**Owner 22:01: "We are doing this layout"** (screens in `docs/brand/social/concepts/`); "ask OpenArt for any SVG assets you require". **None needed:** the event line art (seaside walk, bench, railings, sun, coffee) and every icon (knock phone, two phones bumping, barbell, trophy, calendar-check, Instagram, calendar, map pin, stopwatch) were **traced from the approved screens** into SVG (`docs/brand/social/*.svg`) - exact, 0 credits.
**SQL (`migrations_formtrace_events.sql`, applied by Claude via MCP):** `formtrace_events` (title, place, starts_at, perks, maps_query, **active**) + `event_rsvps`; RLS on, no client writes; `set_event_rsvp(event, going)` and `event_summary(event)` (total going, me, and which of MY FRIENDS are going - never strangers). The example **Formtrace meetup, Marina Walk, Sun 29 Nov 10:00 is seeded OFF** - the owner switches `active` on in the table editor. Check: events 1, rsvp callable, no direct insert.
**Built (trainee Social tab; `renderSocialB`):** friends ring - gold pulsing **+ Knock** first, then friends by new wins, gold ring + count when they have wins to cheer; requests waiting (Confirm / Not now); **cheer deck** - one card per friend with this week's uncheered wins (swipe, dots + "1 of N"), **Congratulate all** -> gold confetti, "Congratulated ✓", a tick on each win, toast "Kimia will see your cheer"; **Pick one** -> sheet with a Congratulate per win (sent ones "Congratulated ✓"), handles they shared (Open), "View Kimia's profile"; **event card** (line art, title / time / place / perks, I'm going + count + friends' faces) -> "You're going" badge, **Add to calendar** (.ics download), **Directions** (Google Maps search), "N going · can't make it?"; **Cheers you received** (faces + this week's count, tap to expand); **All friends**; "Can't knock? Use a code". **Knock sheet:** gold disc with the two-phone art, ripples while listening, live motion meter, "Listening for the knock... 14 s", Start / Try again, code fallback inline, Cancel. **Knock match:** full-screen gold burst, the person's face in a glowing ring, "Is this Maya?", "Yes, add Maya" / "Not them" (replaces the old confirm dialog - also for coaches). **Friend profile:** gold-gradient header, big avatar, gold name, "trainee - friends since 2 Oct", chips (PBs / achievements / goals done, counted from the wins feed), Congratulate all (N), Wins timeline with Congratulate each, a toggle per network to share my handle (share_handle / revoke_handle), Shared with you, Disconnect. Same RPCs as CM / CQ / CT. Coaches keep the old In Touch screen.
Checked in a mock (dark / light, every pressed state, RPC payloads). Gate passed. Fixes on the way: a non-raw Python string turned the .ics line breaks and a regex into real newlines - caught by the gate, fixed; the Start button stayed visible while listening (`[hidden]` overridden) - fixed.
**Owner 22:10: save the top bar OpenArt suggested** (page-top screen): round profile photo on the left, centred title + subtitle, and on the right a gold-outlined **settings gear** button and a gold **flame streak** button (filled gold square with a dark flame). Saved as reference (`docs/brand/social/concepts/top-bar-crop.png`, 253 px - too small to trace); the full-resolution page-top image is needed to trace the gear and flame art. To be applied app-wide with HZ (it replaces today's grey gear + "0d" pill).
**Not done:** the concept's "streak" chip (no friend streak in the feed - shows achievements instead); clapping-hands emoji left out (brand: no emojis; confetti only); coach view.

---
## IN. Trainee Notifications tab redesign - BUILT 2026-11-26 (personal account)

**Owner 19:49 (screenshot: the empty Notifications tab - bell, "Nothing needs you right now"):** give OpenArt examples of every notification type and reimagine the tab - **slick, light, without clutter**.
**Inventory (from `#notif-body`, trainee side):** daily macros + weight prompt (CQ); earlier days without macros; weekly check-in photo; quarterly measurements; streak at risk / missed session to reschedule; goal paused (vacation) with Resume; call proposal; payments (pay / confirm / refund) and refund notes; coach ended the goal; achievement unlocked; streak milestone; In Touch (connect request, congratulations, friend PB / achievement to congratulate); shared social handles; weekly recap; renewal offer; next goal; goal feedback; postpone status. Coach-only (not in this redesign): certification status, goal ended by trainee, review window closing, offers declined, postpone requests, admin queue.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits): A grouped feed (Needs you / Celebrate / Updates, slim rows with line icons and one compact action); B focus card + quiet list (the most urgent item as one card, the rest as single lines, a muted Recent list with times); C today checklist + inbox (All / To do / Social filter, Today checklist 0 of 3, message-style inbox with unread dots).
**Owner 19:52: concept A (grouped feed) chosen "for starters"** (`docs/brand/notifications-concept-a.png`); the lack of colour is a concern - asked for 3 variations in the same direction: 1 gold-filled icon discs, glow on Needs you, shimmer on Celebrate; 2 warm categories (gold / amber / champagne per section, with counts); 3 glow and depth (gradient cards, gold-bordered icon tiles, unread dots, times, medal badge). All within the black-and-gold family (no lime / red / pink / blue). Owner to pick.
**Owner 22:13: variation 3 (glow and depth) chosen** (`docs/brand/notifications-concept-v3.png`) - "get everything you need from OpenArt to replicate it". Assets: the seven line icons (call, log, check-in, trophy, people, week, handshake) **traced from the concept** to SVG (`docs/brand/notifications/`); requested from OpenArt: the **gold medal** (Seedream 5.5 transparent PNG, 17 credits, and Recraft V4.1 SVG, ~20) and a **matching icon sheet** for the other types (flame, palm, tape measure, euro coin, link, flag, speech bubble, calendar-clock, person-plus; Nano Banana Pro, ~40). The sandbox cannot download from the OpenArt CDN, so the owner attaches the medal and the icon sheet; then the build.
**Owner 2026-11-26 18:11: icon sheet attached** (re-surfaced from OpenArt; docs/brand/notifications/icon-sheet.png). Nine icons traced (flame, palm, tape, euro, link, flag, feedback, reschedule, friend) next to the seven from the concept.
**BUILT (`styleNotifC`, trainee only; coaches keep the plain list):** every home-* card keeps its own renderer, data and buttons; a MutationObserver groups them under **Needs you** (log, check-in, measurements, call proposals, payments, refunds, streak at risk, reschedule / unfinished, vacation, feedback, goal ended by coach), **Celebrate** (achievements, milestones, In Touch, shared handles) and **Updates** (week recap, renewal, next goal, goal ended, news), each group one gold-bordered gradient panel (Needs you glows), every card a gold icon tile and Needs-you cards a gold dot; achievement cards carry the gold medal (medal-192.png); soft gold glow behind the title. Empty groups hide. The badge counter and the coach/trainee card mover now look inside the groups. Preview: docs/brand/notifications/notifications-v3-preview.png.
**Finding 2026-11-27 (owner, screenshot from a call): buttons overlapping** - the log card's Protein / Carbs / Fat / Weight fields ran under the icon tile, the measurements card got a second icon on top of its own, and the achievement card's inner card got an icon too. Cause: icons were added to inner `.card`s, and the row padding lost to a more specific `padding:0` rule. **Fixed:** the home-* block itself is the row (inner cards untouched), its 78 px left padding now wins, a block with its own tile (`.ci-ic`) gets our icon inside that tile instead of a second one.
**Not done:** "unread" is not tracked per card (the dot marks Needs you); per-card times shown only where the card already had one.

---
## IM. Trainee Goal tab redesign (ongoing goal) - BUILT (logged 2026-11-24) (personal account)

**Owner 19:38 (two screenshots: the accepted-goal card - coach row, ACCEPTED badge, a large pitch-video player, Length / Sessions / Dates / Price rows, Payment details, the payment stepper Accepted - Deposit - Training wk 4/5 - Complete, Goal achieved / Cancel goal; below: Pending 0, Completed 19 and Rejected 2 folders):** redesign what the trainee sees while the goal is ongoing; focus on **space management**; **visualise the weeks completed / pending**; old pending, completed and rejected goals stay but take **minimal space and attention**.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits): A goal hero + week track (W1-W5 segments, stat chips, collapsed payment and pitch-video rows, history as three small chips); B progress ring (Week 4 of 5 / sessions done, week pills, "Your plan" three columns, compact payment dots, "Past goals: 19 completed - 2 rejected ›"); C journey path (vertical week nodes with sessions per week, key facts column, Goal achieved + More menu, collapsed History bar).
**Notes for the build:** sessions done per week come from the trainee's submissions against the plan; the pitch video moves behind a row (it is the biggest space cost today).
**Owner 19:40: likes concept B (progress ring)**; asked how it looks with a long goal (e.g. 20 weeks). Requested a 20-week variant: the 5 week pills become a two-row grid of 10 (weeks done gold, this week glowing outline, rest grey), dates at the ends, "12 weeks done - 7 to go". **Owner 19:44: "We are going with this design"** (`docs/brand/goal-concept.png`, `goal-concept-20wk.png`).
**Built (trainee's Goal tab, an active goal; `goalHeroEl`):** progress ring = sessions submitted or reviewed (`assigned_workouts` of the goal) out of weeks x sessions per week, with "Week N of W" (week counted from the offer's start date, else the goal's start); title, coach avatar / name (opens the profile) / rating; **week strip adapts to length** - up to 8 weeks one row of W1..Wn pills, longer goals a grid of numbered squares, 10 a row (done gold with a tick, this week outlined with "now", rest grey) plus "N weeks done - M to go"; dates at both ends; **Your plan** (length, sessions / week, price incl. the service fee) with the existing payment tracker inside, restyled gold (every payment state, Pay by card, refunds, goal-end choices still work - same function); **Pitch video** (opens a sheet with the player - the big inline player is gone), **Goal achieved**, **Cancel goal** (same `endGoalEarly`). The "Accepted" and empty "Pending" headers are hidden; Completed / Rejected collapse into one muted line "Past goals: N completed · M rejected ›" that opens the two folders. Goals not yet active keep the old expanded card. Checked 5- and 20-week mocks, dark / light. Gate passed. Fixes on the way: "Week 13 of 20" overflowed the ring (smaller type); three buttons truncated - "Watch pitch video" became "Pitch video" so all three fit one row.
**Not done:** coach view; the concept's 20-week image numbered some squares wrongly - built with correct numbering.

---
## IL. Take a vacation sheet redesign - BUILT (logged 2026-11-24) (personal account)

**Owner 19:28 (screenshot: the current "Take a vacation" sheet - explanation, message, end date, button):** reimagine it - engaging, happy, on theme; reassure the user that **everything is on pause (streaks, payments, training)**; a wish from Formtrace to the user such as **"Enjoy a well-deserved vacation"**.
**Fact check for the copy:** vacation pauses every active goal; the streak freezes (HN / streak grace); a paused week is a neutral week - **no weekly release is paid out of the deposit for it** (DY, `queue_weekly_releases`), so "no weekly payments are taken" is accurate; nothing is due.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits): A sunset postcard (gold line-art palm / sunset / deck chair, "Enjoy a well-deserved vacation - from all of us at Formtrace", three reassurance rows, message, Back on, "Start my vacation"); B boarding pass ("Formtrace Airlines", Training -> Vacation mode, return date or open return, stamp with the wish, "Paused while you're away" checks, "Check in for vacation"); C pause everything (gold palm badge, "Time to recharge", three pause tiles - streak frozen at N days / payments on hold / training paused, Back on chips 1 week / 2 weeks / pick a date / resume manually, "Pause and enjoy").
**Owner 19:32: concept A (sunset postcard) kept as it is** (`docs/brand/vacation-concept.png`); "ask for the SVGs if you cannot replicate it faithfully".
**Built:** the line art (postcard: palm, sunset, waves, deck chair) and the five icons (flame, card, dumbbell, calendar, palm on the button) were **traced from the concept itself** into SVG paths (`docs/brand/vacation/*.svg`) - exact match, so no OpenArt SVG generation was needed (0 credits). `openPauseAllMineSheet` is now a bottom sheet with the grab handle, the postcard, "Enjoy a well-deserved vacation / from all of us at Formtrace", "While you're away, everything waits for you" with the three rows, an outlined "Message to your coach (optional)" field, "Back on - Pick a date - or resume whenever you like" (tap opens the date picker; shows the chosen date), and "Start my vacation" with the palm. Same RPC as before (`start_pause_all_mine`); toast "Enjoy your vacation - N goals paused ✓". Closes on tap outside or Esc. Checked dark / light in a mock, RPC payload checked. Gate passed. Fixes on the way: an app-wide row rule drew dividers and italics into the sheet - overridden.
**Not done:** the "Resume training" state keeps the old button; gold-on-white contrast in the light theme waits for HZ (#B8960A).

---
## IK. Calls card redesign - BUILT (logged 2026-11-24) (personal account)

**Owner 19:18 (screenshot: "Video call - Harvey Specter": "The last proposal expired without a response. No call scheduled." and a "Propose a call" button):** reimagine the card as a place where **trainees and coaches declare their availability in the week**; the times that work become options for either of them to tap **"Propose call"**; the other is notified, and the card has a **landing area for incoming proposals** with **Accept** or **"Propose a new time"**. Owner: request OpenArt items directly in SVG if it helps.
**Done:** 3 concepts (Nano Banana Pro, ~120 credits): A shared week grid (7 days x morning / afternoon / evening; yours, the coach's, both-free cells glowing with "Propose"); B "Times that work for both of you" (time chips grouped by day, "Propose Thu 18:30", day-pill availability card); C two-lane day timeline (You / coach lanes, overlap band "Both free 18:00-20:00 - Propose call", Waiting for you / Sent). Each has the incoming proposal with Accept / Propose a new time.
**SVG note:** screen concepts stay raster (Nano Banana is far better with layout and text); SVG (Recraft V4.1 vector) is worth it for single assets we embed - figures, icons, illustrations (e.g. the IJ body would have come straight from an SVG).
**Notes for the build:** needs an availability table per user (weekday, start, end) with RLS and a security-definer function returning the overlap for a coach-trainee pair; existing call proposals (one-time / recurring, accept / decline / suggest another, expiry) are reused.
**Owner 19:21: concept B chosen** (`docs/brand/calls-concept.png`) - incoming proposals on top, "Times that work for both of you" chips by day, "Propose Thu 18:30", My availability day pills + Edit. Next preview requested: the **Edit availability** screen (bottom sheet: per-day toggle, time-range pills, + Add time, quick-fill chips, Save availability) - generated; **owner 19:22: approved** (`docs/brand/calls-availability-concept.png`).
**Verified first:** `availability_blocks` (0 = Sunday) still existed from item G with 4 old rows, unused since AY ("proposals only inside the overlap" was judged unfriendly). IK brings availability back as **suggestions only** - proposing any time still works.
**SQL (`migrations_call_availability.sql`, applied by Claude via MCP 19:3x):** `tz` column; direct writes revoked (public, anon, authenticated) - writes only through `set_my_availability(blocks jsonb, tz)` (security definer, replace-all, validated, max 42 ranges); partner read policy unchanged. Check: tz_col 1, callable true, anon false, direct_insert false.
**Built (trainee's Training -> call card; `renderCallsB`):** Incoming proposals (initials avatar, name, date / time / repeat, gold **Accept**, outlined **Propose a new time** = jumps to the shared times, quiet Decline); waiting-for-reply line with Withdraw; scheduled calls as before (meeting link, cancel); **Times that work for both of you** - next 7 days, both people's hours (the other side converted from their zone), up to 3 start times a day on the hour within each overlap, 30-minute calls, **Every week** toggle, "Propose Thu 18:30" (or "Suggest ..." when answering a proposal, sent as a counter); "or pick any time" opens the old sheet; empty states (no hours yet / coach hasn't set hours / nothing shared). **My availability** card (day pills + Edit) -> bottom sheet as the concept: per-day toggle, time pills with ×, + Add time (two 30-minute selects, overlaps merged), Mornings / Lunchtime / Evenings / Copy Monday to all, Save availability, Cancel. Coaches get the My availability card under their call card (their old card otherwise unchanged).
Checked with mock data dark / light, sheet add / toggle / save (RPC payload checked). Gate passed. Fixes on the way: `iAmCoach` is not global (render check caught it) - passed as a parameter; 30-minute chips crowded the rows - now hourly, max 3.
**Not done:** coach-side redesign of the rest of the call card; "Propose a new time" picks from shared times, not free entry (the "or pick any time" link covers that); old 4 availability rows left as they were.

---
## IJ. Body measurements card redesign - BUILT (logged 2026-11-24) (personal account)

**Owner 19:05 (screenshot: "Body measurements (cm)" - six tiles neck / chest / biceps / waist / hips / thighs with value, a pink line and cm change since the first entry, "+ Log"):** a log of body measurements, traditionally quarterly; emphasise **growth or shrinking by percentage**; give a **motivational comment based on the last quarter**.
**Done:** 3 concepts (Nano Banana Pro, from the chosen weight concept, ~120 credits): A quarter report (motivational headline, "Log Q4 measurements - due in 12 days", one row per body part with a diverging bar around zero and the %); B body map (gold line figure with callouts per body part and % chips, quarter switcher, coach-style comment, Log this quarter); C percent tiles (headline "4 of 6 moved the right way", big % per tile with cm change and a 4-quarter sparkline, next check date).
**Notes for the build:** "the right way" depends on the goal (waist down is good for fat loss; chest / arms up for muscle gain) - same goal-direction rule as the weight gauge (IF); the comment is generated from the numbers (no AI text); % = (latest - entry a quarter earlier) / earlier.
**Owner 19:08: concept B chosen, build it as it is.** Plus: **a small, discreet but visible button that opens a tutorial on how to measure yourself correctly - a concept to reuse elsewhere** (how to do your macros, how to weigh yourself, etc.).
**Built (trainee's Training -> Body measurements; coaches keep the tiles):** `measuresMapEl` - the latest entry per calendar quarter; a **‹ Q3 2026 vs Q2 2026 ›** switcher; a gold line figure (SVG) with a ring per body part, a leader line and a callout pill with the % change (gold = the right way for the goal, using the IF goal-direction rule; muted otherwise); a comment built from the numbers ("Strong quarter - ...", "Solid progress - ...", "A tougher quarter - ...", steady, or a first-entry message); **Log this quarter / Update this quarter** opens the existing measure sheet. % = (this quarter - previous quarter) / previous.
**Tutorial system (new, reusable):** `TUTORIALS` (key -> title, intro, numbered steps), `tutorialBtn(key,label)` gives a small outlined pill with an "i" (top right of the card), `openTutorial(key)` a bottom sheet with × and "Got it". First entry `measure`: get ready, stand and breathe, tape position, neck, chest, biceps, waist, hips, thighs, a consistency tip. Convention recorded in CLAUDE.md. Checked with mock data (two quarters) dark / light, the tutorial sheet and the Log button (`docs/brand/measures-preview.png`). Gate passed.
**IJ-2 (owner 19:12): "the designed body from OpenArt is different from the one you provided - use the OpenArt body."** Mistake: I had drawn my own simplified figure instead of reproducing the concept's. Fixed: the figure is now traced from the concept image (`docs/brand/measures-concept.png`) - silhouette extracted (leader lines and rings removed), outline vectorised into one SVG path; rings and callouts repositioned to the concept's places. Checked in the mock; gate passed.
**Not done:** tutorials for macros and weighing (next, on the owner's word); illustrations inside the tutorial (text only for now); coach view.

---
## II. Personal bests card redesign - BUILT (logged 2026-11-24) (personal account)

**Owner 11:41 (screenshot: a list of PBs - name, best, date - newest first):** IH-2 accepted ("Good, save it, work on it later"). Redesign the PB card so the trainee sees **potential**: unfilled bars, exercises that can be improved; where and when the last PBs were; a reminder of the **weekly PB quest**; and the thought "I haven't made a PB on this exercise in a while, I should go for it tonight".
**Done:** 3 concepts (Nano Banana Pro, from the chosen weight concept, ~120 credits): A ready to break (quest strip 0 / 1, three "ready to break" cards with best, weeks since, a "Go for 21 reps" target, a bar of how close recent sets came; all PBs with a freshness bar that empties with age); B trophy shelf (quest banner with an empty trophy, 2-column tiles with a vertical bar and a dashed "next PB" segment, age tag, glowing "Due" outline after 4 weeks); C PB timeline (12-week strip with trophy dots on PB weeks, "most overdue first" list with best + dashed next-target extension, weeks since, "Try tonight").
**Notes for the build:** data exists - PBs per exercise with date (`personal_bests_in_range`), the weekly PB quest (HK, worth 30, claimed by hand per IB); "how close recent sets came" needs the trainee's recent sets per exercise; next target = +1 rep (reps-only) or +2.5 kg / +1 rep (weighted).
**Owner 11:49: concept C chosen** (`docs/brand/pb-concept.png`) - the timeline with "x weeks since your last PB" per selected exercise is the keeper. **Correction (owner): a new PB is more reps OR more weight** - the target must not say "+2.5 kg"; it reads **"+1 rep or more kg"** (reps-only exercises: "Next: N+1 reps"). Add sorting by date, ascending and descending.
**Built (trainee's Training -> Personal bests; coaches keep the list):** `pbCardEl` - "Your next PB is waiting"; the weekly PB quest pill from `weekly_quests_sync` (key pb*: "Quest: 1 PB this week - not yet / 1 / 1 / done ✓"); **Last 12 weeks** timeline - a trophy on every week with a PB (from `pb_events`, first records excluded, plus each exercise's current-best date), the selected exercise's weeks in gold, this week outlined, week numbers 1-12 under the trophies; "N weeks since your last <exercise> PB"; **Oldest | Newest** sort (Oldest = most overdue first, default); one row per exercise: name, gold weeks-since pill (calendar weeks; "This week" / "1 wk"), "Current best: 10 kg × 20 · date", a bar with the best as the gold part and a dashed "room to grow" end, "Your best" / the next target; tap a row to select it (gold outline, timeline follows); the selected row has **Try tonight** (opens Start a session, with a "Go for it - beat 10 kg × 20 on Bicep Curls" note). Checked with mock data dark / light, sort and Try tonight. Gate passed. Fixes on the way: weeks-since counted 7-day blocks (last Friday showed "This week") - now calendar weeks; the sort switch was cramped; a local name shadowed the app's `go()` - renamed before testing.
**II-2 (owner 11:54 / 18:55):** tapping an exercise low in the list meant scrolling back up to see the timeline; four fixes offered (timeline inside the row, pinned timeline, jump up, bottom sheet) - **owner chose option 2, pin it**. Built: the "Last 12 weeks" timeline and the "N weeks since" line form a sticky block (card background, bottom shadow) that stays at the top of the screen while the list scrolls; tapping a row redraws in place and keeps the scroll position. Checked: scrolled to the bottom, tapped the last exercise - timeline pinned and updated. Gate passed. Mistake on the way: I widened the pinned block to 16 px sides assuming the card's default padding; this card uses 14 px - put back in the next commit.
**Not done:** a real "how close recent sets came" percentage (the bar is a fixed "room to grow" picture, no fake %); coach view. Test II-T1. - LOGGED 2026-11-24 (personal account)

**Owner 11:21 (screenshot: "Weekly check-ins" - a sideways-scrolling row of photos with Delete under each and a "Play timelapse" button):** make it inspirational; say how many weeks it spans; seeing it should motivate the trainee to keep working and keep taking photos.
**Owner 11:15 (y/n):** the two yellows now visible (old #F0D231 vs the new deep gold #E8B923) are temporary - HZ replaces the colour everywhere.
**Done:** 3 concepts (Nano Banana Pro, from the chosen weight concept for style and tab bar, ~120 credits; placeholder silhouettes, no real photos sent): A then and now (before / after slider week 1 vs latest, "12 weeks of progress", big timelapse button, thumbnail strip with "+ This week"); B your 12-week story (latest photo hero with play, week grid with dashed "+" for missed weeks, % of weeks captured, "Next: Week 13"); C milestone timeline (shown-up banner with week dots, milestones at weeks 1 / 4 / 8 / 12 with captions, timelapse button, "This week's photo is waiting").
**Owner 11:25 (question):** with design A, can photos taken from the same angle but different distances be aligned - scaled and positioned automatically? **Answer: yes.** Checked: nothing aligns them today (the timelapse shows photos as taken). Plan: run the app's existing MediaPipe pose model (already loaded for the camera, GA) once per photo in image mode; from shoulders, hips and ankles (or nose to ankles) take body height and centre; scale and shift every photo so the body is the same size and in the same place as in a reference photo; use it in the before / after slider and the timelapse. Limits: whole body must be in frame; a different angle, lens or pose cannot be fixed (a very close photo also distorts proportions); a photo with no body found is shown unaligned; may need empty margins when a body sits near the edge. Cost: no SQL if computed on display (a few hundred ms per photo, cached on the device); storing the numbers per photo would need one small column later.
**Owner 11:31: design A chosen.** **Business needs for photo alignment (owner):**
1. Check-in photos taken from the same angle but at different distances or positions must be **scaled and positioned automatically** - no manual cropping.
2. The before / after must read as **one person divided half and half** - same body size and height on both sides of the divider.
3. The timelapse uses the same alignment, so the body does not jump in size or place between frames.
4. When a photo cannot be aligned (no body found), it is still shown - unaligned - and the card says so; it never blocks the card.
5. The trainee's photos never leave the app for this (alignment runs on the phone).
**Built (trainee's Training -> Check-ins; coaches keep the strip):** `checkinsInspireEl` - "N weeks of progress" (weeks from the first to the latest photo), "🔥 N check-ins · first - latest date"; **before / after** canvas with a draggable gold divider (starts at 50%), labels "Week 1 · date" / "Week N · date", a "Lined up automatically" pill that fades (or "Body not found in one photo - shown as taken"); wide gold **"Play your N-week timelapse"**; **Week by week** thumbnails W1... (tap one to make it the "after" side; tap W1 to view it full size), a dashed gold **"+ This week"** slot when this week has no photo (opens the camera), **Edit** shows a delete × on each thumbnail (same confirm as before); a motivating line "Every photo is proof you showed up. Next check-in: Saturday." (or "This week's photo is in. Next check-in: Saturday d MMM"); first-photo state "Your progress starts here". **Alignment:** a separate MediaPipe pose model in IMAGE mode (CPU) finds shoulders and hips; each photo is drawn into a 3:4 canvas so the torso is 22% of the height, centred at (50%, 40%); results cached per photo on the device (`ft-align:<path>`); the timelapse frames are redrawn the same way once aligned. Images load with CORS so the model can read them. Checked with two synthetic photos of one figure at very different distance and position: they line up as one figure split down the middle. Gate passed. Fix on the way: first framing (torso 30%) cut the legs - zoomed out to 22%.
**IH-2 (owner 11:35, with the concept image: "Use openart design"):** restyled to the concept (`docs/brand/checkins-concept.png`): gold title "N weeks of progress" with "🔥 N check-ins" on the right; **black-and-white photos** (both sides of the comparison and the thumbnails; only the photo is greyscale, the gold ring stays gold); a gold pill handle with two bars on the divider; "**Week 1** · date" / "**Week N** · date" under the photo; button text "Play your N-week timelapse" (no ▶); square thumbnails with week labels and a dashed gold circle "+ This week"; centred motivating line. Removed to match: the date range line, the "Week by week" heading, the Edit link - **delete is now press and hold on a thumbnail** (same confirm); the "Lined up automatically" pill (a note still shows when a photo could not be aligned). Mistake on the way: the edit script stopped after its first change (an anchor started one word too early) - the gate had not run; the remaining changes were applied with the corrected anchor before anything was pushed.
**Not tested here:** the pose model on real photos (it cannot be downloaded in the build workspace) - the owner's test IH-T1. **Limits:** a different angle, lens or pose is not corrected; a closer photo can leave empty margins after scaling; whole body must be in frame for the best result. - LOGGED 2026-11-24 (personal account)

**Owner 11:03 (screenshot: the IE-3 day strip over stacked P/C/F daily bars with a dashed protein line and a sideways scrollbar):** review intake averages per week or per day; easy to compare actual intake with the coach's targets; a missed day must be obvious and draw attention so it gets logged after the fact.
**Done:** 3 concepts in the Weight card's style with the real tab bar (Nano Banana Pro, image-to-image from the chosen weight concept, ~120 credits): A target rings (week-average kcal and protein rings vs target, day columns with a dashed target line, glowing "+ Log" on missed days, "2 days not logged" banner); B actual-vs-target bullets (Calories / Protein / Carbs / Fat bullet rows with the target tick and On target / Under / Over, earlier weeks with logged-day dots, a gold "not logged - add it now" card); C daily comparison (week strip of day circles - full ring on target, half ring off target, pulsing dashed + not logged - and the selected day's kcal bar and P/C/F vs targets, week average line).
**Notes for the build:** the coach's targets come from the weekly nutrition goal (`goalForWeek`, AX); "on target" = within 10% (the existing rule); "missed" = a day since the goal started with no macros (`macrosLogged`); the daily chart now scrolls sideways - the new design should fit the width.
**Owner 11:09: concept A (target rings) adopted as it is** for the Week tab (`docs/brand/macros-concept-week.png`); asked OpenArt for the matching **Day** tab (same style: week day pills with missed days marked, the selected day's calorie and protein rings, protein / carbs / fat bars with the target tick, "Edit this day's log"; ~40 credits).
**Owner 11:11:** not happy with the Day design - **keep the Week design and use it for both Day and Week**.
**Built (trainee's Training -> Macros; coaches keep the chart):** `macrosRingsEl` - Day | Week switch; gold banner "N days not logged - Tue, Sat" + Log now (opens the first missed day) when the shown week has missed days (past days since the goal began with no macros); card with ‹ week › arrows (back to the goal's first week, not past this week); **two rings** Calories and Protein against the coach's weekly targets (`goalForWeek`) - Week: average of the logged days; Day: the tapped day - with value / target, % and a chip (On target within 10%, Under, Over; "No target set" when the coach has none); **daily calories chart** for the week: gold bar per logged day with its kcal, the calorie target as a dashed gold line, a missed day (and today if not logged) as a dashed gold column with a softly pulsing "+ Log" (no pulse with reduced motion), future days faint; tapping a bar switches to Day for that day. kcal falls back to P*4 + C*4 + F*9 when only grams were logged. The IE-3 macros strip and the Goal / Week / Day switch are gone from the trainee's Macros card. Checked with mock data (week and day, dark and light), "+ Log" opens that day. Gate passed. Fix on the way: the target line sat above the bars - moved to the 1,600 mark.
**Not done:** carbs / fat (the coach's goal has only kcal and protein); coach view of the same card. Test IG-T1.

---
## IF. Weight card redesign - BUILT (logged 2026-11-24) (personal account)

**Owner 00:17 (screenshot of Training -> Weight: the IE-3 day strip over a pink daily line chart with a sideways scrollbar):** redesign the weight part: (1) easy to see which days were missed ("forgot to log macros" - read as missed weigh-ins on this card; the Macros card gets the same treatment later if wanted), (2) weight shown **by week**, (3) an **average weight change over the goal**, shown in an engaging way.
**Done:** 3 OpenArt concepts (GPT Image 2.5 Sunburst, ~36 credits): A weekly averages (headline -0.7 kg + avg/week pill, one point per week with week-to-week chips, 4x7 weigh-in grid of filled / hollow days); B goal journey (start-to-now bar with a marker, weekly average bars with change labels, this week's day bubbles with "+" on missed days); C week cards (gauge of avg weekly change, one card per week with average, change pill and 7 day dots, "Log missed days").
**Notes for the build:** the current chart is per day, pink, and scrolls sideways (a scrollbar shows); weekly averages remove the scroll. Average change = (latest week average - first week average) / weeks between - not first vs last single weigh-in, which swings with water. Missed days = days since the goal started with no weight logged.
**Owner 00:22:** B (goal journey) chosen; the concept ignored our tab bar - a second version with the real bar and an engaging weekly-change visual was requested (OpenAI image models were down; made with Nano Banana Pro, ~80 credits). **Owner 00:26: the pace-gauge version is "exactly what I want"** (`docs/brand/weight-card-concept.png`).
**Built (trainee's Training -> Weight; coaches keep the chart):** `weightJourneyEl` - title + "Week 4 of 8" (committed_weeks); **journey**: Start (weight at the goal start) -> Now (latest weigh-in) with a gold track filled by the goal's elapsed time and the Training-tab runner icon on it; **headline** "-0.8 kg in 3 weeks" (first to latest weekly average); **weekly pace gauge** (average change per week = (latest weekly average - first) / weeks between; needle on a -1.0 ... +1.0 kg arc; gold "steady" zone by the goal's direction read from its title: loss -0.5..-0.2, gain +0.1..+0.3, otherwise -0.1..+0.1; caption: "Steady and sustainable" / "Faster than recommended - talk to your coach" / "Slower than planned - keep going" / ...; only with 2+ weeks of weigh-ins); **weekly averages**: one bar per goal week (last 6), height by value, current week gold, change from the week before above each; **this week**: seven day bubbles - gold tick weighed, dashed gold + not logged (tap to log), grey future - and "You missed Tue and Thu." (days since the goal began); **Log an earlier day** date picker. The IE-3 weight strip and the Goal / Week / Day switch no longer show on the trainee's Weight card (Macros keeps both). Checked with mock data (loss goal, 13 weigh-ins over 4 weeks) dark / light; tapping a + day opens that day's log. Gate passed. Fix on the way: the gauge's zone labels overlapped the arc - moved outside it.
**Not done / limits:** goal direction is a guess from the goal title (no focus on the engagement row; offers.focus would need a join) - unknown titles get a "holding" zone; no projection ("at this pace by ..."); the "Last 4 weeks" picker from the concept not built (last 6 weeks shown). Test IF-T1.

---
## IE. Training calendar redesign - BUILT (logged 2026-11-23) (personal account)

**Owner 23:40 (screenshot):** the calendar has had bad feedback for being chaotic and hard to follow (month grid of diagonally split day squares, big yellow session cards, red "0/3 incomplete" week boxes, nutrition lines, mixed colours). It must stay intuitive while showing **which and how many workouts are allocated per week without tying them to a day**.
**Done:** 4 concepts from OpenArt (GPT Image 2.5 Sunburst, ~48 credits): A week rows with session tokens; B this week first, agenda style (Weeks / Month switch); C clean month grid + a week progress ring column; D a swipeable weekly session pass.
**My advice to the owner (23:42):** the model is "N sessions per week, any day", so the **week, not the day, is the unit** - lead with this week's sessions as a checklist (B), show history as one compact line per week, keep the day only as a record of when a session was done (a dot), and keep a month grid as an optional view, not the default. Drop red for an unfinished current week (it is not late yet); amber only for a week that ended short. Nutrition belongs in Macros, not the calendar. Coach view to follow the same model (assign = add a session to a week).
**Owner 23:46: B chosen**, with a concern: the calendar is the only route to log weight / macros for a past day. **Fact check (code):** correct for anything older than yesterday - Home tasks and quests open today (weigh) or yesterday (macros) only; the "earlier days without macros" chips (`renderHomeMacroGaps`) were retired in CN-18; the Macros and Weight tile sections have no date choice; so past days go only through the calendar day sheet (HP `openDayOptions` -> "Log weight and macros for this day", and the day list row). **Plan to keep it in B:** (1) the Macros and Weight sections get a "Log a past day" strip - the last 7 days as chips (logged ticked, missing outlined gold) plus a date picker for older days, all opening the same `openMacroLog(iso)`; (2) B's optional Month view keeps tap-a-day -> the same day sheet. Calendar no longer the only route.
**Owner 23:53:** attached the chosen B concept (`docs/brand/calendar-concept-B.png`); "go with your 2nd recommendation" = past days are logged through the Month view (tap a day -> the existing day sheet); no separate "log a past day" strip.
**Built (phase 1, trainee):** a **Weeks | Month** switch at the top of the trainee's Calendar section (remembered per device, Weeks by default). **Weeks:** "This week" card - range, gold ring done / target, one row per session (done: gold tick + day done, tap opens it as before; first open session: "Up next" + gold Start -> `startSession`; others "Any day this week"; sessions the coach has not set yet up to the week's cap shown as "Not set by your coach yet"); **Earlier weeks** one line each with a ring and "2/3", tap to expand the sessions and the day each was done, first 3 then "See all"; **Upcoming** next week (and later weeks with sessions). **Month:** the existing grid, unchanged - tap a day keeps Log weight and macros / calls / check-ins. "Go to this week" from Home scrolls to the Weeks card when it is showing. Checked with mock data in dark and light (Start opened the right session, switch toggles). Gate passed. Mistake on the way: the "not set" row used class `empty`, which an older style turns into a big centred block - renamed.
**Not done (phase 2):** Month grid restyle (concept C look: plain days, gold dots, no diagonal split squares, no red), nutrition lines out of the calendar, the coach's view of a trainee (still the old calendar). Test IE-T1.
**IE-2 (owner 2026-11-24 00:04):** (1) asked to confirm Training -> Macros / Weight can log past days - **they cannot**: both sections are charts only (no log button, no date); past days are logged only from the calendar day (now Month view -> tap a day). Offered the "log a past day" strip as an addition - owner to decide. (2) **Month view built from the owner's concept** (`docs/brand/calendar-concept-month.png`): `monthViewEl` - plain month grid Mon-Sun + a WEEK column with each week's ring (done / set), gold dot = a workout done that day, grey dot = coaching call, today outlined gold, other-month days faded, paused days struck through; tap a week -> the panel under the grid shows its sessions (done "Done ›" opens it; current / future weeks: first open session gold Start, others outlined Start; past weeks "Not done"); tap a day -> `openEngDay` (same day options: log weight and macros, call, workouts); month arrows re-render; legend + one-line explanation. The old grid stays in the page hidden (other code reads it) and is shown again if the new view fails. No nutrition lines in the new views. Checked with mock data dark / light (Start, day tap, week select). Gate passed. (3) **Owner: the coach UI will reuse these pieces** - recorded in DESIGN_ASSETS (calendar Weeks / Month, tile + tab icons, counters).
**IE-3 (owner 00:10):** (1) **add past-day logging to the Macros and Weight cards** - built `pastDayStrip`: at the top of each section, "Log macros / weight for a day" - the last 7 days as chips (logged: gold tick on a soft gold fill; not logged: the date in a gold outline) + "Older day" date picker (max today); all open `openMacroLog(iso)` (the same form as the calendar day, weight and macros together). (2) Owner asked how a trainee sees at a glance whether a workout is reviewed - **it was not shown** in the new views (only "done"). Built: **reviewed = solid gold tick / solid gold dot**, **done but awaiting review = gold outline tick / hollow gold dot**; Weeks view rows say "Reviewed" (gold) or "Awaiting review" with the day; earlier-week details and the Month panel say the same ("Reviewed ›" / "Awaiting review ›"); Month legend: Reviewed / Awaiting review / Coaching call / Today. Checked with mock data dark / light. Gate passed.
**IE-4 (owner 00:13, finding):** opening a reviewed workout from the new calendar, then Back, landed on the **old calendar**. Cause: the review's Back (`#rev-back`) always called `openEngagement(currentEng.id)` - the single-goal screen (old grid) - and the merged Training tab sets `currentEng` to the workout's goal before opening it (CN-8). Fix: `openReview` remembers whether it was opened from the Training tab (`traineeMerged`); Back then returns to the Training tab (Weeks / Month view, section still open); a coach and a single-goal view keep the old behaviour. Gate passed. Not changed: the same pattern on the rating screen and after reopening a goal (both are single-goal flows).

---
## ID. Training tab redesign: themed icons and better space - BUILT 2026-11-23 (personal account)

**Owner 23:25 (screenshot):** "the training tab redesigned. Better space management, themed icons." OpenArt (Recraft V4.1 vector, image-to-image from the tab bar set, ~80 credits): set 1 chosen; owner asked for Weight and Measurements to be re-drawn and Vacation to be the palm tree - replacements chosen (`docs/brand/icons/training-set-1.svg`, `training-replacements.svg`).
**Built:** `TR_ICONS` (Calendar, Weight, Macros, Check-ins, Personal bests, Measurements, Calls, Vacation) inline in the tiles, gold on a soft gold chip (darker gold on light). The icons are rebuilt with geometry (`tools/icon-from-openart.py`: paths painted in their original order so cut-outs stay cut, thin replacements thickened to the set's line weight, one even-odd path each - the first conversion filled the plate and lens solid). Tiles stack icon above text (no more "Personal be...", "3 sessions left this w..."), an odd last tile takes the full row, Vacation is a slim dashed full-width row with the palm. Start a session in brand gold with black text, week card tighter, progress bar gold. Calendar value shortened to "3 left this week". Gate passed; checked dark and light at 390 px.
**Not done:** the Progress tile (shown only with progress data) keeps its emoji - no icon in the set; coach view of the same screen unchanged.

---
## IC. Tab bar icons: the motion-trace set, with deep-gold counters - BUILT 2026-11-23 (personal account)

**Owner 23:09-23:17:** OpenArt made three icon sets for the bottom bar (Recraft V4.1 vector, ~125 credits): line, filled, motion trace. **Chosen: 3, motion trace** (one continuous slanted line with joint dots, like the logo). A counters preview was liked, but OpenArt redrew the icons in it, so the counters are built in code on the chosen icons.
**Built:** the SVG was split into its five icons (house, squatting figure, flag, bell, two people) and inlined as `TAB_ICONS` in `renderAppTabs` (fill = currentColor, cut-outs as even-odd holes, so they work on dark and light). Trainee bar: Home, Training, Goal, Notifications, Social. Coach bar: Home, Open goals (flag), Trainees (figure), Social; **Library and Review keep their text glyphs - the set has no icon for them** (to generate later in the same style). Active tab in deep gold (#B8960A on light). Counters (`.tab-dot`, CN-4) restyled from red/white to a deep-gold pill with a black number and a ring in the bar colour, moved up-right so they do not cover the icon. Source: `docs/brand/icons/tabbar-motion-trace.svg`, preview `tabbar-preview.png`. Gate passed; checked in dark and light at 390 px.
**Not done:** Library and Review icons; the house icon has the logo F inside it (as OpenArt drew it) - kept.
**IC-2 (owner 23:21):** use the counters from the OpenArt counters preview (`docs/brand/icons/tab-counters-reference.svg`), not its icons, and place them so they touch the icons slightly - neither covering nor apart. Built: a small round bronze-gold counter (#B6873F, the reference's colour), black Montserrat number, 16 px, with a dark ring in the bar colour; positioned on the icon's top-right corner so the ring meets the icon's edge (first attempt covered the Training and Social heads - moved right). Checked dark and light. **Owner 23:23: counters in the brand gold #E8B923** (not the reference's bronze) - changed.

---
## IB. Daily task list: narrower, and a gold "Claim" button for points - BUILT 2026-11-26 (personal account)

**Owner 23:06:** the task list (Home → Today, daily tasks) is unnecessarily long in width. Put a golden "Claim" button on the right, where the points are, so users claim the points by hand once a task is done - "which is fun".
**Plan:** (1) tighten the rows: the list no longer stretches edge to edge - compact rows, points column fixed on the right, the label wraps instead of widening the card. (2) Today the points are paid automatically when a task completes (HJ: `claimDailyTaskPoints` calls `claim_daily_task`, then the "+N" pop). Change: a completed task shows a deep-gold **Claim +N** button in the points slot; tapping it calls the same `claim_daily_task` (no SQL change - the server already pays once per task per day), plays the "+N" pop and turns the button into "+N ✓". Unclaimed points stay claimable until the end of the day. **Owner 23:07 - rule for all rewards:** every points reward is claimed by hand with the gold Claim button - daily tasks, weekly quests, the daily bonus (HH) and every later reward (monthly, yearly, ...). Weekly quests and the daily bonus are paid automatically by the server today (HK `_award_points`, HH `claim_daily_bonus`), so they need a small SQL change: completion records the reward as claimable, and a claim function pays it.
**Not done yet.** Goes with IA phase 1 (same card).
**BUILT 2026-11-26 (owner 19:38 "build only"):** `claimDailyTaskPoints` no longer pays by itself. Every task row shows its points on the right ("+N" faint while open); a done task shows a gold glinting **Claim +N** pill; tapping it calls the same `claim_daily_task` (no SQL - the server already pays once per task per day), then shows "✓ +N" and the rising +N pop; tasks already claimed on this phone show "✓ +N". The pill does not trigger the row's own action. The Today card is capped at 520 px wide and centred.
**IB-2 BUILT the same evening:** the **day bonus** (+10) is a gold Claim +10 in the Today header once every task is done, and the Day complete celebration plays on the claim; **weekly quests** - `weekly_quests_sync` no longer pays (SQL `migrations_claim_rewards.sql`, applied via MCP: it pays only the quest named in the transaction setting `ft.quest_claim`), new `claim_weekly_quest(key)` sets it and returns the week; a done, unpaid quest shows a gold **Claim +N** (trainee and coach), the cheer plays on the claim. The coach's per-trainee "streaks" quest (+10 each) still pays as earned. Rewards earned before tonight were already paid.

---
## IA. Trainee Home redesign to the OpenArt bento concept - IN PROGRESS (logged 2026-11-23; toggle + rows built 2026-11-26) (personal account)

**2026-12-11 16:45 - phase 2 BUILT (owner: "Build it now"):** `#home-bento` under the Today / This week card, `renderHomeBento`: row 1 **Streak** (follows the top-bar streak; opens the streak pop) · **Points** (earned this week, from points_ledger) · **Level** (levelFor + progress bar; both open Profile); row 2 **Calories** (coach's plan kcal + protein, bar = this week's logged average vs plan; opens Macros -> Week) · **Weight** (change over the last 30 weigh-ins, gold sparkline, entries, latest; opens Weight) · **Reviews** (count of reviewed workouts not yet opened + View to that calendar week; "No new reviews" + Calendar when none). The reviewed workouts below become **New review** cards, two per row, gold play disc (tap opens the review as before). The old separate weight card on Home is replaced by the tile. Gold line icons from the existing set. Preview docs/brand/home/bento-preview.png (mock data); not tested on a phone (IA-T1).
**Phase 3 ("Needs you" list on Home) - not built, superseded:** every notification card moved to the Notifications tab (IN, 2026-11-26), which is that list now.

**Owner 22:52-23:04:** OpenArt was given screenshots of the trainee Home tab (dark and light) and asked for three redesigns (A Focus, B Bento dashboard, C Timeline), dark and light (GPT Image 2.5 Sunburst, ~72 credits, Personal Project / Formtrace). The owner chose **B, dark** (OpenArt resource h6V4OHhZhkHOtCy5atV6) and asked: "Can we bring our homepage UI to these standards?" - yes, in code, no credits.
**Plan (three phases, each gated and screenshotted in dark and light before push):**
1. **Look** - new card / tile styles, a spacing scale, Montserrat for numbers and headings, deep gold instead of lime on Home. No layout change, nothing moves.
2. **Bento grid** - today's workout as the large tile; streak, points / level, calories, weight and quests as small tiles around it.
3. **"Needs you" list** - the ~25 conditional Home cards (call proposal, payments, check-in, review due, renewal, ...) gathered into one tidy list under the grid.
**Blocker:** this workspace cannot download from OpenArt's file server - the owner attaches the concept PNG in chat before phase 1. Overlaps HZ (lime -> deep gold) on Home.
**Owner 2026-11-26 19:46: concept attached** (`docs/brand/home-concept-b-dark.png`). First: the Today / This week swap button "is not good looking" and each line of the daily / weekly card needs polishing - **OpenArt, one sample each** (~72 credits): (1) a segmented Today | This week toggle with counts in the card header; (2) the task and quest rows in every state (open with a line-icon ring, done, Claim +N, claimed; quests with an icon tile and segmented progress pills). Waiting for the owner's look, then the build with the bento layout.
**Owner 19:51: both samples attached (approved)** (docs/brand/home/toggle-sample.png, rows-sample.png). **BUILT:** the "⇄ Weekly / ⇄ Today" pills are now a segmented **Today n/m | This week x/y** switch in each side's header (active side solid gold with glow, the other muted; tapping it flips the card as before; the header's own count hides when the switch is there); daily rows - a 40 px gold ring with a line icon per task (sleep, login, weigh, macros, budget, workout, rest; generic for the coach's list), a gold tick disc when done (dimmed once claimed), no strike-through, taller rows, gold hairline dividers; quest rows - an icon tile per quest, progress as segmented gold pills (goal up to 7, else a gold bar), Claim +N / ✓ +N on the right. Icons are inline line SVGs (`DT_SVG`). Preview: docs/brand/home/rows-preview.png. **Next for IA:** the bento layout (phase 2) and the Needs-you list (phase 3).

---
## HY. Requested length in the offer; Pitched / Counter stickers - BUILT 2026-11-22 (personal account)

**Owner 21:53:** when a coach sends an offer to a goal, Length (weeks) should have a tooltip "Trainee requested X weeks, try to not deviate", same for Sessions / week. On Open goals, a pitched goal shows "Pitched" instead of "New", and "Counter" when a counter-offer arrives.
**Built:** offer form - an amber ⓘ line under each field, "Trainee requested 12 weeks - try not to deviate." / "Trainee requested 3 sessions a week - try not to deviate.", shown only when the goal has them (HX fields); the fields **start from** the requested values (the coach can change them). Direct offers to a past trainee: no lines. Open goals - the sticker on the avatar: **Counter** (amber, bar outlined amber - an answer is needed) > **Pitched** (outlined lime) > **New**; the old "✓ Pitched" line under the total is gone. No SQL.

---

## HX. Open goals as teaser bars - BUILT 2026-11-22 (personal account) - part of BH

**Owner 21:30 (screenshot of the HW build with the demo goals):** (1) "Your sent offers" was overlaid on the goals - **my mistake in HW** (sticky); they are two different cards with their own space. (2) The list should not show each goal in full but a **teaser bar**: photo (or initials) on the left, "posted x minutes / hours / days ago" to its right, "Total of Y sessions over Z weeks" top right, a category emoji in the middle (muscle gain = bicep). Many bars in a row, chronological; goals from the **last 12 hours** get a **New** indicator. (Also visible: every poster showed as "A" - coaches cannot read a trainee's profile unless it is social, so names and photos never loaded.)
**Built:** `renderMarket` - one bar per goal, newest first: avatar (photo when the poster has one) · "New" pill + "3 h ago" over the first name · emoji (💪 muscle gain, 🏋️ strength, 🔥 fat / weight loss, 🏃 endurance, 🧘 mobility, 🩹 rehab, 🎯 technique, ⭐ other) · "Total of 30 sessions over 10 weeks" ("✓ Pitched" under it once pitched). New bars have a lime outline and glow. **Tap a bar** to open the full goal under it (title, video, details, days left, Hide, Send an offer). The sent offers button is a normal card after the list. **Post a goal** has two new optional fields, **Weeks** and **Sessions per week**; without them the bar says "Over Z weeks" or "Length open".
**SQL (`migrations_goal_teasers.sql`):** `listings.weeks` (1-52) and `sessions_per_week` (1-14); `open_goal_posters(ids)` - coaches get name, name style, initials and photo path of trainees **with an open goal** only (profiles stay private otherwise; a trainee gets nothing); the 12 demo goals get lengths and frequencies. Tested in a rolled-back transaction: a coach sees all 12 posters, a trainee 0. Preview rendered and checked.
**Owner 21:39 (before running the SQL):** the "New" sticker goes on the top right of the profile circle - moved (small lime pill overlapping the avatar's top-right edge); the emojis are "not good but good enough" - added to DESIGN_ASSETS (goal category icons, L2) for openart. SQL unchanged.

---

## HW. Open goals: sent offers out of the way; demo goals for review - BUILT 2026-11-22 (personal account) - part of BH

**Owner 21:18 (screenshot: "No open goals right now" over a long "Your sent offers" list of Accepted rows):** the Open goals tab is supposed to be a long list of goals not yet accepted; Your sent offers is history that should barely show. Minimise it into a button pinned at the bottom. Add 12 dummy goals from 12 dummy accounts so the owner can see how it looks and propose aesthetic changes.
**Built (index.html):** `renderMarket` - the sent offers are no longer drawn under the goals; a **📨 Your sent offers  n  ›** button sits pinned above the tab bar (sticky) and opens them in the bottom sheet, with their Keep my terms / Agree buttons intact. When a trainee's counter-proposal waits, the button carries an amber **"n to answer"**.
**Demo data (`supabase/demo_open_goals.sql`, owner to run):** 12 trainee accounts `demo-goal-01..12@formtrace.invalid` with Irish names and cities, no password (nobody can sign in as them), bio "DEMO account (HW) - not a real person"; one open goal each (Strength, Muscle gain, Endurance, Mobility, Weight loss - realistic titles and details), posted 0-5 days ago so they stay open 2-7 more days. Removal lines at the bottom of the file (offers, goals, accounts - profiles go with the accounts). Tested in a rolled-back transaction: accounts and goals created with names and cities, removal leaves nothing. **Remove before real coaches use Open goals** - and admin counts include them meanwhile.

---

## DN. Review the push-send Edge Function setup (owner has doubts) - CLOSED 2026-11-22

**Closed 2026-11-22 (personal account), read through the Supabase connector:** (1) the deployed `push-send` (version 2) is identical to `supabase/functions/push-send/index.ts` (only a final newline differs); (2) Verify JWT is **off** - correct since GE: the database webhook authenticates with `x-webhook-secret` instead; (5) health, last 14 days: 19 pushes of five kinds, none unsent, morning summaries (`daily`) sending at 08:00 since the GW fix, one real error (an offer push, a dead device). Secrets and the webhook settings (3, 4) were checked when GE / GV were done. Nothing to change.


Owner, 2026-10-29: "Review if I created the push-send correctly - I have doubts."
Push works end to end (a server test arrived on Android on 2026-09-25), so the review
is about whether the deployed setup matches the repo and is robust, not whether it
runs at all. **Checklist:**
1. **Code:** Supabase → Edge Functions → push-send → Code - identical to
   `supabase/functions/push-send/index.ts` (owner pastes it; it contains no secrets).
2. **Details:** Verify JWT **ON**.
3. **Secrets:** exactly `VAPID_PUBLIC_KEY`, `VAPID_PRIVATE_KEY`, `VAPID_SUBJECT`
   (names are case-sensitive); the public one equals `push_config.vapid_public`.
4. **Webhook** `push_outbox_send`: table `public.push_outbox`, event **Insert** only,
   type Supabase Edge Functions → `push-send`, POST, Authorization header present.
5. **Health:** `push_outbox` since launch - every row has `sent_at`; `error` only
   "muted" / "no subscription"; no numeric HTTP errors; morning summaries (kind
   `daily`) appearing at about 08:00 local.
6. **Logs:** Edge Functions → push-send → Logs - no repeated errors.
**Health (2026-10-29):** offer 2/2 sent, review 2/2 sent, 0 real errors, latest today -
delivery is fine. **Finding: no `daily` rows ever** - the morning summary has not sent.
Diagnostic query given (cron job, last run/status, users with tz, subscriptions,
digests logged). Code comparison (item 1) waits for the owner to paste the deployed code.

---
## DM. Embed Stripe into the app (the BI build)

Owner, 2026-10-29: "My Stripe account is ready." This item is the build that puts the
**BI plan** (below) into the app - escrow by **separate charges and transfers**, coaches
on **Connect Express**, the trainee paying through **Stripe-hosted Checkout**.
**Scope:**
1. **Coach onboarding** - "Get paid with Stripe" on the coach profile: create the
   connected account (Edge Function), Stripe's **embedded onboarding** in the app, the
   notification banner for missing details; coach status shown (not started / pending /
   ready). A coach must be ready before a trainee can pay them.
2. **Trainee payment** - accepting an offer opens **Checkout** for the goal total
   (+ trainee fee once the launch rates are restored); the webhook marks the deposit
   received. The tracker's Deposit step becomes real (`STRIPE_LIVE = true`).
3. **Weekly release** - a scheduled job transfers each delivered week's share to the
   coach (less commission; 0% for Founding coaches); the tracker shows each release.
4. **Refunds** - ending a goal early refunds the unreleased weeks per the agreed rule;
   disputes and Radar handled on the platform.
5. **Ledger and records** - every charge, transfer and refund stored and shown on both
   sides; the payment ledger design (`payment_ledger_v2`) reused where it fits.
6. **Switch-over** - restore the launch rates (pilot_settings.sql), retire the pilot's
   "I've paid / Received" flow for new goals, keep it readable for pilot goals.
**Secrets:** Stripe secret key and webhook signing secret in Edge Function secrets only.
**Build in the sandbox first**; live keys only after the end-to-end test.
**Gate before starting:** the BI plan's three prerequisites - loss liability accepted,
VAT advice, coach countries confirmed. Status to confirm with the owner. Estimate:
several days. Not started.
**Checkout Studio configuration (owner, 2026-10-29)** - to use exactly: hosted page
(`ui_mode` hosted_page; `hosted` on SDKs below 21), billing address `auto`, phone off,
automatic tax **off** (until the VAT advice), promotion codes **on**, submit type
`pay`, terms of service consent **required**, locale `en`, `integration_identifier`
hosted_mobile_app_0001, `origin_context` mobile_app; `mode` payment (one-off charge
per goal - `payment_method_collection` only applies to subscriptions, so omitted).
Adaptations for FormTrace: a Supabase Edge Function (no Express server); `price_data`
built per goal from the accepted offer, not catalogue Price IDs; charge tagged to the
engagement (metadata + transfer_group) for the weekly transfers and refunds; a
**Terms of Service URL must be set in Stripe** (Settings -> Public details) before
consent can be required - FormTrace has none yet; Stripe promotion codes must not
stack with FormTrace vouchers (BW). Hold status: the owner to decide whether sandbox
code may start before the three prerequisites.
**Owner, 2026-10-29: hold LIFTED for sandbox-only work; ToS consent OFF for now.**
**BUILT 2026-10-29 - part 2, trainee deposit by Checkout (sandbox).** Edge Functions
`checkout-create` (trainee-only, active and unpaid goal, `price_data` from the offer,
currency € / $ / ¥ with yen zero-decimal, trainee fee from platform_rates, Checkout
Studio parameters exactly, `transfer_group eng_<id>` + metadata) and `stripe-webhook`
(signature-verified, Verify JWT OFF; writes the deposit idempotently; 500 on a DB
failure so Stripe retries; pushes the coach). `migrations_stripe_checkout.sql`: deposit
fields on engagements + a trigger that refuses any writer but the service role. App:
**Pay by card (Stripe test)** shown only on a phone opened with `?stripetest=1`; the
tracker's Deposit step turns real when a deposit lands; return toast from Checkout.
Remaining setup and next steps: **`STRIPE_INTEGRATION_TODO.md`** (single source of
truth). Process note: a PowerShell helper named `R` silently did nothing (R is a
built-in alias) and the anchor check reported success on an EMPTY result - anchor
checks now assert the expected count.

---
## Handover (2026-10-29)

`CLAUDE.md` (repo root - working rules, read automatically by Claude Code) and
`docs/HANDOVER.md` (state, pilot plan, payment model, open decisions, blockers,
infrastructure, full migration order) written so the project can continue on the
owner's personal Claude account and computer. Claude projects cannot be shared
across organisations, and chat history cannot be moved; the repository is the
project's home.

---

## BI plan (2026-10-29) - Stripe integration plan; build ON HOLD

**What:** Stripe sandbox account "Formtrace sandbox" opened and connected to Claude
(Stripe plugin + MCP). Stripe's implementation planner produced the shape below; the
full plan is in the claude.ai project doc `stripe-integration-plan.md`.

- Connect **Marketplace**, FormTrace is merchant of record (no on_behalf_of).
- **Separate charges and transfers** - fits the escrow model (destination charges
  cannot hold funds): trainee pays FormTrace, weekly Transfer to the coach, refund of
  unreleased weeks.
- Fees: trainee fee added to the charge; coach commission kept by transferring less
  (no application_fee_amount).
- Platform owns pricing and loss liability; Radar for Platforms from day one.
- Coaches: Accounts v2 recipient accounts (stripe_transfers), Express Dashboard,
  embedded onboarding + notification banner.

**ON HOLD (owner decision, 2026-10-29)** - no code until these three are done:
1. Accept loss liability in the sandbox Dashboard (Connect -> Platform profile).
2. VAT: confirm with an accountant whether FormTrace, as merchant of record, is the
   supplier of the whole coaching service or only the fee - decides Stripe Tax setup.
3. Confirm whether all coaches are in Ireland (plan assumes same country).
**Owner, 2026-10-29:** prerequisite 2 (VAT) **POSTPONED** - pilot money traffic is expected under €100; revisit before wider launch (automatic tax stays off). Prerequisite 3 **DONE** - all coaches are in Ireland. Prerequisite 1 done (Connect setup). **All three settled.**

**Not done:** no Edge Functions, no secrets, no SQL. `STRIPE_LIVE` stays false.

**Later the same day (Lilly account):** owner answered Stripe's onboarding
questionnaire - **Prebuilt checkout** (Stripe-hosted Checkout for the trainee's
payment), Invoices off. Consistent with the plan above; the hold stands. Note for both
accounts: the onboarding questionnaire only tailors the dashboard; Connect is enabled
separately (Connect -> Get started).
**Prerequisite 1 - Connect platform setup (owner, 2026-10-29, sandbox):** funds flow
*buyers purchase from you, sellers paid out individually* (escrow, separate charges and
transfers) · account creation **onboarding hosted by Stripe** (changed from the plan's
embedded onboarding - less code, switchable later) · account management **Express
Dashboard** · **"You are responsible for refunds and chargebacks"** (platform loss
liability). Stripe had offered Stripe-held liability only if sellers collect payments
directly (direct charges); declined because it removes the deposit/escrow model and
makes each coach the merchant of record. Exposure is mainly chargebacks on weeks
already released - mitigated by weekly releases, transfer reversals (put in the coach
terms) and Radar. **Confirmed 2026-10-29: Stripe shows the Connect onboarding complete** (Connect Platform Agreement accepted).

---

## DL. Payment tracker - an order-tracking steps map, built for the escrow model

Owner, 2026-10-29. **The FormTrace payment model is escrow:** the platform
receives the trainee's payment as a **deposit**, and **releases it to the coach
after the services are provided** - or **refunds the trainee** if they were
not. Payment tracking shows a **steps map like Amazon's order tracking** -
one line of steps, done steps filled, the current one highlighted, a date
under each - on the goal, for both trainee and coach.
**Steps (the real model, BI):**
1. **Offer accepted** - terms, total, weeks.
2. **Deposit received** - "€X held by FormTrace".
3. **Training · week k of n** - each week shows sessions delivered and
   reviewed; when a week is delivered its share is **released to the coach**
   ("€Y released"); missed sessions follow the no-show rule already in the
   ledger design (`rate_per_workout_cents`, `noshow_fraction_pct`).
4. **Goal complete** - remaining balance released; "€X paid to <coach>".
Branch **Ended early** (CN-10, with its reason): unused, undelivered weeks
**refunded to the trainee**; the map shows the refund step instead of 4.
Both views read the same ledger; amounts and dates on every step; a tap
opens the detail (what was released when, and why).
**Pilot (DK, before Stripe):** money goes directly to the coach, so the
tracker cannot truthfully say "held by FormTrace". The pilot map uses the
same layout with honest labels - Offer accepted → **Paid to coach**
(trainee: I've paid) → **Receipt confirmed** (coach: Received) → Training
week k of n → Goal complete; an early end shows **Refund due: €Z** for the
coach to settle. When BI arrives, steps 2-4 switch to the escrow wording
and become automatic.
**Owner, 2026-10-29: no escrow during the pilot - the deposit step is shown
as SKIPPED until Stripe is added.** The map always has the same steps; in
the pilot, step 2 "Deposit held by FormTrace" is drawn greyed with a
skipped mark and the note "Skipped during the pilot - paid directly to the
coach", and the payment itself appears as the confirmed direct payment
(I've paid → Received). So trainees and coaches see the full model from day
one, and nothing on screen claims money is held when it is not.
**BUILT 2026-10-29 - pilot version** (`migrations_payment_tracker.sql`).
- **Map:** Accepted · Deposit (dashed, struck through, "pilot" -
  "Deposit skipped during the pilot - paid directly to the coach") · Paid
  (awaiting → ✓ with date) · Training (week k of n) · Complete, or Ended
  (amber "!" while a refund is outstanding). `STRIPE_LIVE=false` is the
  one switch that turns the deposit step on.
- **Below the map, the current step and its action:** trainee - the total
  (weekly × weeks) and the coach's payment details, **I've paid**; coach -
  "your trainee says they paid € on <date>", **Received ✓** (or **Mark as
  received** if paid before the trainee tapped); after an early end -
  **Refund sent** (coach) → **Refund received ✓** (trainee).
- **Where:** the trainee's expanded accepted offer on the Goal tab; the
  coach's trainee screen under the this-week card; **Notifications** shows
  a 💶 Payments card with the live map for each open money task (pay,
  confirm, refund due, refund arrived) - that card is the reminder. Each
  confirmation pushes the other side.
- **Coach payment details** (`coach_payout_details`, max 300 chars,
  edited from the tracker): readable only by the coach and trainees with
  an engagement with them - never on the public profile.
- All state changes go through security-definer functions (`mark_paid`,
  `confirm_received`, `mark_refund_sent`, `confirm_refund_received`),
  each checking it is the right party.
- **Provisional pilot rule, in one constant** (`PILOT_REFUND_REASONS`):
  a refund of the unused full weeks is due only when the goal ended for
  "coach not responding" or "coaching quality"; otherwise "no refund is
  due under the pilot terms". Change it when the pilot terms are agreed.
**Way out before paying (owner, 2026-10-29):** next to **I've paid** the
trainee has **Cancel goal** (the end-goal sheet, new reason "Coach hasn't
shared payment details", preselected when that is the case) and, while the
coach has no details, **Ask for details** (`request_payout_details` pushes
the coach). **I've paid** is disabled until there are details to pay to.
**Bug fixed in the same change:** the refund calculation did not check that
anything had been paid - cancelling before payment would have shown the
coach a refund due. Refunds now require a recorded payment. Estimate: 1-1.5 days for the pilot version; the
escrow version is part of BI. Not started.

---

## DK. Coach pilot - paid, direct to the coach, one agreed price

**SUPERSEDED 2026-10-29 (owner, DU): the pilot uses Stripe escrow, live before the pilot starts.** The direct-to-coach route below stays in the code behind the switch, for goals already paid that way.

Owner, 2026-10-29, after a five-week pause. Goal: a small group of coaches
(group chat) who agree to pitch to every trainee goal for a fixed pilot
period, earning real income, so the app gets real use and feedback.
**Decisions:**
- **Model B:** trainees pay a reduced pilot price; the platform takes **0%**
  (set `platform_rates` trainee fee and coach commission to 0 for the pilot -
  data only, reversible).
- **Payment route: direct to the coach** (bank transfer / Revolut / PayPal)
  until Stripe (BI) is ready. The owner never holds trainee money; each coach
  handles their own income and tax.
- **Price: one aligned pilot price agreed with the coaches together** - "the
  pilot stage is about the app and improving it, not a bidding war".
- Still to agree in the pilot terms: the price, the period (4-6 weeks), and
  the early-ending rule (proposal: the coach refunds unused full weeks if
  they fail to deliver; no refund for started weeks if the trainee stops).
**To build:** see **DL** - the payment tracker (pilot version), which
includes the coach's payment details on an accepted offer, trainee **I've
paid** → coach **Received**, and a reminder if unconfirmed after a few days. Optional
once the price is agreed: prefill / lock the pitch price to the pilot price.
**Owner, 2026-10-29 - fees and incentive:** pilot fees set to **0%** (trainee
fee, the €1 minimum, and default commission) - not as a reward but so the
app shows what really happens, since nothing is collected before Stripe.
The incentive is the **Founding badge**, which already means **0% platform
commission forever** (BQ, `commission_founding = 0`) - real income in the
pilot and no commission for life after launch. Consequence: FormTrace earns
only the trainee service fee on Founding coaches' goals - keep the Founding
group small and closed. `supabase/pilot_settings.sql` zeroes the rates (the
launch values are saved as `launch_*` rows, with the restore statement in
the file) and grants Founding by email - there is no admin button for it.
**Parallel:** create the Stripe account during the pilot so BI is ready at
the end. Owner to check outside-activity disclosure before money changes
hands.

---

## DJ. Notification bar icon (a white box shows today)

Owner, 2026-09-25, first real push: the notification arrived, but the
status-bar icon is a **white square**. Cause: Android draws the small
status-bar icon from the notification's `badge` using only its alpha
channel - every non-transparent pixel becomes white. `sw.js` passes the
full-colour `icon-192.png` as the badge, which is opaque everywhere, so it
renders as a solid square. Fix: a **monochrome badge** - a white silhouette
of the mark on a fully transparent background, 96×96 PNG (`badge-96.png`),
set as `badge` in `sw.js` (`showNotification`) and in the local test buzz;
keep `icon` as the full-colour image (it shows inside the expanded
notification). Silhouette must read at 24 dp: a bold "FT" or the mark's
outline, no thin strokes, no text below 8 px. Final shape follows the brand
(BJ); a placeholder "FT" silhouette can ship now. Small.
**Placeholder BUILT 2026-10-29:** `badge-96.png` - white "FT" (Arial Black)
on a fully transparent 96×96 canvas, drawn with Windows' System.Drawing (no
packages; verified transparent corners). `sw.js` and the local test buzz use
it as `badge`; the full-colour `icon-192.png` stays as `icon`. Replace the
file when BJ fixes the mark - same name, nothing else changes.

---

## DI. Morning summary push - about 08:00 in each user's own timezone

Owner, 2026-09-25: a daily push to all users summarising their day -
workout or rest day, the day's nutrition goal, a reminder to log
yesterday's calories and this morning's weight - around 08:00 local time.
**BUILT same day - inert until CE (push) is switched on**
(`migrations_daily_digest.sql`).
- **Timezone:** `profiles.tz`, the phone's IANA zone, recorded at every
  sign-in through `set_my_tz` (validated against pg_timezone_names), so it
  follows people who travel.
- **Schedule:** pg_cron every 15 minutes runs `send_daily_digests()`:
  everyone whose local hour is 8, who has a push subscription and has not
  muted it, and has not had today's summary (`daily_digest_log`, one row
  per user per local date - a missed run is caught by the next, nobody
  gets two).
- **Trainee copy** (`compose_daily_digest`): title "Today: <session>" /
  "Today: 2 sessions" / "3 sessions left this week" (sessions without a
  fixed day) / "Rest day today" / "Good morning" (no goal). Body: the
  week's goal "2,200 kcal · 160 g protein" (carried forward if not reset)
  + "Log yesterday's food and weigh in this morning." - each part only
  when it applies. Opens the homepage.
- **Coach copy** (assumption - all users): "3 reviews waiting" + "Call
  today at 17:00." or "No reviews waiting - a clear start."
- **Opt-out:** "Morning summary (about 08:00)" is the first per-type
  switch under Settings → Notifications (`push_prefs.daily`).
- Preview without sending: `select * from compose_daily_digest('<uuid>',
  current_date);`
Before it sends: CE's four dashboard steps; pg_cron enabled (the migration
creates the extension; or Dashboard → Database → Extensions).

---

## DH. Achievements on Profile collapsed by default

Owner, 2026-09-25: "Make achievements a button in the profile that expands
when you click it. I don't want them occupying space by default."
**BUILT same day.** The Achievements card is one row - 🏅, "Achievements",
"N of M earned · visible to friends only", a chevron - and tapping it opens
the grid (and closes it again). Always starts collapsed. The friend's
compact row in Social is unchanged.

---

## DG. Referral by QR code (the link does not look cool)

Owner, 2026-09-25: "The referral function should work with a shareable QR
only in general. The link doesn't look cool." Replace the referral link
UI (BN) with a **QR code** everywhere it is offered - Profile's Referral
card, the BW rewards matrix beside it, the streak voucher share (BW).
- The QR encodes the same referral URL (`?ref=<code>`, BN), so attribution
  is unchanged; for a voucher share it adds the voucher token
  (`?ref=<code>&v=<voucher>`) - scanning signs the friend up as a referral
  and attaches the voucher in one step.
- Presentation: a large branded QR card (lime modules on the dark card,
  the FormTrace mark in the centre, the holder's name and tier under it) -
  meant to be shown phone-to-phone in person, fitting In Touch.
- **Share** button sends the same card as an image via the Web Share API
  (WhatsApp, Instagram story…), with the URL in the text for anyone who
  cannot scan. The raw link is no longer shown as text; a small "Copy
  link" stays for accessibility.
- QR generation: a small client-side encoder (a pinned script from
  cdnjs/jsDelivr, loaded only when the card opens - the app already loads
  MediaPipe that way) or a hand-rolled one; no server work.
Buildable now (the voucher half waits on BI). Estimate: half a day.
**BUILT 2026-09-25 (referral half).** Profile's "Invite a friend" card is
now a QR: dark modules on white (scans on every phone - the owner's
preview showed inverted lime-on-dark is unreliable on older scanners),
inside a lime frame with the FT mark in the centre (error correction H),
the user's name, and "Scan to join FormTrace with me". **Share** draws a
720×960 invite image (wordmark, QR, name, line) and sends it through the
Web Share API with the link in the text; falls back to sharing the link,
then to copying it. **Copy link** remains; the link text is no longer
shown. Encoder: qrcodejs 1.0.0 from cdnjs, loaded only when the card
opens; offline it says so and points to Copy link. The **rewards matrix**
(BW) sits under the QR - trainees: Recruiter €20 off a goal over €100 ·
Ambassador €50 off + merch · Partner €100 off + merch + 3.9% fee for good;
coaches: their commission tiers - with tiers already earned ticked and the
next target highlighted from `referral_stats`. Voucher QR (`&v=`) waits on BI.

---

## DF. Test-day checklist refresh

Owner, 2026-09-25. `docs/TEST_DAY.md` predates about thirty features built
since 19 September. Refresh it into one walk-through for two phones (coach +
trainee): Navigation v2 and the header · solo Training tab · goal posting
and offers, counter-offers, ending a goal early (both paths) · workout
builder v2 (library, drag, templates, Save & add another) · levels ·
voice-over + telestration · check-in guide and crop · measurements,
macros, weight · In Touch knock + code, Connect handles, congratulations ·
achievements (instant play vs chips) · streak badge across tabs ·
forgot password · push once CE is live. Each step: action, expected
result, what to screenshot if it fails.
**BUILT 2026-10-29** - `docs/TEST_DAY.md` v2, ordered as the pilot journey for
a coach phone and a trainee phone (optional third for Social): first run and
navigation · coach setup (library, builder v2, QR invite) · goal, offers,
acceptance (optional video, Top 1% frame, counter-offer, FT status-bar icon)
· **payment (pilot)** · training week (levels, diet plan, check-in crop,
voice-over drawing, streak consistency, morning summary) · Social · ending
(achieved / cancel, refund paths). Plus the migrations to have run and what
to send back.

---

## DE. Exercise equipment tag - LOW PRIORITY

Owner, 2026-09-25. An equipment tag on exercises (barbell · dumbbell ·
kettlebell · machine · cable · band · bodyweight · other) as a second
chip row in the exercise editor and a filter in the builder library.
Needs `exercises.equipment` (text + CHECK, like muscle_group). Low
priority - build when a coach asks for it. Not started.

---

## DD. Builder library: search by muscle group, workout filter, PC scrolling, toggle chips

Owner, 2026-09-25, from using DB:
1. Search should match muscle groups - "Shoulders" lists every shoulder
   exercise even without "shoulders" in the name.
2. Workouts (templates) need a muscle-group filter too.
3. The sideways rows swipe on a phone but do not scroll on a PC.
4. Clicking a selected muscle group again should deselect it (back to All).
**BUILT same day.** The library header is an **Exercises | Workouts**
switch followed by **All** and the muscle-group chips - the chips now
apply to both modes, counting what each mode holds. A second click on the
selected chip returns to All. **Search** matches exercise name OR its
muscle-group label; in Workouts it matches the workout's name, any of its
exercise names, or any of their groups (wildcard slots count as their
group). **PC:** a vertical mouse wheel scrolls the chip and card rows
sideways, and a thin scrollbar shows where the pointer is a mouse
(`pointer: fine`); touch behaviour unchanged.

---

## DC. Forgot my password / forgot my username

**2026-11-03: custom SMTP live** - Supabase Auth sends from `contact@formtrace.ie` via Titan (`smtp0101.titan.email:465`); reset email verified. Details under EH.

Requested 2026-09-25. Today the sign-in screen has no recovery at all: no
"Forgot password?" link, and nothing for someone who does not remember
which address they signed up with. Sign-in is **email + password**
(Supabase Auth); there is no separate username - the email IS the login.
So the two cases are:
1. **Forgot password.** A "Forgot password?" link under the password
   field → enter email → `sb.auth.resetPasswordForEmail(email,
   {redirectTo: <app URL>#reset})` → the user taps the link in the email →
   the app opens on a **Set a new password** screen (detect the
   `PASSWORD_RECOVERY` auth event) → `sb.auth.updateUser({password})` →
   signed in. Always answer "If that address has an account, a link is on
   its way" - never confirm whether an email exists (account enumeration).
   Needs: the Site URL and a redirect URL set in Supabase → Auth → URL
   Configuration (GitHub Pages address), and the reset email template
   reviewed (copy + sender name).
2. **Forgot which email (the "username").** Cannot be looked up without
   leaking who has an account, so it is guidance, not a search: "Try the
   addresses you use; the reset form above tells no one anything, so
   trying each is safe. Signed up with a coach's invite? It was the
   address the invite went to." Plus a **Contact support** mailto as the
   last resort. Also show the address on the Profile screen (read-only)
   so a signed-in user can always find it later.
- Rate limits are Supabase's (reset emails per hour per address); the
  default SMTP sender is heavily limited - set a custom SMTP (the domain
  from BJ) before real users, or resets will silently throttle.
Half a day; one dashboard step (URL configuration), one recommended (SMTP).

**BUILT 2026-09-25.** Sign-in shows **Forgot password?** (hidden in sign-up
mode) → a card: email (prefilled from the sign-in field) → **Send reset
link** (`resetPasswordForEmail`, redirect = this page) → always "If
<email> has an account, a reset link is on its way", a separate message
only for rate limiting. An expandable **Forgot which email you used?**
explains that the email is the login, that trying addresses is safe, and
where invite emails went; a Contact-support link appears once
`SUPPORT_EMAIL` is set (empty today - no domain yet). Returning via the
link: the `PASSWORD_RECOVERY` event (or the `type=recovery` hash, caught
at boot if the event fired first) opens **Set a new password** (8+ chars,
typed twice) → `updateUser` → signed in, hash cleared. Profile → Social
profile shows "Signed in as <email> - this is your login".
**Dashboard, before it works:** Supabase → Authentication → URL
Configuration → Site URL and Redirect URLs =
https://alexiospefstathiou.github.io/Formtrace-Alpha/ . Recommended before
real users: custom SMTP (BJ domain). **SMTP POSTPONED (owner, 2026-09-25):
at most ~30 users over the next three months - the built-in sender's
limits are acceptable at that scale. Revisit before opening wider.**

---

## DB. Workout builder v2: drag and drop, muscle-group columns, a workout bucket

Requested 2026-09-25. Building a workout today is a list with "+ Add
from library" and steppers - fine for three exercises, slow for twelve,
and it hides what the library contains. Redesign for the coach:
- **Muscle-group columns.** The library laid out as columns by muscle
  group (Chest · Back · Shoulders · Arms · Legs · Core · Cardio/Intervals ·
  Other), each a scrollable stack of exercise cards (name, thumbnail from
  the reference video, "ref ✓/✗", last-used). A search box filters across
  columns. Needs a `muscle_group` on exercises - a chip picker when
  creating/editing an exercise, plus a one-time backfill prompt for the
  existing library ("tag your 14 untagged exercises").
- **The workout bucket.** A sticky column (or a bottom tray on phones)
  holding the workout being built: **drag** an exercise card from any
  column into the bucket; **reorder** inside the bucket by drag; drag out
  to remove; tap a bucket card for sets / reps / target kg / level scaling
  (CG) in place. Duplicate warnings; a running total (exercises, sets, ~
  minutes).
- **Phone reality:** columns become horizontally swipeable tabs, the bucket
  a bottom tray that expands; drag uses Pointer Events with a long-press
  to start on touch (a plain tap still opens the card), and "＋" on each
  card as the no-drag alternative - drag must never be the only way.
- **Templates and reuse:** drag a whole previous workout into the bucket
  to start from it; save as template stays.
- **Exercise creation gets the same treatment:** muscle group chip,
  equipment chip, a two-step "record reference now / later".
Nothing changes in the data the trainee sees (snapshot items are the same);
this is a coach-side editor. Estimate: two to three days, no library
(native drag via Pointer Events).

**BUILT 2026-09-25 - first pass (the builder screen).** The library now
lives INSIDE the builder, above the workout: muscle-group **tabs** (only
groups the library actually has, with counts, plus Untagged), a
**search** box, and a horizontal row of **cards** (thumbnail, name, ref
✓ / no ref, a lime **+**); the panel collapses. The workout list is the
**bucket**: **drag a card in** (mouse: at once; touch: hold 280 ms - a tap
still taps) and it inserts where the pointer is, with a lime insertion
line; **drag ☰** on a row to reorder; drag a row out of the list to
remove; the ghost follows the finger, edges auto-scroll, small haptics.
Duplicates are allowed with a warning. The eyebrow is a **running total**
("4 exercises · 12 sets · ~30 min"). "+ Add from library" and wildcard
slots remain; nothing changed in the saved shape or for trainees.
`muscle_group` already existed on exercises with a chip picker. Not yet:
templates (drag a previous workout in), the exercise-creation two-step,
a phone tray layout (the panel is a compact row, which works on a phone
but is not the tray). The renderer check caught a null `builder` guard
on the way in.
**Second pass 2026-09-25 - templates and reach.** A **Workouts** tab in the
builder library lists the coach's other saved workouts as cards (first
four exercise names, count, +). **+** or **drag** a workout card into the
bucket and all of its exercises are copied in at that position (deep copy
- sets, reps, intervals, wildcards; the source workout is untouched); an
empty name becomes "<source> (copy)". The library panel is now **sticky**
at the top of the builder, so on a long workout the cards stay in reach
while the list scrolls under them - the practical half of the "phone
tray".
**Third pass 2026-09-25 - exercise creation.** Finding: "record the
reference later" already worked (save with a name only; the builder
shows "no ref"), so this pass makes the fast path obvious rather than
adding a step. The editor's muscle group is **chips** (tap to set, tap
again to clear) instead of a dropdown; **Save & add another** saves and
reopens a blank editor with the name focused, for entering a batch
(hidden when editing). The Library tab gains a **No reference N** chip
(amber) beside Unlabelled - the tidy-up list the spec asked for - and its
chips toggle back to All on a second click, like the builder's.
Not built: an equipment tag (needs a column; ask before adding).

---

## DA. Achievement unlock animation

Requested 2026-09-22 (catalogue v2 live: 27 total, 26 approved). The
unlock today borrows the clap overlay - icon, title, blurb, a short buzz.
An achievement deserves its own moment. Design:
- **Sequence (~2.5 s, skippable by tap):** dim → the badge icon drops in
  and lands with a squash; a ring of light sweeps once round it; "Achievement
  Unlocked" fades in above, then the **Name** in the lime display size,
  then the explanation in muted grey; a burst of a few particles (CSS
  only, no library) on the landing; haptic pattern on the landing.
- **Colour comes from the family:** Start lime · Discipline gold ·
  Effort orange · Body blue · Journey purple · Social pink - the same
  colours the Profile grid uses once earned, so the animation and the grid
  agree.
- **Stacking:** several unlocks at once (the sign-in catch-up) play one
  after another, not on top of each other; the Notifications chips remain
  the record.
- **Reduced motion:** static card with the same content, no particles, no
  sweep - `prefers-reduced-motion` already guards the glisten and aura.
- **Same overlay for friends' feed later:** tapping a friend's
  achievement in Social could replay the animation in their colour with
  "<Name> unlocked …" - not in v1.
Half a day, CSS + a little JS; no server work.
**Owner 2026-09-22, after the animated preview: "I like it. Keep these as
placeholders."** The previewed sequence and timings are the spec to build
to; the family colours (Start lime #C8FF3D · Discipline gold #F0D231 ·
Effort orange · Body blue · Journey purple · Social pink #FF7AB6) are
placeholders until branding (BJ) fixes the palette - keep them as CSS
variables per family so the swap is one block. Decision still open:
instant play for achievements earned by the user's own action, chip-only
for the sign-in catch-up batch (my recommendation).
**BUILT 2026-09-25** to the approved preview: `#ach-overlay` with the drop-
and-squash badge, ring sweep, "Achievement Unlocked" → Name (family
colour, 28 px) → explanation, 12 CSS particles, haptic on the landing
(~3.2 s, tap to skip); reduced-motion renders the static card. Family
colours are one CSS variable each (`--fam-start` … `--fam-social`),
placeholders until branding. Unlocks queue and play one after another.
**Instant vs chip:** achievements earned by the trainee's own action play
at once - after posting a goal, saving a check-in photo, saving
measurements, logging macros/weight, confirming a knock, sending a
congratulation (`checkAchievementsAndPlay`: check, then play what was
earned in the last minute and mark it seen); the sign-in catch-up stays
chip-only on Notifications, where tapping a chip plays the same sequence.
Server-side unlocks (week close, review, goal completion) arrive as chips
too - and as a push on CE.
**Backfill (owner question 2026-09-25: "would existing trainees get
notified in mass?" - yes, three ways; approved the quiet version).**
`migrations_achievements_backfill.sql`, run once before CE goes live:
awards everything history already justifies for every trainee, marks it
`backfilled`, deletes the outbox rows it generated, and excludes
backfilled unlocks from friends' feeds and from Congratulate all. The
Notifications chips stay (tap → the animation); the Profile grid shows
them like any other. New unlocks from then on behave normally.

---

## CZ. Scalable achievements - tiers that grow with the users

Requested 2026-09-22 with the catalogue review: plan for the day users
have earned everything. Design so new tiers are ROWS, not code:
- **Series with thresholds.** Add `series` and `threshold` to
  `achievements` (e.g. series `pb_exercises`: 1 / 10 / 25 / 50 → later 75,
  100, 150; `streak_weeks`: 4 / 12 / 26 → 52, 104; `goals_done`: 1 / 2 /
  3 → 5, 10, 25; `macro_days`: 7 / 30 → 100, 365; `checkins`: 1 / 12 →
  26, 52; `friends`: 1 → 5, 10; `claps_sent`: 1 → 10, 50, 100). The rule
  engine computes one metric per series and awards every approved row
  whose threshold is met - adding "Definition of athlete II" is an insert.
- **Naming for tiers:** keep the owner's voice; propose names per tier in
  batches for approval (the `approved` flag already gates them).
- **Visibility of the next tier:** on the Profile grid show the NEXT
  unearned tier of each series greyed with a progress hint ("31 / 50
  exercises") - one reachable target per series, not the whole ladder.
- **Signals to add a tier:** when ≥ 20% of active trainees hold the top
  tier of a series, propose the next. Admin card: per series, the share of
  trainees at each tier.
- **Metric-only rules stay one-offs** (Perfect month, Weight cut, Hello
  Coach) - they can repeat instead (e.g. Perfect month ×3) if wanted later.
Not started; do after the first catalogue has been live for a month.

---

## CX. iPhone installation

Requested 2026-09-22. iOS was explicitly deferred (AD); this un-defers the
install path only - not an App Store app. On iPhone the app is installed
from **Safari → Share → Add to Home Screen**; there is no install prompt
and no `beforeinstallprompt`, so the in-app Install card must teach the
gesture instead of offering a button.
**What to build / check:**
1. **Install card, iOS variant:** detect iOS Safari (not Chrome-on-iOS,
   which cannot install); show the three-step instruction with the Share
   icon; hide the Android button. Detect standalone mode
   (`navigator.standalone` / `display-mode: standalone`) and show
   "Installed ✓" once running from the home screen.
2. **Manifest and head tags:** `apple-touch-icon` 180 px is present; add
   `apple-mobile-web-app-title`; confirm `display: standalone` and
   `theme_color`; splash images are optional (iOS generates a plain one).
3. **Behaviour audit on the installed app (the real work):** camera and
   microphone permission prompts inside standalone Safari; `getUserMedia`
   resolution and the WebM question (Safari cannot play Android-recorded
   WebM - recording on iPhone produces MP4/H.264, which Android plays, so
   the cross-device case that fails is Android-recorded → iPhone-viewed;
   decide: record MP4 on Android where supported, or transcode);
   DeviceMotion permission for the knock (one-tap `requestPermission`);
   Web Push only when installed, iOS 16.4+ (CE already handles it);
   background audio for interval cues under the screen lock; the 100vh
   and safe-area quirks in standalone mode; the sheet and header layouts
   (CN-18 style peeking) on the notch.
4. **Test-day pack:** an iPhone column - the checklist steps that differ.
Owner's iPhone is the test device; a half day of checking, then fixes as
found. Not started.

---

## CW. Camera "portrait mode" (background blur, item BT) - scrapped; start over

**DECIDED (owner, 2026-09-25): DROPPED.** No background blur or portrait mode; the old code is already removed. Closed.

Owner, 2026-09-21: "Camera portrait mode simply doesn't work well. Scrap
it and start over." The BT build (MediaPipe selfie segmentation on every
second frame, blurred camera composited under the person mask, "Blur bg"
tool button) is retired: the button is to be removed from the recorder and
the code path deleted rather than left behind a flag - dead code has
already cost us once this week (the `trims` scope bug lived in
half-finished code).

**Before rebuilding, write down what "works well" means**, because the
first attempt never had a target: a steady frame rate on a mid-range
Android (no lower than the un-blurred recorder), no edge flicker or halo
around arms in motion, no colour shift on the person, and no effect on
the pose overlay or rep counting. If those cannot be met in the browser
on a phone, the honest answer is not to ship it in the web app and to
revisit inside the native wrapper (AD), where the platform's own portrait
pipeline is available.

**Candidates for the second attempt, to be measured against that bar:**
1. Segmentation at recording resolution but at 10-12 fps with temporal
   smoothing of the mask (the flicker is a per-frame-mask problem, not a
   model problem), blur computed once per mask update rather than per
   frame.
2. Blur applied in REVIEW rather than live: record clean, let the coach or
   trainee toggle a blurred background on playback, where frame budget is
   not a constraint. Cheaper and more reliable; loses nothing since the
   video is private to the two parties anyway.
3. Drop the blur; offer a **frame crop** instead (the recorder already
   knows where the person is from the pose landmarks) - it removes most
   of the room without any segmentation.
Decide after (1) is measured on a real phone for one hour; if it misses,
ship (2) or (3). **Step 1 done 2026-09-21:** the BT code is gone -
segmenter, compositing, the "Blur bg" button, the import and the capture
flags; zero references remain.

---

## CV. Goal video is required - explore alternatives for the socially anxious

**DECIDED (owner, 2026-09-25): make the goal video OPTIONAL, and show that goals with a video get more offers** (measure the real ratio and badge video goals for coaches).
**BUILT 2026-09-25.** The form reads "Goal video · optional" with one line of
encouragement - coaches pitch more precisely when they can see where you're
starting; 15 seconds is enough; no face needed, film the movement. Posting
without a video asks once ("coaches will see your text only - tap Post again
to confirm"), then posts with no video. Coaches' Open goals cards show the
video or a dashed "No video - text only" marker. No SQL
(`listings.pitch_video_path` was already nullable). **Deliberately not
claimed yet:** "goals with a video get N× more offers" - there is no data;
add the real ratio once enough goals exist (count offers per listing,
split by video / no video).

Requested 2026-09-20. Posting a goal requires a video pitch. For a first-
time user with social anxiety that may be the moment they leave. Explore
before deciding - the video exists for a reason (coaches pitch better when
they see the person and the movement), so the question is how to keep the
value without the barrier:
- **Make it optional with a visible cost:** "Goals with a video get 3x
  more offers" (measure the real number) and a badge on the listing that
  shows coaches which goals have one. Trainees choose.
- **Lower the bar, not remove it:** a 15-second cap; a "no face" option
  (frame from the shoulders down, or record the movement only); voice-over
  a still photo; text-only with a structured form (what, where you are,
  what you tried) that coaches can pitch to.
- **Defer it:** post without a video; the app asks for one after the first
  offer arrives ("Giorgos would like to see your squat - 15 seconds, no
  face needed"), when there is a real person on the other side.
- **Coach-side substitute:** the coach's pitch video already carries the
  relationship; a trainee's first video could be the first assigned
  session instead, recorded in private.
Decide after the trainee survey (CC) returns its "posting your goal was…"
scores and comments. Not started.

---

## CU. Camera permission denied once - no way back

Requested 2026-09-20. If a user denies camera (or microphone) permission,
the app currently shows the denied state and offers nothing further; the
browser will not re-prompt on its own, and most people do not know the
site-settings path. Fix:
- On every camera open, if permission is `denied` (Permissions API where
  available; otherwise the `NotAllowedError` from getUserMedia), show a
  card explaining exactly how to re-enable it for THIS browser: Chrome
  Android (lock icon → Permissions → Camera), Safari iOS (Settings → Safari
  → Camera, or the aA menu → Website Settings), desktop Chrome (camera icon
  in the address bar). Detect the browser and show one set of steps.
- Offer a **Try again** button that calls getUserMedia again - some
  browsers do re-prompt when the user has since changed the setting, and
  it costs nothing to ask.
- Never cache "denied" in the app; ask each time the camera opens (the
  owner's request). The browser's own memory is the only one.
- Same treatment for the microphone (voice-over) and, later, motion
  (knock) and location.
Small; half a day with the per-browser copy.

**BUILT 2026-09-21.** `permHelpHtml(kind, retry)` renders the denied state
with the steps for the detected browser (Safari iOS incl. the installed-
app path; Chrome Android incl. App info; desktop Chrome/Edge; generic
fallback) and a **Try again** button, on all three surfaces: the check-in
camera (`pcOpenCam`), the set recorder (re-opens with the same options)
and the voice-over microphone (`initMicCheck`). Nothing is cached - every
open asks the browser afresh. Motion (knock) and location still show a
plain message; same treatment when CM tuning happens.

---

## CT. "Connect" - share your WhatsApp, Instagram or Snapchat with a friend

Requested 2026-09-20; **corrected by the owner 2026-09-21** (I had read it
as sharing content TO those apps - it is the opposite). In the Social
tab, next to each friend, a **Connect** button. Tapping it offers three
options - **WhatsApp · Instagram · Snapchat** - and choosing one shares
YOUR handle for that network with THAT friend: your phone number for
WhatsApp, your Instagram tag, your Snapchat ID. The knock made you
friends in person; Connect lets you take the friendship to the app you
actually talk on.

**Design:**
- **Handles live on the profile, entered once:** Settings → Social profile
  gains three optional fields (WhatsApp number, Instagram @tag, Snapchat
  ID). Nothing is shared until the user presses Connect for a specific
  friend - the fields themselves are private.
- **Sharing is per friend, per network, explicit.** Tapping Instagram for
  Kimia creates a `handle_shares` row (from, to, network) and Kimia sees a
  card: "Alex shared their Instagram with you: @alex_lifts" with **Open**
  (deep link: `https://instagram.com/<tag>`, `https://wa.me/<number>`,
  `https://snapchat.com/add/<id>`) and Copy. Nothing is sent to the
  network itself - it is a handle handed over inside FormTrace.
- **One-way, no "share back" prompt** (owner, 2026-09-21): the receiver
  simply gets the handle; if they want to reciprocate they press Connect
  on their side like anyone else. **Revocable:** the card disappears for
  them (the handle was seen, but the link is gone).
- **If a handle is empty**, that network's button is **grey and
  unpressable** (owner, 2026-09-21) - with a one-line hint under the three
  buttons: "Add your handles in Settings → Social profile". No inline
  entry mid-flow.
- **Privacy notes:** handles are shared only with confirmed friends;
  disconnecting revokes all shares both ways; handles never appear on the
  public coach profile or anywhere but the receiving friend's card.

**Mechanics:** `profiles.whatsapp`, `profiles.instagram`, `profiles.snapchat`
(text, own-row update); `handle_shares` (from_user, to_user, network,
created_at, revoked_at; unique per triple) with RLS for the two parties;
`share_handle(to, network)` refuses non-friends and empty handles; Social
list row gets Connect (thin, right side, before the wins count); receiver
card on Notifications and on the friend's page in Social. Estimate: one
day.

**BUILT 2026-09-21.** Needs `supabase/migrations_connect_handles.sql`.
Settings → Social profile gains WhatsApp number, Instagram, Snapchat
(saved on blur; @ and formatting stripped). Each friend row in Social has
a thin **Connect**; the sheet lists the three networks with your handle
under each - **Share** (lime) when set, grey and disabled when not, with
the one-line hint to Settings; "shared ✓ · Revoke" once shared.
`share_handle` refuses non-friends and empty handles; `revoke_handle`
revokes; `confirm_connection(…, false)` (disconnect) now revokes every
share both ways. Receiver: a "🔗 Connect" card on Notifications - "<name>
shared their Instagram with you · @tag · Open · Copy" - until opened or
copied, and a "Shared with you" block on that friend's page with Open.
Deep links: wa.me, instagram.com, snapchat.com/add.
**Test-day finding (owner, 2026-09-21): "permission denied for table
profiles" when saving a handle.** Not RLS - `profiles` has COLUMN-LEVEL
update grants (`migrations_coach_profiles.sql` revoked table-wide update
and re-granted named columns), so every new column the app writes needs
`grant update (col) on public.profiles to authenticated`. Added to this
migration and to `migrations_coach_activity.sql` (whose `last_market_at`
stamp had been failing silently for the same reason). **Rule for every
future profiles column the client writes: grant it in the same migration.**
Also: handle fields now save as you type (debounced) and on blur with a
lime flash, and errors are shown naming the field - blur-only saving was
unreliable when leaving the screen. Root cause of the refusal turned out
to be simpler than either theory: the `set_my_handles` function had not
yet been created in the database ("Could not find the function … in the
schema cache") - visible only once the error log started carrying the
database's message. Handles now save through that function. **Owner
2026-09-21: the three handle fields moved from Settings onto the Profile
screen** (identity card, under the name), since they are part of who you
are, not how the app behaves.

---

## CS. Weekly check-in photo: full resolution, body-filling frame

Requested 2026-09-19. Two changes to the Saturday check-in capture:
1. **Highest possible resolution.** Request the camera at its maximum
   (`getUserMedia` with `width/height: {ideal: 4096}` and read the actual
   track settings), capture the still from the video's native dimensions,
   and upload at full size (JPEG ~0.92). The set-video capture already
   went through this exercise (item on max-quality photos); the check-in
   path still captures at the preview size.
2. **Frame that fits the whole body with minimal spare room.** Today the
   guide is a head oval plus foot marks in a fixed portrait frame, which
   leaves a lot of empty space around a body. Replace with a body-shaped
   guide that spans ~92% of the frame height (head at the top margin,
   feet at the bottom), and crop the saved photo to the guide's bounding
   box (plus a small margin) so the stored image is the body, not the
   room. Keep the same crop every week so the timelapse (dashboard strip
   and playback) lines up frame to frame - that is the point of the guide.
Also worth doing at the same time: mirror the preview but save
un-mirrored, and lock orientation (portrait) so the strip stays uniform.
Estimate: half a day.

**BUILT 2026-09-25.** (1) was already true - the check-in camera requested
`ideal 4096` and captured at the stream's native size since the max-
quality pass. (2) built with one principle kept from the original guide:
the cues stay head / hanging arms / feet only - no torso or leg outline
that would imply a body size the trainee has to match. The cues now span
~94% of the frame height (padding 3% / 8%, was 10% / 12%), and the saved
photo is **cropped to the guide box** - the preview is object-fit cover, so
the guide's padding box is mapped into stream pixels (+2% margin) and only
that region is saved, at full native resolution inside the crop. The box
is the same fraction of the view every week, so the timelapse strip and
playback stay aligned frame to frame. Mirrored preview still saves
un-mirrored (pre-existing). **Owner, after preview: keep only head and feet
in the guide** - the arm marks are removed; the centre line stays. Not done: orientation lock (needs the
installed app; CX).

---

## CR. Third batch (owner, 2026-09-19) - BUILT same evening

- **CR-1** Back arrows removed from every top-level screen (one CSS rule:
  hidden whenever the header shows) - the header and tabs do that job.
- **CR-2** "How payment works" on a pitched / accepted goal is a collapsed
  **Payment details** disclosure; tap to expand.
- **CR-3** A brand-new trainee's Training tab button goes straight to
  **Post a goal**, skipping the Goal tab.
- **CR-4** Goal tab has no subtabs: Offers IS the tab (title "Goal"); an
  open goal with no offers yet appears in Pending as "No offers yet · N
  days left" with Cancel, so nothing is lost from the removed My goals.
  The merged calendar's "My Goals" button is gone too.
- **CR-5** Swipe left / right between tabs on the phone - only when the
  tab bar shows, nothing is recording or open in a sheet, and the gesture
  did not start on an input, video, canvas or a sideways-scrolling strip.
- **CR-6** The calendar legend is collapsed by default ("Legend - what the
  colours and icons mean"), expands on tap.
- **CR-8 (same evening)** Social: friend names rendered in the browser's
  default button black - now inherit the theme colour; the per-friend view
  drops its back arrow and the "In Touch" title is the way back to the list.
- **CR-7** Training header once: goal title as the title, "Coach <name> ·
  <status>" as the subtitle (multi-goal: "N active goals").

---

## CQ. Second test-day batch (owner, 2026-09-19) - CQ-1 … CQ-8

- **CQ-1 · Goal tab sections:** Accepted, Pending, Completed, Rejected -
  in that order; Pending collapses to its header when empty.
- **CQ-2 · Training: weekly check-in photos deletable** (own photos only;
  confirm; the calendar badge and the check-in card update).
- **CQ-3 · Notifications: "Call today" disappears at the call's END time**
  (10:00-10:30 → gone at 10:30), not at midnight.
- **CQ-4 · Weekly check-in from Notifications: the capture screen's top
  buttons (Cancel etc.) are hidden** - the new persistent header sits over
  them. The header must hide whenever the recorder / capture overlay is
  open, not only on deep screens.
- **CQ-5 · Header avatar tap opened the photo lightbox** instead of the
  Profile. The header avatar must not be a lightbox target; it navigates.
- **CQ-6 · Profile tab reduced to identity:** profile picture (tap to
  inspect / replace), name, badges, general rating, display name, city,
  bio; **Referral link** and **Completed goals** stay. **Social profile,
  Appearance, Install, Danger zone move to a Settings screen** (the header
  gear). The In Touch card leaves Profile - it is the Social tab now.
- **CQ-7 · Social tab redesign:** a list of names, each with a number =
  that person's PBs / achievements THIS WEEK that you have not yet
  congratulated. Tap a name → their wins sorted by recency, each with
  Congratulate; a **Congratulate all** button that sends ONE celebration
  reading "<Name> congratulated you for this week's progress" and clears
  the whole number; and Disconnect. Knock-to-connect and the code
  fallback stay at the top of the screen.
- **CQ-8 · (from the same screenshot)** header not visible on the owner's
  desktop frame; tab bar appeared higher than before. Under diagnosis -
  bounding rects requested.
Status per sub-item is kept inline below as they land.
**2026-09-19 evening - CQ-1 to CQ-7 BUILT.** CQ-1 sections Accepted ·
Pending (header only when empty) · Completed · Rejected. CQ-2 "Delete
this check-in photo" under the Saturday row when a photo exists
(photo_path cleared; confirm). CQ-3 the Call-today chip is filtered by the
call's end time in the viewer's zone. CQ-4 the header hides while the
recorder OR the check-in camera overlay is open (both toggle
`body.rec-open`). CQ-5 the header avatar carries `data-nolightbox` and
navigates. CQ-6 a Settings screen (header gear) receives Social profile,
Appearance, Install and Danger zone - the DOM nodes are moved after
Profile renders, so their wiring is untouched; the In Touch card is
dropped from Profile; the Profile avatar shows the photo and offers View
/ Replace; coaches see their badges under their name. CQ-7 Social: people
with this week's uncongratulated count; per-person wins by recency with
Congratulate, **Congratulate all** (`congratulate_all` - one visible
"week" celebration, every current win silently marked, count clears;
needs `migrations_in_touch_week.sql`) and Disconnect. CQ-8 CLOSED - the header showed on the next refresh (screenshot
2026-09-19 evening); the earlier miss was the cropped screenshot.
**CQ-9 … CQ-12 (owner, same evening) - BUILT:** CQ-9 check-in photos also
deletable from the Training tab's check-in strip (own photos, Delete
under each). CQ-10 header avatar shows a default 👤 until a photo exists,
then only the photo (the initials had been painted over the image because
the hydrated element was re-labelled on every header refresh). CQ-11 the
daily macro + weight prompt is a Notification until logged or dismissed
("Not today", per day); the coach's diet plan line moved onto the
homepage week card. CQ-12 Social: the knock / code flow sits behind one
**Add friends** button; "Your people" → **Friends**, sorted by this
week's uncongratulated wins, most first.

---

## CP. Navigation v2: five tabs, persistent header - BUILT 2026-09-19

Owner's spec, same day: everyone has five tabs (admins six, with Review);
Profile leaves the bar and becomes the header.
- **Trainee tabs:** Home · Training · **Goal** (was "Find a coach") ·
  **Notifications** (new) · **Social** (In Touch). **Coach tabs:** Home ·
  Library · Open goals · Trainees · Social. Admins: + Review.
- **Header, always on top-level screens:** top-left the user's **profile
  picture** → Profile; top-right the **streak badge** (the existing one,
  moved into the header); left of it a **settings gear** → Profile,
  scrolled to Appearance (the settings section). Hidden on deep screens
  (recorder, review, builder) exactly like the tab bar, so it never
  covers their own controls. Screen headers gain top padding while it is
  shown.
- **Notifications screen:** the event cards that used to sit on the
  homepage - call proposals, direct offers, In Touch requests and claps,
  surveys, milestones, the Monday recap, streak risk, vacation, check-in,
  postpone decisions, review-due - now render there for trainees; the tab
  shows a red count of visible cards; empty state "Nothing needs you right
  now". The renderers are unchanged - only the container nodes moved (and
  are moved back onto Home at runtime for coaches, who have no
  Notifications tab). Home keeps CO's structured section.
Not done: a real Settings screen (the gear points at the Profile's
Appearance section for now); coach notification count (their cards are on
Home).

---

## CO. Trainee homepage v2 - BUILT 2026-09-19

Owner's restructure after the test day: "a completed workout should not
display on Today's program; this is a list of pending items." The
homepage now reads, in this order:
1. **Welcome back <Name>.**
2. **"X workouts remaining this week"** with **View** (opens the Training
   tab and scrolls to this week's row); when everything is done, **"No
   more workouts for this week"**; sub-line "2 of 3 done". Replaces
   "Today's program", which listed completed sessions as if pending.
3. **"Coach's diet plan for this week: 1,800 kcal, 140 g protein"**
   (the macro goal in force, carried forward if not reset), then **"Please
   log your current weight and yesterday's macros"** and the 4-metric
   log (protein · carbs · fat · weight). Once yesterday is logged the
   form gives way to "Yesterday's log is in ✓" under the plan line.
4. **"X workouts have been reviewed by your coach with feedback"** with
   **View** (calendar, at the newest review's week); the per-review
   chips remain beneath for a direct open.
5. **Weight trend** - last 30 logged weights, current weight and the
   change since the first point.
Event cards (call proposals, direct offers, In Touch, surveys,
milestones, recap, streak risk, check-in) follow, unchanged. Nothing was
deleted server-side; `renderHomeToday` remains in the file, unused, for
one release in case the owner wants the today view back as an option.

---

## CN. Test day 2026-09-19 - findings

Live findings from the first alpha test day, one per line, in the tester's
words where given. Fixed same day unless marked.
- **"Coach pitch has a Decline button that covers the entire screen; the
  rest of the options are hidden off to the right."** Cause: the CJ row
  gave Decline `flex:0 0 auto` while `.btn` defaults to `width:100%`, so
  it took the full row and pushed Propose a change / Accept off-screen.
  Fixed: explicit `width:auto; min-width:0` on all three (and on the
  on-hold row). Lesson recorded: any `.btn` placed in a flex row needs
  `width:auto` - the default is full width.
- **"Your sent offers does not fit well into the UI."** Three things
  shared one line: a long goal title with no shrink allowance, an
  uppercase badge ("NOT SELECTED · GOAL EXPIRED") that wrapped, and the
  CJ counter box appended as a third flex child beside them. Fixed: title
  column `flex:1; min-width:0` with wrapping, badge `nowrap` and the expired
  label shortened to "Goal expired", the row wraps and the counter box
  takes a full line beneath (`flex:1 0 100%`), its two buttons sized like
  the offer-card row.

**Notes from the test (2026-09-19), one item each - CN-1 … CN-11.
Tester's words in quotes. Not yet fixed unless marked.**

- **CN-1 · "Accept this offer" dialogue needs the currency mentioned.** FIXED 2026-09-19 - symbol taken from the offer's price text.
  The confirmation shows the committed total as a bare number. Show the
  offer's currency symbol (from `price_text`, as the offer card already
  does) on every money line of the dialogue. Quick.
- **CN-2 · Call proposal has time-zone discrepancies.** FIXED 2026-09-19
  (`migrations_call_tz.sql`): proposals now record the proposer's IANA
  zone; a viewer in another zone sees date and time converted to their own
  with the zone named ("16:00-16:30 (BST, your time)"), on the card, the
  homepage chips and the calendar placement. Older rows without a zone show
  as written. Verified in code: 18:00 Athens → 16:00 London. The proposed time
  is likely stored or displayed in UTC on one side and local on the other
  (`proposed_at` as timestamptz rendered with a UTC slice somewhere). Fix:
  store as timestamptz, render with the viewer's local time everywhere,
  and print the zone abbreviation next to the time on both cards so a
  cross-zone coach/trainee see the same moment. Verify on both phones.
- **CN-3 · Call proposal must have Accept / Decline for the receiving
  party, working the same both ways.** Checked 2026-09-19: the card already
  gives the receiver Accept / Decline / Suggest another time regardless of
  role (`proposed_by !== ME.id`), on the engagement screen and the
  homepage. The reported symptom is most likely CN-2 (a zone-shifted
  proposal reading as expired or mistimed). Re-test after CN-2; reopen with
  a screenshot if the buttons are still missing on one side. The card shows Accept/Decline only
  in one direction (the trainee-side path was added later - AY part 2).
  Make one `renderCallProposal(el, proposal, iAmReceiver)` used by both
  homepages and both calendars; the receiver always gets Accept / Decline
  / Propose another time; the proposer sees "waiting" + Cancel.
- **CN-4 · When a certification is attached, admin needs an unmissable
  notification.** FIXED 2026-09-19 - red count on the Review tab (pending
  certifications + coach applications, refreshed each minute) and an admin
  homepage card that stays until the queue is empty. Push on CE. Today it sits inside the Admin › Coach badges list with
  an "N to review" flag. Add: a red count on the Admin tab itself, a
  homepage card for the admin ("2 certifications to review") that stays
  until handled, and (on CE) a push. Quick for the first two.
- **CN-5 · All videos in the app are not playing.** Highest priority -
  diagnose FIRST. Suspects, in order: (a) the CL change to
  `buildSyncPlayer` - the telestration branch references `videoEnded`,
  which may not be defined in that scope (a ReferenceError there would kill
  every player that shares the code path); (b) signed-URL expiry / bucket
  policy on the tester's account; (c) the phone's codec for the recorded
  container (Android Chrome records WebM; Safari cannot play it). Check the
  error log (AB) for the tester's session before changing anything.
- **CN-6 · Voice-over does not play the video, so the coach cannot talk
  and draw.** Almost certainly the same fault as CN-5 (same player). Fix
  CN-5, retest; if it persists, the recorder's `vid.play()` is being
  blocked by autoplay policy on that phone - start playback from the
  Record tap gesture itself.
- **CN-7 · Streak went from 0 to 1 but is still flashing red.** The streak
  badge reads `ME.week_streak_count` and the risk card reads `weekRisk()`;
  after the week close the profile was refreshed but the badge's "at
  risk" class was not recomputed. Recompute the risk class whenever the
  streak number changes; also the red flash should mean "this week is at
  risk", never "your streak is 0" - re-check the rule.
  **BUILT 2026-09-25.** Root cause: two writers. `refreshStreakBadge`
  (homepage) and the Training tab's own `streakInfo` both wrote the badge
  from different row sets - the Training set could include a cancelled
  goal's sessions (CN-9) and stayed on the badge across tabs. Now the
  Training tab calls `refreshStreakBadge()` and never writes the badge
  itself; the single source computes risk from ACTIVE goals only. The
  rule is unchanged and correct: red = sessions still left this week with
  the week closing today or tomorrow; a zero streak shows the grey badge.
- **CN-8 · Reviewed workout is not clickable by the trainee in the
  calendar to see the notes; on the homepage it looks reviewed but opens
  a summary without any coach feedback.** PARTLY FIXED 2026-09-19: the
  read-only review view looked for the review on the FIRST submission of
  the workout only; with more than one submission (retake, resubmission)
  the review sat on another and the trainee got a bare summary. It now
  finds the review across all of the workout's submissions and opens the
  right one. The calendar tap path (`engDayAction`) routes reviewed
  sessions to the same view; if a day still opens nothing for the
  trainee, that is a separate wiring fault - re-test and report.
  **Still failing after that (tester, same day): "video and comment
  feedback not accessible through the homepage notification nor a
  clickable session in the calendar."** Second pass: the trainee's taps
  most likely land on the completed-workout SUMMARY screen (`openAssigned`)
  - which never showed feedback - rather than the review view. Added: on a
  reviewed workout that screen now opens with an amber card "Your coach
  reviewed this workout - See feedback" at the top, routing to the review
  view; and the review view says plainly when no review row is found, so
  the next report tells us which case we are in. If the tester sees the
  card and the view is still empty, the fault is in matching per-set
  entries (exercise name + set number) and we need their assigned id.
  **Third pass (owner: "clicking the reviewed session in the calendar
  SHOULD OPEN THE COACH REVIEW").** The Training-tab calendar (`openTraineeDay`)
  did route to `openReview(id,true)` - and then it failed silently: the
  merged calendar leaves `currentEng` pointing at whichever goal was last
  opened, the context loader only ran when it was MISSING, and any throw
  inside opened nothing. Now: the reviewed-session tap sets the row's own
  engagement as context and calls the review directly; the context loader
  also reloads when the loaded goal differs from the workout's; and
  `openReview` is wrapped so any failure shows a toast with the message and
  lands in the error log. Videos inside the view were blocked by the
  `trims` scope bug (CN-5/6), now fixed - so the view should also play.
  **Fourth pass - the screenshot settled it.** The tester's long-press
  selected the tile's TEXT: the week-row session tiles ("Session 1 · Arm
  Day · Sat 19 Sept") had no tap handler at all in the DONE state - the one
  state that lacked one (empty -> Assign, filled -> Start / Remove, missed
  -> none by design, done -> nothing). The three earlier passes fixed the
  day sheet, which the tester was never using. Now a done tile reads
  "Reviewed - open" (or "Review" for the coach) and opens the coach review
  with the row's engagement as context; a submitted-but-unreviewed tile
  opens the summary for the trainee and the grading view for the coach.
  Lesson, recorded: ask for a screenshot on the FIRST report of "not
  clickable" - it identifies the component in one glance where reading
  code took four attempts. Two paths, one screen: the
  calendar day-tap opens the plain completed-workout summary instead of
  the review view (`openReviewedWorkout`) when a review exists; the
  homepage "Reviewed" chip resolves to the same summary. Route both to
  the review view when `reviews.status = 'submitted'` for that
  assigned workout; show tags, notes, form match and the voice-over with
  drawings there.
- **CN-9 · Pending sessions from a terminated goal still show in the
  trainee's calendar; only completed ones should.** FIXED 2026-09-19 in
  the calendar loader: for any goal that is not active, only sessions that
  were actually done are kept (both the RPC path and the fallback).
  **Second pass 2026-09-19 (owner: "streak yellow on Home, flashing red
  once I open Training, then red everywhere - the cancelled goal's
  sessions").** The Training tab loaded its rows by passing bare `{id}`
  objects, so the status-based filter above could not see which goals were
  inactive; the cancelled goal's undone sessions fed the streak-risk
  ("3 sessions still to do") and the "N left" count, and the red badge
  state then persisted across tabs. Fixed at the source (real engagement
  objects passed) and the risk is computed from active goals only. When an engagement
  ends (ended or completed), assigned-but-unstarted sessions must be
  removed or hidden. Do it in the same server call that ends the goal
  (delete `assigned_workouts` with status 'assigned' for that engagement)
  and filter defensively in the calendar for existing data.
- **CN-10 · Trainee has no way to end a goal early.** Important: a goal
  reached early, a coach who does not deliver, or a dispute. Under the
  accepted goal on the Find-a-coach / My goals tab add two buttons:
  **"Goal achieved"** and **"Cancel goal"**. Both end the engagement, both
  ask for a reason (achieved early · coach not responding · quality · my
  circumstances · other + text) and both feed the exit survey (CH).
  Compensation depends on the reason and is a BI decision: achieved early
  → no refund, remaining sessions forfeited by choice; coach not
  responding / quality → refund of unreviewed sessions (the existing
  ledger rule) and a flag on the coach; circumstances → refund of unused
  weeks minus fee. Log the reason on the engagement (`ended_by`,
  `end_reason`). Coach side gets a card "Goal ended by <name> - <reason>".
  **BUILT 2026-09-22** (`migrations_end_goal_early.sql`). On the Goal tab,
  the expanded accepted offer of an active goal has **Goal achieved** and
  **Cancel goal**. Each opens a sheet with reasons as chips (achieved:
  reached early · got what I needed · other; cancel: coach not responding
  · coaching quality · no time · cost · injury or life event · not what I
  expected · other) and an optional note. `end_goal_early` (trainee only,
  active only) sets completed or ended, stamps `ended_by / end_kind /
  end_reason / end_note`, deletes never-started sessions, and writes a
  push for the coach. Then: rate the coach, and the completion (CC) or
  exit (CH) survey appears on Notifications. Coach homepage: "Goal ended
  by your trainee" with reason and note, until **Got it** (`ack_goal_end`).
  Compensation by reason remains a BI decision - the data is now recorded.
- **CN-11 · The "personal bests last week" card keeps reappearing after
  Got it.** The dismiss writes `ft-recap-<monday>` to localStorage;
  suspects: localStorage unavailable/cleared in the installed app on that
  phone, or the card the tester means is the milestone card (different
  dismiss). Reproduce with the tester's phone; if localStorage is the
  issue, store the dismiss server-side (a `dismissals` row) like the
  feedback card does.
  **BUILT 2026-09-25** (`migrations_dismissals.sql`): a `dismissals`
  table (user × key, own rows); Got it writes localStorage AND a
  `recap-<monday>` row, and the card checks both, so a cleared or
  unavailable localStorage no longer resurrects it.

- **CN-12 · Recurring theme: buttons and lines that do not fit.** Root
  cause is `.btn{width:100%}` as the default, so any button dropped into a
  flex row without `width:auto` takes the row (the Decline and Your-sent-
  offers cases above were both this). Fix once: a stylesheet rule that
  sizes a `.btn` to its content inside flex rows, plus a scan of the file
  for `<button class="btn` inside `display:flex` containers.

- **CN-12 · Knock to connect: "the knock needs to be very hard, and then
  only one person gets the confirmation."** Two causes, both mine. (a) The
  starting threshold (18 m/s² above gravity) was too high - a natural knock
  lands at 8-12; lowered to 11 (still above walking / setting the phone
  down; the live bar remains for tuning). (b) A real bug: the phone whose
  knock arrived FIRST polled for its knock `where matched is null` - but
  the match had just filled that field, so it was told "no match" and
  never saw the confirmation, while the second phone did. Fixed in
  `migrations_in_touch_fix.sql` (poll reads the latest knock regardless and
  returns the connection); match window widened to 0.8 s; the client now
  polls for 7 s instead of 3.5. **Fixed 2026-09-19** - run the SQL.
- **CN-13 · In Touch, three from the second run - all fixed 2026-09-19.**
  (a) Both phones now get the same screen: "<Name> wants to connect!" with
  **Connect** / **No thanks!** (b) "Tester got notifications for my past
  PBs" - the feed looked back 30 days regardless of when you connected;
  now only wins after the connection was made (`migrations_in_touch_feed_since.sql`).
  (c) "Clicked the congratulation, phone vibrated, nothing showed" - the
  clap overlay had an inline `display:none`, which an `.on` class can
  never override; moved to a stylesheet rule. Lesson: no inline display
  on anything a class toggles.
- **CN-14 · "I see their name in the connected list; they see me as
  Someone; but my PBs show as Alex."** Two code paths, two permission
  models: the feed runs as `security definer` (reads any name); the
  connected list reads `profiles` under RLS, where a trainee's row is
  visible only to people with an engagement or offer with them - a
  connection was not one of those. Fixed with a policy: In Touch parties
  (pending or confirmed) may read each other's profile row
  (`migrations_in_touch_profiles.sql`). Noted as the first trainee <->
  trainee relationship in the app; the opening is name, photo, initials only.
- **CN-15 · New users without a coach should not see an empty Training
  tab.** Today a trainee with no accepted offer lands on a Training tab
  that is essentially blank until a coach assigns something - the worst
  possible first impression, and it makes the app look dependent on
  finding a coach before it does anything. Everything that is the
  TRAINEE'S own data should work from day one, coach or not: **macros**
  (daily logging and the ring), the **dashboard**, **weight trend**
  (check-ins), the **calendar** (their own logged days, check-in photo
  days, PBs), streak - and the week model should count self-logged
  activity as neutral rather than empty. What stays coach-only is what
  needs a coach: assigned workouts, reviews, calls, the committed-week
  card. Copy for the empty coached slots: one gentle line pointing to
  Find a coach, not a blank. This also serves retention (CD/CI): a
  trainee between goals keeps a living Training tab instead of a dead one.
  Audit each Training-tab card for "does this need an engagement?" and
  unhide the ones that don't.
  **BUILT 2026-09-25.** A trainee with no engagement gets `renderSoloTraining`
  instead of the empty state: a "No coach yet" card with one gentle line
  and **Post a goal**; a **Your days** calendar (last 5 weeks; 🍽 for
  macros/weight logged, 📷 for check-in photos, today highlighted, count
  of logged days); then the existing own-data cards unchanged - macros
  and weight log, weight trend, weekly check-in, quarterly measurements.
  The audit found all four need no engagement. Assigned workouts, reviews
  and calls appear when a coach does. Coaches with no trainees keep the
  old empty state.
- **CN-17 · Smoke test must execute the renderers.** The `trims` scope bug
  (CN-5/6) parsed cleanly and threw only at run time. Add a check that
  invokes the main render functions against a stub DOM and stub store so a
  ReferenceError inside a renderer fails the check.
  **BUILT 2026-09-22 - `tools/render-check.mjs`.** Exposes every module-scope
  `render*` function, signs in a stub trainee and then a stub coach (admin),
  gives them an open engagement, and calls each renderer against a
  permissive DOM and a Supabase-like store whose builders are thenable
  but have NO `.catch` (the shape that bit us). 112 calls per run; fails on
  ReferenceError / TypeError signatures, including ones a renderer logs and
  swallows. **Proof:** with CN-21's line reintroduced it fails on exactly
  `renderHome (coach): store._sb.rpc(...).catch is not a function`; the
  current build passes clean. `tools/gate.ps1` runs smoke + top-level +
  renderers and gives one verdict; nothing is pushed unless it passes.
  Skipped by design: the two editors that need an open workout and the
  retired Goals screen.
- **CN-20 · Coach opens a trainee's calendar → the bottom bar disappears**
  (owner, 2026-09-22) - and, since CR-1, so had the back arrow: the coach
  was stuck with no way out. The drill-down hides the tab bar on purpose
  (it has its own bottom action row), but the header treated the screen as
  top-level and CR-1 hides back arrows wherever the header shows. FIXED
  same day: the tab-bar renderer now treats the engagement screen as a
  drill-down (no `.tab-level`) → header hidden → back arrow visible; the
  trainee's merged calendar keeps header and bar as before. Lesson:
  "hide back arrows where the header shows" needs the header to show only
  where a tab is truly the way back. **Second pass same day:** the first
  fix never ran - the coach path activates the calendar screen directly
  without the tab renderer. It now calls it, so header and bar hide together
  and the back arrow shows.
- **CN-21 · Coach homepage empty below the welcome; toast
  "store._sb.rpc(...).catch is not a function"** (owner, 2026-09-22).
  Supabase's `rpc()` returns a thenable query builder with no `.catch`;
  the Top 1% refresh line (BX, 2026-09-15) called `.catch` on it directly,
  which threw while the coach homepage batch was being assembled - so NO
  coach card rendered, on every load, for a week. FIXED: wrapped in
  `Promise.resolve(...)`. The three other rpc chains go through `.then()`
  first and were fine. Lesson: the smoke test (CN-17, still open) would
  have caught this on day one.
- **CN-19 · Voice-over sheet shows the video preview with no play / record
  controls - "not allowing progress"** (owner screenshot, 2026-09-22).
  Cause: `#vo-vid-box` had `max-height:280px` but no height, and the
  `<video>` inside is `height:100%`; against a max-height-only box that
  resolves to the clip's intrinsic size, so a portrait clip several hundred
  px tall overflowed the box and covered the tools, status and **Start
  recording** below. The CL canvas overlay making the box
  `position:relative` is what tipped it. FIXED same day: the box has a
  fixed height (`min(280px, 42vh)`), `overflow:hidden`, and the video is
  `object-fit:contain` so nothing is cut. Blocking for coaches - deploy
  first.
- **CN-18 · "Add from library" sheet header visible at the bottom of every
  tab** (screenshot). The closed sheet relies on `translateY(100%)` to be
  off-screen; on the tester's phone its header peeked above the tab bar.
  Fixed: the closed sheet is `visibility:hidden` outright (transition
  preserved), so it can never peek. Also from the same screenshot: the
  "N earlier days without macros" card removed from the homepage (owner);
  the weight-trend card no longer doubles the sparkline's own header.
- **CN-16 · Video playback failures were invisible - now logged.** Three
  reports on the test day ("all videos not playing", then "they play now",
  then "not playable" in the review view) with nothing to diagnose from.
  Every player now reports to Admin › Error log on failure: the media
  error code (1 aborted · 2 network · 3 decode · 4 source not supported),
  the storage path, the signed URL's HTTP status and content type, whether
  the device can play WebM / MP4, and the screen; also when no signed URL
  could be produced, when playback stalls, and when a voice-over's audio
  fails. The next "not playing" report comes with a cause attached.
  Leading suspects meanwhile: an iPhone playing Android-recorded WebM
  (code 4), or expired signed URLs on a screen left open (http 400).
- **CN-5/6 ROOT CAUSE FOUND 2026-09-19, via the error log the owner pasted:
  "trims is not defined" (unhandled promise, trainee-workout / listings).**
  In `hydrateVideos` the video-trim work (BC, 2026-09-15) declared
  `let trims={}` INSIDE a try block; the read `trims[path]` further down
  was outside it, so the function threw before rendering and no video card
  on that screen ever appeared. The voice-over player does not use
  hydrateVideos - hence "some videos play, some don't", and the coach's
  later "they play now" (a screen without trim metadata took a path that
  happened not to throw). Fixed: `trims` declared at function scope.
  Lesson: the smoke test parses; it does not execute renderers - CN-16's
  logging is what surfaced this, and the unhandled-promise hook had been
  recording it all along. Read the error log FIRST on every test day.
- Also recorded: while fixing CN-5 a duplicate declaration was pushed
  before the parse check ran; the live app did not parse for ~2 minutes
  until reverted. Rule restated: the parse check gates every push.

Order of attack: CN-5/6 first (video is the product), then CN-8, CN-9,
CN-3, CN-2, CN-7, CN-11, CN-1, CN-4, CN-12; CN-10 is a proper feature and
goes in as its own build.

Note 2026-09-19: two Claude sessions were editing this repository at the
same time. Split agreed with the owner before further code changes.

---

## CM. "In Touch" - knock phones to connect; celebrate each other's PBs and achievements - BUILT 2026-09-18 (gym tuning + IP hour pending)

Opened 2026-09-18; **supersedes and unpauses AE and the connection half
of F.** The social layer, kept exclusive to people you have met in person.

**Connecting - the knock.** Two people open *In Touch → Connect* on their
phones and knock them together. Each phone's motion sensor registers the
jolt; both report it (server receive time, coarse location, spike size);
the server pairs the two jolts - within ~500 ms and ~50 m, both users in
connect mode - and each phone shows the other's face: "Connect with
Alex?" Both confirm. That is the whole exclusivity mechanism: you cannot
knock phones with someone who is not standing next to you, and the
face-and-confirm step catches the rare same-second coincidence in a busy
gym.
- Feasibility (explored 2026-09-18): Web NFC cannot do phone-to-phone
  (tags only, no peer mode, no card emulation) and Web Bluetooth cannot
  advertise, so the "tap" cannot be radio. Simultaneous-motion matching is
  how the original Bump app (2009) worked; it needs only DeviceMotion
  (Chrome Android; Safari on iPhone after a one-tap permission),
  geolocation (already granted for runs) and a server match. Works on
  iPhone too - which NFC never would have.
- Legal notes: Bump the company was acquired by Google (2013) and shut
  (2014) - nothing to partner with or license. Google holds Bump's patents
  on time-and-place device matching (filed ~2009-11, running to roughly
  2029-31); practical risk is low but **one IP-attorney hour before
  launch**, with the trademark work. Never call the feature "Bump" - that
  name is Google's trademark. Ours is **In Touch**; the action is
  **Knock to connect**.
- Fallback when motion permission is denied: a live rotating QR code
  (60-second server-signed token, scanned in-app) - same in-person
  guarantee, less magic. Fallback only.
- Tuning: the jolt threshold must be set on real phones in a real gym
  (walking and putting a phone down must not count).

**Being in touch - notifications.** Once connected, each person receives
a notification when the other sets a **personal best** or earns an
**achievement** (streak milestone, badge, Top 1%, goal completed).
Delivered as a homepage card now; push (CE) later, same content.
- Under each such notification, one button: **"Congratulate <name>"**.
- Pressing it puts a card on the OTHER person's homepage: "<name>
  congratulated you". Tapping that plays a **short clapping animation** -
  the congratulator's profile picture, clapping hands, and the PB or
  achievement being celebrated. Two to three seconds, once; a "clap
  back" is deliberately not offered, to keep it a gift and not a loop.
- Privacy: connections see PBs and achievements only - never videos,
  weights logged, macros, check-in photos or goals' prices. Either side
  can disconnect; a disconnected person's past claps stay.

**Mechanics:** `connections` (a, b, status pending/confirmed, connected_at,
via knock|qr); `knocks` (user, received_at, lat, lng, magnitude) with
`register_knock()` returning a match; `celebrations` (from, to, event_kind,
event_ref, created_at, seen_at) for the congratulate → clap flow; the PB
and achievement events already exist in the data (personal_bests,
milestones, badges, engagement completion). In Touch tab: connect button,
list of connections with their latest achievement, the feed of theirs to
congratulate. Challenges (F's other half) remain out of scope.
Estimate: knock 2-3 days; celebrations 1-2 days.

**BUILT 2026-09-18 - whole flow, pending the two external steps (gym
threshold session; attorney hour).** Needs `supabase/migrations_in_touch.sql`.
- *Screen:* Profile → **In Touch** (both roles). "Knock to connect" asks
  motion permission (iPhone one-tap), reads location if allowed, then
  listens for a jolt above `KNOCK_THRESHOLD` (18 m/s² above gravity - a
  starting value; a **live bar** under the button shows the sensor so the
  gym session can tune it). On a jolt it calls `register_knock`, then polls
  up to 5 × 0.7 s for the other phone's report; a match shows "Connect
  with <name>?" with their face; both confirm (`confirm_connection`);
  15-second timeout with a plain message.
- *Fallback:* "Show my code" - a 60-second server token the other person
  types (`issue_connect_token` / `connect_by_token`). Built as a typed code
  rather than a camera-scanned QR: same in-person guarantee, no scanning
  library needed; the QR form can follow if the code feels clumsy.
- *Server matching:* jolts within 600 ms and ~60 m among users in connect
  mode, each knock consumed once; pairs stored in `connections` (ordered
  pair, unique, via knock|qr, both-side flags, pending → confirmed → ended).
- *Their wins:* `in_touch_feed` - connections' PBs and goal completions,
  last 30 days, with a **Congratulate <name>** button (one per person per
  event; `congratulate` refuses non-connections). Sent = "👏 sent".
- *Homepage (both roles):* an "🤝 In Touch" block with connection requests
  (Confirm / No), **"<name> congratulated you"** chips, and up to three of
  your people's latest wins with Congratulate. Tapping a congratulation
  plays the **clap**: full-screen, the congratulator's photo pulsing,
  clapping hands animating, "<name> is clapping for you" and the PB or
  goal; ~3 s, a short vibration pattern, tap to dismiss; marked seen.
- *Privacy as decided:* PBs and goal completions only; Disconnect on each
  row; no clap-back.
To do before launch: knock threshold on real phones in a gym; the IP hour;
push delivery when CE exists. Streak milestones and badges as feed events
are a small follow-up (only PBs and goal completions today).

---

## CL. Draw over the video during voice-over (telestration) - BUILT 2026-09-17

Requested 2026-09-17. While recording a voice-over review the coach can
**draw lines in red or green over the video, erase them, and pause /
resume the video**, talking as they go - the way a sports analyst marks up
a replay. What reaches the trainee is one piece of feedback: the video,
the coach's voice, and the coach's drawings appearing exactly when they
were drawn.

**How to build it without re-encoding video** (which the Artifactory
policy blocks and a phone can't afford): do NOT burn the drawings into
the file. The voice-over already works by recording audio while the
video plays and replaying the two in sync (`buildSyncPlayer`). Drawings
are the same idea: record **timestamped vector events** and replay them.
- Events: `{t, kind:"stroke", color:"red"|"green", points:[[x,y]…]}` (x,y
  normalised 0-1 so any screen size replays correctly), `{t,kind:"erase"}`
  (clear all; optionally undo-last), `{t,kind:"pause"}`, `{t,kind:"resume"}`.
  `t` is the AUDIO clock, since the audio never pauses - the video does.
  That is what makes pause/resume replay correctly: the trainee's player
  pauses the video at the same audio moment the coach did, while the voice
  keeps talking over the frozen frame with the drawings on it.
- Storage: one small JSON per voice-over (kilobytes) alongside the audio
  path - `reviews.telestration jsonb` or a `voiceover_marks` row; no new
  media file.
- Recording UI (coach): a transparent canvas over the video in the
  voice-over screen; toolbar: red · green · erase · pause/resume (the
  existing play control); finger/stylus draws; drawing while paused is the
  main use ("look here").
- Playback UI (trainee): the same sync player gains the overlay; the
  strokes appear at their `t`, the video pauses and resumes on cue; a
  small "✎ drawn by your coach" hint. Works on the coach's own preview
  too, so they can check it before sending.
- Downloadable single video ("share this clip") is NOT part of this; it
  would need the burn-in. If ever wanted, it is a server job, not the app.
Estimate: one to two days. Depends on nothing; builds on the existing
voice-over sync player.

**BUILT 2026-09-17, as designed - no SQL** (marks travel inside the review's
existing `per_set` JSON as `telestration`).
- Coach, while recording: a toolbar appears under the clip - **● Red · ●
  Green · Erase · ⏸ Pause video**. Drawing is a finger or stylus on the
  video itself (pointer events, capture, normalised 0-1 points). Pause
  freezes the clip and is itself a mark; the status reads "Video paused -
  draw and talk, then resume". Strokes shorter than two points are
  dropped. The preview after stopping replays everything.
- Marks are on the AUDIO clock (`performance.now()` from
  `recorder.start()`), so the video's own time is never trusted.
- Player (`buildSyncPlayer`, shared by preview and the trainee's review):
  a transparent canvas over the video; each frame computes `teleVideoTime`
  (audio time minus accumulated paused time; frozen inside a pause) and
  drives the video to it - pausing/resuming the video on cue while the
  voice continues - then draws every stroke since the last erase whose
  time has come. Badge "✎ drawn by your coach". Reviews without marks play
  exactly as before.
Not built: undo-last (erase clears all); a burned-in downloadable video
(server job, out of scope by design). Worth a phone test: drawing
precision with a finger on a small clip, and pause/resume timing on
Safari, where video seeking is slower.

---

## CJ. Trainee counter-offers: propose a change before declining - DONE 2026-09-16

Requested 2026-09-16: a small disagreement should not be a stopping
point; the trainee can propose a change to the goal terms - weeks,
sessions per week, weekly price - before any definite rejection. Applies
to every offer, including a coach's direct next-goal offer (CD). Needs
`supabase/migrations_counter_offers.sql` run.
- Trainee: a pending offer now has **Decline · Propose a change · Accept**.
  The sheet prefills the coach's terms; the trainee edits weeks / sessions
  per week / price per week and writes why; a live line shows what they
  would pay under their proposal (fee included). At least one term must
  change, or a note be given. The offer becomes **countered** and the card
  reads "You proposed a change - 4 weeks · 2 / week · €80 / week · '…'.
  Waiting for your coach." A countered offer stays in the open bucket.
- Coach: in "Your sent offers" the offer shows **Change proposed** and an
  amber box: the trainee's terms beside the original, their note, and two
  buttons - **Accept the change** (the offer's terms are rewritten server-
  side and it returns to pending for the trainee to accept, so the normal
  accept path, committed total and fee lines all just work) or **Keep my
  terms** (returns to pending unchanged). Both take an optional reply.
  Countered offers are surfaced in outcomes rather than hidden behind the
  "Pitched" tag.
- Trainee sees the outcome on the card: "Your coach accepted your change -
  the terms above are the new ones" or "Your coach kept the original
  terms", with the reply. Either way the trainee decides last.
- `counter_offer` (trainee-only, one live counter, a new one replaces it)
  and `respond_counter` (coach-only). New status 'countered'.
Not built: a limit on rounds (a trainee can counter again after "kept");
notification of the counter beyond the card (push, CE).

**CK follow-up, same day (owner): safeguards and timers.** Needs
`supabase/migrations_counter_guard.sql` run. The hole: a trainee could
counter coach A, accept coach B while A was answering, and accept A too
if A agreed - two goals. Closed at two levels:
- **Database trigger** `offers_guard_accept`: a goal can have one
  accepted offer; nothing on a goal can be accepted while another offer on
  it is countered (waiting for the coach) or is a follow-up (coach
  answered, trainee undecided, within the window); a countered offer can
  never be accepted directly. Raises a plain reason. The app can't bypass
  it.
- **Timers, both sides, visible:** the coach has **48 h** to answer a
  counter ("⏱ 31h to respond - after that the original terms stand"); the
  trainee's countered card shows the same clock; once the coach answers,
  the trainee has **48 h** to decide ("⏱ 40h to decide - accept or decline
  this before your other offers on the goal unlock"). Unanswered counters
  resolve as "kept" with the reply "No reply within 48 hours - the original
  terms stand" (`expire_counters`, run when either side opens the offers
  screens, like `expire_listings`).
- **Hold, visible:** every OTHER pending offer on that goal shows "🔒 On
  hold" with the reason and the running clock, Accept disabled ("Accept
  (on hold)"), Decline still allowed. The hold lifts by itself when the
  clock runs out, so an unresponsive coach can never freeze a trainee's
  goal for good.
Direct offers (no goal) are independent and not held against each other.

---

## CI. Protect discipline streaks between goals - BUILT 2026-09-16 (3 weeks / amber 1 week, editable)

Requested 2026-09-16. When a goal completes and the next one is not yet
posted or accepted - offers being explored, a coach's direct offer
pending - the trainee has no assigned sessions, and under the week model
a week with nothing to do closes **neutral** (`neutral_reason
'no_sessions'`), which already means the streak neither grows nor
breaks. So the streak is, in fact, protected today - silently and for
ever. Two things are wrong with that: nobody is TOLD, so trainees fear
losing it and may leave; and "for ever" removes the incentive to come
back. Design:
1. **Say it.** From the completion screen onward, a homepage line:
   "🛡 Your 6-week streak is protected while you choose your next goal."
   Also on the Training tab where the This week card would be.
2. **Make the protection finite, and visible.** A grace window of **N
   weeks** (proposal: 3) from completion during which no-session weeks
   stay neutral. The line counts down: "protected for 2 more weeks", then
   "protected until Sunday", then - one week before the end - amber:
   "your streak unprotects on <date> - accept an offer or post a goal to
   keep it". After the window, a no-session week counts as a miss (the
   normal rule) and the streak resets.
3. **Pending offer extends it.** While a direct offer (CD) or any offer on
   a posted goal is pending, the countdown pauses - a trainee mid-decision
   should never be punished for a coach's response time.
4. **Coming back restores the count**, not from zero: the streak resumes
   at its protected value once the first week of the new goal closes
   complete. (This is what neutral weeks already do; the change is only
   that neutral stops being unlimited.)
**Mechanics:** `close_week` gets the rule - a `no_sessions` week is
neutral only if within `grace_until` on the trainee's profile (set to
completion + N weeks at completion; pushed forward while an offer is
pending); otherwise it is a non-neutral miss. `weekRisk()`, the badge and
the streak-risk homepage card read the same field for the copy. The
Monday recap (CF) carries the line too. Decide N (proposal 3) and the
amber lead time (proposal 1 week).

**BUILT 2026-09-16.** Needs `supabase/migrations_streak_grace.sql` run
(after platform_rates). The numbers are NOT hard-coded: `platform_rates`
rows `streak_grace_weeks` = 3 and `streak_amber_weeks` = 1, editable in
SQL without a deploy - so the proposal ships as a default rather than
blocking on a decision.
**Finding that shaped it:** between goals no engagement is active, so
`close_week` never runs and those weeks have no closure rows at all; the
streak survived because the weeks were absent, not because of a rule.
Mechanics:
- `profiles.streak_grace_until` (a Monday). Set by a trigger when a
  trainee's last active goal completes or ends: this week's Monday +
  grace_weeks x 7. Cleared when a new goal becomes active.
- Offer in flight (pending or countered, any kind) and no active goal ->
  `ensure_streak_grace` pushes the window one week ahead on every refresh:
  a coach's response time never costs the trainee.
- `compute_week_streak`: a gap week (no closure rows) at or after the
  window BREAKS the run; before it, the week is skipped exactly as before.
  `refresh_my_week_streak` calls ensure_streak_grace first. Backfill: every
  trainee currently between goals gets a fresh 3-week window from this
  week.
- Copy (`streakGraceCopy`) on the between-goals card (CD) and the Monday
  recap (CF): "🛡 Your 6-week streak is protected for 2 more weeks" ->
  amber "⚠️ Your 6-week streak unprotects on Sun 5 Oct - accept an offer
  or post a goal before then to keep it" -> "no longer protected - the
  next completed week starts a new run"; with an offer pending, "protected
  while your offer is pending".
Not built: the same line on the Training tab (the merged calendar's
This-week card slot) - a small follow-up.

---

## CH. Exit survey when a goal ends early - DONE 2026-09-16

Requested 2026-09-16. The completion questionnaire (CC) hears from people
who finished; the more informative voice is the one who stopped. When an
engagement moves to status **ended** (early - by the coach, the trainee,
or inactivity), ask a SHORTER set than CC, tuned to the leaving moment:
**Both roles, ≤ 8 questions, free text on each:**
1. Who ended it? (I did / the other side / it lapsed) - confirms the data.
2. The main reason (choice: time · money · the coach/trainee · the app ·
   injury or life event · not what I expected · other) + text.
3. When did you decide? (first week · mid-way · near the end).
4. What would have kept you going? (text - the key question).
5. Would you try another goal / trainee here? (0-10).
6. Recommend? (0-10, NPS - comparable with CC).
7. Anything else.
**Mechanics:** reuse `goal_feedback` with a `kind` column
('completion' | 'exit') and a second question set `FEEDBACK_Q_EXIT`;
same homepage card pattern, gentler copy ("Sorry it didn't work out -
one minute so we can do better?"); admin card splits NPS by kind. Show it
once, dismissible, never twice. Depends on nothing; small.

**DONE 2026-09-16.** Needs `supabase/migrations_exit_survey.sql` run
(adds `kind` to goal_feedback; unique becomes engagement × role × kind).
Seven questions in `FEEDBACK_Q.exit` (who ended it · main reason · when
decided · what would have kept you going · try another goal 0-10 · NPS
0-10 · anything else), free text on each. The homepage card for a goal
with status **ended** reads "🗒 One minute so we can do better - Sorry
'<goal>' didn't work out"; Not now dismisses for good. Same sheet
component, same admin card - which now shows a third NPS figure, "exits",
and tags exit rows. Completion and exit are tracked separately per goal
so a goal that ended early never gets the completion questions.

---

## CG. Workout levels: one workout, scaled reps and added weight - BUILT 2026-09-17

Requested 2026-09-16. A coach assigns a **level** to a workout (1, 2, 3
…): the exercises stay the same, the reps and the added weight scale with
the level. So one built workout serves a beginner and an advanced trainee
without duplicating it in the library.
Design to settle: where the scaling lives - per exercise in the builder
("Level 1: 8 reps @ 0 kg · Level 2: 10 @ 10 kg · Level 3: 12 @ 20 kg"), or
one multiplier per level applied to a base; the first is explicit and
what a coach actually thinks in, the second is less typing. Assigning
picks the level for that trainee (default from the engagement, e.g. set
once per trainee and remembered); the snapshot (`snap_items`) stores the
resolved reps/weight so the trainee sees numbers, not "level 2". PBs and
the form comparison are unaffected (they key on the exercise). Also lets
the coach "level up" a trainee mid-goal by reassigning at a higher level,
which is a visible progression moment worth celebrating.

**BUILT 2026-09-17.** Needs `supabase/migrations_workout_levels.sql` run.
Design chosen: scaling is set ONCE per workout, not per exercise - the
builder header reads "Each level adds [2] reps and [2.5] kg · you pick the
level when you assign" (`workouts.level_scale`). Each reps exercise gains
an optional **Target kg (L1)** stepper (2.5 kg steps; "—" = no weight
target, which is how every existing workout reads). Assigning shows a
Level 1-5 row above the workouts, defaulting to the trainee's remembered
level (`engagements.level`); the chosen level resolves reps and target
weight into the snapshot (`reps`, `weight_target_kg`, `level`), so the
trainee sees numbers - "target 12 reps @ 27.5 kg · L3" on the set list
and "aim 12 reps @ 27.5 kg" in the recorder - never "level 3". Assigning
at a new level updates the engagement's level, so the next assignment
starts there. PBs and the form comparison are untouched (they key on the
exercise). Wildcards and interval exercises don't scale.
Not built: a celebration when the coach raises the level (a toast at
most today); per-exercise overrides of the scale.

---

## CF. Weekly Monday notification: personal bests and streak - CARD DONE 2026-09-16, push on CE

Requested 2026-09-16. Two recurring nudges, both on Monday morning:
- **"X personal bests achieved last week"** - counts PBs (weight or reps)
  set in the closed week; zero PBs sends nothing (never a "0 PBs"
  message). Incentivises effort.
- **Streak** - "N-week streak - this week keeps it going" or, when last
  week was neutral (vacation), a softer "back from your break - the streak
  is intact". Incentivises discipline. Ties into the week close
  (`close_week`), which already runs per engagement at the week boundary.
Both need a delivery channel: push (CE) when it exists; until then, a
homepage card on the first open of the week (the same content, seen on
open rather than pushed). Build the card version first - it is the same
data and the copy carries over unchanged to push.

**Card version DONE 2026-09-16.** `renderHomeWeekRecap` on the trainee
homepage: "Your week in review" with up to two rows - "🏆 3 personal bests
last week · Squat 80 kg × 5 · Pull-up 6 reps · …" (PBs whose `achieved_at`
falls in last Mon-Sun; up to three named, "+N more") and "🔥 4-week streak
- this week keeps it going", or after a vacation week ("paused" closure)
"Back from your break - streak intact at 4 weeks". Silent when there are
no PBs and no streak. "Got it" hides it for the rest of that week
(localStorage, per week). No SQL. The push version reuses these two
strings verbatim when CE exists.

---

## CE. Mobile phone notifications (push) - LIVE 2026-09-25

Requested 2026-09-16, now that the app installs. Push is what makes the
timed nudges real: call reminders (AY), the week-close and PB/streak
messages (CF), the retention cards (CD), review-ready and offer-received
alerts, the 24 h proposal clock.
**What it takes:** Web Push works on installed Chrome Android today -
`PushManager.subscribe` with a VAPID key pair, subscriptions stored in a
`push_subscriptions` table (user, endpoint, keys), and a **server** to
send (Supabase Edge Function using web-push with the VAPID private key,
triggered by database events or a schedule). The service worker gains a
`push` handler and a `notificationclick` that opens the right screen.
iOS supports Web Push only for home-screen-installed apps on 16.4+,
which is consistent with the deferred iOS stance. The server side is the
same one BI needs, so build them together.
**Rules:** opt-in from Profile with a clear list of what will be sent;
quiet hours; every notification type individually switchable; nothing
marketing-flavoured in v1.

**BUILT 2026-09-21 - app side deployed; four dashboard steps to switch on
(docs/PUSH_SETUP.md).** Owner's question that triggered it: "do these
show in the Android notification bar?" - until now, no; everything was an
in-app card.
- *Data:* `push_subscriptions` (endpoint, keys, own rows), `push_config`
  (public VAPID key only), `profiles.push_prefs` (per-type opt-outs),
  `push_outbox` (one row per recipient per event; service role only).
- *Composition in SQL:* triggers write outbox rows for claps, shared
  handles, knock requests and confirmations, offers (new · change proposed
  · change answered · accepted), reviews, call proposals and acceptances -
  with the copy that the in-app cards already use, and a deep link
  (`/#notifications`, `/#intouch`, `/#listings`, `/#market`,
  `/#trainee-home`).
- *Sending:* Edge Function `push-send` (Deno, web-push, service role) called
  by a Database Webhook on outbox INSERT; honours per-type mutes; prunes
  404/410 subscriptions; records sent_at / error on the row.
- *Client:* Settings → **Notifications** card - master toggle (permission
  prompt, VAPID subscribe, local test buzz) and six per-type switches
  (offers · reviews · calls · friend requests · congratulations · shared
  handles). Service worker gained `push` and `notificationclick`; a click
  focuses the open app or opens it, and the hash routes to the screen.
- *Not yet:* quiet hours; call reminders (need a scheduled job → outbox,
  not a trigger); server-side dismiss of in-app cards (the two remain
  independent for now). iPhone requires the home-screen install.
Setup is four steps in the dashboard - SQL, VAPID key (public in
push_config, private in function secrets), paste the function via the
editor, create the webhook - none of which needs the CLI or npm.
**LIVE 2026-09-25.** Owner ran the four steps; a server-sent test arrived on
the Android phone. Done along the way: VAPID pair generated on the owner's
machine with Node's built-in crypto (private key kept in a local file,
never in chat or repo); every push trigger now catches its own errors so a
push can never block the offer, review, call or clap it describes; the
dashboard puts the webhook's auth header under the ▾ next to "Add header".
Open: the status-bar icon (DJ).

---

## CD. Post-goal-completion retention plan - DONE 2026-09-16 (push and streak window on CE / CI)

Requested 2026-09-15. What happens in the days after a goal completes so
the trainee's next goal - and the coach's next client - is the default,
not an afterthought. Retention definition accepted (CB): a trainee is
retained if they post a second goal or accept a second offer within 30
days of the first completing; a coach if still scanning daily and
pitching in month two.

**Trainee side, in order of when it fires:**
1. *At completion (day 0):* the outcome screen ends with one clear next
   step - "Post your next goal" prefilled from the finished one (same
   focus, title suggesting progression), and "Continue with <coach>" which
   opens the coach's profile with the coach pre-selected so their next
   pitch is a one-tap accept (needs a "direct offer to a past trainee"
   path - see coach side). Show the goal's own story: streak span, PBs,
   form-match trend, the check-in photo first vs last (AP lightbox).
2. *Day 0:* the completion questionnaire (CC) - short, both roles.
3. *Day 3:* homepage card "Your streak is still alive - N weeks. Next goal
   keeps it." The week streak (AT) is the product's core loop; a completed
   goal must not read as "the end".
4. *Day 7:* if no new goal, a homepage card with the coach's completion
   note (if any) and the two buttons from step 1 again. One card, not a
   nag - it appears once.
5. *Day 14-30:* the referral prompt - "Bring a friend, tiers unlock
   vouchers" (BN/BS) - because a trainee who just finished is the best
   recruiter the platform has.
6. *Voucher hook (needs BI):* the discipline-streak reward (BW) at the
   relevant milestone lands here if earned.
Push notifications would carry 3-5 far better than homepage cards; until
the native wrapper (AD) exists, the cards are the channel, so the
homepage must be the place these land.

**Coach side:**
1. *At completion:* "Offer <trainee> their next goal" - a **direct offer
   to a past trainee** without waiting for a posted goal (new path: an
   offer with `listing_id` null and `trainee_id` set; the trainee sees it
   on the Offers tab as "from your coach"). This is the single biggest
   retention mechanic for both sides and does not exist yet.
2. The coach's Trainees list keeps completed trainees in a "Past" section
   with "Offer next goal" beside each, and the streak they held.
3. Coach retention itself is watched, not nudged: daily-scan and pitch
   counts per coach (from listings/offers timestamps) on the admin
   screen, so a lapsing founding coach is visible in week 1, not month 2.

**Measure:** the two retention rates above, per cohort (month of first
goal), plus where the second goal came from - prefilled repost, continue-
with-coach, direct offer, or organic.

**Direct offer BUILT 2026-09-16 (the piece to build first).** Needs
`supabase/migrations_direct_offers.sql` run. The schema already allowed
it (`listing_id` nullable, an unused `kind 'renewal'`) - only the
entry point, the save path and a policy were missing:
- Coach: the Trainees tab's **Past engagements** folder now shows "Offer
  next goal →" on every past trainee; it opens the offer form in direct
  mode ("Direct offer to <name>", title prefilled "<old goal> - next
  block"), same terms and pitch video as any offer.
- Save: `listing_id` null, `kind` 'renewal', `trainee_id` the past
  trainee. RLS tightened: an offer without a goal is allowed ONLY to
  someone the coach has an engagement with - never a cold offer.
- Trainee: the Offers tab groups it under **"From your coach"**; accept /
  decline work unchanged (the accept path already skipped the listing
  steps when there is none).
- Source of the second goal is recorded for free: `kind = 'renewal'`.
**Redesigned same day on the owner's direction - "I don't like how manual
this is."** The Past-folder button is REMOVED. The offer is now made at
exactly one moment, and only there: when the coach **submits or skips the
completion survey** (CC) for a finished goal, a prompt follows - "Offer
<name> their next goal? '<goal>' is complete. Proposing the next block
now is the best moment - they are deciding whether to keep going." -
with "Offer next goal" opening the direct-offer form prefilled, or "Not
this time". The survey and the next-goal offer are thereby one ritual,
which is the point: continuous collaboration is the default path, not a
menu item. Goals that ended early (exit survey) do not get the prompt.
On the trainee side a homepage card **"🤝 Your coach wants to keep going
- <coach> offered you a next goal"** stays until the offer is accepted or
declined - no dismiss, no expiry (direct offers have no `expires_at`, and
`expire_listings` never touches them). It opens the Offers tab. This is
the nudge aimed at the trainee who planned to stop after one goal.
**Remainder DONE 2026-09-16.** Needs `supabase/migrations_coach_activity.sql`.
- *Trainee between goals:* one homepage card, "After '<goal>'", shown only
  when there is no active goal, a goal completed within 30 days, and NO
  direct offer pending (that has its own card - two calls to action would
  compete). Copy shifts with the days since: under 3 "Take a breath - and
  when you're ready, the next one"; under 7 "A week on. The next goal is
  one tap away"; after "It's been a while. Your last goal is a good
  template for the next". A streak line says what is true today: "🛡 Your
  6-week streak is protected while you choose your next goal. Weeks
  without a goal don't count against it." (CI adds the countdown once its
  numbers are decided.) Buttons: **Post your next goal →** (the posting
  screen opens prefilled "<goal> - next block") and **See offers**. The
  day-14+ referral prompt is folded into this card's later copy rather
  than a fourth card.
- *Coach daily-scan counters on admin:* `profiles.last_market_at` stamped
  whenever a coach opens Open goals; admin card "Coach scan activity"
  lists each coach with last scan (amber when over 48 h), pitches in the
  last 7 / 30 days, and "N unpitched" (open goals they have neither
  pitched nor hidden) or "all seen". This is the phase-3 promise made
  visible in week one.
Item complete apart from what waits on CE (push) and CI (streak window).

---

## CC. Goal-completion questionnaire (both roles) - BUILT 2026-09-16

Requested 2026-09-15, for CB phase 5. A short in-app questionnaire shown
once, when a goal reaches status completed, to the trainee and to the
coach - the structured half of "collect valuable feedback".

**BUILT 2026-09-16 to the owner's brief (max 15 questions, free text on
every question).** Needs `supabase/migrations_goal_feedback.sql` run.

**Trainee (15):** finding things · posting your goal · choosing an offer
(all ease, 1-5) · reference videos with the FormTrace lines (useful 1-5) ·
written / voice-over / visual feedback (liked 1-5, three questions) · "if
your coach's previous feedback on an exercise appeared when you attempt
it again" (useful 1-5 - a proposed feature, asked before building) ·
personal bests showing up (1-5) · budget you'd be comfortable with per
week / per session / per goal (three banded choices) · likely to use the
app regularly for long-term goals (0-10) · recommend to a friend (0-10,
NPS) · anything else. Every question has a "what would you change or
recommend?" text field.

**Coach (13):** finding things (1-5) · would you use FormTrace to find
new trainees (1-5) · how useful for delivering your coaching vs current
tools (1-5) · reference recording with the lines · form-match assist +
pose overlay · voice-over reviews · building and assigning weeks · did
your trainees receive the quality of coaching you want to deliver (1-5,
"Not at all" … "Better than usual") · time saved vs messaging +
spreadsheets · commission you'd accept for these benefits (0-5 … >20%) ·
another trainee next month (yes/maybe/no) · recommend to another coach
(0-10) · anything else. Free text on every question.

**Mechanics:** `goal_feedback` (one row per engagement × role; answers
jsonb keyed by question id with value + note; dismissed rows have null
answers); RLS own rows + admin read. Homepage card "🗒 Two minutes of
feedback" appears for a completed goal that has no row yet - one goal at
a time, only for goals already completed (so after the celebration) -
with "Not now" (dismisses that goal for good). The sheet renders the
question set from `FEEDBACK_Q` (change questions there, bump
`FEEDBACK_VERSION`); scale buttons with labels, banded choices, textarea
under each. Admin screen gains a "Goal feedback" card: NPS for trainees
and coaches, and each response expandable with every answer and note.
Not built here: the exit questionnaire for goals that END early - item
CH.

---

## CB. Launch timeline (owner, 2026-09-15)

The sequence to first real usage, in order. Each phase names the log
items it depends on and the numbers to write down, so the timeline is a
plan rather than a wish.

**1. Alpha test day -> findings as log items.** BU pack is ready
(`docs/TEST_DAY.md`); BP seed goals ready to post. Output: one item per
✗/~ row in the tester's words. Gate to phase 2: no ✗ left on the trainee
path from goal to completion.

**2. Make payments possible.** BI (Stripe Connect, rates decided and
already server-side in `platform_rates`), then BL (the first real
transaction, test mode first). Also unlocks BR (founders 0%), BS
(commission tiers) and the voucher in phase 4. Gate: one trainee charged
€105.90, one coach paid €88.10, commission taken, refund path exercised
once - in test mode, then once for real.

**3. Three coaches who scan offers once a day.** Founding coaches (BQ
badge, BR 0% commission as the ask). The commitment is the daily scan:
every open goal sees a pitch or a pass within 24 h - the "48-hour first
response" promise from BM, kept by hand. Track: median time from goal
posted to first offer; goals that got zero offers.

**4. Thirty trainees, first month.** Scout 30 trainees who will post a
goal, accept an offer and follow it; target an average of **one new
offer per day** across the month. Each gets a **€30 voucher on their
first goal**. Numbers: with 30 goals and 3 daily-scanning coaches, ~1
goal/day is the supply; 1 offer/day needs each goal to draw at least one
pitch - the phase-3 promise is what makes this arithmetic hold. The
coaches' daily scan is now prompted by BZ ("3 new goals posted today →"). Voucher
mechanics need BI (voucher = a credit against the trainee's charge; the
coach is still paid in full, so it is a €30 subsidy per goal, **≈ €900
budget** for 30). Before BI exists it can only be a manual refund.
Referral links (BN) should be the way these 30 arrive where possible, so
the counters mean something from day one.

**5. Learn from the first goals.** Watch how the first goal goes for both
sides and collect feedback; measure who keeps using the service after
trying it. Define the metrics now so they can be read later:
- *Completion:* goals reaching status completed vs ended early.
- *Retention (trainee):* posts a second goal, or accepts a second offer,
  within 30 days of the first completing.
- *Retention (coach):* still scanning daily and pitching in month 2.
- *Quality signals already in the product:* week streaks, review
  turnaround vs the deadline (B), ratings, form-match trend (BO), macro
  goal adherence (AX).
- *Feedback:* the goal-completion questionnaire (CC) and the post-
  completion retention plan (CD).
Not started; phase 1 is next.

---

## CA. PWA installability audit against the standard checklist - DONE 2026-09-15

Owner's checklist: `<link rel="manifest">`; display standalone, start_url,
theme_color, 192 + 512 + maskable-512 icons; a service worker registered
with a fetch handler; https. Audited the repo rather than assuming:
- Already in place: manifest linked (line 10), `display: standalone`,
  `start_url ./index.html`, `scope ./`, theme/background colour, 192 and
  512 PNGs, `sw.js` registered from index.html with install/activate/fetch
  handlers (deliberately pass-through, no cache - see the file's header
  comment), https via GitHub Pages, `beforeinstallprompt` captured for the
  Profile Install card. Paths are RELATIVE on purpose: the app is served
  under /Formtrace-Alpha/, so `/sw.js` or `/manifest.webmanifest` at the
  root would 404.
- Fixed today: **no maskable icon** (Android shrank the icon into a white
  disc) - `icon-512-maskable.png` generated with the mark at 70% inside
  the safe zone on the app background, declared with `purpose: maskable`;
  **`icon.svg` was 6 bytes of garbage** referenced from the manifest -
  removed; added a stable manifest `id` ("./") so updates keep the same
  installed identity.
Result: installable on Chrome Android via Profile → Install (was already;
now with a correct adaptive icon). Tester report same day: "the install
card says not available, the menu has no Add to Home screen" - cause was
**Incognito**, where Chrome blocks web-app installs and hides the menu
entry. The Install card's fallback text now names the three blockers
(Incognito, opened from another app's in-app browser, first visit) and
the test-day pack's install step says so. Note also that Chrome's own
install banner never appears by design - the app suppresses it
(preventDefault) so the Profile card is the single install path. iOS remains add-to-home-screen
only (AD/deferred).

---

## BZ. Coach homepage: "X new goals posted today" - DONE 2026-09-16

Requested 2026-09-15. A line on the coach's homepage stating how many
open goals were posted today - the freshest supply in the marketplace,
surfaced where the coach lands. Small build: one count query on
`listings` (status open, `created_at` today in the coach's local day,
excluding goals the coach has hidden - BA), rendered as a tappable line
or chip above the existing "check the marketplace" copy, e.g. "3 new
goals posted today →" opening the Open goals tab. Say nothing when the
count is zero rather than "0 new goals"; consider "N this week" as the
fallback so the line still earns its place on a quiet day.

**DONE 2026-09-16.** `renderHomeNewGoals` replaces the coach homepage's
generic "check the marketplace" line with "**3 new goals posted today →**"
(lime, tappable, opens Open goals); falls back to "N new goals posted this
week →", then to the generic line at zero. Counts open listings created
since local midnight / since Monday, minus the ones this coach has hidden
(BA). No SQL.

---

## BY. Rewards for Top 1% badge holders

**DECIDED (owner, 2026-09-25): featured placement + a fancy border.** While
a coach holds Top 1%: listed first in Find a coach, and their pitches
(offers) carry a distinctive animated border wherever a trainee sees them.
No money involved - buildable now.
**BUILT 2026-09-25.** Finding: there is no "Find a coach" screen - trainees
meet coaches only through the offers on their goals - so **featured
placement = a Top 1% coach's pitch is listed first** among a goal's open
offers (stable sort; otherwise unchanged). Their pitch rows, collapsed and
expanded, sit in a **slowly moving gold frame** in the Top 1% badge's
colours with a small "Top 1% coach" label; reduced-motion keeps it still.
Reads `coach_streak_score.top1`, already loaded for offer badges - no SQL.
If a coach directory is ever built, list Top 1% coaches first there too.

Placeholder opened 2026-09-14 (from BX, by decision). What a coach gets
for holding the 👑 Top 1% badge, beyond the badge itself. Candidates to
brainstorm, none promised in-app: [commission benefit - e.g. Partner rate
while held, via `fee_overrides`], [merch drop], [featured placement at the
top of Find a coach], [early access to new features], [a yearly "Top 1%"
share image / certificate]. Fulfilment goes through BW's `rewards` table
when it exists. Since the badge can be gained and lost, any reward that
costs money should be granted per holding period, not once. Not started.

---

## BX. Coach "Top 1%" badge: earned from their trainees' streaks - BUILT 2026-09-14 (rewards TBD)

Adopted 2026-09-14 from the BW optional idea. A coach whose trainees keep
long streaks is doing the job; measure it and reward the very best.

**Metric:** the sum of current week streaks across a coach's ACTIVE
trainees - `sum(profiles.week_streak_count)` over `engagements` where
`coach_id = coach and status = 'active'`. Sum, not average, deliberately:
it rewards coaching many people well, not one person for a long time.
Two design points to settle before it goes live:
- Recompute cadence: nightly, or at each week close (`close_week` already
  fires weekly per engagement - the natural hook).
- Small-population rule: "top 1%" of 40 coaches is zero people. Until
  there are ≥100 coaches with at least one active trainee, either grant
  to the top 1 by rank or show nothing and say why on the coach's
  dashboard ("Top 1% unlocks at 100 active coaches").
**Badge:** a flashy, RARE badge - the only animated one (a slow gold
shimmer, same restraint as the streak glisten), label "Top 1%", hover
"Top 1% of coaches by their trainees' combined streaks · 312 weeks across
9 trainees". Re-evaluated on each recompute; a coach can gain or lose
it, with a grace week so it doesn't flicker at the boundary.
**Where it shows:** public coach profile (first, before Verified), offer
cards, the Open goals coach line - everywhere `badgeSpans` renders.
**Reward for holders:** placeholders for now, to brainstorm as its own
item - e.g. [commission rate benefit], [merch], [featured placement in
Find a coach], [early access to features]. Nothing promised in-app until
decided.
**Framework:** a `coach_streak_score` (materialised table: coach_id,
score, trainees, rank_pct, computed_at) refreshed by a function; the
badge reads `rank_pct <= 1` (or the small-population rule);
`loadCoachFacts` gains `top1`. Grants of the reward itself go through
BW's `rewards` table when that exists.
**DECIDED and BUILT 2026-09-14.** Small-population rule: **top 1% with a
minimum of one holder** (`greatest(1, ceil(n*0.01))`). Animation: a
"power-up" golden aura - rising flame licks (blurred, jittering
pseudo-elements), a pulsing outer glow and a slow shimmer across the
gold; the only animated badge in the app; disabled under
prefers-reduced-motion. Needs `supabase/migrations_top1.sql` run.
- `coach_streak_score` (coach_id, score, trainees, rank, of_coaches,
  top1, top1_last_at, computed_at), public read.
- `refresh_coach_streak_scores(force)`: sums `week_streak_count` over
  active trainees per coach, ranks (score desc, trainees desc), flags the
  top slots; self-throttled to once per 6 hours; called when a coach
  opens home. Coaches with no active trainee drop out of the ranking.
- Grace: the badge shows while `top1` OR within 8 days of `top1_last_at`.
- `loadCoachFacts` carries `streak` + `top1`; `badgeSpans` renders "👑 Top
  1%" FIRST everywhere; hover "Top 1% of coaches by their trainees'
  combined week streaks · 312 weeks across 9 trainees · rank 1 of 40".
- Coach Profile card "Your trainees' streaks": combined weeks, active
  trainees, rank of N, and either the badge or "held by the top K".
Rewards for holders remain placeholders (own item later).

---

## BW. Reward ladders: referrals (both roles) and discipline streaks

**DECIDED (owner, 2026-09-25):**
- **Trainee referral ladder:** Recruiter (3) - a discount voucher on the
  next goal · Ambassador (10) - a voucher + merch · Partner (25) - a
  voucher, merch and a **permanent service-fee discount**. Shown as a
  visually pleasant **rewards matrix next to the referral link** (tiers ×
  rewards, the user's current tier highlighted, progress to the next).
- **Streak ladder (on top of the achievements):** a voucher for **every
  completed month** of full weeks · a **collectible badge at 3 months** ·
  **merch at 6 months** · 12 months TBD.
- **Amounts (owner, 2026-09-25):** referral vouchers **€20 / €50 / €100
  off the next goal priced over €100** (Recruiter / Ambassador / Partner);
  Partner's permanent trainee service fee **3.9%** (from 5.9%); streak
  **€5 credit per completed month**, spent on the next goal. 12-month
  reward still TBD. Vouchers, credit and the fee discount need BI
  (Stripe); the matrix and the collectible badge can be built now.
- Economics check (for BI): the platform's take is 5.9% + 11.9% ≈ 17.8%
  of a goal. Referral vouchers are well covered by the goals the referrals
  brought in. The €5 monthly credit is the one to watch - on a €150,
  three-month goal the take is ≈ €9 a month, so the credit returns more
  than half of it. Consider a cap (e.g. credit usable up to 50% of the
  next goal's service fee) when BI is built.
- **Consistency badge (the "3-month collectible") - BUILT 2026-09-25**
  (`migrations_streak_badge.sql`). Owner chose *one badge that levels up
  every 3 months*: level = floor(complete-week streak / 13) - 🥉 Bronze 3
  months · 🥈 Silver 6 · 🥇 Gold 9 · 🏆 Platinum 12 · 💎 Diamond 15, then
  Diamond ×2… The **highest level is kept** - a broken streak never takes
  a level away (that is what makes it collectible). A trigger on
  `profiles.week_streak_count` raises the level and writes a push; the
  client plays the unlock animation on the next sign-in
  (`seen_level`). Friends-only (RLS like achievements). Profile shows the
  badge row with progress to the next level ("next: Gold at 39 weeks -
  you're at 30"), greyed before Bronze; a friend's Social page shows it
  once earned. Backfill marks current levels as seen.
- **Streak voucher rules (owner, 2026-09-25):** each €5 voucher is
  **redeemable for 2 weeks** from the day it is earned, **only on a brand-new
  goal** - never on the goal the trainee is currently committed to - and
  it is **shareable**: the holder can give it to a friend, who uses it on
  their own new goal within the same 2-week window.
  Effect: for someone mid-commitment the voucher is in practice a gift
  that brings a friend in, which also answers the economics note above -
  it only costs money when it produces a new goal.
  **Confirmed (owner, 2026-09-25):** sharing is open to anyone - no In
  Touch restriction; multi-accounting is tolerated for now · **one voucher
  per goal** · **static expiry** (sharing does not restart the 2 weeks) ·
  **no accumulation** - vouchers cannot be banked or combined; unused ones
  lapse. **Sharing is by QR code, and the QR is also the holder's referral
  link - two in one** (see DG): the friend who scans it lands on sign-up
  with the voucher attached AND is counted as the holder's referral.

Requested 2026-09-14. Two ladders to design, one framework to build.

**1. Referral rewards** - the concrete "what do you get" behind the tiers
BV just fixed (Recruiter 3 / Ambassador 10 / Partner 25 referred trainees
who completed a goal). Two ladders by referrer role, same names:
- Coach referrers: commission 11.9% -> 8.9% -> 5.9% (decided, BI/BS) plus
  merch at each tier.
- Trainee referrers: vouchers (money off the next goal's service fee or
  the goal itself), merch, etc. Amounts to decide; vouchers need BI.

**2. Discipline streak rewards** - new. The week streak (AT/BB) is the
product's core loop and today its only reward is the badge, the burst
and the share image. Proposed milestones follow the existing celebration
tiers (`MILESTONES` = 7/14/30/60/90/180/270/365 day-equivalents, i.e.
completed weeks x 7 - so 1 month ≈ 5 weeks, 3 months ≈ 13, 6 months ≈ 26,
1 year ≈ 52):
- 1 month: a title/badge ("Consistent") on the trainee's profile.
- 3 months: a voucher on the next goal's service fee.
- 6 months: merch.
- 1 year: a larger voucher and a permanent badge ("Iron year").
Coaches earn from their trainees' streaks too - adopted as its own item,
BX (the "Top 1%" badge).
Vacation weeks are neutral (M/N), so a holiday never resets a streak;
that rule stays.

**Framework (build once, both ladders hang off it):**
- `rewards` table: who, kind (referral_tier | streak_milestone), key
  (e.g. "ambassador", "streak_90"), granted_at, fulfilled_at, fulfilment
  (voucher code / merch order ref / commission override applied), state.
- Grants are idempotent (one per person per key) and computed by a
  function that reads `referral_stats` and `week_streak_count` - never by
  the client.
- Homepage card "🎁 You've earned …" (same pattern as the milestone card)
  with the fulfilment step (claim voucher / confirm merch address).
- Merch needs an address, a supplier and a budget - an operations
  question before code.
Dependencies: vouchers and commission fulfilment on BI; badges/titles and
merch claim can be built before it. Not started; amounts and the merch
list to decide first.

---

## BV. Referral tier requirements: coach referrals and trainee referrals must not carry the same power - DECIDED and DONE 2026-09-14

Opened 2026-09-14 on the owner's instruction. Today (BN) a tier counts
"qualified referrals" - referred members who completed a coaching goal -
and one ladder (3 / 10 / 25) applies whether the referrer is a coach or a
trainee, and whether the referred person became a coach or a trainee.
That is deliberately NOT the intended end state: the two kinds of
referral have different value to the platform and should not unlock the
same tiers with the same counts.

To decide here, separately from BN/BS:
1. Which referral is worth more - bringing a COACH (supply, the hard side
   of the cold start; BM's framing) or bringing a paying TRAINEE (revenue)?
2. Weighting: separate ladders per kind, or one ladder with points (e.g. a
   completed-goal trainee = 1, an active coach = 3)?
3. What "qualified" means for a referred coach - approved, first pitch,
   first completed goal with a trainee?
4. Whether trainee referrers can reach the money tiers at all (Ambassador
   8.9% / Partner 5.9% are coach commission rates; a trainee referrer's
   reward must be something else - BS).
The data already distinguishes both: `profiles.referred_by` +
`profiles.role` of the referred, and `engagements` for completion. Only
the counting rule in `referral_stats` changes.

**DECIDED and DONE 2026-09-14 (interview).** Needs
`supabase/migrations_referral_trainees_only.sql` run.
1. Worth: the platform pursues a **3 trainees : 1 coach equilibrium**, so
   the relative worth of the two kinds of referral fluctuates - no fixed
   weight is baked in.
2. **Tiers count referred TRAINEES only** (completed a coaching goal as a
   trainee). Recruiting coaches is the company's strategy for now, not a
   member reward; referred coaches are still recorded - `coaches_referred`
   - and qualify on **approval as a coach** (decision 3), shown on the
   referrer's Profile ("· 2 became coaches") but never moving the tier.
4. **Reward ladders differ by the REFERRER's role**: coach referrers get
   commission benefits (Ambassador 8.9%, Partner 5.9%) and merch; trainee
   referrers get vouchers, merch, etc. Same tier names and counts for
   both. The Profile card now says which applies to you. Vouchers/merch
   themselves are BS scope, blocked on BI.
Hover on a tier badge now reads "Ambassador · 12 referred trainees
completed a goal."

---

## BU. Alpha end-to-end test day: what to test, coach and trainee lists

Requested 2026-09-14: two checklists for an end-to-end test day, goal
posting through goal completion. Drawn from what is actually built (each
line names the surface), ordered as the day would run. Testers tick each
line and note anything odd next to it; the notes become items here.

**TRAINEE list**
1. Sign-up via a coach's referral link (BN) - toast "You joined through
   <name>'s link"; age + consent gate; profile photo; theme/colourblind.
2. Post a goal (Open goals): title, pitch text, video pitch, sessions/week.
3. Receive offers: pitch video plays; Length, Sessions, Price, **Total
   (ceiling)** row (BK); cadence explainer; accept one - confirmation
   states weeks and maximum; others auto-declined; goal closes.
4. Training tab, merged calendar: This week card (X of N, days to close);
   Start a session -> week pool -> pick a workout (AT).
5. Record a set: 3-2-1 countdown or open-palm trigger; skeleton overlay
   visible (AH: warning + Retry if it drops); trim start/end on review
   (BC); Use this trace.
6. Set result: reps counted, correct with +/-; weight; **form match line**
   when the exercise has a reference (BO); last-time comparison.
7. Wildcard exercise slot (pick from the coach's library); skip a workout
   with a reason; exit mid-workout and come back (draft restore).
8. Interval running workout: cues spoken and vibrated (AL); outdoor GPS
   distance; the running review card.
9. Macros: log a day (kcal/protein), see the coach's weekly goal and live
   % (AX); dashboard bars and the goal line.
10. Check-in photo on Saturday (or Sunday): homepage prompt; calendar day
    glistens (BG); lightbox on the photo (AP); measurements.
11. Personal bests and the trainee dashboard (streak squares BB, week
    streak badge, milestone celebration + share image).
12. Video call: Propose a call (one-time and recurring); accept / decline
    / suggest another; Join call from card, calendar day and homepage
    (AY); Withdraw a proposal.
13. Receive a review: tags per set, written feedback, **voice-over**
    plays with the clip (AA: level meter); rate the coach.
14. Day notes with a video attachment; coach's written day note.
15. Vacation: set a range; streak neutral, at-risk copy stays quiet.
16. Goal completion: outcome; calendar and streak afterwards; the goal
    appears in history; referral shows "completed a goal" for the
    referrer.
17. Profile: referral card - Copy and Share work; counts update.
18. Install as an app (Profile > Install); offline banner behaviour.

**COACH list**
1. Apply to coach; admin approves; badges (Verified; Professional /
   Certified if granted; Founding if assigned - BQ; referral tier - BN).
2. Open goals tab: listings with pitch videos, days-remaining, Hide /
   Unhide, hidden-goals toggle (BA); expired goal states.
3. Send an offer: single **Length (weeks)** (BK), sessions/week, price,
   no-show %, cadence preview with **Committed total**; video pitch is
   required; over-cap notice.
4. Trainees list: "2/3 this week" per trainee; open one.
5. Exercise library: create an exercise, record a **reference** (trim it
   - BC), reps detected; edit; delete; the "no reference" hint on review
   (BO follow-up).
6. Builder: build a workout from the library (sets/reps, intervals,
   wildcard slots); save as template.
7. Assign into a week: session slots per agreed cap; + Assign; remove an
   unstarted one; carried-forward labels; week header macro goal (AX).
8. Calendar as coach: trainee's week rows, done days gold, call days
   blue, check-in badges (BG); tap a day for the coaching-call choice.
9. Review a submitted workout: watch each set video (rotation fix if
   sideways, X), **form match line + pose coverage warning** (BO/AH),
   tags per set, written note per exercise, **record a voice-over**
   (mic check, meter, level warning - AA), submit; review deadline (B).
10. Payment ledger (B): earned per reviewed workout, per-trainee totals,
    the deadline's effect - display only, no money moves.
11. Video call from the coach side: propose (day tap or card), accept a
    trainee's proposal, add the Meet link, Join (AY).
12. Macro goal per week; carry-forward; trainee's % visible to you.
13. Vacation for a trainee (single and bulk - M/N); the at-risk homepage
    card for a trainee; inactivity handling (admin list).
14. Complete a goal with the trainee; outcome recorded; the goal in
    history; the founder/referral counters if applicable.
15. Profile: referral link card; public profile as a trainee would see it
    (badges, ratings, pitch history).
16. Admin (project owner only): applications, error log, inactivity,
    **Founding coaches** toggle (BQ).

**Things NOT yet testable and to be said out loud on the day:** payments
(BI), automatic Meet links, push reminders, iOS installability, Android
app (AD), NFC (AE), background blur (BT).

Result of the day -> new items here, one per finding, with the tester's
words.

**Pack written 2026-09-14: `docs/TEST_DAY.md`** - the plan (roles, the
20-minute pre-flight incl. every pending SQL, rules, the not-yet-testable
list, timing), both checklists as tick tables with a Notes column
(updated for everything built since the lists were first drafted:
badges, Meet link, fees, blur, Top 1%), and the BP seed goals. Not run
yet.

---

## BT. Toggleable privacy background blur while recording (public gyms) - BUILT 2026-09-14, phone test pending

Requested 2026-09-14: an option, off by default, that blurs everything
behind the trainee while recording in a public space, so other gym-goers
are not identifiable in the clip sent to the coach.

**What it would take (assessed, not built):** the recorder already draws
the camera onto a canvas and records THAT canvas (`recCanvas.captureStream`)
- so a blur applied on the canvas is what gets recorded, not just shown.
Person segmentation is available on-device from the same MediaPipe
tasks-vision bundle the pose model comes from (Image Segmenter, selfie
model, ~200 KB); per frame: segment -> blurred copy of the frame as the
background -> composite the person mask on top. The known costs:
- **Phone load.** Pose + segmentation + encoding every frame is heavy;
  budget is to run segmentation every 2nd frame and reuse the mask, and
  accept a lower record fps on older phones. Must be measured on the
  alpha phones before defaulting anything.
- **Grading is unaffected**: pose runs on the raw camera frame, not the
  blurred canvas, so the skeleton and the BO comparison see the true image.
- **Edge quality**: mask edges around limbs flicker; a small mask blur and
  a slight dilate hide most of it. Faces of OTHER people are what matter,
  and those are in the background region, so imperfect edges are fine.
- Toggle lives with the other capture settings (gesture trigger,
  orientation) on the recorder; remembered per device (localStorage) and
  shown as a badge on the review so the trainee knows it was on.
Estimate: a day, plus a phone-testing pass.

**BUILT 2026-09-14 - needs the phone-testing pass before anyone relies on
it.** No SQL. Off by default.
- New recorder tool button **🫥 Blur bg** (beside Timer / Portrait /
  Touchless); remembered per device (`ft-blur`). Turning it on loads the
  MediaPipe selfie segmenter (same tasks-vision bundle as pose, GPU
  delegate); the button reads "Loading…" then "Blur on". If the model
  fails to load, the setting turns itself off with a toast.
- Per painted frame of the RECORDED canvas: segmentation every 2nd frame
  (mask reused between), background = a downscale/upscale blur of the
  camera (works in every browser; `ctx.filter` does not), the person
  composited sharp on top through the mask with a soft edge. Pose
  detection still reads the raw video, so skeleton, rep count and the BO
  comparison are unaffected. The live preview stays sharp - only the
  recording is blurred - and the toast says so; the review replay shows
  the real result.
- Safety valve: 20 consecutive segmentation failures switch blur off for
  that take (`blurTakeOff`) rather than stalling the recording; logged to
  console. The capture and the set result carry `blurred: true/false`.
Untested on a phone from here - this is exactly the item where the desk
check is not enough. What to watch on the alpha phones: recording fps
with blur on (the paint loop is shared with encoding), warmth over a
2-minute set, and edge flicker around fast-moving arms. If fps collapses,
the next lever is segmenting every 3rd frame and dropping the record
size a notch when blur is on.

---

## BS. Referral bonuses: rewards for reaching referral goals

Requested (2026-09-14): bonuses when a member reaches a referral goal.
Extends BN (tiers exist: 3 / 10 / 25 qualified referrals) with something
tangible at each tier rather than a title alone. Proposed menu, to decide:
- **Referrer (3):** one month at zero platform commission (coach) or the
  platform fee waived on the next goal (trainee).
- **Ambassador (10):** permanent commission discount (e.g. -25%) for a
  coach; for a trainee, a free week on the next goal, coach paid by the
  platform.
- **Partner (25):** permanent larger discount (e.g. -50%) and the badge;
  for a trainee, one full goal's platform fee waived per year.
- A one-off bonus at the moment a referral qualifies (not tier-based),
  e.g. a small credit to both referrer and newcomer - the standard
  two-sided pattern.
**Decided 2026-09-14 with BI decision 2 and BV:** two ladders, same tier
names. COACH referrers: the commission rates - Recruiter 11.9% (no
discount yet), **Ambassador 8.9%, Partner 5.9%**, Founders 0% - plus
merch. TRAINEE referrers: **vouchers, merch, etc.** (to be specified;
vouchers need BI's payments to exist). One-off bonuses remain open. Every one of these is a per-user override in BI's
commission table, so they are cheap once BI exists and impossible before
it. The tier is
already computed (`referral_stats`); the reward is the missing half.
Design note carried from BM: give BI's rate table a per-user override
column from day one. Not started; blocked on BI.

---

## BR. Founding coaches: zero platform commission, capped

From the BM brainstorm, adopted 2026-09-14: the first N coaches (cap to be
set - 10 or 25) pay zero platform commission, forever. Scarce and
time-boxed by the cap. Implementation is a per-coach override in BI's
rate table (see BS/BM note) plus a `founding_rank` or `founding_at` on
profiles set when they qualify - which needs a definition. **Decided 2026-09-14: assigned manually by
the project owner** - `profiles.founding_at`, set from the Admin screen
(BQ). No automatic rule, no cap enforced in code; the cap is a promise
kept by hand. Can be PROMISED now and honoured once BI exists; the badge (BQ) is
the visible half that can ship today. Not started; the commission half
is blocked on BI.

---

## BQ. "Founding coach" badge - DONE 2026-09-14 (admin-assigned)

From the BM brainstorm, adopted 2026-09-14. A permanent badge on the
public coach profile and wherever Verified / Professional / Certified /
the referral tier show, for the founding cohort (definition shared with
BR). Zero cost, about an hour on item A's badge system: a `founding_at`
column, a fifth `.cbadge` style, one line in `badgeRow`.

**Decided 2026-09-14 (interview): founding coaches are assigned MANUALLY
by the project owner**, not by rule. **DONE same day.** Needs
`supabase/migrations_founding.sql` run. `profiles.founding_at`;
`admin_set_founding(coach, on)` (admin-only, security definer); the Admin
screen gains a "Founding coaches" card listing every coach with Make
founding / Remove; the public coach profile shows "⭐ Founding coach"
(gold) beside the other badges. BR reads the same column later.

---

## BP. Seed the marketplace with trainee goals before recruiting coaches

From the BM brainstorm, adopted 2026-09-14. An activity, not a build:
have 3-5 real trainee goals posted (yours, friends') so a founding
coach's first Open goals tab is never empty. Pairs with the 48-hour
first-response promise to trainees (BM option 7), kept by hand by lining
up the founding coaches. Log the seeded goals and the response times here
as they happen.

**Prepared 2026-09-14: five goals ready to post** - in `docs/TEST_DAY.md`
§4: title, focus, sessions/week, details to paste, and a ~20-second pitch
script each (a goal cannot be posted without a video). Squat depth / first
10K / 6 kg by Christmas / return after shoulder injury / first pull-up -
chosen to exercise strength, running, macros, rehab and bodyweight paths
so the founding coaches see a varied market. Three numbers to log per
goal: time to post, video recorded first time, time to first offer. Not
posted yet - needs the trainee account(s).

---

## BO. Assess github.com/jeremyipark/vision-demos for FormTrace's camera - ASSESSED and BUILT 2026-09-14

Requested: read the repo's open-source motion/posture recognition and
assess what FormTrace can use. Read it (README + the similarity-metric
write-up) and compared against our own grading code, not in the abstract.

**What it is.** One project, `dance_sync` (Apache-2.0, 3 commits): scores
how alike several dancers' poses are, frame by frame. Pose estimation is
NOT on-device - it calls `vitpose-plus-large` (17 COCO keypoints) through
the paid VLM Run hosted gateway; the code is Python/conda. The value is
the METHOD, documented unusually well in `similarity-metric-explained.md`.

**What FormTrace does today** (`gradeForm`, ~line 2818): MediaPipe, 33
landmarks, fully on-device in the browser. Eight joint angles (elbows,
shoulders, hips, knees, both sides), DTW-aligned against the coach's
reference, mean absolute degrees -> shape score on a FIXED anchor (100 at
<=3°, minus 2 per degree); a ROM score; a tempo score from rep counting.

**Directly usable ideas - port the idea, not the code:**
1. **Torso-normalised segment DIRECTIONS instead of only joint angles.**
   They measure 12 segments in a frame anchored at mid-hip with "up"
   toward mid-shoulder, INCLUDING the torso's own lean against vertical
   and the shoulder line. Our eight joint angles contain no spine/back
   position at all - and back angle is the single most important cue in
   a squat, deadlift, or hinge. MediaPipe has the landmarks; this is a
   small change to `angleVec`. Highest-value item here.
2. **Per-segment tolerance + core weighting.** They forgive a few degrees
   per body part before scoring ("a forearm 20° off is nothing while a
   torso 20° off is a different shape") and weight torso/thighs/neck
   above arms. Our `vecDist` is an unweighted mean of absolute
   differences. Cheap change; should reduce nuisance penalties for arm
   variation while making back/hip errors count more.
3. **Score the "landings".** They detect moments when limbs stop moving
   and score shape there separately from the transitions. For us that is
   the rep turnaround - the bottom of a squat or top of a press - which
   is exactly where depth and lockout are judged. We already find reps
   (`countReps`); scoring the bottom position as its own number is a
   natural extension and more coach-legible than one blended score.
4. **Angular speed as a timing signal.** They differentiate the same
   angles for speed-only comparison. Our tempo score is rep-count based;
   per-segment speed would catch "rushing the eccentric" that rep timing
   can't.

**Not usable, deliberately:**
- The model. Off-device, paid API, video leaves the phone - the opposite
  of FormTrace's design (on-device, private, works offline). MediaPipe's
  33 landmarks are also richer than COCO-17 for our purpose.
- **Clip-relative calibration.** Their 0%/100% anchors come from the clip
  itself because they have no ground truth - they say so. We DO have one:
  the coach's reference. Our fixed anchors are the right call; adopting
  theirs would make a trainee's score incomparable across sessions.
- Their ±2-frame local match is a weaker substitute for what we already
  do with DTW. Keep DTW.
- The Python code itself - single-file browser app, no build step; only
  the ideas port. Apache-2.0 permits reuse with attribution if any code
  ever does.

Recommended order if picked up: (1) then (2), one commit, re-validate the
grade distribution on existing submissions before/after so the change
doesn't silently re-grade everyone; (3) after AT step 5; (4) optional.

**BUILT 2026-09-14 (re-grading approved: all current videos are tests).**
First finding on picking it up, and it reshaped the work: `gradeForm` /
`tempoScore` were DEAD CODE - defined, never called. Rep counting was
live; automatic form grading never was, by explicit decision ("Form is
graded by the COACH on review, not here"). The README line claiming
per-rep form scoring was overstated - mine - and is corrected. So this
was not "improve the grader"; it was "build the comparison as an ASSIST
and wire it in", with the coach's tags remaining the grade.

Built (ideas 1-3, plus mirror-robustness):
- `formVec`: the 8 joint angles (kept - `countReps` depends on `angleVec`
  order) + 9 segment directions in a torso frame (origin mid-hip, up =
  mid-shoulder) + neck + torso lean vs vertical = 19 parts, each with a
  weight and tolerance (`FORM_PARTS`; torso 2.0/4°, thighs 1.5/5°, arms
  down to forearm 0.5/10°). `formDist` is the weighted tolerance-forgiving
  mean.
- `dtwAlign` returns the path, so per-part signed deviations are computed
  along the alignment and the top three named ("torso 17° more forward").
- `turnaroundFrames` finds each rep's bottom/top from the dominant signal;
  turnaround shape scored separately (idea 3), 40% of the overall match.
- Mirror-robust: graded as-is and horizontally mirrored, best wins.
- Fixed anchors (0% at 25° weighted deviation), NOT clip-relative - we
  have a ground truth. Result stored on the set result JSON as `form`.
- Wired at analysis time when the exercise has a reference; shown to the
  trainee on the set-complete screen and to the coach on the review card
  ("🤖 … auto-compared to your reference, your tags decide").
Verified on synthetic poses: identical -> 100; mirrored -> 100 (flagged
mirrored); 17° extra torso lean -> 67% with "torso 17° more forward" as the
top deviation; half-depth squat -> 87%, ROM 65%, "knee 10° more open".

**Follow-ups 2026-09-14:** (1) the snapshot copies the reference at ASSIGN
time, so a coach who recorded one afterwards never got comparisons on
already-assigned workouts - analysis now falls back to the library's
current reference when the snapshot has none (trainee read policy on
exercises permits it). (2) The coach's review card now says, for a set
with no comparison and no reference, "No reference recorded for this
exercise - record one in your library to get form comparisons on future
sets" - nudging toward the feature exactly where it is absent.
Known artifact, accepted: in a torso-normalised frame a torso rotation also
shifts shin/thigh directions, so a lean deviation is often accompanied by
shin deviations of similar size - true of dance_sync too. Idea 4 (angular
speed) not built.

---

## BN. Coach referral links: counts, titles, partner benefits, and a commission on referred coaches - PART 1 DONE 2026-09-14

Requested:
- Every coach gets a referral link. A new trainee who signs up through it
  raises that coach's referral count.
- Referral counts unlock titles and partner benefits - e.g. commission
  discounts.
- If a referred trainee later becomes a coach, the referrer earns a small
  commission on the new coach's earnings.

**Where it plugs in (checked, not assumed):**
- Sign-up is Supabase Auth with a `profiles` row created on first login.
  A referral link is `?ref=<coach code>` on the app URL; the code has to
  survive the auth redirect (stash in localStorage before sign-in, read
  after `myProfile()` on first boot) and be written ONCE to
  `profiles.referred_by` - never overwritten, never self-referrable.
- Titles = item A's badge system (Verified / Professional / Certified are
  driven by `pro_status`); a referral tier is a fourth badge family
  derived from a count, shown on the public coach profile and in the
  Open goals cards' coach line.
- Commission discounts and the referred-coach commission are BI's
  territory: the platform's fee on that coach's payouts is reduced by
  tier, and a slice of the platform's fee on a referred coach's payouts is
  redirected to the referrer. Both are adjustments to BI's fee
  calculation, not separate money flows - the platform never pays the
  referrer out of its own pocket; it shares the fee it was taking anyway.

**Decisions this needs before building:**
1. What counts as a referral - sign-up, or first accepted offer? (Sign-up
   is gameable; first accepted offer is the honest one.)
2. The tiers: counts -> titles -> discount percentages.
3. The referred-coach commission rate and duration (forever is a real
   liability; the usual shape is N months or until a cap).
4. Whether trainees can refer too (the request says coaches only).

**Ordering:** the count + link + badge can be built before BI exists.
The discounts and the referred-coach commission cannot - they are line
items in a fee calculation that doesn't exist yet.

**Part 1 DONE 2026-09-14.** Needs `supabase/migrations_referrals.sql` run.
Decision 1 sidestepped rather than made: BOTH counts are kept - sign-ups
through the link, and QUALIFIED referrals (the trainee went on to accept
an offer, i.e. has an engagement). Tiers key on qualified, which is not
gameable by creating accounts. Tiers chosen as a starting point, easy to
change in one SQL function: 3 -> Referrer, 10 -> Ambassador, 25 -> Partner.
- `profiles.referral_code` (8 chars, generated for everyone),
  `referred_by`, `referred_at`.
- Link: `<app>?ref=CODE`. Captured at module start into localStorage
  before the auth redirect can drop it, URL cleaned; claimed once the
  profile exists (`claim_referral`): written ONCE, never overwritten, only
  for accounts under 7 days old, coaches' codes only (per the request),
  no self-referral. Toast: "You joined through <coach>'s link".
- Coach's Profile gains "Your referral link": the link, Copy, Share (Web
  Share where available), and live counts - "4 joined through your link ·
  2 became clients · 1 more to Referrer".
- Public coach profile shows the tier as a fourth badge family
  (`.cbadge.ref`, blue) next to Verified / Professional / Certified.
- `referral_stats(user)` returns signups, qualified, tier, title, next_at.
Not built (part 2, waits for BI): commission discounts by tier; the
commission share on a referred trainee who later becomes a coach.
**Corrected same day on two points from review:**
- *Qualified* now means the referred trainee **completed** a coaching goal
  (`engagements.status = 'completed'`), not merely accepted an offer -
  accept-then-cancel, and goals ended early, never count.
- Trainees' referrals count too (decision 4 made): any member's code can
  be claimed, and the referral card appears on every Profile. A trainee's
  tier has no public surface yet - there is no public trainee profile
  screen - so it shows on their own card only; the coach's shows on the
  public coach profile as before.
The first version of the SQL had coaches-only claiming and accepted-offer
qualification; the two `create or replace` functions in the file supersede
it when re-run.

---

## BM. Brainstorm incentives for the first coach and first trainee to sign up - BRAINSTORM DONE 2026-09-14

Requested. A thinking item, not a build item - logged so it is not lost.
Context worth holding onto when brainstorming: this is a two-sided
marketplace, so the classic cold-start problem applies - a coach won't
list without trainees, a trainee won't post without coaches. Incentive
levers the product already has hooks for: the commission rates (BI) -
e.g. zero platform fee for a founding cohort, forever or for N weeks; a
"Founding coach" badge alongside Verified/Professional (item A's badge
system is built); a free first week for the first trainees (needs BI's
prepay unit to be a week). Levers it doesn't have yet: referral credit,
a waitlist. Also realistic: the first coach and first trainee are very
likely people you know, and the incentive is the personal ask plus a
product that works - which is what BD (alpha) is for.

**BRAINSTORM DONE 2026-09-14.** Options, grouped by who they target and
tagged with what they need. Nothing here is decided; it is a menu.

*The framing that matters most:* this is a cold-start on a two-sided
market. The first COACH is the harder side - a coach lists a pitch into
an empty room and gets nothing back for weeks. The first TRAINEE is
easier: they post a goal and, if a coach answers within a day, the
product already delivers. So spend the incentive budget on coaches, and
spend effort (not money) on making sure the first trainees get answered
fast.

**For the first coaches**
1. **Founding coach: zero platform commission, forever.** The single
   strongest offer available, and it costs nothing until BI exists. Cap it
   (first 10 or first 25) so it is scarce and time-boxed. Needs BI's rate
   table to have a per-coach override - trivial to design in now.
2. **"Founding coach" badge**, permanent, shown wherever Verified /
   Professional / the referral tier show. Zero cost, built in an hour on
   item A's badge system. Status is currency for coaches; this is the one
   they will screenshot.
3. **Seeded trainees.** The real incentive is a client. Before recruiting
   coaches, have 3-5 trainee goals already posted (yours, friends') so a
   coach's first Open goals tab is not empty. Effort, not money.
4. **Referral tier fast-track:** founding coaches start at Referrer (BN)
   so the badge row is not bare. Cosmetic, cheap.
5. **A say in the roadmap** - a founders' channel and their reported
   items logged by name. Costs nothing and is honest: it is already how
   the log works.

**For the first trainees**
6. **Free first week** - the platform's fee AND the coach's fee waived,
   the coach compensated by the platform. Only possible once BI exists and
   only if the prepay unit is a week (BI decision 3). Powerful but it
   costs real money; hold until there is revenue to fund it.
7. **Guaranteed first response:** a promise that a posted goal gets at
   least one pitch within 48 hours - backed by you personally lining up
   the founding coaches to answer. Effort, not money, and it is the thing
   a first trainee actually fears (posting into silence).
8. **Referral credit on both sides** (BN part 2): the referrer AND the
   newcomer get something. Standard, and it makes the trainee link worth
   sharing. Needs BI.
9. **Streak-linked reward:** finish the first committed goal (BK gives
   the end date) and the next goal's platform fee is waived. Ties the
   incentive to the behaviour the product is built around. Needs BI.

**Levers that already exist in the product**
- Badges (item A) - founding badge is a fourth/fifth family.
- Referral tiers (BN) - fast-track and two-sided credit hang off it.
- Committed goal + end date (BK) - "complete your first goal" is now a
  well-defined event to reward.
- Commission table (BI, not built) - every money incentive above is a
  per-user override in that table. Design the override column in from the
  start; retrofitting it later is the expensive path.

**Recommended opening move, in order, costing nothing:** 3 (seed goals),
then 2 (founding badge, an hour), then 7 (the 48-hour promise, kept by
hand), then 1 as the headline offer with a cap, to be honoured once BI
exists. Everything else waits for revenue.

Not built: the founding badge (2) and the referral fast-track (4) are
buildable today and are logged here as the next code items if this menu
is agreed.

---

## BL. Make the first successful transaction

Requested. The milestone that BI (payments) exists to reach: one trainee
prepays, one coach gets paid out, commission taken on both sides, all
through the real provider - and in test mode first, obviously. Depends on
BI decisions 1-3 at minimum (provider account, rates, prepay unit) and on
BK (a committed total to charge). Logged as the definition of done for
the payments work rather than as separate work.

Not started.

---

## BK. Pitches for a determined period, so the total is committed at acceptance - DONE 2026-09-14

Requested: a coach's pitch should be for a determined time period, so
that the total payment amount is committed when the trainee accepts.

**What exists (checked):** an offer already carries a length - but as a
RANGE stored as text: two inputs (`of-length-min`/`of-length-max`, in
weeks) become `length_text` like "4-6 weeks". A range is exactly why a
total can't be committed today: rate x cap x "4 to 6" is not a number.
The structured fields BI needs already exist for the other two factors
(`rate_per_workout_cents`, `workouts_per_week_cap`).

**Change:** the pitch commits to ONE length - a single "weeks" input
(`length_weeks` integer on offers, backfill by taking the range's upper
bound or its single value from `length_text`). Then, at pitch time and
again at acceptance, the app can show and commit the total:
`weeks x workouts_per_week_cap x rate_per_workout_cents`, alongside B's
existing per-week framing. The engagement gets a committed end date
(start + weeks), which also gives AT a natural "goal complete" boundary
and BI its prepay horizon (whole-goal prepay becomes possible once the
total is known).

Open question to decide with it: what happens to the committed total if
the coach assigns fewer than the cap in some week (B already says: pay
only for what is reviewed - so "committed" means the ceiling, and the
prepay/refund mechanics in BI settle the difference).

**DONE 2026-09-14.** Needs `supabase/migrations_committed_length.sql` run.
Grounding first: `rate_per_workout_cents` holds the WEEKLY price (the
ledger v2 migration documents the rename), so total = weeks x weekly
price - no per-workout arithmetic. Built:
- Offer form: one "Length (weeks)" field replaces the min/max range;
  `length_text` becomes "6 weeks"; new `offers.length_weeks` written.
  Backfill takes the old range's upper bound ("4-6 weeks" -> 6).
- The shared cadence explainer (coach preview AND trainee offer card -
  one function, so they can never disagree) now ends with the committed
  total: "Committed total: $600 over 6 weeks (6 x $100/week). That's the
  ceiling - you pay only for sessions actually reviewed."
- Trainee offer card gains a "Total (ceiling)" row; the accept
  confirmation states the weeks and the maximum before the trainee
  commits.
- Accepting stamps the engagement: `committed_weeks`, `committed_end_date`
  (= today + 7 x weeks); existing engagements backfilled from their offer.
Deliberately kept "ceiling" semantics per B rather than "amount due" -
that is the number BI prepays against and refunds down from.

---

## BJ. Explore alternative names, logo, branding, and a web domain

Requested. "FormTrace Coach" is the working name; the app is served from
a github.io URL. Logged as an exploration, not a task with a definition of
done - it needs a decision meeting more than code. Things to keep in
mind: a name check across app stores (relevant once AD's Android
packaging happens), trademark and domain availability together, and that
the PWA's `manifest.json` name/icons and the README are the only places
the brand lives in the codebase, so a rename is cheap on the code side
and expensive everywhere else. Avoid the generic AI-startup naming
patterns; a real word or a coined one both work, the test is whether a
coach would say it to a trainee out loud.

**Interview 2026-09-14: explore new names; the project owner will send a
shortlist.** On receipt, for each name: domain availability (.com/.app),
a trademark search (UK IPO, EUIPO, USPTO), app-store name collisions,
social handles, and the say-it-out-loud test. Waiting on the shortlist.

---

## BI. Commission revenue plan (both sides) + a payments system where neither side can be stiffed

Requested, two parts that only make sense together:
1. A commission revenue plan that charges BOTH trainees and coaches.
2. A payments system that guarantees coaches do not go unpaid and trainees
   do not pay for services they don't receive - e.g. the trainee PREPAYS
   the platform for the coach's services; the coach receives the funds
   only after completion.

**This is the settlement piece item B explicitly deferred** ("display and
accounting only - no money moves"), and the earlier direct ask ("payments
to go through from trainees to coaches"). Everything B built is the
accounting layer this sits on: rate per workout, workouts/week cap,
review-based earning, the hard review deadline, per-trainee totals.

**What the prepay-then-release model actually is:** escrow-style
marketplace payments. The right shape for a two-sided platform is a
connected-accounts provider (Stripe Connect is the standard one): the
trainee is charged by the platform, the funds are held by the PROVIDER
(not by FormTrace - a platform legally holding client money is regulated
territory), and a transfer to the coach's connected account is released
when the app says the service was delivered. Commission on both sides is
native to that model: a platform fee on the trainee's charge, and a
percentage withheld from the coach's transfer.

**How it maps onto what exists - a first sketch, not decided:**
- Cycle: B's weekly cadence. The trainee prepays a week (cap x rate) when
  the week opens; the hold is released to the coach as sessions are
  REVIEWED (B's earning event), or at the review deadline for anything
  reviewed on time. Sessions never reviewed in time are refunded to the
  trainee - B's "sharp edge" becomes the refund trigger. Vacation weeks
  bill nothing (already decided under M/N).
- Carry-over (AT rule 2) needs a rule: a session carried into next week
  is already paid for; next week's prepay covers only the new slots.
- Coach onboarding = provider KYC (identity, bank account, tax) via the
  provider's hosted flow - not something to build.
- Server side is REQUIRED for webhooks (charge succeeded, transfer paid,
  refund) - the app has no server today. Supabase Edge Functions are the
  natural fit; the payment state itself lives in Postgres next to B's
  ledger. The provider's browser library loads from a CDN like MediaPipe
  does, so the Artifactory block doesn't apply to this part.

**Decisions needed before any of it is built** (in order):
1. Provider (recommendation: Stripe Connect, Express accounts).
2. The two commission rates, and whether the trainee's fee is shown as a
   line item or folded into the price they see.
3. Prepay unit: a week, or the whole goal upfront with weekly release.
4. Refund policy wording for the not-reviewed case, and for a trainee who
   abandons mid-week (rule 2 says they owe nothing for unreviewed work).
5. Jurisdiction/tax: coaches as independent contractors; where the
   platform entity is; VAT/sales tax handling. This one likely needs a
   professional, not a log entry.

**Decision 2 MADE 2026-09-14 - pricing model and rates (option B):**
the trainee pays the coach's price plus a **5.9% service fee** (one all-in
number, fee named inside it - card surcharges are illegal in the UK/EU, a
service fee is not; Stripe's ~1.5%+20p UK / 2.9%+30c US comes out of it);
the coach receives their price minus **11.9% commission**, shown to them
at pitch time. Overrides: **Founders 0%**, **Ambassadors 8.9%**,
**Partners 5.9%**. Each side sees only its own number.
Math checked in code (600 goal): trainee pays 635.40, coach receives
528.60, FormTrace grosses 106.80 = 17.8% of the coach price. Worst case,
every coach a Partner: gross 11.8% of coach price, **10.2% after UK Stripe
fees** (owner's 10.3% confirmed); ~8.7% on US/international cards; a
Founding coach's goal nets ~4.3% (trainee side only). **Minimum service fee of 1 (offer currency) per weekly charge - DECIDED and
displayed 2026-09-14** (`MIN_SERVICE_FEE`, `serviceFeeFor(weekly,weeks)`);
the explainer says "minimum 1/week" when the floor applies. **VAT: assumed
NOT registered until further notice** - fees shown are final; revisit
decision 5 if/when FormTrace registers.
Already in the app: the cadence explainer now tells the trainee
"Committed total: $635.40 for 6 weeks - $600 for the coaching plus a 5.9%
service fee" and the coach "The trainee pays $635.40 … You receive
$528.60 after FormTrace's 11.9% commission"; the offer card's Price line
includes the fee. Constants `TRAINEE_FEE_PCT`, `COACH_COMMISSION_PCT`,
`coachCommissionPct(facts)` - display only until BI moves money.
**Groundwork built 2026-09-14 - rates as server truth (no Stripe needed):**
`supabase/migrations_platform_rates.sql`. `platform_rates` (trainee fee
5.9%, min 1.00/week, coach commission 11.9%, Ambassador 8.9%, Partner
5.9%, Founding 0%) - one row per rate, editable in SQL without a deploy.
`fee_overrides` for an explicit per-coach rate (`admin_set_fee_override`).
`effective_rates(coach)` is THE decision point: override > Founding >
Partner > Ambassador > default, returning the pct and its source. The app
loads the defaults at sign-in and a coach's own effective rate; the pitch
preview now says "You receive $528.60 after your Partner rate of 5.9%"
(or Founding / agreed / default) instead of assuming 11.9%. BM's design
note ("give the rate table a per-user override from day one") is thereby
done. The payment integration reads this table; nothing else changes.
Same day: when a coach holds a privileged rate, the preview also reminds
them of the standard one and what it saves them here - "The standard rate
is 11.9% - this privilege saves you $36.00 on this offer" (Partner on a
$600 goal).
Housekeeping note: commit dd71fc3 shows an ~11k-line diff on index.html.
That is a one-time line-ending normalisation (the stored blob was CRLF;
core.autocrlf=true now stores LF, working copy stays CRLF), not content;
the fee edits are the only real change. Future diffs are small again.
VAT note for decision 5: if FormTrace registers, VAT applies to the FEES,
which changes 5.9% to ~7% or eats the net - accountant before the first
real charge.

**Decision 1 direction from the interview (2026-09-14): candidates named
were Onelink.com and Binance Pay.** Assessed:
- **Onelink IS Stripe.** It is Stripe's one-click wallet (the successor to
  Stripe Link), built into Stripe checkout at no extra fee. Choosing it
  therefore means building on Stripe - and the marketplace/escrow half
  (trainee charged, funds held by the provider, released to the coach's
  connected account, commission on both sides) is Stripe Connect. So the
  candidate and the recommendation converge: **Stripe Connect as the
  platform, with Onelink enabled as a checkout method** so trainees pay
  one-click. Next step unchanged: open a Stripe account, test mode.
- **Binance Pay** is a crypto merchant checkout: trainees pay from a
  Binance wallet, settlement in crypto to the platform's Binance merchant
  account. It has no connected-accounts/escrow model - paying coaches out
  would be manual crypto transfers to coaches who must hold Binance
  accounts - and it carries regulatory and tax complexity per country.
  Reasonable as an OPTIONAL trainee payment method later (accepting crypto
  in), unsuitable as the platform. Logged as a possible add-on, not a
  foundation.
Largest item in the log. Not started; the Stripe account is the unblock.

---

## BH. Polish the offer marketplace tab - TWO PASSES 2026-09-14 (both screens)

Requested as stated: "polish the offer marketplace tab". Logged as an
open-ended polish pass, not sized - it needs concrete direction before it
can be built, the same way AB (graphical improvements) did. Two surfaces
are candidates, and it isn't yet stated which (or both):
- the COACH's **Open goals** tab (`renderMarket`: open listings with
  pitch videos, session slots per week, "Send an offer", hide/unhide,
  expiry countdown, and the "Your sent offers" outcomes section - all
  built across AQ and BA);
- the TRAINEE's **Offers / Find a coach** tab (`renderListings`: offers
  grouped by goal, pitch video, accept with auto-decline confirmation,
  Archive - item J).

Worth collecting before starting: which screen, what feels off (layout,
density, card design, ordering, copy, empty states, the video cards'
size, the pitched/expired states), and what "polished" would look like -
ideally a screenshot with notes. Recent additions on the coach side
(expiry line, Hide/Unhide, the hidden-goals toggle) were each added in
place without a layout pass, so that card's footer in particular is a
likely candidate.

**Interview 2026-09-14: BOTH screens. First pass DONE same day, from a
code review rather than a screenshot** - so this is a base to react to,
not the last word. What was demonstrably off, and what changed:
- *Coach, Open goals card:* a goal had no WHO - no name, no avatar - so it
  read as anonymous; "Send an offer" was a full-width block above a
  separate expiry/Hide footer; the pitched state was a loose tag. Now: a
  header row (avatar · name per the poster's name style · city · "posted
  3 days ago" · focus badge), title, video, details, and ONE footer row
  with a divider: "5 days left" (amber when ≤1) and Hide on the left, the
  primary "Send an offer →" or "✓ Pitched · awaiting reply" on the right.
  Posters come from one batched profiles query.
- *Trainee, My goals card:* a full-width red "Cancel this goal" dominated
  every open card, and nothing said whether the goal was drawing
  interest. Now: a status line - "2 offers · 1 to answer · 5 days left",
  or "No offers yet", "Matched with a coach", "Expired without a match",
  "Cancelled by you" - with a small ghost Cancel on the right. Offer
  counts come from one query.
**Second pass, same day, from the owner's review of the trainee's offer
card:** Needs `supabase/migrations_offer_start_date.sql` run.
- **Badges and average rating on the offer itself** - no tap-through
  needed. Under the coach's name: "★ 4.6 (12)" (or "No ratings yet") and
  the badge row - Verified, Professional / Certified, Founding, referral
  tier. One `coach_public_profile` call per distinct coach on the tab, in
  parallel, plus founding flag and referral tier. The "Tap the name to see
  their full profile, badges and ratings" hint is gone; the name is still
  a link for the full profile.
- **Precise terms**, from the structured fields (falling back to the
  coach's free text only for offers made before those fields existed):
  Length "6 weeks"; Sessions "18 sessions (3 / week)"; **Dates** on one
  line "Mon 14 Sep → Sun 25 Oct" (new `offers.start_date`, written on
  save and backfilled from `start_text` where it parses); **Price**
  "$600 ($33.33 / session)" - full price first, per-session in brackets.
  The separate "Total (ceiling)" row is folded into Price; the cadence
  explainer below still spells out the ceiling rule.
- **Whistle placeholder**: a coach with no profile photo shows a whistle
  cartoon (inline SVG) instead of initials - on the offer card and the
  public coach profile header. Trainees keep initials.
- **Badge meanings** (owner request, same day): every badge - Verified,
  Professional, Certified, Founding, referral tier - carries a hover
  tooltip explaining what it means and how it is earned (`BADGE_HELP`,
  one source of text for all surfaces). Phones have no hover, so a tap on
  any badge shows the same text as a toast; the cursor shows "help".
**Badge system made concrete (owner direction, same day).** Needs
`supabase/migrations_badges.sql` run (after migrations_founding.sql).
- Admin: the "Make founding" button is replaced by **Assign badges** per
  coach, one sheet for all of them. Verified is shown as a fact ("since
  14 Sep 2026", from the application's approval date - `verified_at`,
  backfilled) and is not editable. Professional is a toggle with a
  **place of employment**; hover reads "Works at Planet Fitness".
  Certified is EARNED: the coach attaches a certification (title, issuer,
  date, photo/PDF) on their Profile; the admin sees it in the sheet
  (View / Approve / Reject); approval sets Certified and the summary
  ("🎓 Level 3 PT · CIMSPA · 3 Mar 2024") appears on the public profile.
  Founding is a plain toggle; hover says the coach has been part of
  FormTrace's development. Referral tiers renamed **Recruiter** /
  Ambassador / Partner; hover shows the referral number.
- One badge model for every surface: `loadCoachFacts(ids)` (one batched
  pass: profiles + approved certifications + referral stats) ->
  `badgeSpans(facts)` + `badgeTitle(kind, facts)`. Offer card, public
  profile, admin list all render from it, so wording cannot drift. Tap =
  hover on phones (toast).
- New table `coach_certifications` (RLS: coach owns, approved are public,
  admin reads all); storage policy so admins can open attached files;
  `admin_set_badges`, `admin_review_certification`. Rejecting the only
  approved certification falls the coach back to Professional if an
  employer is set, else none.
Follow-up same day: the coach IS now told - a homepage card
"🎓 Certification review: Approved: Level 3 PT" (green) or "Not approved"
(red, with the admin's note if any) shows until tapped to dismiss
(`seen_at`). Not built: an expiry date on certifications.
Next: a screenshot of anything still off.

---

## BG. Check-in photo days should glisten - DONE 2026-09-14

Requested: the calendar days on which a check-in photo is due should carry
the glisten (the animated attention shine already used for a new workout,
an unviewed review, and today-incomplete), so the trainee sees at a glance
that a photo is expected. **DONE 2026-09-14.** Cadence confirmed from `renderHomeCheckin` rather than
assumed: the window opens Saturday and stays open through Sunday; "done"
is any check-in dated since Monday. Built: the calendar now loads the
trainee's check-ins alongside the day logs (one batched fetch). Days with
a photo get a camera badge (title "Check-in photo taken"). While this
week's check-in is unmet, this week's Saturday glistens for the trainee
- and Sunday too once Saturday has passed - so the due day is unmissable.
Coach view shows the badges but never the glisten (only the trainee can
act). Legend entry added. Past weeks are left alone: a missed check-in is
history, not a nag. Where it fits: the day-cell
`glisten` flag in renderEngagement already ORs several attention cases;
this adds "check-in due and not yet taken". Needs the check-in cadence
(which days are check-in days - weekly, from the goal start?) confirmed
from the existing check-in logic rather than assumed.

---

## BF. Vacation streak: "15 days became 1 week" - explained and fixed - DONE 2026-09-11

Reported (BD tester): a 10-day streak, a 16-day vacation, then 5 more days
read as a 15-day streak under the day model, and "1 week" after the
cutover. Diagnosed from the code rather than the requested rows, which
never arrived - two separate things:

1. **Mostly a unit change, not a miscount.** `compute_week_streak` is
   correct: a vacation week is neutral and skipped, and the walk continues
   past it. 10 pre-vacation days were ~1 complete week; the return week is
   still open and doesn't count yet. So "1w" is what the week rule says -
   it just reads as a loss. Fixed by applying item BB's own rule to the
   badge: **under 3 weeks the streak shows in training DAYS** (distinct
   days a session was done inside the run, "12d"), from 3 weeks in weeks
   ("3w"). Same unit on the badge, the burst, and the calendar copy.

2. **A real bug in my BB code (AT step 4).** The run's start was computed
   as `this Monday - 7 x W`. W counts only completed weeks, but neutral
   weeks (a vacation) sit INSIDE the run without being counted - so for
   this tester the span began last Monday and the burst dropped every
   pre-vacation day. New `weekStreakSpan()` finds the start by walking the
   recorded weeks back from last week, skipping neutral ones, until a week
   breaks the run or all counted weeks are found; the week/month tiers
   now iterate the counted weeks (skipping neutral ones) instead of
   `start + 7i`. Used by badge and burst alike.

Still worth confirming with the diagnostic rows if convenient: that the
pre-vacation week is recorded complete in `week_closures`. If it isn't,
that's a backfill under-count and a separate fix.

---

## BE. Testing the running workouts (Interval Running) in real use

Alpha-testing focus (item BD) on the Interval Running feature (AL)
specifically. Logged as a testing note - what to actually watch, since
this feature depends on hardware and outdoors conditions that can't be
exercised from the dev machine or the smoke test at all.

What is genuinely untested until someone runs outside with a phone:
- **GPS distance accuracy.** Distance segments and free-run advance on
  `watchPosition` deltas; real GPS drifts, especially at the start before
  it settles and under tree cover / between buildings. Worth checking the
  measured distance against a known route.
- **Segment transitions while moving.** Whether a time segment's countdown
  and a distance segment's "reached" advance cleanly mid-run, and whether
  the audio announcement (AL final piece: "Walk"/"Run"/"Workout complete"
  via Web Speech) actually fires and is audible through headphones - the
  autoplay/silent-mode reliability that was consciously deferred to the
  native wrapper (see the AL deferral note). Real-device behaviour is the
  only way to know if that deferral is costing anything now.
- **Screen-lock / backgrounding.** If the phone locks or the app
  backgrounds mid-run, does the tracker survive - does `watchPosition`
  keep firing, does the timer keep time? PWAs are weak here; likely a real
  gap to characterise, not assume.
- **Free-run self-report toggle** (run/walk) and the final summary/splits
  reading correctly against what was actually done.
- **Battery / duration** over a genuinely long run, not a 2-minute trial.

No code change - this records the test plan and that results feed back as
their own items. Ties to the AL audio-cue deferral: this is the phase that
would reveal whether it needs revisiting before the native wrapper.

---

## BD. Alpha testing with 2 people

Logged as a milestone/activity, not a build task. Two people alpha
testing the live app (GitHub Pages + Supabase) - presumably one coach and
one trainee, which is the minimum to exercise the two-sided flows
end to end (offer -> accept -> engagement -> weekly assign -> pick a
session -> submit -> review, plus macros, nutrition goals, calendar,
streak). This is where most of the recent items surfaced from: the
"statement timeout" (AR/AZ), the calendar/database outage (AW), the
"3 planned but assign 1" chain (AT step 3 fixes), the vacation streak
count (still open, awaiting the diagnostic output), and the several
"Couldn't load the calendar" regressions. Worth treating tester reports
as the current priority queue.

Standing note for this phase: real accounts, real data, so migrations and
data-shape changes carry more weight than during solo dev - the
week-model cutover (AT) in particular is mid-flight (steps 1-4 live behind
`WEEK_MODEL`, step 5 not yet done), so testers are exercising the new
model on real engagements while the day-model code still exists underneath.

Open tester-reported items right now: vacation streak miscount (awaiting
diagnostic rows). No other unresolved reports outstanding.

---

## BC. Trim option when submitting a video: cut from the start and end - DONE 2026-09-14 (offset-based)

**DONE 2026-09-14 - the offset approach, decided here because the recut is
blocked:** a true recut needs a mux/re-encode library, which the
Artifactory policy prevents installing; offsets are instant, lossless and
reversible, and mirror how rotation (item X) already works. Needs
`supabase/migrations_video_trim.sql` run (two columns on
`video_orientation`, the per-path metadata table).
- Review step (`#rreview`) gains Start/End range handles over the replay;
  dragging seeks to the handle; a readout shows "keeping 6.2s of 9.8s".
  Minimum 0.5s kept; untouched handles = full clip, nothing stored.
- On "Use this trace" the capture's FRAMES are sliced to the window BEFORE
  any consumer sees them (frames are indexed at a known fps), so rep
  counting and the BO form comparison grade only the kept part - the
  frames stay in sync with the video by construction. Offsets travel as
  `cap.trim` and are persisted after upload for trainee sets, references
  and pitch videos (`persistTrim`).
- Playback honours the offsets everywhere `hydrateVideos` renders a clip
  and on the voice-over/review players: starts at trim_in, stops at
  trim_out and rewinds. `store.videoMeta` reads rotation + trim in one
  query; `videoRotations` unchanged for its three callers.
Not done: editing the trim after upload (recorder-time only). The day-note
video's offset is now persisted too (follow-up done same day).

Requested: when submitting a workout video the submitter should be able to
trim parts off the beginning and end before it's sent.

Where it fits (checked, not assumed): recording already has a review step
(`#rreview`, shown when `recOpts.review`) between stopping and completing -
that is the natural place for a trim UI, before `onComplete(lastCapture)`
fires. Two in/out handles on a scrubber over `rplay` (the review
`<video>`), defaulting to full length.

**The real nuance, and why this isn't just a UI slider:** the captured
blob is paired with `lastCapture.frames` - per-frame pose landmarks, at
`lastCapture.fps` - and the whole point of these videos is pose grading
against the coach's reference. A trim has to cut BOTH in lockstep, or the
graded frames stop lining up with what's on screen. Frames are the easy
half (drop those outside [in,out] by timestamp). Re-cutting the actual
video blob is the hard half:
- WebM/MP4 from MediaRecorder can't be losslessly trimmed client-side
  without a mux library (none installable here - Artifactory/npm blocked),
  and re-encoding through a canvas + MediaRecorder is a real re-record
  pass (playback-speed, quality loss, battery).
- Cheaper alternative worth weighing first: don't recut the blob at all -
  store the chosen in/out offsets alongside it and have every player
  (`hydrateVideos`, the review, the voice-over recorder) start at `in`
  and stop at `out`. The uploaded file stays whole; playback and the
  graded frame set both honour the trim. Less "true" than a hard cut but
  far simpler and lossless, and it composes with the existing per-path
  rotation-correction pattern (item X) which already adds playback
  metadata without touching the file.

Recommend deciding between hard-recut and offset-based trim before
building. Not started.

---

## BB. Streak animation must show the whole streak, scaled to its length - DONE 2026-09-07 (built inside AT step 4, see there)

Requested: the streak animation should accurately show the streak - the
first and the last day always visible. Reported: on a 15-day streak the
animation shows only the last 6 days. Scaling rule (revised 2026-09-07 -
the unit follows the length, so the day-vs-week question below is
answered by the streak itself, not by a mode):
- under 3 weeks: one square per DAY, every day shown;
- 3 weeks up to 3 months: one square per WEEK, with a clear start date and
  current date;
- 3 months and beyond: one square per MONTH.

Where it lives (checked): the squares come from `streakDates()` (walks back
day by day from today, collecting the run) feeding `openStreakBurst()`,
which renders one animated square per date. Two candidates for the
6-day cutoff, to confirm before fixing rather than assume: the walk
stops after 7 consecutive rest days (`rest>=7` at ~2047), and the burst
markup may cap how many squares fit. Neither is the requested behaviour.

**Reconcile with item AT before building:** the streak is being redefined
in WEEKS (`week_streak_count`, live since AT step 1; the day-based badge
is retired at AT step 5). The revised rule above already resolves this: a
streak under 3 weeks is shown in days regardless of how the streak is
COUNTED, so under the week model the day squares are the actual training
days within the completed weeks (the calendar has them - gold cells),
and from 3 weeks the unit is the week itself. The start square is the
first day (or first week's Monday) of the run; the current square is
today (or this week). Still best built once, on the week model, as part
of AT step 4/5.

Not started.

---

## BA. Open goals hygiene: hide, expiry, and pitches that don't stick forever - DONE 2026-09-07

Requested: coaches can hide an open goal so it stops reappearing; a
"Pitched" goal must not sit there forever - once the trainee picks someone
else, or the goal expires, it moves to Not selected; and goal postings
expire after one week. Needs `supabase/migrations_open_goals_hygiene.sql`.

Why the second one was happening: nothing ever expired a posting. When a
trainee accepted a rival offer the siblings were already auto-declined and
moved correctly; but a goal the trainee simply abandoned stayed `open`
indefinitely, so the coach's pitch stayed pending indefinitely. The expiry
rule is what closes that hole - it's one mechanism, not two.

- `listing_hides(coach_id, listing_id)`, RLS coach-own. Hide is offered on
  goals the coach hasn't pitched (a pitched one moves on its own); a
  "Show N hidden goals" toggle at the bottom reveals them with Unhide. The
  trainee's goal is untouched either way.
- `expire_listings()`: closes `open` postings older than 7 days with
  `closed_reason='expired'` (constraint extended) and marks their pending
  offers `expired`. Called when the Open goals tab or the trainee's goals
  screen loads - the same no-scheduler pattern as `close_weeks_due`. The
  client also treats week-old postings as expired even if the call fails.
- Expired pitches read "Not selected · goal expired" in the coach's
  outcomes; each open card shows "expires in N days"; the trainee's goal
  list shows an "expired" badge.

---

## AZ. Recurring "statement timeout" - the landmark payload, fixed at the source - DONE 2026-09-07

Kept coming back after the calendar_rows() fix. That fix cut what crossed
the NETWORK, not what the DATABASE had to do: `to_jsonb(row) - 'snapshot'`
still made Postgres load every row's full jsonb - the frozen pose landmarks
for every exercise - from disk before discarding it, so the server-side
work and the timeout were unchanged. And the audit turned up the real
scale: ELEVEN list sites pulled full snapshots, most of them for every
active engagement in parallel - homepage cards, coach home, notification
batches, the streak badge - megabytes per screen that nothing ever read.

Fixed where the cost is. Needs `supabase/migrations_snapshot_lite.sql`:
- Two light columns on assigned_workouts, `snap_name` and `snap_items`
  (item names/kind/sets/reps, no landmarks), kept in sync by a BEFORE
  INSERT/UPDATE OF snapshot trigger; one-off backfill.
- `calendar_rows()` rebuilt to never reference `snapshot` at all. Its
  column list is generated from information_schema at migration time, so
  re-running the migration after adding columns refreshes it - it can't
  silently drop one.
- Client: one helper, `assignedLiteByEng(engs)`, returns rows grouped per
  engagement in the order given (a drop-in for the old per-engagement
  Promise.all), with fallback to the full fetch only if the function is
  missing. All 11 sites now go through it; the only direct list() left is
  the helper's own fallback. Confirmed no list-fetched row ever needs
  landmarks - the workout screen loads its single full row separately.
Supersedes migrations_calendar_rows.sql (harmless if already run; the new
function replaces it).

---

## AY. Replace availability-based call scheduling with propose → accept → call in-app - DONE 2026-09-14 (Meet link; auto-mint later)

Requested: the current way of setting up a video call - each side
declaring recurring weekly availability windows, and proposals only being
allowed inside the overlap - is not user friendly. Replace it with the
simplest possible flow: one of the two proposes a call (a specific date and
time), the other accepts, and the call happens inside the app.

**What already exists (checked, not assumed):** `call_proposals` with
accept / decline / counter, the homepage "call proposal needs your
response" card, and accepted calls rendered on the calendar. The part
being removed is the `availability_blocks` layer in front of proposing -
the recurring-window declaration, the overlap computation, and the
"only overlapping windows are ever offered" rule from item G. Proposing
becomes: pick a date and time, send. The receiving side's accept / decline
/ counter is already built and stays.

**The part that is NOT small:** "they have a video call in the app" is the
same open decision item G has been paused on - WebRTC (peer-to-peer,
needs a signalling channel and ideally a TURN server for reliability on
mobile networks) versus a hosted provider SDK (simpler, reliable, but a
third party and usually a cost). The scheduling simplification can ship
on its own and is worth doing first; the call itself waits on that
decision, and the in-app-only requirement from G still stands (no
external meeting links).

**Scheduling half DONE 2026-09-11.** Needs
`supabase/migrations_propose_any_time.sql` run.
- `propose_call()` redefined without the two availability checks (the
  server used to reject any time outside BOTH parties' declared windows).
  Counters route through the same function, so one change relaxes both.
- New propose sheet: date (or the tapped calendar day), a start time, and
  a length (15/30/45/60 min) - the end time is computed. Copy: "Pick a
  time that suits you. <name> can accept, decline, or suggest another."
  Same sheet serves counters ("Suggest a different time").
- The "Availability for calls" section is removed from Profile, and the
  three availability functions with it. `availability_blocks` stays in
  the schema, unused, until a cleanup pass.
Accept / decline / counter, the homepage "needs your response" card, and
accepted calls on the calendar are unchanged.

**Follow-up same day: a trainee had no way to propose at all.** The
"Video call" card's empty state deliberately had no button - it sent the
coach to the calendar day-tap and told the trainee to wait. A trainee's
day tap opens the macro log, not a call option, so the trainee could never
initiate. The card now carries a "Propose a call" button for both roles.
**Then: "There is no video call card."** The limit above was the whole
problem: `openTraineeCalendar` sets the merged view unconditionally - even
for ONE goal - so a trainee's Training tab never rendered the card at all.
Fixed properly: `renderCallScheduling(el, eng, other)` is parameterised on
the engagement, scopes its lookups to its own element (the old global ids
would have collided), and the merged view renders one card per active
coach - "Video call · <coach>" - with coach names from a single batched
profiles query. Single-goal screens unchanged.

**Part 2 DONE 2026-09-11 - past calls, recurring calls, notifications.**
Needs `supabase/migrations_recurring_calls.sql` run.
- **Bug:** an accepted call in the past still read "✓ Call scheduled" -
  the card took the single latest row regardless of date. It now reads
  the last dozen rows and classifies: a past one-time call is history
  ("Last call: …"), never "scheduled".
- **Recurring calls:** `call_proposals.recur_every_days` (null = one-time).
  Propose sheet gains Repeat: one-time / every week / every 2 weeks /
  every N days (1-90). Accepting a recurring proposal accepts the series;
  occurrences are materialised client-side (date + k·N, a year ahead) for
  the calendar - no row per occurrence. The card shows "🔁 Recurring call
  · every week · 20:30-21:00 · next <date>". A one-time call can coexist
  with a series. Counters keep the original's cadence unless changed.
- **Cancel:** either party can stop a series or cancel a one-time call
  (confirm dialog); the proposer can withdraw their own pending proposal.
  New `cancelled` status; `respond_to_call_proposal` gains action
  'cancel'. Decline button added to the receiving side of a pending
  proposal (it existed server-side but had no button).
- **Notifications:** the homepage "call proposal needs your response" card
  already existed for both roles (confirmed, not assumed). Added the
  calendar side: a pending proposal's day glistens for the party who must
  respond (plain 📅 badge for the proposer), and accepted recurring
  occurrences show as coaching-call days like one-time ones.

**Tester feedback same day, addressed:** the homepage call card is now
FIRST in the notification stack (it is the one item with a hard 24h
clock) and blue - `home-call`, matching the calendar's call-day blue - so
it can't be read as a review or a workout; the chip names recurrence
("Recurring call proposed by your trainee · every week"). On the
calendar, a pending proposal's day (the first occurrence, for a series)
is now a dashed-blue cell with a 📅 badge for BOTH parties, glistening for
the one who must respond, with a legend entry. Likely also a timing
matter on the first test - the marker had been deployed about a minute
before it was checked.

**Second step DECIDED 2026-09-14 (interview): generate a Google Meet link.**
Honest constraint first: creating a Meet link programmatically needs the
Google Calendar / Meet REST API with OAuth - a Google Cloud project, a
consent screen, and a server to hold tokens. The app has none of those,
and the decision was "Meet", not "build Google integration". What CAN be
built now, and is the real 90%: a **Join call** link on every accepted
call. Either party taps "Create Meet link", which opens
meet.google.com/new (Google mints an instant room, no calendar needed),
copies the link back into a field on the call card; it is stored on the
`call_proposals` row (`meeting_url`) and shown to both as a Join button
on the card, on the calendar day, and on the homepage reminder near call
time. Recurring series: one link for the whole series (Meet rooms
persist). Automatic minting via OAuth stays logged as a later polish once
there is a server (BI needs one anyway).

**DONE 2026-09-14.** Needs `supabase/migrations_call_meeting_url.sql` run.
- `call_proposals.meeting_url`; `set_call_meeting_url(id, url)` - either
  party, accepted calls only, https required, empty clears.
- Video call card: an accepted call (or series) shows "Add the video call
  link" with **Create Meet link ↗** (opens meet.google.com/new) and a paste
  field; once saved, a **📹 Join call** button plus Change link. A series
  carries one link for every occurrence.
- Calendar: tapping a call day that is TODAY opens the link; other days
  say where the link lives, or that none is set yet.
- Homepage: a "📹 Call today" card for any accepted call occurring today
  (one-time or series), tap to join - or tap to add the link if missing.
  Rendered above the proposal card in the same blue block.
Not built: automatic Meet creation (OAuth + server). Not built: reminders
before the call beyond "today" (push notifications need the native
wrapper, AD).

---

## AX. Weekly nutrition goals: coach sets calories + protein, trainee sees % on logging - DONE 2026-09-07

Requested: a weekly task for the coach to set a caloric and protein goal
per trainee; when the trainee submits macros they're told how close they
came, as a percentage. Needs `supabase/migrations_macro_goals.sql` run.

**Design decisions, stated so they can be redirected:**
- The goal is a DAILY target (kcal/day, g protein/day), set PER WEEK by
  the coach - the weekly task is confirming or adjusting it. Macros are
  already logged per day, so the comparison is day-to-day.
- Carry-forward: a week with no explicit goal inherits the latest earlier
  one, so a missed week never leaves a trainee goalless. Both sides see
  "(carried)" when that's the case, and the coach's prompt on such a week
  reads "Set for this week" rather than "Adjust".
- Multiple coaches: the most recently updated goal wins (`my_macro_goal`
  orders by week then updated_at). Edge case, not a designed-for one.
- "Notified" = shown at the moment it matters: live percentages in the
  macro-log sheet as they type (gold when within 90-110%), and the save
  toast reads "Logged ✓ · Calories 92% · Protein 78% of your goal".

**Built:** `macro_goals(engagement_id, week_start, kcal, protein_g, set_by)`
unique per engagement-week, RLS parties-read / coach-write;
`my_macro_goal(date)` SECURITY DEFINER for the trainee's effective goal
from any screen (the macro sheet opens from the homepage too, with no
calendar state loaded). Client: a nutrition line under every week's slots
(coach taps to set/adjust for current and future weeks; trainee reads it);
goal sheet prefilled with the goal in force so "same as last week" is one
tap; saving redraws that week and every later week in place (inheritance
changes). Trainee macro sheet fetches the goal, shows targets and live %,
and the save toast carries the result.

**Follow-up 2026-09-07 - goal on the macro dashboard, both roles.**
`renderDashboard` (the Training-tab macro chart, already rendered for coach
and trainee alike) now shows the goal in force this week: a dashed protein
goal line on the grams axis - protein is the base segment of every bar, so
the comparison is direct - with the axis extended to fit it; the per-bar
kcal label turns gold when within ±10% of the calorie goal (kcal has no
axis on a grams chart, so colour carries it); and a header line stating
the goal, marked "(carried)" when inherited. Reads `macroGoals` already
loaded by `renderEngagement`, the chart's only caller - no extra fetch.

Reported "nothing visible" on first try. Two reasons it could show nothing,
both closed: the dashboard returned early with no macro logs in view,
before the macro card (and so the goal) was ever built - the goal header
now shows in that empty state too; and a goal set only for a FUTURE week
(the first row with slots in the coach's screenshot was 14-20 Sep, while
today is in the week of 7 Sep) isn't in force this week, so nothing drew -
it now shows as "Goal from 14-20 Sep: … (not in force yet)" instead of
being silently absent. The bar line and gold kcal colouring still only use
a goal actually in force, since a future goal shouldn't judge this week's
bars.---## AW. Incident: app stuck at "Starting FormTrace…", then "Failed to fetch" on sign-in - RESOLVED 2026-09-07

Not an app bug. The Supabase project's database went down at the TCP
layer (dashboard health: "CRITICAL - Database not usable - CONNECT_TIMEOUT").
Symptoms in order: boot hung at the splash (the first request to hit the
dead database was the profile lookup, which never returned - and the boot
catch only fires on a throw, not a hang, so no "Couldn't start" appeared);
later, sign-in showed "Failed to fetch" (a Cloudflare 522 with no CORS
headers is exactly what a browser reports that way). Resolved by
Settings → General → Restart project. All four services confirmed 200
afterwards; migration data intact.

**How it was diagnosed, for next time** (each step ruled something out):
1. Live file syntax-checked (`node --check` on the extracted module) - OK.
2. Module top level executed in Node with a stubbed DOM
   (`tools/toplevel-check.mjs`, new) - no startup throw.
3. Probed the backend directly from the user's machine: API gateway
   answered (401 with no key, instantly) but auth/data/storage all
   returned 522/544 - i.e. the gateway was up and everything behind it was
   unreachable. That pattern can only be the project's compute, not code.
4. Dashboard health confirmed the database itself was refusing TCP.

**Rule recorded:** "Failed to fetch" on sign-in, or a splash that never
clears with NO "Couldn't start" message, means check the Supabase project
health first - before touching the app. The two commits made just before
the outage (AV) were inside the calendar-open function and could not have
affected boot; I checked that before saying so.

**Could today's migrations have caused it?** A TCP connect timeout means
Postgres wasn't accepting connections at all; a bad query or trigger makes
a database slow, not unreachable, and nothing in migrations_week_model or
the week_start trigger loops unbounded or recurses. Still worth a glance
at Reports → Database for a CPU spike around the outage window - if one
shows, treat that as evidence against the new SQL first. Not verified
from here (dashboard-only).

---

## AV. Regression from AU: "Couldn't load the calendar - Cannot read properties of null (reading 'classList')" - DONE 2026-09-07

Reported after sending a review as a coach. My own regression, from the
latency audit (AU, signature 3): `openEngagement` was changed to show its
spinner immediately by clearing `#engagement-body` up front - but
`renderEngagement` re-parents `#eng-fab-row` (the Goal-complete button
row) INTO that body at the end of every render, and its guard that
rescues the row back out before clearing lives inside `renderEngagement`,
which runs after. So on every SECOND visit to an engagement (open →
review → return is exactly that), the new spinner line destroyed the fab
row before the guard could save it, and the later `fabRow.classList` read
hit null. The original comment on that guard warned about precisely this
failure; I reintroduced it one function upstream.

Fixed by applying the same rescue in `openEngagement` before anything is
cleared, and in `renderEngagement`'s own catch block, which also clears
the body and would otherwise have eaten the row on an error render and
poisoned the next one. Lesson, recorded for next time: any new
`#engagement-body.innerHTML =` must be preceded by the fab-row rescue -
there are now exactly three such sites, all guarded.

---

## AU. App-wide latency audit - DONE 2026-09-07

Requested: scan the whole app for latency, since many buttons don't
respond fast enough. Done systematically rather than by feel - after AR
and AS turned up two separate instances of the same anti-pattern within
a day, it was clear there'd be more. Scanned mechanically for three
signatures, then inspected every hit by hand to separate real problems
from false positives.

**Signature 1 - `await` inside a loop (sequential N+1).** 15 hits, 9
genuine. Fixed:
- `hydrateAvatars`, `hydrateVideos`, and the check-in photo strip - the
  shared media-hydration functions that run on nearly every screen. Each
  requested one signed URL per element, awaited in series - a screen with
  N videos or avatars paid N sequential round trips before the last one
  appeared. All three now resolve every URL in parallel first, then run
  the existing per-element DOM work unchanged. Each promise catches its
  own failure, so one bad path degrades one element instead of throwing
  out of the whole loop (which the old sequential version would have
  done). By far the highest-impact change in this pass.
- A third instance of the S/AS N+1 (one profile query per coach id not
  found in `coaches()`). Batched into one `.in()` query, same fix.
- `checkPendingReview` (runs on every login): one ratings query per past
  goal, in series, until it found an unrated one - so a user whose past
  goals are all rated (the normal state) paid one round trip per goal on
  every login. Now one batched ratings query, then a local Set lookup.
- Day-detail notes: one `dayNotes` query per engagement on every calendar
  day tap - now parallel.
- Set-label inserts on review submit, in two places: one insert per
  labelled set, in series - a 10-set review paid 10 sequential round
  trips on the Submit button. Both now parallel.
- Sibling offer auto-decline on accept: parallel instead of one at a time.
False positives left alone: a sync loop with an unrelated await after
it, an await inside a click handler *defined* in a loop (not run by it),
and the deliberate one-at-a-time large-video download in
`saveWorkoutVideos`, which is the right call for big files.

**Signature 2 - consecutive independent awaits.** 3 places fetching two
unrelated things in series (both engagement lists in `checkPendingReview`
and the profile screen's completed-goals section; pauses + engagements in
`renderGoals`). All now `Promise.all`.

**Signature 3 - screen activated only AFTER its data loads.** This is the
one that most directly produces "I tapped it and nothing happened". Five
open-screen functions did all their fetching first and switched the
screen on as the very last line, so the tap gave no visual response at
all until every round trip finished. Worst was `openEngagement` (tapping
a trainee card): three sequential awaits including the entire
`renderEngagement` load, then the screen switch. All five (`openEngagement`,
`openExEditor`, `openBuilder`, `openOffer`, `openGoals`) now switch the
screen immediately with a placeholder header and spinner, and fill in
behind it. `openBuilder` additionally had two independent fetches in
series, now parallel.

Net: 82 insertions, 38 deletions across the app file; smoke test clean;
re-ran the loop scan afterward and every remaining hit is one of the
identified false positives.

---

## AT. Calendar granularity: weeks instead of days - coaches assign per week, trainees pick their own day

Requested: change the whole calendar from day-level to week-level - a
coach assigns, say, "3 sessions this week" rather than pinning each one
to a specific day, and the trainee has the freedom to do each session
whenever suits them within that week.

Logged as-is, not sized down or reframed as smaller than it is. This is
one of the largest-scope items in this log, because "the calendar" isn't
one screen here - it's the load-bearing structure underneath most of the
app, and a genuine week-level model is a different shape of data, not
just a different grid:

- **Assignment itself.** `assignedWorkouts.due_date` is a specific day
  today. A week-based model needs something like a due_week (or a
  week-start date) instead, with the trainee choosing which day(s) within
  it they actually train - a real schema change, not a display tweak.
- **Streaks are explicitly day-based**, start to finish - "missed a
  workout," "complete tomorrow to reinstate," the whole reschedule-to-
  protect logic (item's own migrations: streak_redefine, streak_reschedule,
  streak_localdate) all reason in terms of a specific calendar day. A
  week-based model needs its own, different definition of what a streak
  even means - "every week's assigned sessions completed" is a
  plausible replacement, but it's a genuinely different rule, not a
  relabeling of the existing one.
- **The calendar UI itself** - the whole gold/pending/rest-day cell system
  built during the theme refresh - is a day-by-day grid by construction.
  Representing "3 sessions, do them whenever this week" probably needs a
  different visual unit entirely (a week row or card showing progress
  through that week's sessions), not a reskin of the existing day cells.
- **Vacation/pause mode** currently freezes specific days on the
  calendar; would need to move to week-level freezing.
- **Scheduled video calls** already have their own, separate day-and-time
  scheduling (availability blocks, specific proposed dates) - probably
  stays exactly as-is, since a call is inherently a fixed-time event even
  in a world where workouts aren't, but worth deciding explicitly rather
  than assuming.
- **Payment cadence (item B)** already thinks in workouts-per-week terms,
  not per-day - this piece may actually simplify or align well with a
  week-based model rather than needing rework.
- **Postponement and wildcard slots** exist specifically because a
  session is pinned to one day today; if the day itself becomes flexible
  within the week, postponement in particular may partly dissolve as a
  concept rather than needing a port to the new model - worth revisiting
  what "postpone" even means once "do it whenever this week" is already
  the default.

Not started. Worth a real design pass - deciding the actual replacement
rule for streaks in particular - before any of this is built, rather
than porting the day-based logic piece by piece and hoping it still
makes sense at the end.

### Design - DECIDED 2026-09-07

Four decisions taken, then the rest follows from them.

**1. Streak = consecutive closed weeks in which every session belonging
to that week was completed.** Counted in weeks, not days. The current,
still-open week never counts yet. A week with no sessions assigned, or
any overlap with a vacation/pause, is *neutral* - it neither extends nor
breaks the streak, it's skipped. Any other closed week with an unfinished
session breaks it. This replaces the day-based `refresh_my_streak` and
retires `reschedule_for_streak` entirely - "move a missed day to protect
the streak" has no meaning once the day was never fixed to begin with.

**2. Leftovers roll over and occupy a slot; workload never grows.** The
coach's weekly target is N (`workouts_per_week`, already on the offer
from item B - reused, not duplicated). When a week closes with unfinished
sessions, they carry into the next week, and that week's pool is still
capped at N: carried sessions fill slots first, oldest first, and any of
the coach's newly assigned sessions that no longer fit are bumped forward
a week. So a trainee always sees at most N this week. The consequence of
missing a session is the streak break (rule 1), never extra work. Weeks
are Monday-Sunday.

**3. Trainee picks on the day.** No pre-planning. Opening the app shows
"This week: 2 of 3 done" and a single *Start a session* action that lists
the week's remaining pool (carried ones first, labelled as carried).
Choosing one stamps it with today's date and starts it. That stamped
date is what puts it on the calendar.

**4. Consequences accepted:**
- Postponement dissolves as a feature. "Do it later this week" is the
  default; "do it next week" is rule 2. The postpone tables and RPCs
  (`request_postpone`, `decide_postpone`, `cancel_postpone`,
  `ack_postpone`) go dormant; removal is a later cleanup item.
- Explicit rest days disappear. A day with no session is just a day.
- The red "missed day" and grey "pending on this day" calendar states
  disappear with them; "streak at risk" becomes "X of N done - week
  closes in Y days".
- Vacation/pause, scheduled calls, check-ins, payments, wildcard slots:
  unchanged mechanically. Pause maps onto weeks as neutral (rule 1).
  Payment already reasons per week and per review, so it aligns.

**Data model.** `assigned_workouts` gains `week_start date` (the Monday
of the week it belongs to). `due_date` stays but becomes *the day it was
actually done* - null until the trainee picks it. Backfill for existing
rows: `week_start = Monday of due_date`, `due_date` unchanged, so every
existing completed session lands on the right day and week with no
visual change. New table `week_closures (engagement_id, week_start,
assigned_count, completed_count, neutral bool, closed_at)` - the streak
is computed from this, and it doubles as the audit trail for "why did my
streak break". A server function `close_week(engagement_id, week_start)`,
idempotent, does the transition: records the closure row, carries
unfinished sessions forward (`week_start += 7`), bumps overflow new
sessions so the new week's pool <= N. Triggered client-side on first
load after a week boundary (same pattern `refresh_my_streak` uses
today), not by a scheduler - nothing to run in the background.

**Calendar UI.** The month grid stays - calls, check-ins and photos still
live on days, and people know it - but the primary unit becomes a week
header row above each week: "7-13 Sep - 2/3 sessions", gold when
complete, neutral when paused/empty, red-marked only after it closes
incomplete. Day cells show completed sessions on the day they were done
(gold), and nothing else about sessions - no pending, no missed, no
rest. Coach sees the same weekly header per trainee, and assigns per
week ("Week of 14 Sep: 3 sessions") instead of per day.

**Build order** (each step deployable on its own; the app keeps working
on the day model until step 5 flips it):
1. Migration: `week_start` + backfill, `week_closures`, `close_week()`,
   new week-based streak function alongside the old one.
2. Trainee pick-a-session flow + week header on the trainee calendar,
   behind a flag.
3. Coach assign-per-week flow + weekly view of trainees.
4. Streak badge, warning copy, remove reschedule-to-protect and
   postponement UI.
5. Flip the flag, retire day-based streak RPCs, log cleanup (W, streak
   items, postponement items marked superseded).

**Step 1 written 2026-09-07 - `supabase/migrations_week_model.sql`, awaiting
run.** Grounded against the real schema first (status set is exactly
assigned/submitted/reviewed - skipping is item-level, not a workout
status; the cap is `offers.workouts_per_week_cap` via `engagements.offer_id`,
not on engagements; `due_date` was already nullable). Decisions made while
writing, beyond the design above:
- New streak goes in a NEW column `profiles.week_streak_count` via
  `refresh_my_week_streak()`; `streak_count` and the day functions are
  untouched, so both measures coexist until step 5.
- `week_closures` is backfilled from history (assigned/completed counts per
  engagement per week, pause overlap = neutral) so the week streak is
  continuous at cutover instead of resetting to zero. The backfill records
  only - it never carries or bumps, so months-old day-model leftovers are
  NOT resurrected into anyone's current pool. The pool is strictly
  `week_start = this Monday`, and only `close_week()` ever moves a row.
- `close_weeks_due(engagement)` is what the client will call: walks every
  unclosed past week in order. One lookup when nothing is due.
- Cap bumping tracks the exact carried row ids rather than inferring from
  created_at order (a coach can assign next week before this week), so a
  carried session can never be the one bumped.
- The bump cascade (bumped rows overflowing the week after) is resolved
  one close at a time, deliberately, not recursively.

**Step 1 RUN 2026-09-07** - sanity: 0 null week_starts, 37 closures
backfilled, 1 trainee already carrying a week streak from history.

**Step 2 DONE 2026-09-07 - trainee side, live.** `WEEK_MODEL=true` flag
(additive only; nothing day-based removed yet):
- Calendar switched to Monday-first (was Sunday-first) so grid rows line
  up with server weeks - `CAL_DOW` and the month-offset both changed; the
  engagement calendar was the only consumer.
- A header row above every week of the grid: date range + count. Past
  weeks read from `week_closures` (gold complete / red incomplete /
  muted neutral with "on a break" or "no sessions"); the current week
  shows done/target live; future weeks show sessions planned.
- "This week" card for trainees above the calendar: X of N done, progress
  bar, days until the week closes, and a single *Start a session* button.
  N is the summed `workouts_per_week_cap` of the active engagements, or
  the live count if no offer carries a cap.
- *Start a session* lists the week's remaining pool in the shared sheet,
  carried sessions first and labelled. Picking one stamps `due_date =
  today` (that is what places it on the calendar) and hands off to the
  existing `openAssigned` path - no second start flow.
- `close_weeks_due` runs per engagement at the top of the calendar fetch,
  BEFORE assigned workouts are read, since it can move rows. Non-fatal on
  error so the day model still renders if the migration is missing.
Coach side unchanged (step 3). Day states, postponement, day streak all
still present (steps 4-5).

**Verified live 2026-09-07:** this-week count matches, past-week headers
read correctly against what happened. One follow-up from the check:
month-edge weeks were cut off (the last August row showed only the 31st).
Fixed - the grid now iterates real dates from the first row's Monday to
the last row's Sunday, so out-of-month days render as ordinary, muted
cells (`cal-outside`) instead of blank fillers. A week is never shown
partially, in either direction.

**Step 3 DONE 2026-09-07 - coach side, live. Needs
`supabase/migrations_week_start_trigger.sql` run.**
- **Real gap found and closed:** the step-1 backfill set `week_start` once,
  but the app's own assignment insert had never set it - every workout
  assigned after that run had `week_start = NULL`, invisible to
  `close_week()` (never counted, never carried). `doAssign` now sets it,
  and a BEFORE INSERT/UPDATE trigger guarantees it on every code path,
  plus a one-off repair of the rows created in the gap.
- **Assigning is per week.** `doAssign` writes `week_start` (Monday of
  whatever day the coach tapped, or of today from the header/card) and
  leaves `due_date` null - the trainee picks the day. Tapping any day
  still works; it just lands the session in that day's week. The picker
  sheet is titled "Assign · week of 14-20 Sep".
- **Week headers are the assign surface for coaches:** current and future
  week rows show "+ Assign" and open the picker for that week. Past weeks
  don't.
- **Coach "This week" card** mirrors the trainee's numbers with an *Assign
  a session* action. Non-blocking notice when an assignment takes a week
  past the agreed cap ("That's 4 sessions ... the agreed number is 3") -
  the coach may mean it, but should know.
- **Unpicked sessions no longer sit on a day cell** - a session with no
  `due_date` belongs to its week header, not to its creation day (which
  is where the old indexing would have put it).
- **Trainees list:** each active card shows "2/3 this week" (gold when
  complete), from one batched query across all active engagements plus
  one for caps - never per card.
Known and accepted for now: the Trainees list reads live rows without
running the week transition first, so a trainee who hasn't opened the app
since the week rolled can show last week's unfinished sessions as still
"this week" until either party opens that engagement's calendar.

**Step 3 revised 2026-09-07 - session slots, per feedback.** Tested live:
assigning still felt date-based (the coach's day tap offered "Assign a
workout" for that date), and an assigned-but-unpicked session showed up
only as a number in the header with no day turning green and nothing to
tap - correct per the model, confusing in practice. Replaced with the
suggested design: every week header carries **one slot per agreed
session**, labelled Session 1..N (N = the cap; for past weeks or with no
cap, however many exist; a coach with nothing assigned gets one empty
slot to start from).
- Coach: empty slot → "+ Assign" opens the picker for that week; filled,
  unstarted slot → tap to remove (confirm dialog), freeing the slot.
- Trainee, current week: filled slot shows the workout name and "Start ▸";
  tapping stamps today and opens it. Future weeks show the name only.
- Done slots go gold with the day it was done; a past week's unfinished
  slot reads "not done" in red. Carried sessions are labelled.
- The coach's day tap no longer offers workout assignment under the week
  model - only the coaching-call proposal, which genuinely is a
  day-and-time event - with a one-line pointer to the slots.
- `startSession(a)` extracted so the slot and the Start-a-session sheet
  share one path.

**Step 3 fixes from live testing 2026-09-07. Needs
`supabase/migrations_calendar_rows.sql` run.**
1. **Statement timeout opening a trainee's calendar as coach - ROOT CAUSE
   FOUND (also the true cause behind AR).** Every `assigned_workouts` row
   carries `snapshot`, which freezes the reference pose LANDMARKS for every
   exercise at assign time - tens of KB per exercise, hundreds per session
   - and the calendar and every sheet it opens only ever read
   `snapshot.name` and the item names/count. A calendar with 40 sessions
   was pulling megabytes per open. New `calendar_rows(uuid[])` function
   returns the same rows with snapshot slimmed to names only, running as
   the caller (SECURITY INVOKER) so the table's RLS applies unchanged.
   `to_jsonb(row) - 'snapshot'` carries every other column automatically,
   so future columns need no change. Client falls back to the full fetch
   only if the function isn't installed. The AR-noted "initial fetch still
   unbounded" concern is largely moot now - the bound that mattered was
   bytes per row, not row count.
2. **"Sessions planned" must be the agreed frequency, not fluctuate.**
   Future-week headers showed however many the coach had assigned so far
   (2, then 1). Now "planned" = the accepted offer's `workouts_per_week_cap`
   always; the assigned-so-far count is shown alongside only when it
   differs ("3 sessions planned · 2 assigned"). Slots already used the cap.
3. **Assigning no longer re-renders the whole screen.** `doAssign` and the
   slot-remove action folded the change into the in-memory week index and
   redraw just that week's header/slots and the this-week card
   (`refreshWeekUI`; the card is now built by `thisWeekCardEl`, and each
   `.cal-week` carries `data-week`). No spinner flash.

**Follow-up 2026-09-07 - "3 planned but I can only assign 1", and a
trainee-side bug found while diagnosing it. Needs
`supabase/migrations_start_session.sql` run.**
- `doAssign` had no error handling at all: a rejected insert died silently
  inside the click handler - "Assigning…" then nothing - which is exactly
  what "I can only assign one" looks like. It now catches and shows the
  database's message verbatim. Diagnosis of the underlying rejection is
  pending that message; nothing on the client limits the count.
- **Trainee "Start ▸" was broken before anyone reached it.** Direct updates
  on `assigned_workouts` are column-restricted to (status, draft, opened)
  since the status/postpone enforcement migrations, and `set_due_date()` is
  deliberately coach-only ("not your trainee") - so the trainee had NO
  permitted way to stamp the day they trained. New `start_session(uuid)`,
  SECURITY DEFINER, scoped to own engagement + still 'assigned' + today
  only (records what happened, never schedules). `startSession()` calls it.
**Step 4 DONE 2026-09-07 - day-based pieces retired (all under the
`WEEK_MODEL` flag; step 5 removes the day code paths and RPCs).**
- **Streak is weeks.** `serverStreak()` calls `refresh_my_week_streak`;
  the badge reads e.g. "3w" with a "3-week streak" tooltip. "At risk" is
  now: sessions still owed this week AND the week closes today or
  tomorrow (`weekRisk()`), on the badge, the calendar warning card, and
  the homepage card - which no longer offers rescheduling (the day was
  never fixed, so there is nothing to move; the action is to train).
- **Calendar days.** A day shows only sessions DONE on it. No red missed
  day (an unfinished session is still owed this week, or carried - not a
  missed day), no gold "rest day" (a day with nothing is just a day).
  Legend entries for both hidden.
- **Postponement hidden:** the trainee's Postpone button, the coach's
  "Modify the workout instead" (move/approve), and the homepage
  postpone-requests card. Tables/RPCs untouched until step 5.
- **BB built here, on the week model** (item BB): the streak burst picks
  its unit from the streak's length - under 3 weeks one square per day a
  session was done; 3 weeks to 3 months one square per completed week;
  beyond, one per month - and always ends with a dashed "current" square
  (today, or this week's done/target). Subtitle states unit and
  "start → today". `weekStreakSquares()` uses calendar rows already in
  memory and fetches light rows only when opened from the homepage.
Known, deferred to step 5: `shareStreakStory` still draws from the day
list; `computeStreak`/`streakDates` remain for the non-flag path.

**Step 5 DONE 2026-09-14 - deliberately measured.** The week model has
been the only live model since step 4 (`WEEK_MODEL=true`). What step 5
finished:
- Share image is unit-aware: "3 weeks in a row" / "12 training days in a
  row", and "3-week milestone" - it had been printing weeks as "days".
- Milestones (`renderHomeMilestone`) read completed weeks x 7 as a
  day-equivalent, so the existing tiers/labels stay honest and
  `milestone_ack` keeps its meaning. They had been reading the badge's
  mixed-unit count (a 7-week streak would have celebrated "7 days").
What step 5 did NOT do, on purpose: excise the day-model code paths and
drop the day RPCs (`refresh_my_streak`, `reschedule_for_streak`, the
postpone functions). They are dead behind the constant and harmless;
deleting a few hundred lines across ~30 conditionals while two testers
are on live data buys nothing users can see and risks a regression of
the kind AV was. Scheduled as its own cleanup item once the alpha's
calendar reports go quiet. Postponement tables stay for the same reason.

Superseded by AT, for the record: item W (three day states - the states
no longer exist), the day-streak items (streak_redefine/reschedule/
localdate), postponement items (request/decide/cancel/ack), rest days.

- **"Only one slot" - REAL CAUSE, and it was never a limit.** The screenshot
  showed a single "Session 1 + Assign" and no planned count: that is what
  renders when the agreed weekly number can't be found (`weekCap` null) -
  the fallback of one empty slot so a coach can at least start. The offers
  table originally stored the weekly number only as free text
  (`sessions_text`, "3 / week"); when `migrations_payment_ledger_v2` added
  the integer `workouts_per_week_cap` it never backfilled it, so every
  offer accepted before that migration has a null cap - and, consequence
  worth noting, the payment ledger's "agreed" denominator was null for
  those same engagements too. Fixed both ways: a one-line backfill parsing
  the leading integer (`migrations_offer_cap_backfill.sql`), and an
  `offerCap(o)` client fallback that parses `sessions_text` when the cap
  is null, used everywhere the cap is read. This also explains the
  earlier "2 planned, then 1" - same null, falling back to assigned-so-far.

---

## AS. Coach's "Trainees" tab also loads slowly - DONE 2026-08-20

Reported as the same slow-loading symptom as AR, on a different screen -
checked whether it was the same cause, and it wasn't, though it's the
same shape of bug. `renderTraineeHome` looks up each engagement's
counterpart profile by first checking `store.coaches()`, then falling
back to a direct profile lookup for anyone not found there. Trainees are
never in `coaches()` by definition, so for a coach viewing their
trainees, every single one of them fell through to that fallback - and
the fallback was a for-of loop doing one separate, sequential
`_sb.from("profiles")...single()` call per trainee, awaited in series,
before the screen could render anything. A coach with many trainees was
paying for that many full round trips back-to-back on every visit to
this tab.

This is the same N+1 shape already fixed once before, in
`renderCoachTrainees` under item S - a separate instance of it, in a
different function, that slipped through that earlier pass since nothing
connected the two at the time. Fixed the same way: batched into a single
`.in("id", missingIds)` query for whichever ids weren't already found via
`coaches()`, instead of one query per id.

---

## AR. Calendar month navigation sometimes hangs or fails with "statement timeout" - DONE 2026-08-20

Reported: clicking the calendar's month arrows sometimes does nothing, or
loads forever and then shows "Couldn't load the calendar - canceling
statement due to statement timeout" - a genuine Postgres-side timeout,
not a client display bug.

Traced to the actual cause rather than guessed at a workaround. The
month-prev/next buttons called `renderEngagement()` again in full on
every single click - re-fetching assigned workouts, pauses, logs, and
call proposals from scratch, every time, none of which depend on which
month is actually being viewed. The assigned-workouts query in particular
has no date-range filter at all - it's every workout ever assigned to
the engagement, unconditionally. For a long-running engagement this
grows without bound, so the exact same click that was instant on a fresh
goal keeps getting slower over months of accumulated history, until it
occasionally crosses the database's own statement timeout - matching the
intermittent, not-every-time nature of what was reported exactly.

Fixed by giving `renderEngagement` an optional `skipFetch` flag, passed
only by the two month-nav click handlers. With it set, the function skips
straight to re-rendering the calendar grid from whatever's already been
loaded into memory - the underlying data never depended on the visible
month, so nothing there needs to change between months anyway. Every
other call site (opening the engagement screen fresh) still fetches
normally and unconditionally, so nothing here trades correctness for
speed - it just stops re-fetching data a click never needed in the first
place.

**Worth knowing, not chased further right now:** the initial fetch itself
(on first opening the screen) still has no date-range bound - it's now
one fetch per screen-open instead of one per click, which should make
timeouts far rarer, but a coach with a very long-running trainee
relationship could still theoretically hit this on that first load.
Scoping the initial fetch to a bounded window would be a separate, larger
change - the streak calculation in particular may need history beyond
the visible month, so it isn't a simple date filter to bolt on without
checking what actually needs the full history versus just this month.

---

## AQ. Coach's Open goals tab: open goals first, sent offers second - DONE 2026-08-19

Investigated before assuming this was a simple reorder. First finding was
wrong and worth naming honestly: an initial code search for `renderMarket`
came back empty, which read as the whole screen being orphaned - reachable
via the bottom nav tab (already correctly wired, `data-go="market"`,
labeled "Open goals"), but with nothing populating its body and no render
function at all. Re-checked before reporting that conclusion, since the
scale of "unbuilt screen" versus "reorder two sections" are very different
tasks - a second, more careful search found `renderMarket` already fully
written a few hundred lines away. The first search result was a tool
glitch, not a real gap.

The actual function was already complete and working, just showing "Your
sent offers" before "Open goals" - the opposite of what was asked. Fixed
by restructuring into two independent, unconditional sections rather than
just swapping code order, since the old shape had two real bugs riding
along with the ordering: the "Open goals" header only ever got appended
INSIDE the sent-offers branch, so a coach with no sent-offer outcomes yet
saw no section label at all above the listing cards; and the old
early-return on zero open listings would have skipped the sent-offers
section entirely for a coach whose offers all belong to now-closed
listings. Both fixed as part of the same restructure.

---

## AP. Tapping a photo (check-in or profile) should expand to full view - DONE 2026-08-19

Checked before writing this down: no lightbox/zoom/fullscreen mechanism
exists anywhere in the app currently — confirmed via a direct search,
not assumed. Every photo the app shows is a fixed-size thumbnail with no
tap behavior at all, whether it's a weekly check-in photo or a profile
picture.

Worth noting for whoever builds this: profile pictures aren't one
one-off element — they're all filled through a shared `data-avatar`
hydration mechanism (`hydrateAvatars`-style, matching the existing
`hydrateVideos` pattern for rotation), already reused across several
screens (offer rows, coach profiles, presumably more). A fix built once
into that shared mechanism would cover every profile picture in the app
at once, rather than needing to be wired individually per screen.
Check-in photos are a separate display path (the measurements/timelapse
screen) and would need their own, similarly-shared tap handler, ideally
following the same visual treatment for consistency between the two.

Given the app has no existing full-screen photo viewer at all, this is
a real, if fairly contained, new UI pattern — not a small tweak to
something that already half-exists elsewhere.

**Built as planned above.** One shared `openPhotoLightbox(url)`/
`closePhotoLightbox()` pair — a centered, full-bleed overlay, deliberately
its own thing rather than a sheet variant, since a sheet stays anchored
to the bottom and a photo wants to be centered and as large as the
screen allows in both directions. Wired into `hydrateAvatars()` itself
(covers every profile picture in the app at once — offer rows, coach
profiles, anywhere else the attribute gets used going forward, with no
per-screen wiring needed) and separately into the check-in photo strip,
the only other place in the app using `data-photo` — confirmed via a
direct search before finishing, not assumed. Both only wire the tap
once a real photo has actually resolved; an initials-only fallback or a
missing photo has nothing to expand into. Dismisses on tap anywhere in
the overlay, including the photo itself — a simple tap-to-expand,
tap-to-dismiss pattern, not a pinch-zoom viewer, matching what was
actually asked for.

---

## AO. Check-in photos and exercise video quality — checked, then changed on request — DONE 2026-08-19

Asked whether the noticeably lower quality on both was intentional.
Traced both, found they were both deliberate but documented very
differently. Videos: capped at 1280x720, re-encoded through the
pose-overlay canvas at 1.6 Mbps, with an explicit comment already
justifying it ("~1.6 Mbps is ample for a short pose-overlay clip and
cuts upload size ~4x vs 6 Mbps") — these are short clips whose real job
is pose-detection accuracy, not visual showcase. Check-in photos: capped
at 1080px on the longer side and saved at 0.82 JPEG quality, with no
comment explaining why — read as a reasonable default rather than a
specifically reasoned choice, unlike the video setting.

Decision: keep the video policy exactly as it is, raise check-in photos
to maximum possible quality. Three changes, check-in capture only:
- `getUserMedia`'s width/height "ideal" raised from 1080/1440 to 4096/4096
  — still just a hint the browser negotiates down to whatever the actual
  camera supports, not a guarantee, but now asking for the device's own
  ceiling rather than an arbitrary target.
- The 1080px downscale cap in the capture canvas removed entirely, not
  just raised — captures now use the video stream's own native
  `videoWidth`/`videoHeight` directly. Removed rather than raised
  specifically because any fixed cap re-introduces the same tradeoff
  this request was about moving away from.
- JPEG quality raised from 0.82 to 1 (`toBlob`'s max).

Checked whether the file-picker fallback (when camera access fails or
isn't available) had its own separate resize logic that would need the
same change — it doesn't; that path has no dimension handling of its
own to update.

---

## AN. A trainee's calendar showed a DIFFERENT trainee's vacation — DONE 2026-08-19

Serious data-isolation bug, reported by a coach with two trainees: one
took a vacation, and the other trainee's calendar showed it too.

Traced to `isPausedOn()`, which checks a date against the entire
module-level `activePauses` array with no engagement awareness at all —
just a flat, unscoped list. `activePauses` itself is populated from
`my_active_pauses()`, which returns every active pause across ALL of
the calling user's engagements. For a trainee that's harmless — every
result is their own goal. For a coach with more than one trainee, it
returns pauses across entirely different people, and nothing filtered
that back down before the calendar rendered.

The function's own comment already explained the "any known range"
approximation clearly and correctly — but that reasoning was written
for a trainee's own multi-goal merged view (all the same person's
data), and never accounted for the coach-with-multiple-trainees case,
where the same array spans unrelated people entirely. A reasonable,
documented tradeoff in one context was a real privacy/correctness bug
in the other.

Fixed at the source rather than threading a new parameter through the
whole dependent chain (`dayState`, `dayComplete`, `dayMissedWorkout`,
the gold-connector checks, several more) — too large and risky a
refactor for what the bug actually needed. `loadActivePauses()` now
takes an optional engagement-id list and filters the RPC's result down
to just those before storing it; every downstream reader is unaffected
and automatically correct once the data itself is properly scoped.
The engagement screen's own call now passes exactly the engagement(s)
relevant to whichever screen is open (all of a trainee's own goals when
merged, or just the one engagement otherwise). The two other call sites
(app boot's streak-badge refresh, and the trainee's own "My Goals" list)
were checked and left passing no filter at all deliberately — both are
genuinely "all of one person's own data" already, never another
person's, so narrowing them would have fixed nothing and risked
breaking something that already worked.

---

## AM. Vacation-pause homepage notification: text fractured into a column one word wide — DONE 2026-08-19

Reported with a screenshot showing the "Resume" button apparently
consuming nearly the whole row, with the pause message wrapping one
word per line. Traced it to a real CSS specificity conflict, not a
sizing or text-length issue: `.vac-resume{width:auto;...}` and the
generic `.btn{width:100%;...}` are both single-class selectors, so
they carry equal specificity — and `.btn` is defined later in the
stylesheet (line 299 vs. `.vac-resume`'s 194), which means it won the
tie on source order alone, silently overriding the button's own
intended `width:auto`. The button was taking the whole row's width,
squeezing the text column (which does have `flex:1`) down to almost
nothing — that's the entire cause of the word-by-word wrapping, not a
message-length or font-size problem.

Fixed with a compound selector, `.btn.vac-resume`, which has higher
specificity than either single-class rule and wins outright regardless
of where either rule sits in the stylesheet — not just re-ordering the
two rules, which would have been fragile against a future edit moving
things around again. Checked every other `width:auto`/fixed-width rule
defined earlier in the stylesheet for the same trap; none of the others
are also classed with `.btn`, so this was an isolated case, not a
pattern needing further fixes elsewhere.

---

## AL. Interval Running: default library exercise + arbitrary segment builder — DONE 2026-08-18, everything, including audio cues, now done

Genuinely one of the largest single features this session. Asked one
clarifying question before building anything: for a "1km in 10 min"
segment, does the distance or the time actually end it? Confirmed
distance — time is a displayed pace target only, which meaningfully
simplified the data model (distance and "time+distance" collapse into
one mode, distinguished only by whether a target_seconds is also set).

**Part 1 (previous entry) covered the migration and the backward-
compatible data model. This part covers the actual builder UI a coach
uses to construct a sequence, replacing the old fixed walk/run/rounds
steppers entirely.**

New segment editor sheet, reusing the existing generic sheet mechanism
rather than building a new modal: a Structured/Free-run toggle at the
top; in Structured mode, a list of the item's current segments with
delete buttons, plus an add-a-segment sub-form (walk/run, time/distance,
the appropriate value inputs, and an optional pace-target toggle only
shown in distance mode); in Free-run mode, a single total-distance
input. `summarizeInterval()` gives the inline workout-builder row a
short, human-readable description of whatever's currently built, since
there's no longer room for the old three-stepper layout inline.

**Two real bugs caught and fixed in the same pass, before either
shipped:**
1. The sheet's "Add"/"Save" button is already reused across several
   existing flows (measurements, macro logging), each guarded by a flag
   checked at the top of one shared `addEventListener` handler — the
   established pattern here. Initially wired the interval editor's save
   action via a direct `.onclick=` assignment instead, which would have
   run *alongside* that existing listener forever after, not replaced
   it — meaning every later, completely unrelated "add exercises" click
   would have also silently re-run the interval save against a stale
   index. Fixed by following the same guard-flag convention already
   established for the other two flows, not inventing a new one.
2. That guard flag (`ivEdIdx`) needed resetting in every path that closes
   or reopens the shared sheet — including cancelling the interval editor
   without saving — or a stale value would incorrectly trigger the same
   bug the next time the button was used for something else entirely.
   Added to `closeSheet()` and `openSheet()` alongside the other two
   flags they already reset, matching what's already there.

**A second real schema gap found running the migration, not caught by
review.** First run failed on `exercises.kind` not existing at all — the
original interval-exercises migration from earlier this session had
apparently never actually been applied to the live database, meaning
the whole feature (including the version built before this one) may
never have worked in production. Fixed by running that migration first.
Second run then failed on `coach_id`'s NOT NULL constraint, which this
migration's whole premise — and the pre-existing `loadCoachExerciseLibrary()`
code it was written for — had assumed away without ever checking the
real schema. Revised to relax that constraint explicitly as its own
step, and made the policy-creation step drop-then-create rather than a
bare create, since it was genuinely unknown whether that part had
already succeeded before the insert failed separately.

**Editor refinements, 2026-08-19, from direct feedback:** up/down
reorder buttons on each segment row (previously delete-and-re-add was
the only way to fix an ordering mistake), and typed minutes+seconds
fields replacing the +/- steppers for duration and pace-target — reaching
an arbitrary value like 1:47 by clicking 15-second increments was slow.
First typed number input anywhere in this app; confirmed the existing
`.field input` CSS already covers `type=number` with no exclusion, so no
new styling was needed.

**DONE, 2026-08-18, part 3 — the tracker screen itself.** Extracted a
shared `advanceToNextSegment()`, called from both completion paths: a
time segment ending in the existing per-second tick, or a distance
segment (including the single "segment" that represents the whole
free-run mode) ending in the GPS callback once its target is reached.
A pace target on a distance segment is confirmed display-only, per the
clarifying question asked before any of this was built — shown as a
goal, never triggers completion itself.

Display branches on the current segment's mode: a time segment still
counts down as before; a distance segment shows elapsed time plus a
progress readout (covered/target) instead of a countdown, since there's
nothing to count down to; free-run mode drops the segment/round concept
entirely and shows total progress toward the one distance goal, with an
optional self-toggle ("Mark as Walking"/"Mark as Running") purely for
the trainee's own record — it doesn't affect completion, which is
distance-only. The summary screen and saved result both branch the same
way, including a separate run/walk time split specifically for free-run
results, and the review screen's own display was checked and needed no
change, since it only ever reads the unchanged top-level totals, never
the per-segment shape directly.

**All three parts of this feature are now complete**: the shared library
exercise, the full segment builder, and tracker execution across every
mode (time, distance, distance-with-pace-target, and free-run). Only
the audio-cues addition below remains open.

**Added to scope, 2026-08-18: audio cues on interval changes, for
headphones users.** Currently the only transition cue at all is a
best-effort vibration (`navigator.vibrate(300)`), silent and easy to
miss mid-run, especially for anyone running with headphones in rather
than watching the screen. Wants a spoken or tonal announcement
specifically when a segment changes — "switching to run", or similar —
not just at the very end of the whole exercise. **BUILT 2026-08-19.** Uses the standard Web Speech API (SpeechSynthesisUtterance) for a spoken announcement rather than a generic tone, since the request was specifically for an ANNOUNCEMENT of what changed, not just a signal that something did. Speaks Walk/Run on each transition and Workout complete at the end, with a distinct longer vibration pattern for the finish so it doesn't feel identical to a mid-workout transition. Vibration kept as a redundant complement, not replaced - speech synthesis being unavailable or inaudible (silent mode, unsupported browser) still leaves the original cue working on its own. Cancels any still-speaking prior announcement before starting a new one, so a fast segment doesn't queue announcements up behind each other.

**A real open question, deliberately deferred rather than chased now:**
asked whether browser autoplay policy or iOS silent mode could silently
block these announcements. Honest answer given: probably not — the
"Start" tap that begins the exercise is itself the genuine user gesture
most autoplay policies require, and speech synthesis specifically tends
to be less strictly gated than `<audio>`/`<video>` autoplay — but this
session already found one real case (the voice-over meter) where audio
that should have worked was silently swallowed by a suspended
`AudioContext`, so "probably fine in theory" isn't the same as
confirmed. **Decision: not worth chasing further right now** — once the
native app wrapper (already logged as an open option under item AD)
becomes the primary way to use FormTrace, native contexts don't carry
the same browser-specific autoplay/silent-mode quirks a web tab does,
which may make this whole question moot on its own. Revisit only if it
turns out to still matter once that decision is made, rather than
building a fallback for a browser constraint that might not need one.

---

## AK. Engagement fab (Complete goal, etc.) floats over scrolling content — DONE 2026-08-18

Reported specifically for the coach's "Goal complete" button, but the
underlying bug is shared across every state this same fab-row shows —
the trainee's own "Mark goal complete", and the post-completion "Rate
your coach/trainee" prompt all use the identical element. Checked before
assuming this was new: a near-identical fix was already made once, for
vacation's "Pause all" control — moved from a floating overlay to
ordinary in-flow content — but that fix was never extended to this fab,
despite a comment nearby that read as if it had been.

`#eng-fab-row` is `position:absolute; bottom:0` via the shared `.fab-row`
class — also used by `#coach-fab-row`, a genuinely floating "create"
button elsewhere that should stay fixed, so the class itself couldn't be
changed globally. Re-parented `#eng-fab-row` into the scrollable body,
after every other section, with its positioning overridden inline
(inline wins over the shared class without needing `!important`) — it's
now ordinary content, only visible once someone has actually scrolled
all the way down, not hovering permanently over everything else. Applies
uniformly to all three states this fab shows, not just the one reported.

**A real bug caught before it shipped, not after:** the very next line
in `renderEngagement()` sets `body.innerHTML` to a loading spinner on
every render — which destroys all child nodes, including the fab-row
itself once a prior render has already moved it inside that body. Left
as-is, every render after the first would have silently broken with a
null `#eng-fab-row` reference. Fixed by moving the fab-row back out to
its original static parent first, every time, before the body gets
cleared — checked for and caught during the same pass, not discovered
by testing afterward.

---

## AJ. Postponement requests should land on a coach's homepage — DONE 2026-08-18

Checked the existing system before building anything, rather than
assuming it didn't exist — it did, partially. A trainee's postpone
request was already visible to the coach in exactly one place: buried as
a single line inside the general activity feed (`renderCoachTrainees`'s
news section), sharing the same "missed workout" icon category as an
actual missed workout — genuinely easy to miss, not a dedicated,
actionable notification. The actual approve/decline UI already existed
too (`openCoachModify`'s sheet, calling the existing `decide_postpone`
RPC), just with no direct path TO it from the homepage — a coach would
need to already know which specific workout had a pending request and
navigate there themselves.

Built `renderHomePostponeRequests`, following the same batched-fetch
pattern already established for `renderHomeReviewDue` (one parallel
fetch per engagement plus a single batched profiles query, not N+1).
Jumps straight to the real approve/decline sheet in one tap — navigates
to the correct engagement first, since that sheet relies on the same
context being set that normal navigation would set, then opens the
specific request. If several are pending across different trainees, the
notification names all of them but the tap leads to the first — a
genuine, small tradeoff of "one notification, one action," not
something worth a more complex multi-target tap for.

---

## W. Trainee calendar: three different "done" states currently look identical — DONE 2026-08-18

Two related asks, both about the gold "complete day" star on the
trainee's own calendar — checked the actual rendering logic before
writing either down, since both are real conflations, not cosmetic
nitpicks.

**1. A reviewed-but-unopened day looks exactly like one the trainee has
already seen.** Wanted: the existing glisten shine (already used
elsewhere — the pending-offer flash, the new-goal CTA) on a gold day
where the coach's review hasn't been opened yet.

**First checked whether "has the trainee seen this review" exists
anywhere — concluded no, started building a new `reviews.trainee_seen_at`
column and a `mark_review_seen()` function. Wrong: it already exists.**
`assigned_workouts.opened` already does double duty — before review it
means "the trainee has opened this workout," and `mark_reviewed()` (the
server function a coach's submission calls) already does
`set status='reviewed', opened=false` in the same atomic update,
specifically so `opened` means "seen this review" from that point on.
`openReview()` already sets it back to `true` the moment a trainee views
their own review, read-only. Caught this by tracing the actual code
before shipping the new migration — deleted it, reverted the batch-fetch
it needed, no schema change was ever necessary.

**The real gap wasn't missing data, it was the frontend not using data it
already had — plus a genuine CSS bug once traced further.** The glisten
trigger (`attnNew`) already checks `reviewed && !opened` and was already
being applied to the cell's class list. What actually suppressed the
effect: `.cal-gold` is declared in the stylesheet AFTER `.cal-glisten`,
and both set `box-shadow` at equal specificity — gold's silently won the
cascade, so the lime attention-ring that makes glisten recognizable
everywhere else in the app was being visually erased on a gold day
specifically, even though the class was present and correct. Fixed with
a `.cal-gold.cal-glisten` combined selector that wins the ring back.

**2. A pure rest day and an actual completed-workout day currently render
identically — both get the same gold star.** Checked why: `dayComplete()`
returns true whenever a day isn't "missed," and a day with literally
nothing assigned trivially isn't missed. The gold-star cell-coloring logic
built for the streak feature never distinguished "did a workout and
finished it" from "there was nothing scheduled" — both were always meant
to not-break a streak, which is correct for the NUMBER, but conflates two
very different days visually. Asked for: same gold family, visually
distinct — not a different color scheme, a different treatment within it.

**Put together, there are actually (at least) three states colliding into
one visual right now, not two:**
- Workout day, reviewed, already seen — the fully-resolved case.
- Workout day, reviewed, NOT yet seen — needs the glisten.
- Pure rest day, nothing assigned — needs its own gold-family look,
  distinct from an actual completed workout.

**A fourth, adjacent case, resolved the same way rather than left open:**
a workout that's submitted but not yet reviewed by the coach at all also
currently reads as a plain gold star under the same logic, identical to a
fully-resolved day. **DECIDED: also visually different, same theme** —
the same principle extended to this case too, rather than leaving it as
an unremarkable gold star indistinguishable from a day that's genuinely
fully resolved.

**Four states now, not three, all needing their own look within the same
gold family:**
1. Workout day, reviewed, already seen by the trainee — fully resolved.
2. Workout day, reviewed, NOT yet seen — needs the glisten.
3. Workout day, submitted, not yet reviewed by the coach — awaiting them.
4. Pure rest day, nothing assigned at all — nothing to distinguish from
   an actual completed workout.

**DONE 2026-08-11 — all four built, no schema change, no new RPC.** State
1 unchanged (`cal-gold`, ★). State 2 is the `.cal-gold.cal-glisten` fix
above. States 3 (`cal-gold-wait`, muted fill, ⏳ badge) and 4
(`cal-gold-rest`, outline only, no fill, no badge) are new CSS variants,
selected in JS purely from `wl` — already-loaded data, no extra fetch —
since within a "complete" day, `wl` can only ever contain
`submitted`/`reviewed` items, never `assigned` (the existing missed/
complete logic already rules that out), making the four-way split
exhaustive and safe. The gold connector chain excludes rest days
specifically: a solid gold bar sprouting from an outlined cell would read
as a rendering glitch, not a deliberate design.

---

## X. Voice-over videos should adopt rotation corrections - DONE 2026-08-11 (see body below - heading was never updated to match)

If a clip is badly oriented and someone corrects it (the existing
per-path rotation fix, "one correction propagates everywhere the clip
appears"), the voice-over recorder and player should show it corrected
too — right now they don't.

**Confirmed, not assumed.** Rotation correction only ever gets applied
through `hydrateVideos()`, triggered by a `data-video` attribute that
looks up the saved rotation for that storage path and applies a CSS
transform. Checked both video elements this feature uses — the one shown
DURING recording (`#vo-vid`) and the one shown during preview/playback
(`buildSyncPlayer()`'s `<video>`) — and neither uses that attribute or
goes through that pipeline at all. Both set `src` directly on a bare
`<video>` tag. So a clip that displays correctly everywhere else in the
app — My Goals, the review screen, the trainee's own workout view — would
still show sideways specifically inside this one feature, since it never
asks whether a correction exists in the first place.

Fix is mechanical, not a design question: give both video elements the
same `data-video` treatment (or call the same rotation-lookup/transform
logic `hydrateVideos()` already has) rather than constructing them as
plain, rotation-unaware tags.

**DONE 2026-08-11.** Built as its own standalone helper
(`applyRotationToBox`/`wireRotation`) rather than refactoring
`hydrateVideos()`'s existing, already-working logic — same aspect-ratio-
swap math, kept separate to avoid any risk of touching stable code for
an unrelated feature. Wired into both places: `#vo-vid` (shown while
recording) and `buildSyncPlayer()`'s video, which needed a new
`videoPath` parameter threaded through both of its call sites so it has
something to look the rotation up by — it previously only ever received
already-resolved URLs, never the raw storage path a rotation is keyed on.
An unrotated clip is left completely untouched (the lookup returns
nothing, layout code never runs), so this only ever changes anything for
a clip that actually needed correcting.

---

## Y. Voice-over: extra time to wrap up after the clip ends - DONE (verified 2026-08-19: manual Stop-recording button already exists - recordBtn toggles onclick to stopRecording - and buildSyncPlayer already keys pause off audio's own ended event, not video's, exactly matching the approach just chosen)

Recording currently stops the instant the clip finishes playing
(`vid.addEventListener("ended", stopRecording)`), cutting the coach off
mid-sentence if they're still narrating when the video reaches its last
frame. Requested: pause on that last frame and give the coach room to
finish talking before recording actually stops.

**One part of this may already happen for free.** Standard video
behavior: a clip that finishes without looping just stops advancing and
sits on its last frame — it doesn't go black or reset. If that's already
true here (needs confirming, not assumed), the visual half of this
request may need no work at all; what's missing is purely the timing —
recording stops immediately, before any "extra time" exists to use.

**A real design choice, not decided here: a timed buffer, or a manual
"I'm done" button?** A fixed few-second grace period (say, 3–5 seconds)
is simple but is a guess at how long any given coach needs to wrap up —
too short for someone genuinely finishing a thought, wasted dead air for
someone who was already done. A manual stop control removes the guessing
entirely: the video freezes on its last frame, recording keeps running,
and the coach taps "Finish" whenever they're actually done, however long
that takes.

**Playback has a real technical consequence worth flagging now, before
this is built, since it affects a piece that already exists.** Once a
recording can run longer than its clip, video and audio have different
durations by design — the sync player's own correction logic currently
assumes they're close to equal, nudging the video's position to match the
audio's every time they drift. If the video reaches ITS end (duration
maxed) while the audio still has extra seconds left, that logic would try
to push `currentTime` past what the video actually has — and more
seriously, `buildSyncPlayer()`'s shared pause handler is wired to the
VIDEO's own `ended` event, which would fire early and cut the AUDIO off
too, silencing exactly the extra commentary this feature exists to
capture. Whatever gets built here needs the pause logic to key off
whichever track is actually longer, not just the video's own end.

**DECIDED and DONE 2026-08-11: manual stop.** Turned out simpler than
either option first described — a Stop button already sits on screen for
the whole recording; the actual bug was the clip's own end silently
overriding it. Fix was removing that override: the video's `ended` event
no longer calls `stopRecording()`, it just updates the status text to
tell the coach the clip's done and they can keep talking. The last-frame
freeze needed no extra code — that's just how a video without `loop`
already behaves.

**The playback fix flagged above was built alongside this, not
separately** — shipping manual stop without it would have meant the
extra commentary got silently cut on playback the moment anyone actually
listened to it, which would have defeated the feature entirely.
`buildSyncPlayer()`'s video `ended` listener no longer calls the shared
pause; only the audio's own end does now, since audio can only be equal
to or longer than video going forward, never shorter. The periodic
drift-correction loop also stops trying to nudge the video's position
once it's finished, rather than repeatedly attempting a no-op seek past
its own duration every 800ms for the rest of playback.

---

## Z. "Increase reps" / "Increase weight" reminder buttons on review — DONE 2026-08-11

While reviewing a set, the coach gets two buttons — "Increase reps" and
"Increase weight." Tapping either means the trainee sees a reminder to do
that, shown the next time they perform the same exercise.

**Checked before logging this — it hooks directly into a mechanism that
already exists, not something new.** `loadPrevSeries()` already reads a
coach's per-set comment from the previous review
(`rev.per_set[].comment`) into `prevSeries.notes[exerciseName]`, shown to
the trainee as a pre-set note before their next attempt — the exact same
placement already used for the personal-best "can you beat it?" note.
`reviews.per_set` is the same flexible jsonb blob tags and comments
already live in (confirmed by item U — no schema change was needed
there either), so a new `directive` key alongside the existing `label`/
`comment`/`voiceover_path` fields is the natural fit, read into a new
`prevSeries.directives[exerciseName]` map the same way notes already are.

**Proceeded with stated defaults on both open questions, since neither
was answered before this was picked up:**
1. **Plain nudge, not a specific target.** Matches the literal ask —
   just "increase," no number. A coach wanting an exact figure still has
   the existing free-text comment for that.
2. **Its own distinct look, not folded into the coach's amber note.**
   Violet — already an established accent colour in this app (macros,
   weight) — distinct from lime (tags), amber (ordinary comment), and
   gold (personal best). An instruction reads differently from an
   achievement or a plain note.

Buttons are independently toggleable (a coach can flag both reps and
weight on the same set), stored as `directives: string[]` alongside the
existing tags/comment on the same `reviews.per_set` entry. No schema
change needed — same reasoning as item U's persistence.

---

## AA. Voice-over preview: no sound, and no way to visually confirm it recorded - MITIGATED 2026-09-14 (peak warning added; earlier fixes confirmed present)

**Revisited 2026-09-14 - the entry above was stale.** Checked the current
code before touching anything: a later session had already (a) added the
requested live level meter during recording, (b) added a playback meter
that routes the preview through Web Audio with the context resumed before
play (which also forces speaker routing on iOS), and (c) releases the mic
stream in `recorder.onstop` BEFORE the preview builds - candidate 1
(capture holding the audio session in earpiece mode) was already closed.
What remained was candidate 2, a genuinely near-silent capture the coach
only discovers by ear. Done: the recording meter now remembers the peak
level seen while recording, and if the whole take stayed below a low
threshold the preview says so plainly in amber ("The mic barely picked
anything up while you recorded ... check the mic selection ... and
re-record") instead of "Recording finished." As mitigated as it can be
without a device that reproduces it; if a tester still hears nothing WITH
the meter moving, that is a new, narrower report.

Reported by the coach: previewing a just-recorded voice-over produces no
audible sound. Requested fix: an obvious volume meter during preview, so
whether the voice was actually captured can be confirmed by eye rather
than by ear alone.

**Checked the actual preview code before logging this.** `showPreview()`
(inside `openVoiceoverRecorder`) creates a fresh blob URL from the
just-recorded audio and hands it to `buildSyncPlayer()`, which builds a
real `<audio src="...">` element and calls `.play()` on it directly from
a button tap — a genuine user gesture, so browser autoplay restrictions
shouldn't be blocking it. Nothing in this code path explicitly mutes or
zeroes the audio element's volume. On paper it should produce sound; not
reproducible without a device to test on, so the actual cause isn't
confirmed here, only narrowed down.

**Candidates worth checking first, in rough likelihood order:**
1. **Mobile audio-session routing.** A real, well-known quirk on both
   iOS and Android web views: recording through `getUserMedia` can leave
   the browser's audio output routed strangely afterward (e.g. through
   the earpiece rather than the main speaker) until something explicitly
   resets it for playback. Would produce exactly this symptom — a
   correctly-built player that's technically playing but inaudible.
2. **Genuinely silent capture.** The recording settings
   (`echoCancellation`, `noiseSuppression`, `autoGainControl`, all on)
   are reasonable defaults but can occasionally over-suppress a quiet or
   poorly-positioned mic to the point of near-silence, especially
   combined with a device where the mic permission was granted but the
   OS-level input is muted or misrouted.
3. Less likely, but real: a MediaRecorder codec (`audio/webm;codecs=opus`
   preferred, falling back to `audio/webm`/`audio/mp4`) that recorded
   fine but the specific device's `<audio>` element can't decode cleanly.

**The requested volume meter is the right diagnostic regardless of which
of these turns out to be true**, and is concretely buildable: a Web
Audio API `AnalyserNode` can tap either the live mic stream while
recording (catching a dead mic in the moment, before the coach even
finishes) or the recorded blob during preview via a
`MediaElementAudioSourceNode` on the `<audio>` element (confirming the
played-back level, which is specifically what was asked for — visual
proof during preview, not just during capture). Worth building both: a
live meter while recording would have caught this before the coach ever
got to preview at all.

**DONE 2026-08-11 — both meters built, as recommended above.** A live
meter shows during recording, reading the raw mic stream via an
`AnalyserNode` — deliberately wired as a dead end (never connected to
`audioCtx.destination`), so the coach's own voice is never fed back
through their speakers while they're talking. A second meter reacts to
the ACTUAL played-back audio in `buildSyncPlayer()` — the shared player
used both for the coach's own preview and anyone viewing a saved
voice-over afterward — so it's visible everywhere this feature is used,
not just the one screen that was reported.

**The real risk in building this, handled deliberately:**
`createMediaElementSource()` reroutes an `<audio>` element's output
through the Web Audio graph — connecting the analyser as a dead end (the
correct approach for the LIVE mic case) would have silenced the played-
back audio entirely, adding a second, worse silence bug on top of the one
being diagnosed. Wired in-line instead — source → analyser → destination
— so the meter reads the signal without ever being able to cut it off.

**Still true, not resolved by building the meter:** the underlying cause
of the original "no sound" report is not confirmed. The three candidates
above are still just candidates. What this actually gives is the tool to
tell them apart — if the coach records again and the live meter never
moves, the mic itself is dead or misrouted (candidates 2/3); if the meter
moves fine live but the PREVIEW meter stays flat, the issue is specific
to played-back audio (candidate 1, the mobile routing quirk). Worth
retesting with the meters in place before assuming this is closed.

**Reported still not working after the meter fix — added a mic-check
step BEFORE recording, 2026-08-11.** The meter told us whether audio was
present; it couldn't fix a wrong device being selected in the first
place. New pre-recording step: input device selector, the live meter
(reused, now shown here instead of only during recording), an output
device selector, and a "play test sound" button — all before the actual
"Start recording" button becomes reachable. The stream acquired during
this check is the SAME stream reused for actual recording, not
re-requested — this is what guarantees the device confirmed working in
the check is the one that's actually recorded from, rather than the
browser silently defaulting to something else a second time.

**Output device selection has a real, unavoidable platform gap:**
`setSinkId()` is Chrome/Edge/Android-Chrome only — genuinely absent on
Safari and iOS. Detected at runtime, not assumed; the speaker dropdown
hides itself and says so plainly on a device where it can't work, rather
than offering a control that silently does nothing. Given voice-over
recording happens on a phone, an iPhone user will only ever get the mic
selector and test tone (still useful — confirms sound plays at all) —
worth knowing before expecting the output picker to be the fix on iOS
specifically.

**A gap caught before shipping, not after:** the mic-check step acquires
a live microphone stream much earlier than recording used to — as soon as
the sheet opens, not only once "Start recording" is tapped. `closeSheet()`
only knows to release a stream it can see in a shared tracking variable,
which was previously only set once actual recording began. Left as
written, backing out during the check step (the X button, tapping
outside) would have left the microphone running invisibly. Fixed by
tracking the stream from the moment it's acquired, not from the moment
recording starts.

**Root cause confirmed 2026-08-11 — and it's genuinely different from any
of the three original candidates.** The mic-check step itself gave the
decisive evidence: the live input meter moved correctly (mic input was
never the problem), but the OUTPUT test tone was silent — a freshly
synthesised tone, unrelated to MediaRecorder, codecs, or any recorded
blob. That ruled out all three original candidates and pointed at
something more fundamental: an `AudioContext` never being explicitly
resumed. Mobile browsers can create a new `AudioContext` in a `suspended`
state even inside a genuine click handler, despite the spec saying it
should start running on a user gesture — plenty of engines don't honour
that reliably. Anything scheduled on a suspended context plays completely
silently, with no error anywhere.

Fixed in both places that create an `AudioContext`: the test-tone handler,
and — more importantly — `buildSyncPlayer()`'s playback meter, which
routes the ENTIRE voice-over audio element through the same context via
`createMediaElementSource`. **Worth being honest about:** it's genuinely
plausible the playback meter itself, added to diagnose this, was
accidentally the proximate cause of the silence persisting — before that
meter existed, the audio element played directly with no Web Audio graph
involved at all, so a suspended context couldn't have silenced it that
way. Whether that's the FULL story or the original report had some other
contributing cause too isn't fully certain, but the confirmed, reproduced
mechanism is fixed either way.

---

## AB. Graphical and aesthetic improvements — DONE 2026-08-18 (see the full theme-refresh entries below)

Logged as-is — genuinely open-ended, not a specific feature to size.
Nothing wrong identified, nothing broken; just a category to come back to
with concrete direction (which screens, what feels off, what the bar is)
whenever that's ready to give. Not starting from a blank slate: the app
already has an established dark-UI visual language (lime/amber/violet
accents, the gold streak-chain styling, the calm blue treatment vacation
mode got instead of urgent red) that any future pass should stay
consistent with rather than introduce a second style alongside.

**DONE, 2026-08-18 — full theme refresh, worked out through an extended
interview rather than guessed at, then built across three parts.**

Decisions locked in during the interview: pill-shaped buttons and badges,
moderately-rounded cards (the existing 18px already qualified — no change
needed there), minimal/quiet motion only, flat glow-free bar charts
against glowing smooth-curve line charts, and a full calendar rework.

**Primary accent moved from lime (#C8FF3D) to a warm yellow (#F0D231/
#FBE577)** — chosen from a set of colorblind-safe candidates specifically
to avoid colliding with the calendar's gold, while staying distinguishable
from blue/red/violet elsewhere. Colorblind mode's own teal override was
deliberately left untouched — a dedicated accessibility path, not
something that should shift in lockstep with the general default.
Introduced `--lime-light` as a real theme variable so the new gradient
button fill still correctly reaches colorblind mode. Found and bulk-fixed
33 hardcoded `rgba(200,255,61,...)`/`#C8FF3D` references scattered across
badges, chips, and animations that would not have picked up the new
color via the variable alone.

**A real near-miss caught mid-build:** glisten (the "look at this" shine
used for unseen reviews, pending offers, the new-goal CTA) was hardcoded
to `var(--lime)` — meaning it silently inherited the new warm yellow the
moment the accent changed, quietly losing its own long-established
lime-green identity. Introduced a dedicated `--attn` variable, kept at
the historic lime-green (and the colorblind-safe teal in that mode), and
repointed every glisten-related rule to it — buttons, role cards, the
home-nav tab, the pending-offer flash, and both calendar glisten
selectors.

**Buttons**: pill radius, gradient fill, subtle glow — replacing the old
flat single-color fill with no shadow at all. Secondary/ghost buttons
stay quiet at rest and get a subtle border+glow specifically on press,
so a tap still gets a moment of feedback without the accent competing
with primary everywhere.

**Charts**: both existing line charts (weight trend, body measurements)
smoothed with a shared Catmull-Rom-to-Bezier helper, plus a gradient area
fill and soft glow — checked and deliberately did NOT override an
existing "straight segments only, no interpolation implied" data-honesty
principle in spirit: the curve still passes exactly through every real
point rather than freely curving past what was actually measured. Bar
charts (macros) confirmed already flat and glow-free, left untouched.

**Follow-up fixes, 2026-08-18, both from direct testing feedback:**
- **A third weight chart, missed entirely in the original pass.** The
  homepage sparkline and the measurements chart were both found and
  updated, but a third, much more elaborate weight chart inside
  `renderDashboard()` — the one actually shown on the Training tab, with
  value-pill labels, gridlines, and a whole separate goal-progress-band
  overlay — was missed. Same Catmull-Rom smoothing, gradient fill, and
  glow applied, built carefully around the existing goal-band comparison
  logic rather than disturbing it.
- **Colorblind mode's own accent reversed back to yellow, on request** —
  the earlier decision to leave it as its own teal was deliberate at the
  time but wasn't what was wanted once seen in practice. Uses the actual
  Wong-palette yellow (#F0E442), not the same hex as the regular-mode
  warm yellow, since this is a genuine accessibility palette rather than
  a general look. `--attn` (glisten) stays teal in this mode regardless —
  it has to read as distinct from whatever the primary accent is, in
  every mode, or an unseen-review glow would be invisible against a
  yellow button, the same class of problem already caught once this
  session.
- **A genuine pre-existing logic bug, not related to the theme work
  itself — just surfaced because the visual changes prompted a closer
  look.** The weight chart's delta ("+3.7 kg") was computed as the last
  bucket minus the very first one, always — correct for week/day mode,
  wrong specifically in goal mode, where the chart deliberately shows a
  week of pre-goal context before the goal's own start ("week before
  shown unshaded"). The first bucket there is that context point, not the
  weight on the day the goal actually began, so the delta silently
  measured from the wrong moment — exactly the reported symptom, sign
  flip included, since the pre-goal week can run in the opposite
  direction from the goal itself. The correct reference point already
  existed elsewhere in the same function, for the comparison line drawn
  on the chart — computed once, earlier, and reused for both rather than
  duplicated.
- **Macro bar chart refined — corners and colors both, per direct
  feedback.** Top-segment rounding increased from 3px to 6px, kept modest
  since a large radius on a narrow bar segment starts to look like a
  pill, which isn't the intent for this chart. Colors refined toward
  less saturated, more cohesive tones — same hue family (red=protein,
  green=carbs, amber=fat) kept for anyone who's already learned the
  association, just less basic/neon. Fat shifted slightly more orange
  than before, deliberately away from the new primary accent's own
  yellow, so the two don't read as the same hue in different contexts.
  Left the underlying pattern-fill system (dot texture for protein,
  stripe for fat) untouched — that's a distinguishability mechanism,
  not something the color refresh should risk disturbing.

**Calendar, the largest single piece**: gold's achievement-day color was
never actually broken in the real app (only in my own mockup previews,
which briefly and mistakenly substituted lime) — genuinely new here is
gold-wait becoming a darker/muted gold rather than a translucent tint,
gold-rest becoming a filled gold (previously outline-only) with a sleep
badge, paused becoming white with an airplane instead of blue with a
beach chair, and the "macros logged today" diagonal-split triangle
switching from violet to an antique-bronze gold variation so it stays
within the gold family rather than introducing a fourth unrelated hue.
The diagonal split itself, and its exact orientation, already existed in
the real code (`.cal-split`, `.tri-top`/`.tri-bot`) — confirmed matching
what was approved in the mockups before touching anything. One thing
deliberately left alone rather than guessed at: the bottom triangle's
existing solid-color fill for an ordinary to-do day (lime/blue/amber by
status) was untouched, even though my own quick mockup showed it empty —
that mockup was a simplification for demonstrating the top triangle
specifically, not an explicit request to remove an existing, still-useful
signal from every to-do day generally. Legend swatches updated to match
every change above.

---

## AC. Latency optimization — trainee homepage DONE 2026-08-11

Logged as-is. Some of this ground is already covered — item S found and
fixed two real bottlenecks on the coach homepage (four notification
loaders running in series instead of parallel, and an N+1 profile query
per trainee) — so there's a working pattern and a precedent for how this
kind of audit gets done here.

**One concrete, already-identified candidate for next time this is
picked up:** the trainee's own homepage (`renderHome()`'s non-coach
branch) has the identical shape of problem — ten separate card renders
(today's workout, milestone, streak-risk, vacation, reviews, postpone,
macro, macro-gaps, check-in, measurements) awaited one after another
rather than run together. Flagged when item S shipped, deliberately left
untouched since only the coach side was asked for at the time.

**Built — but checked for a real hazard first, not just copy-pasted the
coach-side fix.** The coach side's four cards were safe to blindly
parallelize because they were genuinely independent. The trainee side
isn't quite that simple: `renderHomeMilestone` sets a shared
`milestoneShowing` flag that other cards read to enforce the one-high-
priority-notification rule, and blindly running everything at once risks
a card reading that flag before milestone has actually set it. Checked
every one of the ten calls for a reference to that flag rather than
assume independence — exactly two read it (`renderHomeStreakRisk`,
`renderHomeCheckin`); the other eight don't touch it at all.

Built as two phases: milestone runs alongside `renderHomeToday` first
(the two don't depend on each other), then the remaining eight run
together once milestone has genuinely finished and the flag is settled.
Cuts ten sequential round trips down to roughly two — one for whichever
of the first pair is slower, one for whichever of the remaining eight is
slowest — while the ordering the priority system actually needs stays
intact.

---

## AD. Make the app downloadable and installable — DONE 2026-08-11 (installability only)

Logged as-is — this is PWA support (installable to a home screen,
launches like a native app), and checked before writing this down: there
is currently no web manifest and no service worker anywhere in the app.
Confirmed this directly while investigating an unrelated bug earlier —
so this is a real, clean gap, not something partially there already.

**Worth flagging honestly rather than sizing this as small:** the
manifest and "Add to Home Screen" piece is genuinely straightforward. A
FULL offline-capable service worker is a much bigger, riskier undertaking
for an app like this specifically — nearly everything here is a live
Supabase query (assigned workouts, streaks, offers, payment cycles), and
a naive cache-everything service worker risks serving stale data for
exactly the things that most need to be current (has this been reviewed
yet, is this goal still active, did the coach just decline). If this is
picked up, "installable" and "works offline" should probably be treated
as two separate decisions, not one — the first is cheap and safe, the
second needs real design thought about what's safe to cache and what
never should be.

**Built exactly that split, deliberately not the offline piece.**
`manifest.json` (name, icons, standalone display, dark theme colour) plus
`sw.js` — a service worker that exists purely to satisfy install criteria
some platforms check for, with a `fetch` handler that's a pure pass-
through to the network. No caching at all; every request behaves exactly
as if the service worker didn't exist. `apple-mobile-web-app-*` meta tags
extended (one, `-capable`, already existed) so a saved iOS icon launches
full-screen with a dark status bar and the right home-screen label.

**The SVG-only icon gap turned out to be a real functional bug, not just
a cosmetic shortfall — found when Android Chrome only offered "Create
shortcut," never "Install app."** Chrome's actual installability check is
stricter than the general manifest spec: it wants real PNG icons at
specific sizes (192×192, 512×512), and a spec-valid SVG-only icon set
doesn't reliably satisfy it. Without a qualifying icon, Chrome falls back
to the plain bookmark-shortcut option instead of the real, standalone-app
install flow — which is the actual difference between a genuine PWA
install and just a home-screen link to the page.

**Fixed properly, not worked around.** No AI image-generation tool was
available, but Windows ships with .NET's drawing library, which is
enough to render real PNGs directly — no new software needed. Generated
`icon-192.png`, `icon-512.png`, and a 180px `apple-touch-icon.png`
locally via PowerShell driving `System.Drawing`, same dark-and-lime "FT"
mark as the SVG, then verified by actually viewing the rendered image
before wiring it in rather than trusting the "file written" confirmation
alone. Manifest now lists the PNGs first (what Chrome's check actually
needs) with the SVG kept as a scalable fallback entry alongside them.

**REGRESSION REPORTED, 2026-08-17 — a real contradiction, not yet
reconciled.** Reported as still not actually working, despite the above
and despite "Install app" having been confirmed appearing correctly on
Android Chrome with real icons earlier this session. Genuinely
unconfirmed whether this means: install still isn't offered at all,
install works but the installed app itself is broken somehow, or
something else entirely. Not investigated further per an explicit pause
— worth real priority whenever work resumes here, since it underlies why
item AE/F was also paused (NFC's browser-support story is complicated
enough without an unreliable PWA install on top of it).

**Concrete symptom reported: Chrome only offers a shortcut/bookmark, not
a real install.** Verified everything server-side is correct — manifest
served with the right content-type, valid JSON, service worker correctly
registered — so this isn't a deployment or file problem. Two remaining,
well-documented Chrome behaviors likely explain it, neither verifiable
remotely: Chrome's own engagement heuristic (it withholds the real
install option until it judges the user has visited enough — an
anti-spam measure), or stale cached installability state from visiting
this exact page before the manifest/service worker existed.

**BUILT 2026-08-17 — an explicit in-app install control, Settings.**
Rather than only relying on Chrome's own menu (opaque about why it's
withholding the option), this captures `beforeinstallprompt` globally the
moment the browser fires it — which only happens once Chrome's own
criteria, heuristic included, are actually satisfied — and shows a real
"Install FormTrace" button the app controls directly. Three states, not
one button: already installed (a plain confirmation, detected via the
`display-mode: standalone` media query), iOS (instructions, since iOS has
no programmatic install API at all — nothing can trigger it from a
website), or Chromium not yet ready (honest, diagnostic messaging rather
than hiding this silently, since "not offered yet, try revisiting" IS the
actual answer to why this doesn't appear yet). Doubles as a live
diagnostic for the regression above: if the button never appears after
several real visits, that confirms the engagement heuristic (or
something else) rather than a code defect.

**Confirmed with a real test, 2026-08-17: "not offered yet" on a genuine
first-time check.** This exposed a real, hard platform limit, not a bug —
Chrome's engagement heuristic is deliberate, documented behavior, and no
client-side code can make `beforeinstallprompt` fire before Chrome
decides to. iOS has no such gate at all (Safari's Add to Home Screen is
available on a first visit, already covered), but a brand-new Android
Chrome user genuinely cannot get a real standalone-app install on day
one through this mechanism — worse, their FIRST visit's menu typically
only offers a plain shortcut (opens in a regular tab, address bar and
all), not even a real install.

**Option added, not yet decided or started: a native app wrapper.**
Package this same web app via Android's Trusted Web Activity (or a
framework like Capacitor) for real Play Store / App Store distribution,
side-stepping Chrome's engagement gate entirely since installation then
happens through the store, not through PWA heuristics. Genuinely
different and much larger in scope than anything built for AD so far —
developer accounts, store review processes, a separate build pipeline to
maintain going forward. Worth being explicit that this is a real decision
to make deliberately, not a small follow-on to the work already done
here.

**Re-raised, 2026-08-18: "a wrapped app that everybody can download
regardless of browser."** Same option as above, not a separate ask —
logged here rather than as a duplicate entry so this doesn't fragment
across two places. Worth noting as a genuine signal of priority now that
it's come up a second time, independently of the specific Android-Chrome
symptom that first surfaced it.

---

## AE. NFC "Friendlist"

Logged as-is, and flagged honestly: unclear what this refers to exactly,
not guessed at here. Two real possibilities that would lead to very
different builds: (a) this is the mechanism for populating the
already-logged Team tab (item F) — tap phones to add a training partner
— in which case it's a FEATURE of that larger item, not a separate one;
or (b) a standalone contacts/friends feature unrelated to Team. NFC itself
(Web NFC) is also a real constraint worth knowing going in: browser
support is narrow (Chrome on Android only, as of this app's knowledge),
so whatever this turns out to mean, it likely can't be the only way to
add a friend — needs a fallback for iOS and desktop regardless of what
"Friendlist" itself turns out to mean.

**RESOLVED, 2026-08-17 — this IS item F's connection mechanism, and the
earlier fallback assumption was wrong.** F's scope is narrowed to exactly
this: a friend/connection system working exclusively via NFC — no iOS or
desktop fallback wanted, despite the real browser-support gap flagged
above (Chrome/Android only). That gap doesn't go away; it's now an
accepted constraint rather than something to design around. Challenges
(the other half of F) are explicitly out of scope for now — this is
connections only.

**PAUSED, 2026-08-17, alongside item G.** Not started. Paused specifically
because item AD (PWA installability) was reported as still not actually
working, despite being marked DONE and confirmed live earlier this
session — worth flagging directly rather than quietly accepted: this is a
real contradiction with an earlier verification, not yet reconciled. See
AD below.

---

## AF. Running exercises with flexibility (walking/running alternations, specific durations) — DONE 2026-08-11

Logged as-is. Worth naming plainly: this is a structurally different kind
of exercise from everything built so far, not a variant of one. Every
recording flow in this app — the camera, the pose overlay, `countReps()`,
the whole rep-vs-target comparison — is built around discrete,
REP-counted movements. A walk/run interval ("walk 2 min, run 1 min,
repeat 5×") isn't reps at all, it's DURATION-based, and pose detection
has no obvious role in tracking it — nobody needs a skeleton overlay to
confirm someone is walking.

Building this well likely means a genuinely separate exercise type
(alongside the existing rep-based one) with its own recording flow — a
timer/interval structure, not the camera+pose pipeline — rather than
trying to force it through the existing rep-counting UI. Not sized
further here since that's a real design decision, not a small addition.

**DECIDED: GPS + distance, the bigger of the two options offered.** Built
in full — this touched more of the app than any other single item this
session:

- `exercises.kind` (`'reps'` or `'interval'`) — a coach picks the type
  when creating an exercise; an interval exercise skips the reference-
  video step entirely (no pose overlay has any role here) both in the
  editor and in the library list, which previously showed every exercise
  as "no reference — won't be graded" regardless of kind.
- The actual walk/run/rounds structure is chosen at the WORKOUT-BUILDER
  step, same place sets/reps already live for a reps exercise — not fixed
  on the exercise itself, so one "Interval Run" exercise can be assigned
  differently each time.
- **A real bug caught mid-build, not after:** the workout-save handler
  explicitly rebuilt each item as exactly `{exercise_id, wildcard_mg,
  sets, reps}` — correct for the two kinds it knew about, but it would
  have silently discarded every interval field the moment a workout was
  saved, even though the builder held them correctly in memory right up
  until that line. Fixed to preserve whatever shape an item actually has.
- **Two more found the same way** — `total` (progress count) and the
  `localResults`/`reshapeResults` array sizing all assumed `it.sets` was
  a number; an interval item's `undefined` sets would have produced
  `NaN` progress or relied on an accidental (and fragile) JS quirk to
  behave correctly. Made explicit rather than left to luck.
- A genuinely new full-screen flow (`#s-interval`) — a timer counting
  down through the walk/run sequence, live GPS distance via
  `watchPosition`, a Haversine distance calculation, and a SPEED-based
  filter (not a flat per-ping cap) to reject GPS noise without rejecting
  real fast running. Vibration cue at each segment transition where
  supported. A confirm-before-discard on exit, since closing mid-run
  would otherwise silently lose already-tracked time and distance.
- Treated as ONE result per item (`localResults[i][0]`), not per-set —
  there's no discrete "set" in an interval, so it reuses the app's
  existing skip/submit/draft-save machinery rather than needing its own.
- Review screen: a coach sees a summary card (total time, total
  distance, optional comment) instead of the rep-tag/video/PB/directive
  UI, none of which applies to a result that's a duration and a distance
  rather than a rep count. Explicitly excluded from the `set_labels`
  backfill too — that table is rep-grading data specifically.

---

## AG. Partial workout management — DONE 2026-08-11

A trainee who completes 6 of 7 exercises has no way to submit what they
did — the workout just sits unsubmitted until the due date passes, at
which point it silently reads as a fully missed day rather than a mostly
finished one. Fix: allow submitting a partial workout as genuinely
complete; anything never attempted is recorded as an explicit 0-rep
entry, not left blank.

**Checked the exact mechanism before logging this — it's precise, not a
vague "somewhere in the flow."** `submitToCoach()` itself has no
completeness gate at all; it would happily build a report from whatever
`localResults` holds, empty entries included. The actual block is purely
cosmetic: `submitBtn.classList.toggle("hidden", locked||!allDone||unfilled)`
hides the Submit button entirely unless every single exercise is marked
done. A trainee who can't finish the last one never even sees a way to
submit — not a disabled button with an explanation, just nothing there.

**Open design question, not decided here:** should Submit simply become
available once ANY progress exists, or should hitting it while incomplete
require an explicit confirmation ("1 exercise wasn't attempted — it'll be
recorded as 0 reps. Submit anyway?") so a partial submission is always a
deliberate choice rather than something that could happen by accident?
Leaning toward the confirmation, given how consequential a 0-rep record
is downstream (streak, personal bests, a coach's grading), but not
deciding that silently.

**DECIDED 2026-08-11 — resolved differently than either option above:**
Submit stays gated on full completion exactly as it was. "Complete" now
includes an explicit Skip, which counts toward completion the same as a
real recorded set. This is the confirmation built INTO the action itself
— skipping is always a deliberate tap, never something that happens by
just being allowed to submit with gaps.

**Wildcard specifically gets Skip on the card itself, before the picker
even opens** — a separate, explicit requirement: if that picker is ever
stuck for any reason (this session alone found two real bugs in it), the
trainee still isn't blocked from finishing. `skip_wildcard_slot()` is
deliberately its own function, not routed through `fill_wildcard_slot` —
it never touches the `exercises` table at all, only `assigned_workouts`,
so a future exercises-related bug can't take this escape hatch down with
it. Regular exercises get per-SET skip (not per-EXERCISE) — the natural
unit the calendar already tracks completion in; skipping every set in an
exercise is equivalent to skipping the exercise, so this covers both
cases the request named without needing two separate mechanisms.

A skipped set is recorded as a real entry — `{reps:0, skipped:true}` — not
left blank, satisfying "any incomplete set or exercise should be saved as
0 reps" literally. Shows as "— skipped" in the grade badge, distinct from
an honest 0-rep performance.

**Worth noting as a positive side effect, not the main point:** a
workout that's genuinely submitted (even with skips) stops being derived
as "missed" for streak purposes, and stops inflating a coach's
missed-review numbers (item O) with something that was never actually a
no-show — it was attempted, just not entirely finished. Fixing the
trainee-facing gap here also makes those other two signals more honest.

---

## AH. The pose overlay sometimes doesn't appear, cause unknown - MITIGATED 2026-09-14 (retries with backoff, manual retry, pose-coverage diagnostic)

**Revisited 2026-09-14.** The catch block DID already show the on-screen
warning (a later session closed that gap; the paragraph above is stale on
that point). Two things were still missing and are now built:
- `resetPoseEngine` makes four attempts with backoff (0/1/3/7 s) instead
  of one - GPU context loss is often transient - and the warning carries a
  Retry button for the case where it isn't. Re-entrancy guarded.
- **Pose coverage as a diagnostic.** The recorder now counts video frames
  processed while recording versus frames that produced landmarks, and
  stores the ratio on the capture and the set result (`pose_coverage`).
  The coach's review card flags any set under 60% in amber: "Pose tracked
  on only 23% of this set - rep count and form comparison are unreliable
  here." This is what turns the next "the skeleton was missing" into a
  report with a number attached, and it also tells the coach when NOT to
  trust the BO comparison on a set.
Cause of the original report still unconfirmed - it needs the conditions
it happens under - but the failure now heals itself when it can, says so
when it can't, and leaves evidence either way.

Reported as-is: sometimes the camera doesn't produce the skeleton lines,
reason not yet known. Checked the actual detection loop before logging
this — it isn't a fresh mystery so much as an existing safeguard with a
gap, and there's a concrete, evidence-based lead rather than nothing.

**This exact symptom already happened once before.** `rLoop()` carries its
own comment: forcing a monotonic timestamp and wrapping every frame's
`detectForVideo` call individually exists specifically because a shared-
millisecond timestamp used to throw and "permanently kill the overlay —
lines just stopped appearing mid-session." That fix works as designed:
a `poseFails` counter climbs on repeated failure and triggers
`resetPoseEngine()` once it hits 15, which tears down and rebuilds the
whole pose landmarker (their own comment names GPU context loss on a long
session as the expected cause).

**The gap: `resetPoseEngine()`'s own rebuild can fail, and if it does,
nothing tells anyone.** It calls `ensureModel()` again, and if THAT throws
— genuinely lost GPU access for the rest of the session, not merely a
transient stutter — the catch block only does `console.error("pose engine
rebuild failed")`. No UI message, no retry, no visible state change.
`landmarker` stays `null` permanently. Recording itself keeps working
untouched (video capture doesn't depend on it), but the overlay is gone
for the rest of that session, and rep counting silently stops working
alongside it, since both read from the same landmarks. Nothing in the UI
would tell a trainee any of this happened — only a console error a normal
user would never see.

A second, related gap in the same area: the FIRST-load path
(`ensureModel()` called directly when the recorder opens, before any of
this) fails into a catch that shows one of exactly two messages —
"Camera permission denied" or "Camera needs HTTPS" — neither of which is
accurate if the pose ENGINE failed to load (e.g. a slow or blocked CDN
fetch for the WASM/model files) while the camera itself was fine. Someone
hitting this would be told to fix HTTPS or permissions for a problem that
has nothing to do with either.

**Revised: no desktop console needed to confirm this.** Checked before
assuming otherwise — every `console.error()` call in the app is already
wrapped and automatically sent to `client_errors`, visible on the Admin
screen's error log on any device, phone included. Both "pose detect
failed" and "pose engine rebuild failed" are already being captured this
way with no code change required. Checking that screen after the next
occurrence is the actual next step, not a browser console anyone would
need a computer for.

If the rebuild-failure path IS what's firing, the fix is a visible,
honest banner ("Form tracking stopped working this session — recording
will still work, but reps won't be counted") shown in the recorder itself
at the moment it happens, rather than a failure that only ever reaches an
admin screen after the fact.

**DONE 2026-08-11 — built ahead of confirming the cause,** since both gaps
found were worth closing regardless of which one turns out to be firing:
- `#r-posewarn`, a persistent banner (not `toast()` — the condition
  doesn't resolve itself in a few seconds) shown whenever `landmarker` is
  null after either the initial load or a failed mid-session rebuild, and
  hidden again on a successful rebuild or when the recorder closes.
- **A separate, real bug closed alongside it:** the initial-load path
  used to let a failed pose-engine load (e.g. a slow or blocked CDN fetch)
  block the ENTIRE recorder — camera included — even though recording
  itself never depended on pose detection at all. `ensureModel()`'s
  failure is now caught locally and logged, and the camera starts
  regardless; only the overlay and rep-counting are lost, matching what
  the banner now says honestly rather than stopping trainees from
  recording over an unrelated failure.
- Degrading to zero-reps-detected when pose genuinely isn't available
  composes cleanly with the trainee's existing "Correct my reps" flow,
  already built to handle exactly this shape of problem (a wrong or
  missing auto-count) — no new correction mechanism needed.

Still true regardless: checking the Admin error log after an occurrence
is what would confirm which of the two original leads was actually
firing, if that's ever wanted for certainty — this fix didn't require
waiting for that confirmation first.

---

## AI. Wildcard picker: trainees could never read a coach's exercise library — DONE 2026-08-11

Reported as "wildcard slot says the coach hasn't added exercises, but the
library has two." Traced live, step by step, rather than guessed at:
confirmed the muscle-group key matched exactly, confirmed the coach ID
resolved was genuinely correct, then confirmed — same call, same coach_id,
run as the coach versus run as the trainee — one returns rows, the other
returns nothing. Not a data problem, not a client bug: a permissions gap.

**The original schema never granted a trainee any read access to the
`exercises` table at all.** The only policy on it is "coach manages own
exercises," scoped to `coach_id = auth.uid()`. This never surfaced before
because every other place a trainee sees exercise data comes from the
assigned workout's SNAPSHOT — a frozen copy taken at assign time, needing
no live read. The wildcard-slot feature is the one place that genuinely
needs to read the coach's CURRENT library live, and that read was never
granted when the feature was built.

Fixed with an additive SELECT policy — a trainee may read a coach's
exercises only while they have an active engagement with that specific
coach, same scoping already used for `set_labels`' equivalent policy. No
client code changed; `openWildcardPicker` was already correct.

Also added, mid-diagnosis: `window.__ft` (currentAssigned, currentEng,
engById, traineeEngs as live getters) — the app's script is a module, so
its own state was invisible to a plain DevTools console, which cost a
round trip when a suggested diagnostic snippet threw a ReferenceError for
something that genuinely exists.

---

## Wildcard picker, part 2: filling a slot was blocked by the same class of gap — DONE 2026-08-11

Reported once the read-side fix above unblocked people far enough to
actually reach this: "permission denied for table assigned_workouts"
when tapping "Add to my workout" after choosing a wildcard exercise.

**A hardening migration from an earlier session locked this down after
the wildcard-fill feature was built, and nobody reconciled the two.**
`migrations_status_enforce.sql` revokes blanket UPDATE on
`assigned_workouts` and grants clients write access to exactly two
columns — `draft` and `opened`. Every other column, `snapshot` included,
was moved behind SECURITY DEFINER functions from that point on. The
wildcard-fill code was calling `assignedWorkouts.update(id,
{snapshot:...})` directly — correct when it was written, silently
incompatible with the table lockdown that came later. Nobody had reached
this code path at all until the read-side fix above cleared the way to it.

Fixed with `fill_wildcard_slot(assigned_id, item_index, exercise_id,
sets, reps)` — a real function, not a bypass: verifies the caller owns
the workout and it's still unsubmitted, that the target slot genuinely is
a wildcard, and that the chosen exercise belongs to the right coach AND
actually matches the slot's muscle group, before writing. The picker's
own filtering already implied all of that; this is where it's actually
enforced, consistent with every other trainee-asserted write in this app
going through a checked function rather than a raw column grant.

---

## A. Public coach profiles - DONE (verified 2026-08-19: badges, sub-ratings, all-time stats, expertise, languages, bio all present in renderCoachProfile/coach_public_profile)

Reachable by tapping a coach's name anywhere they appear — offers, the
marketplace, an engagement header. Viewable by any signed-in user.

**Badges**
| Badge | Meaning | How it's granted |
|---|---|---|
| Verified | Admin approved the coach application | Automatic on approval (already happens) |
| Professional | Coaches full time, this is their profession | Mechanism TBD — see open questions |
| Certified Professional | Professional + fitness certifications reviewed and approved | Admin review of submitted certificates |

Certified Professional is an *evolution* of Professional, not a parallel
badge — a coach cannot be Certified without being Professional first.

**Publicly displayed**
- All-time trainees (distinct trainees ever engaged)
- All-time goals (engagements, with completed count)
- Reviews and ratings
- Expertise — single field, coach-authored
- Sub-ratings: Professionalism · Communication · Motivation · Price · Instructions

**Notes**
- Sub-ratings replace the single star score in the rating flow. Existing
  ratings keep their overall score; sub-ratings start empty and accumulate.
  **Correction 2026-08-11:** this was true of the database columns and the
  profile display from day one, but the rate-submission SCREEN itself was
  never actually updated to ask for them — a real user testing a rating
  found nothing there. Fixed: `openRate()` now shows five optional star
  rows (Professionalism, Communication, Motivation, Price, Instructions)
  when a trainee is rating a coach, and none when a coach is rating a
  trainee, since Price/Instructions don't apply to a trainee. Each
  sub-rating is submitted only if actually tapped.
- Show the rating COUNT beside every average. An average without an n is
  close to meaningless and invites over-reading two reviews.
- `profiles` is already readable for coaches (role = 'coach'), so no policy
  change is needed for public visibility.

---

## B. Make the payment cadence visible (lower first commitment) - DONE (verified 2026-08-19: coach_payment_summary RPC, cycle_payment_date math, workouts_per_week cap, and per-trainee totals all present and wired; the provider/settlement piece remains deliberately deferred, matching this item's own stated scope - display and accounting only)

Accepting an offer is not a lump sum. Payment is periodic, tied to review,
so a trainee can stop at any point without owing the remainder of the goal.
This must be prominent at the moment of accepting, because that is where
perceived risk is highest.

**Interviewed 2026-08-08. Mechanics decided:**

**Cadence.** Weekly cycles. A workout becomes payable only once REVIEWED —
never for merely being performed. At the end of the week, everything
reviewed-but-unpaid is queued; the trainee is actually charged and the coach
actually paid **at the end of the following week** (one cycle of float).

**Rate.** Whatever the accepted offer states, per workout reviewed. No
platform floor or ceiling at this stage — the offer is the sole source of
truth for price.

**The review deadline is the sharp edge of this design.** A coach has until
the payment date to review a given week's workouts. If they miss it, that
week's reviews are no longer payable — not delayed, gone. If they review
late but before the *next* payment date, it rolls into that cycle instead.
This is a genuine forcing function: it protects trainees from ever being
charged for a workout nobody looked at, and it gives a coach a real reason
to stay on top of reviews. It also means the system needs to be exact about
"the deadline for week N" versus "the payment run for week N" — those are
two different dates and the wording must never conflate them.

**The three cancellation/no-show cases, each different:**
| Situation | Outcome |
|---|---|
| Coach assigns nothing that week | Trainee may cancel, owes nothing |
| Trainee misses their workout(s) | Trainee owes a **fraction** of the per-workout rate — this fraction must be visible in the offer itself, not discovered later |
| Trainee performs, coach never reviews | No charge that cycle; payable next cycle if the coach reviews late (before ITS deadline) |

The missed-workout fraction is a NEW field on the offer (alongside the
per-workout rate), because it has to be shown to the trainee before they
accept, per point 2.

**Coach-facing summary**, per point 5 — the coach needs to see obligation and
protection at once, broken down per trainee:
- Next payment date
- Per trainee: rate/workout agreed · workouts/week agreed · reviewed-and-
  pending count · computed total
- The "workouts/week agreed" cap matters for protecting trainees from being
  billed beyond what they signed up for — if an offer says 3/week and 5 get
  reviewed, only 3 are payable that cycle. Needs explicit confirmation this
  cap is wanted, but it falls out of point 5's framing and I'm building on
  that assumption unless corrected.

**Provider — explicitly deferred.** No research done, no preference yet.
Per instruction, this is pushed to the end of the sprint, after every other
log item. Until then this phase is display/accounting only: the app computes
and shows exactly what is owed, to whom, and why — no money actually moves.
That is not a simplification for now, it is the whole of what's being built
in this pass; settlement is a separate, later piece of work once a provider
is chosen.

**Data model consequence (not yet built):** this needs a `payment_cycles` or
equivalent ledger — something that can answer "what was reviewed, when, was
it inside its deadline, has it been included in a payout yet" per assigned
workout. This is materially bigger than originally scoped as "make the
existing cadence visible" — it is really "build the accounting model, then
surface it." Flagging that before starting the build.

**Follow-up decided 2026-08-08 (round 2):**

**No-show fee now waits for the payment date too.** Originally specified as
triggering the day after a missed workout — that created a visible
asymmetry (trainee charged immediately, coach's earning question open for
two weeks) which is now removed. Both billing events settle together, once
per week, at the same payment date.

**Billing is per-cycle, not per-line-item.** A trainee is charged ONE number
per week: `(reviewed / agreed) x weekly rate + (missed / agreed) x weekly
rate x noshow_fraction`. Example given: 3 of 4 agreed workouts reviewed →
3/4 of the weekly rate, plus 1/4 x the no-show fraction, summed to one
charge. This means `rate_per_workout_cents` reframes as the derived
per-workout share of a WEEKLY rate (`weekly_rate_cents / workouts_per_week`),
not an independently-set per-workout price — the offer states a weekly
figure and a workouts/week count; per-workout is arithmetic, not a separate
input.

**Coach review deadline gets a 24-hour advance warning**, high priority, on
the coach's homepage — not just a silent cutoff. This is a NEW notification
type, following the same one-high-priority-at-a-time rule as the milestone
and check-in cards.

**Repeated missed deadlines are a coaching-quality problem, not a billing
one.** Per instruction: routinely missing reviews should lead to the coach
being cancelled by trainees and/or removed by the FormTrace team — this is
a moderation/retention signal, not something the ledger itself enforces.

**DECIDED 2026-08-08:** admin controls to surface coaches drifting into
inactivity (e.g. a rising `expired`/missed-review count) and let the
FormTrace team contact them will be built later, as their own item. Not
designed yet; logged here so the payment ledger's data (once it tracks
missed deadlines rather than just charges) is the natural source for it.

---

## C. Streak protection on a missed workout — DONE 2026-08-11

When a missed workout would break a streak, notify the trainee and offer:
- **Reschedule** — move the workout later in the calendar, streak intact
- **Break my streak** — accept it

**DECIDED 2026-08-07:** no coach approval needed, but the new date must fall
**within the next 6 days**, and the trainee must be clearly notified of what
they're doing. This keeps streaks recoverable without letting a trainee push
a workout indefinitely or quietly rewrite the coach's programme.

Built as `reschedule_for_streak(assigned_id, new_date)`, a SECURITY DEFINER
function separate from `request_postpone` (which is coach-approved and has
no day ceiling) — this one commits immediately, only on a workout that's
genuinely overdue, only within the 6-day window, both enforced in SQL so
the client can't widen either. Homepage card sits at the same priority as
the milestone card (highest of the trainee notifications) since a streak
at risk is more time-critical than the weekly check-in's week-long window.
"Break my streak" dismisses that specific miss per-device rather than
deleting anything — the workout stays reachable through the normal
calendar tools if the trainee changes their mind.

Note on the mechanism, since it wasn't obvious until built: the day-state
rule reads a workout's CURRENT due_date, not history, so moving an overdue
workout's date off the day it was due doesn't just avoid a future miss —
it retroactively turns that past day into a rest day. The reschedule is
what actually recovers the streak; there is no separate "un-miss" step.

---

## D. Muscle-group labels on exercises - DONE (verified 2026-08-19: muscle_group field present throughout exercise editor and library filtering)

Coach labels each exercise with a muscle group. Filter the library by muscle
group when building a workout.

Small, self-contained, and a **prerequisite for E**. Good first build.

---

## E. Wildcard muscle-group slots in workouts - DONE (verified 2026-08-19: coach picks group, trainee picks exercise, wired in the workout builder)

A workout can contain a slot like "Wildcard Abs" instead of a named
exercise. The trainee taps it, sees every Abs-labelled exercise in their
coach's library, and picks one. The workout updates with their choice.
Sets and reps are the trainee's to choose.

Depends on **D**.

---

## F. Team tab

Trainee plus friends, group challenges.

Needs a social graph — friend requests, membership, challenge definitions,
shared progress. Large. Also the surface where the wellbeing concerns around
comparison are sharpest; challenges should be built on consistency and
effort, not body outcomes.

**RESOLVED/NARROWED, 2026-08-17 — see item AE.** The connection half of
this (friend requests, membership) turned out to be exactly what AE's
"NFC Friendlist" already meant — scoped down to an NFC-exclusive
connection system, no fallback. Challenges are explicitly out of scope
for now. **PAUSED** alongside AE and G, pending the AD (PWA) regression
being reconciled first.

---

## H. Profile pictures on profiles — DONE 2026-08-11

Avatar upload already exists for the social profile (`profiles.avatar_path`,
`uploadAvatar`, shrunk to 256px on device before upload). Two gaps closed
together, since building K without also fixing this would have meant a
coach's photo appearing on the offer row and then vanishing on their profile:

- The public coach profile now shows the actual photo when one is set,
  via a generic `hydrateAvatars()` helper mirroring `hydrateVideos()` —
  any element with `data-avatar="<path>"` upgrades from initials to a real
  image once its signed URL resolves, initials rendering instantly as the
  fallback so there's no empty circle while it loads.
- Storage policy already allows avatars to be read by anyone
  (`profiles.avatar_path` is in the storage read policy), so no policy work.

Still open: coaches have no obvious in-app prompt to add a photo. Worth a
homepage nudge similar to the check-in/milestone cards, since most coaches
won't have set one and a photo is a cheap trust signal on a marketplace
profile.

---

## I. Age displayed on profiles - DONE (verified 2026-08-19: coach_public_profile computes and returns it, DOB stays private)

**DECIDED 2026-08-07:** age is visible on all profiles. The consent notice is
updated to say so and `CONSENT_VERSION` bumped, which re-prompts every
existing user before their age becomes visible.

Date of birth stays in `profile_private` (owner-only). `coach_public_profile()`
computes the age and returns only the integer, so the birth date itself is
never exposed — a coach's exact DOB is not derivable from their profile.

---

## J. Find a coach - offers grouped by goal - DONE (verified 2026-08-19: auto-decline confirmation text and Archive section both present)

The current screen mixes every offer regardless of goal or status. Rework so a
trainee can tell at a glance what they're working on versus deciding on.

**Show only Pending and Accepted**, visually distinct, so live goals and
decisions-to-make are instantly separable. Finished offers move to an
**Archive** section rather than cluttering the list.

**Group by goal.** A trainee with several goals browses one goal at a time,
with certainty about which goal they're looking at — the current flat list
makes it easy to accept an offer against the wrong goal.

**Visual states needed:** viewed vs unviewed, declined, pending, accepted.
Some of this exists (`unviewed` class) but it isn't systematic.

**Accept confirmation:** "This will auto-decline all other offers for this
goal. Would you like to proceed?" The auto-decline already happens in
`acceptOffer` — it is just silent, which is the actual problem. A trainee
currently declines three coaches without being told.

Note: `openConfirm` already exists and takes exactly this shape.

---

## K. Profile pictures in Find a coach — DONE 2026-08-11

Correction to how this was originally logged: item H had NOT actually been
built when K was written — the public profile rendered initials only, same
as everywhere else. Checking found the gap was in three places, not one:
the offer row, the expanded offer card, and the profile screen itself
(H). All three now use the `data-avatar` / `hydrateAvatars()` mechanism
built for this, so a coach's photo is consistent everywhere a trainee
encounters them in this flow.

Left out of scope: the coach's own trainee-list avatar on their homepage
has the identical gap (initials only), but that's a different surface from
"Find a coach" and wasn't part of this ask — noted here in case it should
be picked up as a quick follow-on.

---

## L. Languages on profiles — DONE 2026-08-11

Add a languages field to both trainee and coach profiles. For a coach this
is a real filtering/matching signal (a trainee who only speaks Spanish
needs to know before messaging); for a trainee it's mostly informational
for the coach.

**Built as a fixed list** (ISO 639-1 codes), not free text — the actual
reason this was requested is marketplace filtering, and free text can't
be filtered reliably without normalising it server-side. Same pattern
already used for country: store the code, let `Intl.DisplayNames` render
the localised name client-side, so no name list ships or needs keeping in
sync.

**Revised 2026-08-11: the ~35-chip picker took too much visible space,
and the actual purpose turned out to be narrower than "profile field" —
it's specifically so a trainee can see language match on an OFFER,
without opening the coach's full profile.** Two changes from the original
build: the picker is now a compact type-ahead (type, pick a suggestion or
press Enter, get a small removable chip) rather than a wall of every
option at once — still backed by the same fixed list, so typing doesn't
mean free text underneath. And a one-line "🗣 language, language" indicator
was added to both the collapsed offer row and the expanded offer card,
omitted entirely when a coach hasn't set any — this is the piece that
didn't exist in the first pass, since the original ask only said "on
profiles."

**Checked before building: no marketplace filter UI exists to consume
this.** "Find a coach" is a reverse marketplace — coaches respond to
posted goals, trainees don't browse a directory — so filtering by
language is still a separate, later piece of work if a browse screen is
ever built. Display (profile + offers) is what exists now.

---

## M. Vacation mode — trainee-initiated — DONE 2026-08-11

A trainee pauses their OWN goal. While paused:
- the streak freezes for both the trainee AND their coach (a coach's own
  "days since last assigned" style numbers shouldn't degrade because their
  trainee is away)
- no workouts are due, none can be marked missed
- a vacation message is visible to the coach, presumably in place of or
  alongside the normal engagement status

**DECIDED 2026-08-11, proceeding on this default since the question was
never answered:** a paused week bills nothing at all — not a pro-rated
partial charge. Simplest reading consistent with "no workouts are due,"
and avoids inventing a day-by-day proration mechanism nobody asked for.

**REVISED 2026-08-11:** pausing is now a whole-account action for the
trainee — one button, every active goal — same shape as the coach's
"pause all trainees" (item N), not per-goal. Reasoning given at the time:
since a pause already meant "everything," scattering the trigger per-goal
on My Goals didn't match how it actually behaves. The trigger moved to a
single button at the bottom of the Training tab (repurposing the fab that
had no other job there, since completion/rating already happens inside a
specific goal). Per-goal `start_pause`/`end_pause` are unchanged underneath
and still exist; `start_pause_all_mine`/`end_pause_all_mine` are the new
"do it to every active goal" wrappers, mirroring `start_pause_all` exactly.
My Goals still shows a paused goal's message, but it's read-only now —
the action lives in one place. **Traded away by this change:** a trainee
running two goals at once can no longer pause just one while keeping the
other active — accepted, since that's what was asked for.

**Built as one shared table and function set with item N** — see N for
what they have in common. The underlying `start_pause`/`end_pause`
primitive is unchanged; only the trainee-facing trigger moved and gained
a bulk wrapper.

**A day only reads as 'paused' when EVERY one of the trainee's active
goals is paused for it** — checked deliberately, not assumed: a trainee
with two goals who pauses only one still has the other's workouts count
normally, since their calendar is genuinely still live for that goal.

**Two real gaps, named rather than hidden:**
1. **The payment ledger doesn't know about pauses yet.** `recompute_cycle`
   still bills a paused week normally. The "bills nothing" decision above
   is only true in the streak/calendar sense right now, not the money
   sense — that needs its own pass on the ledger, which wasn't touched
   here given how sensitive that logic already is.
2. **No server-side block on assigning a workout into a paused window.**
   A coach can still do it today. The day-state fix means it simply won't
   count as missed if they do, but nothing stops the assignment itself.

**A duplicate-logic trap caught mid-build, worth recording:** the
calendar's own cell-coloring code computes "missed" independently of
`dayState()`/`dayMissedWorkout()` — the functions that were actually
fixed for pauses. Fixing only those would have left the calendar itself
still painting a paused day red. Fixed separately, in both the coach and
trainee rendering branches, including making sure a pause doesn't fall
through to the gold-star "achievement" styling either (`dayComplete()`
correctly returns true for a paused day, which is right for the streak
count but wrong for a visual that's specifically meant to celebrate real
completed days).

---

## N. Vacation mode — coach-initiated — DONE 2026-08-11

Same mechanism as M, but the coach pauses ALL their active trainees at
once, with one message shown to all of them.

**Built exactly as suggested here** — one underlying primitive
(`engagement_pauses`: per-engagement, who-triggered, message, start, end),
not two mechanisms. `start_pause_all(message, ends_on)` is the literal bulk
version: one call per active engagement, same table, same day-state logic,
same everything M uses. Entry point is "Pause all trainees" on the coach's
Profile screen, since it's account-wide rather than tied to any one
engagement's screen.

Homepage banner (both roles, calm styling — not the urgent/pulsing
treatment used for streak-risk or check-in, since a pause is a deliberate
choice, not something to react to) shows each active pause with its
message and a Resume button, via `my_active_pauses()`.

**REVISED 2026-08-11:** removed the per-trainee "Pause this trainee"
button that had lived on the coach's individual engagement screen —
symmetric with M's revision, vacation is a whole-account action on the
coach's side too, not something to trigger one trainee at a time. "Pause
all trainees" on Profile is now the coach's ONLY pause trigger. The
underlying `start_pause`/`end_pause(engagement_id)` functions are
unchanged in the database; nothing in the UI calls them for a single
engagement any more on either side (M's revision already removed the
trainee's own per-goal caller) — kept as the underlying primitive rather
than deleted, in case a future feature wants single-engagement
granularity again.

**Not done:** a legend entry for the calendar's new paused-day swatch —
cosmetic, skipped to keep this landing rather than open-ended.

---

## O. Admin: coach inactivity / missed-review monitoring — DONE 2026-08-11

Carried over from item B's interview. Admin-visible signal for coaches
routinely missing their review deadline, so the FormTrace team can contact
them — this is the moderation lever behind "a coach who does this
routinely will probably get cancelled and/or removed."

**Refined the signal before building — "reviewed_count low relative to
agreed_count" alone isn't clean.** A low reviewed count can mean the coach
didn't review, OR the trainee never submitted (`missed_count`), which is
the trainee's fault, not the coach's. The part that's genuinely on the
coach is `agreed_count - reviewed_count - missed_count` — submitted, and
nobody ever graded it. That's the number actually surfaced.

**DECIDED: a raw sorted list, not an auto-"flagged" verdict.** Inventing a
numeric threshold for what counts as "routine" negligence wasn't asked
for and isn't obviously right at any specific number — an admin looking
at coaches sorted by unreviewed count can judge severity themselves. A
hard threshold is a small addition on top of this later if wanted, not a
redesign now.

Window is the coach's last 8 *finalized* weeks (`status <> 'pending'`)
across all their engagements combined, not per-trainee — a coach with
several trainees gets one combined signal, not one row per relationship.
Added as a new section on the existing admin screen, above the coach
applications list, rather than a separate screen — this is the same kind
of thing.

---

## P. The Journey - goal-completion recap - DONE (verified 2026-08-19: full screen with timelapse, weight chart, streak overview, share button all present)

When a goal completes and its final review is submitted, replace the current
thin recap with a richer summary of the whole goal:

1. **Timelapse of every check-in photo taken during the goal**
2. **Weight change over the goal's X weeks**, visualised
3. **Streak overview** — the highest streak reached during the goal
4. **Share button, trainee-only** — a shareable summary of the above

**What already exists, checked before writing this down rather than assumed:**

- `openTimelapse(traineeId, {intro, onDone})` already exists and already
  fires right after a rating is submitted (`openRate`'s submit handler) —
  but it fetches **every check-in the trainee has ever logged**, with no
  date filtering, despite its own empty-state message already saying "for
  this goal." Needs a `fromDate`/`toDate` (or `engagementId`) parameter so
  it actually scopes to the goal that just finished, not the trainee's
  whole history.
- The weight chart's **'goal' dashboard mode** (built for the macro/weight
  dashboard) already computes exactly this: the goal's date span, a shaded
  band, and a start-weight reference line. That rendering logic is directly
  reusable here, not a new chart.
- `openGoalRecap(e, coach)` is the CURRENT recap — a plain sheet with goal
  title, duration, coach name, outcome. This is what "The Journey" replaces
  for the trainee's own completed goals.
  **DECIDED 2026-08-11: a new dedicated screen**, not an upgrade to the
  existing bottom sheet — a timelapse plus a chart doesn't fit that sheet's
  small footprint. `openGoalRecap` stays as-is for the COACH's view of a
  finished goal (no timelapse/chart/share was asked for on that side); the
  new screen is trainee-only per the original ask, reached instead of the
  sheet when the trainee is the one opening a completed goal.
- **Highest streak during the goal does not exist anywhere.** Current streak
  logic (`compute_streak` / `dayState`) only ever computes the streak ending
  at "today" — there is no "longest run within an arbitrary past window"
  query. This is new logic: walk the goal's date range day-by-day (same
  done/rest/missed rule, same 7-rest-day break) and track the longest run
  rather than just the most recent one. Probably a new SQL function
  (`peak_streak_in_range(engagement_id)`) mirroring `compute_streak`'s
  structure, since doing this client-side would mean fetching the whole
  goal's assigned-workout history just to count.
- **Share** has a direct precedent: `shareStreakStory()` /
  `drawStreakStory()` already render a canvas image and hand it to the
  native share sheet with a desktop-download fallback. A "Journey" share
  image is the same mechanism with different canvas content (a collage or
  a few key numbers rather than a single streak count) — build path is
  proven, just needs new artwork.

**Trainee-only** is explicit in the ask — a coach viewing the same completed
goal should NOT get a share button, presumably because the photos and
weight data are the trainee's personal data to choose to share, not the
coach's.

---

## G. Scheduled video calls

**REVISED — the original spec (coach offers three slots, trainee picks one)
was superseded by a more specific design:** both coach and trainee declare
recurring available hours; the trainee proposes a specific time block that
falls within a window BOTH have declared; the coach has 24 hours to accept
or propose an alternate block that's also commonly available.

Largest item, and the only one needing infrastructure we don't have — the
actual video call TECHNOLOGY (WebRTC vs. a paid provider) is still a
separate, undecided question (see below). What's built here is the
SCHEDULING layer that sits in front of whichever gets chosen — a real,
usable feature on its own even before that decision is made.

**Design decisions made explicit, not left implicit:**
- Availability is a RECURRING WEEKLY pattern (day-of-week + time range),
  not per-date — the only realistic thing a person would actually
  maintain, and the natural reading of "hours on their calendar."
- Availability is per-PERSON, not per-engagement. A coach has one real
  schedule; it doesn't change depending on which trainee they're
  scheduling with.
- The 24-hour deadline is a derived check against a stored `expires_at`
  timestamp, not a cron job — same philosophy as every other "missed"/
  "expired" state already in this app (dayMissedWorkout, postpone
  deadlines). This project has no scheduled-job infrastructure; building
  one just for this would be a separate, bigger decision than what was
  asked for.
- The opening proposal is trainee-initiated, matching the spec exactly.
  A coach's counter becomes a new pending proposal under the hood, using
  the same accept/counter mechanism symmetrically — so the workflow
  naturally extends to further rounds without needing a second, separate
  code path for "coach responds" versus "trainee responds."

**DONE — schema, availability declaration, and the full propose/accept/
counter workflow, 2026-08-11.** `availability_blocks` (per-user, recurring)
and `call_proposals` (per-engagement, with `expires_at`). `propose_call`
and `respond_to_call_proposal` are SECURITY DEFINER functions — the
accept/counter logic has real cross-party rules (only the party who did
NOT just act may respond; a proposal can't be accepted twice; a counter
must itself fall within genuine overlap) that a raw insert/update policy
can't express cleanly, so this follows the same pattern as every other
trainee/coach-asserted write in this app. The server independently
re-validates the overlap on every call — the client's own overlap
computation can only ever under-offer valid times, never let an invalid
one through, even if its own logic were wrong.

Built on Profile: an availability editor (day + start + end, add/remove).
Built on the engagement screen (proposing itself is single-goal only —
overlap needs one specific counterpart, so there's no place to propose
FROM the merged multi-goal calendar): a live proposal state (pending/
accepted/expired), a trainee's "propose a time" flow that computes real
overlap for a chosen date and only offers genuinely valid windows, and a
coach's accept-or-counter choice with the 24-hour deadline shown plainly.

**Reported bug, FIXED 2026-08-17: an accepted call didn't show on the
calendar at all.** Root cause was a real design mistake I made, not a
one-off glitch — the coaching-day calendar lookup was gated to the
single-engagement view on the reasoning that "call scheduling needs one
specific counterpart." True for PROPOSING a call, wrong to also apply to
DISPLAYING one that's already accepted — an accepted call has a definite
`engagement_id` and can be attributed to a date exactly like a workout
already is on the merged calendar. Any trainee with multiple active
goals, whose default view is that merged calendar, would never have seen
an accepted coaching day at all. Fixed to aggregate across every active
engagement when merged, the same pattern `engAssignedByDate` already
uses for workouts.

**Still genuinely open, not decided here:** the video call technology
itself. An accepted proposal currently just displays as a confirmed time
— there's deliberately no "join call" button yet, since there's nowhere
for it to lead. See the open questions below for the WebRTC-vs-provider
tradeoff, which is a separate decision from the scheduling layer that's
now built.

**NEW REQUIREMENT, 2026-08-17 — the call must happen INSIDE the app.**
Stated reason: so coaches and trainees can maintain the relationship
without ever exchanging social media or personal contact info. This
meaningfully narrows the earlier open question rather than leaving it
fully open — it rules out the simplest "just hand them a Zoom/Meet link"
approach outright, since that would require exchanging an external
account or contact detail exactly like the constraint says not to. What
it leaves standing: WebRTC embedded directly in the app (no third party
sees the call at all, more build effort, no per-minute cost), or a
provider's SDK embedded in-app rather than linked out to (Daily, Twilio,
Whereby all offer this — the account/contact stays external to the
person, only the SDK is inside the app, but a processor still handles
the actual media). Both satisfy "no social media exchanged"; they differ
on cost, build time, and whether a third party's infrastructure ever
touches the call.

**REVISED AGAIN, 2026-08-17 — initiation direction reversed to match how
workouts are already assigned.** The coach now picks the date and starts
the proposal, not the trainee. This reverses the earlier trainee-proposes
model, not adds a second path alongside it.

Nothing changed on the SERVER for this — `propose_call`/
`respond_to_call_proposal` were already written to check "which party is
this" rather than assume one specific role on either side, so the
reversal is a client-and-placement change, not a schema or function one.
What moved:
- **Entry point**: a coach's tap on an otherwise-empty calendar day now
  offers a choice — assign a workout (existing) or propose a coaching
  call (new) — instead of jumping straight to the workout assigner. The
  chosen date pre-fills the propose sheet, skipping its date picker
  entirely; only the overlap-window step remains.
- The old bottom-of-screen "Video call" card lost its own "propose"
  button and is now purely a status display — waiting, needs your
  response with the 24h countdown, or a plain hint pointing the coach
  back to the calendar when there's nothing pending. Accept/counter for
  whichever party didn't just act still lives there, unchanged.
- **Calendar visual, new**: an ACCEPTED coaching call now replaces that
  date's normal rendering entirely, for either role — a solid blue fill
  (`cal-coaching`), same visual weight as the gold "complete day"
  treatment but a distinct hue, so a coaching day reads as its own
  category rather than a variant of workout/streak coloring. Checked
  first and unconditionally in the cell loop, same priority as the pause
  check beside it.

**Reported bugs, not yet investigated (2026-08-17):**
1. Availability times can be duplicated — nothing stops adding the same
   day and time range more than once.
   **FIXED 2026-08-17.** Checked for genuine overlap before inserting
   (start < existing end AND end > existing start), not just an exact-
   match duplicate — two blocks like 18:00–20:00 and 19:00–21:00 aren't
   identical but are exactly the redundant clutter this was about. Clear
   toast naming the conflicting block on rejection.
2. Coach UI reportedly still shows "No call scheduled yet. Waiting for
   your trainee to propose a time." even after availability has been
   declared. Logged exactly as reported — worth noting honestly, not
   glossed over: that exact wording matches the PRE-reversal coach
   messaging, from before initiation moved to the coach.
   **CHECKED — ruled out as a current code issue.** Searched the live
   codebase directly for that exact string: zero matches, cleanly, not an
   ambiguous or partial result. This was very likely an observation made
   before the coach-initiated redesign had actually deployed, not a bug
   in what's live now.
3. No notification anywhere for a pending proposal — homepage, badge, or
   otherwise. A trainee (or coach, for a counter) only ever sees one by
   navigating to that specific goal and landing on the status card.
   Flagged as a real gap when this was first placed, not new information,
   but now explicitly logged as its own item — worth real weight given
   there's an actual 24-hour clock running against silence.
   **BUILT 2026-08-17.** `renderHomeCallProposal`, role-agnostic (unlike
   the postpone/reviewdue cards, which are single-role) — shows ONLY the
   "needs your response" case, not "you're waiting," since there's
   nothing actionable in waiting and the engagement's own status card
   already covers it for anyone who visits. Wired into both homepage
   render batches, in the already-independent group with no ordering
   dependency on milestoneShowing.
4. Reported: a trainee doesn't see a proposal a coach sent, with a guess
   that deployment might be lagging. **Checked directly — it isn't.** The
   live site is confirmed running the exact commit with the coach-
   initiated flow (`openCoachDayChoice`, `cal-coaching`, `presetDate` all
   present and live). Deployment lag is ruled out as the cause; something
   else is behind this report. Needs a genuine end-to-end test — one
   account proposing, a second account checking the trainee-side card
   directly — to actually diagnose, not further guessing. Possibilities
   not yet distinguished: the proposal never actually got created (an
   error at `propose_call` that wasn't surfaced clearly), the two
   accounts don't share the engagement being checked, a real fetch/
   display bug on the trainee's card, or the browser's own cache serving
   a stale copy of the page independent of server deployment.

---

# Open questions

**C — does streak-protection rescheduling need coach approval?**
Resolved — see section C.

**A — how is Professional granted?**
**DECIDED 2026-08-07:** admin-granted only. It signals experience rather than
credentials — Certified Professional is the credentialed tier above it. Exact
criteria and required proof still to be set, after consulting fitness experts,
lawyers and doctors on who can defensibly be branded professional. Until then
the badge exists, is admin-settable, and is granted to nobody by default.

Implementation consequence: `pro_status` is deliberately excluded from the
client's column grant on `profiles`, so a coach cannot award it to themselves
even through the API. Self-declared badges get discounted by buyers anyway,
so making it forgeable would waste the signal.

**B — payment interview**
- What is the cadence: weekly, per workout reviewed, or both?
- Who sets the amount — coach in the offer, or a platform rate?
- What happens to a partially completed week when someone cancels?
- Is there a payment provider chosen yet, or is this display-only for now?
- Does the coach see expected income anywhere?

**G — build or buy?**
WebRTC directly is free but means signalling, TURN servers and mobile
browser quirks. A provider (Daily, Twilio, Whereby, Jitsi) is days rather
than weeks, but costs per minute and adds a processor holding health-adjacent
conversations — which affects the privacy notice.

---

## Q. Bug fixes from testing round (2026-08-11) — DONE

Four defects found by testing, fixed together rather than as separate
lettered features:

1. **Training tab doesn't highlight; Home does instead.** Checked the whole
   chain (`TAB_SECTION`, `go()`, `openTraineeCalendar`) and the mapping
   reads correctly on paper — `engagement` resolves to the same tab-section
   key as `trainee-home`. Couldn't reproduce a smoking gun via static
   reading alone, so rather than keep guessing at a root cause, made the
   highlight authoritative: `openTraineeCalendar` now force-sets the tab
   button classes directly as its last step, so whatever raced it, this
   wins.
2. **Rotated videos don't adopt their rotation in thumbnails.** The
   rotation logic in `hydrateVideos` was gated entirely on `isPlayer`
   (`.video-card` class) — thumbnails (`.ex-thumb`) fetched the same
   rotation value but never applied it. Added a simple transform for the
   non-player case.
3. **Own profile screen shows initials even with a photo set.** `#sp-avatar`
   had CSS already anticipating an `<img>` but the markup only ever
   rendered initials — the same gap fixed elsewhere (H/K) for OTHER
   people's avatars, missed on the one screen showing your own. Wired into
   the same `data-avatar`/`hydrateAvatars()` mechanism.
4. **Streak-risk card should only fire within 7 days of the miss.** It was
   picking the oldest overdue workout with no lower bound — a workout
   missed a month ago would nag forever even though, per the streak rules,
   whatever it broke is long since resolved one way or the other. Bounded
   to `due_date >= today - 7`.

---

## R. Personal bests per exercise - DONE (verified 2026-08-19: personal_bests_in_range/my_personal_bests/recompute_personal_best all wired)

Each trainee gets a best-ever record per exercise: reps, weight (null for
bodyweight movements like push-ups), and when it was set. Shown before the
set — "Your personal best for this exercise is 10 reps. Can you beat it?"
— using the same "read it before you perform, not after" placement already
established for the coach's previous-workout note. Beating it triggers a
milestone notification, "[Exercise] — New personal best," and the PB is
archived and shown on the trainee's own profile above body measurements,
and again on The Journey (item P) when the goal it was set during completes.

**DECIDED 2026-08-11:** if both reps and weight go up, it's a PB. If one
goes up and the other goes down, it's left unlogged — genuinely unclear
which is the improvement, and no scoring formula is being invented to
force an answer. So four outcomes per set: more reps + same/more weight →
PB; same reps + more weight → PB; one up and one down → no change; neither
improves → no change.

**Keyed on exercise NAME, not exercise_id — proceeding on the recommendation
below since it wasn't overridden.** The same tension as the workout-comparison
feature: a coach can delete and recreate an exercise, two different coaches
can each have their own "Push-ups" row, and the wildcard-slot mechanism
(item E) lets a trainee freely pick between different underlying exercise
records for the same muscle group. Keying on `exercise_id` would mean a
trainee's push-up PB resets every time any of that happens, which doesn't
match "your push-up PB" as a trainee would expect it. Keying on a
normalised name merges those cases correctly but also merges two genuinely
different movements that happen to share a name across coaches — accepted
as the smaller cost.

**Checked when RECORDED, not when reviewed.** Rep counts already work this
way elsewhere (the trainee's own corrected count drives the vs-last-time
comparison without waiting on the coach), so a new PB would show and
notify immediately on the trainee's confirmed number. Worth confirming a
coach is comfortable with an unreviewed set being able to set a PB, since
it's a small trust extension beyond what currently exists.

**Reuses three things already built, all in the codebase now:**
- The previous-note placement pattern (before the set, not after) from the
  workout-comparison feature.
- The milestone notification mechanism and its one-high-priority-at-a-time
  rule — a new PB needs its own slot in that arbitration alongside the
  streak milestone, streak-risk, and check-in cards. Priority against the
  existing streak milestone isn't decided; recommend PB below streak
  milestone (rarer, more consequential) but above check-in.
- The Journey screen (item P) already has a card-based layout for
  goal-completion facts; "Personal bests reached this goal" is a new card
  there, not a new screen.

**New data model, not yet built:** a `personal_bests` table keyed on
(trainee_id, exercise_key), holding reps/weight/achieved_at/assigned_id,
written only by a SECURITY DEFINER function — consistent with every other
trainee-asserted number that matters in this app (the streak, the payment
ledger, workout status) being server-checked rather than client-writable.

---

## S. Make coach notifications load faster - DONE (verified 2026-08-19: N+1 query eliminated in renderCoachTrainees, batched profile lookups)

Checked the actual coach homepage load path before writing this down.
Two real, well-defined bottlenecks; two other parts of the same path are
already fine and shouldn't be touched.

**1. The four notification loaders run one after another, not in parallel.**
`renderHome()`'s coach branch does:
```
await renderHomeReviewDue(...);
await renderHomeDeclined(...);
await renderCoachHome(...);
await renderCoachTrainees(...);
```
None of these four depend on each other's output, and each writes to its
own DOM node. Run serially, total wait is the SUM of all four round trips;
run via `Promise.all`, it's roughly the SLOWEST of the four. This is the
single biggest, safest win — same class of fix as the trainee-side
`renderHome()` already went through, just the ordering this time rather
than the stale-render bug found there.

**2. `renderHomeReviewDue` fetches one trainee's name per engagement,
separately.** Inside its per-engagement loop it does two round trips —
`assignedWorkouts.list`, then a SEPARATE single-row `profiles` query for
that one trainee's `display_name` — repeated once per active engagement.
For a coach with many trainees that's N profile queries where one batched
`select id,display_name from profiles where id in (...)` would do, plus
each engagement's own two queries are sequential when they don't need to
be. `renderCoachTrainees` (a different function, also called from the same
`renderHome()`) already solved exactly this problem — it has a comment
noting it used to be "4N+1 queries" and is now "four queries total,
regardless of trainee count," via batched `.in()` calls. `renderHomeReviewDue`
should get the same treatment.

**Already fine, checked and left alone:** `renderCoachHome` (one engagements
query, then a properly parallel `Promise.all` across engagements) and
`renderCoachTrainees` (already batched to a fixed 4 queries). Worth stating
so nobody "fixes" something that isn't broken while addressing the above.

---

## T. Audio on exercise/reference recordings — DONE 2026-08-11

All videos were silent for four of six recording types. Checked `startCam()`
before treating this as a from-scratch build, and it wasn't one: audio
capture already existed, gated behind a per-call flag —

> "Pitch videos are spoken to camera, so they ask for the mic. Set videos
> and references stay silent."

So marketplace pitch videos already recorded sound; exercise sets, coach
references, video notes, and per-set feedback videos were silent by a
design decision already in the code, not an oversight.

**DECIDED 2026-08-11:** enabled for every recording type, matching the
request as given rather than scoping it down over the unaddressed gym-
privacy question. `wantAudio` is now passed for the Reference recorder,
the exercise-set recorder, the coach's "Video note," and the per-set
"Feedback video" — the two that already asked for it (goal/pitch videos)
are untouched. Preview-only calls (playback, not recording) were correctly
left alone throughout.

Consent notice updated to say recordings now include sound, and
`CONSENT_VERSION` bumped to `2026-08-v3` so every existing user is
re-prompted before microphone capture starts for them — same treatment as
the age-visibility change, since this is the same class of "a new kind of
data is now being captured" event.

---

## U. Grading: drop the numeric score, make the tags multi-select — DONE 2026-08-11

**Checked the actual review screen before logging this — it changed the
scope a lot.** The five tags in the request already existed verbatim in
the code: "Nailed it," "Good," "Watch depth," "Slow down," "Fix form."
They sat alongside a required 1–10 numeric grade (`form_grade`), and were
single-select.

**A wrong turn worth recording honestly, since it nearly shipped.** First
pass concluded the tag/comment were never persisted anywhere at all — only
`set_labels.form_grade` existed as a column, no `label` or `comment`
column did — and started writing a migration to add `form_tags text[]`
and `coach_comment text`. That was solving a problem that didn't exist:
`reviews.per_set` (a jsonb blob, written once when a review is submitted)
was already the real, working persistence path for the tag and comment —
just checked in the wrong table. Caught before running the migration;
that file is now a note explaining the wrong turn, same treatment as the
superseded v1 payment-ledger file. **No schema change was needed for this
item at all.**

While restructuring the review screen around this correction, an edit
briefly left `if(readonly){}else{}else if(...)` in the file — not valid
JavaScript — plus an orphaned closing brace from a removed wrapper.
Neither was caught by eye; both were caught by re-reading the file
directly and confirmed fixed by the smoke test passing, which is what
should be trusted here, not my own confidence.

**What actually shipped:** the numeric grade UI is gone. Tags toggle
independently (multi-select) and save as `labels: string[]` inside the
existing `reviews.per_set` blob — old reviews that saved one tag as
singular `label` still display correctly (read as a one-item array). The
"leave without saving" and "send without grading" checks now look for a
tag instead of a numeric grade. The trainee-facing read-only view (the
same screen, gated by `readonly`) shows the saved tags and comment, which
is the actual point of grading — the trainee is meant to see it.

---

## V. Coach voice-over an existing (trainee) video — DONE 2026-08-11

Coach records their own audio commentary while watching the trainee's
submitted clip play, so the trainee can watch their form with the coach
talking over it — not a second video, a voice track added to the one that
already exists.

**Built as option 1 from the two logged here** (proceeding on the
recommendation since it wasn't overridden): audio-only capture, no video
re-encoding. No muxing library, no server step.

**Genuinely new code, not a variant of anything existing** — `openRecorder`
is built around the camera (preview, pose detection, countdown), which
doesn't fit "play back a clip that already exists while capturing only
the mic." Built as its own small flow inside the review screen's shared
bottom sheet: the trainee's clip plays (muted) while `getUserMedia({audio:
true})` records; the recorder starts an instant before playback rather
than after, so a few ms of recorded silence at the front is harmless where
a missed first instant of speech wouldn't be. The clip's own `ended` event
stops the recording automatically, which is what actually keeps the two
in sync — they started together and the clip's own length decided when
they stopped.

**No schema change** — same lesson as item U: `reviews.per_set` already
takes arbitrary keys, so `voiceover_path` is just a new field in the same
jsonb blob, alongside the existing `video_path` (a full feedback video) and
`comment`. A coach can use either, neither, or in principle both; they're
independent.

**Playback is a small synced dual-track player** (silent trainee video +
coach's audio, one shared play/pause button, periodic drift correction
rather than trusting two independent media clocks to stay matched over a
whole clip) — used identically whether it's the coach previewing their own
recording before saving, or the trainee viewing it afterwards on the
read-only review screen.

**Caught before it became a real leak:** the generic review-sheet close
button and the tap-outside-to-dismiss scrim both call one shared
`closeSheet()`, which had no way to know a microphone stream was open if
someone closed the sheet mid-recording — the stream and recorder were
local to the recording function and would have been silently orphaned
with the mic still live. Tracked in a small module-level `voState` so
`closeSheet()` can stop both if it needs to, rather than assuming the
happy path (Stop, then Save) is the only way this screen gets left.

---

Risk register fully closed: storage lockdown, account deletion,
consent + age gate, private profile fields, server-enforced scheduling and
status, streak redefinition, error reporting, query batching.

Features: postpone requests + notifications, streak celebration +
milestones + shareable story, workout-vs-previous comparison, macro/weight
dashboard rework, landscape recording + post-hoc video rotation, single
rep-correction button, one-high-priority-notification rule.
