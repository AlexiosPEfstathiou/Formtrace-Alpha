# CLAUDE.md — working rules for Formtrace Coach

Read this first, then `docs/HANDOVER.md` (where things stand) and `PRODUCT_LOG.md`
(every item, decision and finding, newest items at the top of the index).

## Session routine - two Claude accounts, one repository (owner rule, 2026-10-29)
The owner works from **two Claude accounts** (Lilly and personal). Neither can see the
other's chats or memory - **this repository is the shared memory.**
1. **Start of every session:** `git pull`, then read **this file**,
   **`docs/HANDOVER.md`** and **`supabase/SQL_JOURNAL.md`** before doing anything else.
2. **Every 5 owner prompts** in a session: update `docs/HANDOVER.md` (state, plan,
   decisions, blockers) and this file (any new rule or convention), commit
   "Handover refresh", push. Also do it before the session ends. (Last refresh: 2026-12-17 21:40, personal account - KE done, JZ all three loops live, KF proposed; see top of HANDOVER. Before: 2026-12-17 12:20, personal account - KA-KD built, KE sample requested, OpenArt month ends ~23 Dec; see top of HANDOVER. Before: 2026-12-14 11:50, personal account - JZ loops 1-2 live, loop 3 waits for squat clips; see top of HANDOVER. Before: 2026-12-14 09:05, personal account - JZ landing loops in progress, exercise-video rule; see top of HANDOVER. Before: 2026-12-11 22:55, personal account - GJ done, JU-JY built (cycle ceiling, coach counter panel, counter lock, coach claims, coach calendar); see top of HANDOVER. Before: 2026-12-11 17:20, personal account - JS/JT built, IZ closed, IA phase 2 built, GJ part 1 (db-check) done; see top of HANDOVER. Before: 2026-12-11 16:30, personal account - JN-2, JO-JR built, JS / JT logged, docs/OPEN_ITEMS.md added; see top of HANDOVER. Before: 2026-12-11 14:40, personal account - JK-JN built (survey, quest flip, Send an offer, trainee offer view); see top of HANDOVER. Before: 2026-12-10 11:45, personal account - JD-JJ built, boot-check added after the TDZ outage; see top of HANDOVER. Before: 2026-11-28 00:45, personal account - JA Library (+ muscle_groups SQL applied), JB Workouts, JC Payments built; see top of HANDOVER. Before: 2026-11-27 19:50, personal account - IY built except session detail / replay, IZ coach Home built, coach Library OpenArt sample pending; see top of HANDOVER. Before: 2026-11-26 20:30, personal account - top bar, IN notifications, IR landing, IB/IB-2 claim buttons built (quest claim SQL applied); IA waits for the bento concept image; see top of HANDOVER. Before: 2026-11-26 13:00, personal account - IV camera, IW review (mute SQL applied), IX asset pack cut + wired, HZ lime -> gold + component states, IP profile built; next IR landing; email templates to paste; see top of HANDOVER. Before: 2026-11-26 12:00, personal account - IT Start a session sheet built (concept B), IU workout screen built (B1 trace line + muscle-group icons, Can't train today removed), IV camera concepts pending; see top of HANDOVER. Before: 2026-11-26 11:00, personal account - IS launch animation built (owner clip + F drawn in code; OpenArt prompting stopped by owner to save credits); IP profile, IR landing, IN notifications (needs icon sheet), HZ still waiting; see top of HANDOVER. Before: 2026-11-25 22:20, personal account - IM Goal tab built, IN notifications waiting for the icon sheet, IO Social tab built (events SQL applied); see top of HANDOVER. Before: 2026-11-24 19:40 - IK Calls availability built (SQL applied via MCP), IL vacation sheet built (SVGs traced), IM Goal tab concepts pending; see top of HANDOVER. Before: 2026-11-24 19:20 - IJ measurements body map + tutorial button built, IK Calls concepts pending; see top of HANDOVER. Before: 2026-11-24 11:45 - IE-II Training tab cards redesigned (calendar, weight, macros, check-ins with photo alignment), PB concepts pending; see top of HANDOVER. Before: 2026-11-23 23:40 - brand set (logo, wordmark, icons), IA-ID logged/built, rewards-are-claimed rule; see top of HANDOVER. Earlier the same night: logo chosen: traced-line F in deep gold #E8B923 (docs/brand/logo/); HZ app recolour waits for go. Before that, 2026-11-22 night: HV-HX, GK-2, GI finished (webhook + payment functions deployed, CSP behind ?csp=1), DN closed, Open goals teaser bars + demo goals (remove later); all SQL run; see top of HANDOVER.)
3. **Every SQL command handed to the owner** gets a row in `supabase/SQL_JOURNAL.md`
   (status `given`); when the owner confirms, mark it `run ✓` with the result. Never
   assume SQL was run - check the journal, or run its verification query.
4. **Every decision** goes into `PRODUCT_LOG.md`, not only into a chat.
5. **One machine active at a time:** pull before starting, push before stopping;
   allocate the next item code only after pulling.
6. **If a push is rejected, the other account has pushed.** Fetch, read its commits
   (`git log HEAD..origin/main`, `git show`), treat its decisions as current, and
   re-apply only what is new on top - never force-push.

## What this is
A coaching PWA: trainees post goals, coaches pitch, trainees record sets, coaches
review with tags, voice-over and drawing. **Single file app** — `index.html` holds
all HTML, CSS and the ES module; `store.supabase.js` is the data layer; `sw.js` the
service worker. No build step. Hosted on GitHub Pages from `main`; backend Supabase.

## The rules that prevent breakage (all learned the hard way — see PRODUCT_LOG)
1. **Verify before building.** Read the actual code before assuming a feature is or
   is not there. Several "missing" features already existed.
2. **Every edit is anchored and verified.** Replace by a unique, exact anchor; check
   the anchor occurred exactly once; report each anchor's result. **Never push if any
   anchor missed** — the gate cannot see a skipped edit. **Assert the expected number
   of anchors** (an empty result must fail, not pass), and never name a PowerShell helper
   after a built-in alias (`R`, `h`, `r`, `ls`, `cd`…) - it silently runs the alias.
3. **The gate must pass before every push** — all four checks:
   ```
   node tools/check.mjs                                        # parse + ids smoke test → must print PASSED
   node tools/toplevel-check.mjs index.html /tmp/ft_mod.mjs    # module evaluates at top level → TOP-LEVEL OK
   node tools/render-check.mjs index.html /tmp/ft_render.mjs   # runs every render* for trainee and coach → RENDER CHECK OK
   node tools/store-check.mjs index.html store.supabase.js     # every store.x() the app calls exists → STORE CHECK OK
   ```
   **Plus a fifth check (2026-12-10):** `node tools/boot-check.cjs` (run where `@supabase/supabase-js@2` and `playwright`
   resolve - e.g. `npm i --no-save @supabase/supabase-js@2` in a scratch folder and run it from there) loads the app in real
   Chromium and must print `BOOT CHECK OK`. The stub gate passed while a top-level line read a `const` before its definition
   (TDZ) and the whole app hung on "Starting Formtrace" - **top-level code must not call anything that reads a const declared
   further down; do such work inside a function that runs later.**
   **Database check (GJ, 2026-12-11):** after SQL changes, `node tools/db-check.mjs` prints one query; run it (MCP or SQL editor) - all four arrays must be empty (every RPC exists + callable, every table exists, RLS everywhere).
   **Money tests (GJ, 2026-12-11):** after any change to a payment function, run `supabase/tests/money_rules.sql` as one query - it rolls itself back; every row must say pass = true.
   (`tools/gate.ps1` runs all three on the original Windows machine; its paths are
   hard-coded there.) Push only when **anchors all landed AND the gate passed**.
4. **No `//` comments inserted mid-line** in a one-line JS statement — it comments out
   the rest of the line and broke the live module once. Use `/* … */`.
5. **Supabase `rpc()` / query builders are thenable but have NO `.catch`.** Use
   `.then(...)` or wrap in `Promise.resolve(...)`. (This hid the coach homepage for a
   week; render-check now catches it.)
6. **`profiles` has column-level grants.** A new column the client writes needs
   `grant update (col)` — or, better, write through a `security definer` function, as
   every recent feature does.
7. **Every trigger that is a side effect (push, achievements, badges, anything not the action itself) catches its own errors** - DQ: an achievement trigger without this blocked goal completion for five weeks. Read NEW fields of a trigger shared across tables via `to_jsonb(new)->>'field'`. Originally: **every push trigger catches its own errors** (`begin … exception when others`), so
   a notification can never block the write it describes. Keep it that way.
8. **Migrations must be safe to run before their dependencies:** guard references to
   optional tables (`to_regclass('public.push_outbox') is not null`).
9. **Give the owner the SQL in the reply** — always, in full — and say what the final
   `select` should show.
10. **Never put secrets in the repo or the chat** (including Stripe `sk_…` keys and webhook signing secrets). The Supabase anon key in
    `config.js` is public by design; the service role key and the VAPID private key
    are not (Edge Function secrets only).
11. **Log honestly.** Every change gets a PRODUCT_LOG entry: what, why, what was not
    done, and any mistake made on the way.

## Conventions
- New product items take the next two-letter code (last used: **KF**; next **KG**) - **always check the log for the highest code before allocating: both accounts write items**,
  with an entry under its own `## XX.` heading and a row in the index table.
- Copy: British English, sentence case, no exclamation-mark spam; buttons say what
  happens ("I've paid", "Received ✓").
- Lime (`--lime`) means tappable. Dark theme first; both themes must work. **Owner 2026-11-23: lime is excluded from the brand - black and yellow are the identity (HZ: replace the lime). Brand yellow = deep gold `#E8B923` (owner 2026-11-23, until feedback suggests otherwise); logo = traced-line F, files in `docs/brand/logo/`.**
- **Tutorials (owner 2026-11-24, IJ):** a card that needs know-how gets a small, discreet but visible "How to ..." pill (`tutorialBtn(key,label)`) that opens a step-by-step sheet (`openTutorial`); content lives in `TUTORIALS` in index.html. First: how to measure yourself. Planned: how to do your macros, how to weigh yourself, and more.
- Achievements and the Consistency badge are **friends-only**, never public.
- **Rewards are claimed, never auto-paid (owner 2026-11-23, IB):** every points reward - daily tasks, weekly quests, daily bonus, and any future monthly / yearly reward - shows a gold "Claim +N" button when earned; points move only on tap.
- **Exercise video with OpenArt - the only method (owner 2026-12-12, JZ):** OpenArt's own video models do not understand fitness movements, so **never generate a movement from a prompt** (Veo / Kling text or image-to-video). Instead: (1) the owner films the correct rep on a phone; (2) Claude trims it to one rep (4 s minimum, sound off, 1080x1920) and sends it back for the owner to upload through the OpenArt picker; (3) **Recreate Video (video-swap) changes ONLY the person** (and face) from an approved still - same room, background, lighting, camera and framing, prompt "recreate this video exactly, frame for frame ... do not change, smooth or reinterpret the movement"; changing the room too lets it repaint the movement (it drifted). 480p is enough for the landing phone frames (~345 credits per 4.2 s clip; 720p 675, 1080p 1,580) - quote and confirm before each run. Clips with no exercise (a coach talking) may still use Veo. Formtrace lines are drawn afterwards by our own tracer, never by OpenArt. **Refinement (2026-12-17, loop 3):** the room may change too when the owner asks, provided the prompt pins the camera (same low position, whole body head to feet visible, nothing in the foreground) - a kitchen take without that hid the legs behind a worktop. Run one clip first and check it frame by frame before the second.
- **OpenArt credits (owner 2026-11-26):** ask before a paid generation if the brief is at all ambiguous; when takes keep failing, stop prompting and build the rest in code.
- The owner prefers concise, formal replies; screenshots identify UI problems fastest —
  ask for one on the first "doesn't work" report, and read Review → Client errors.

## Open items (owner, 2026-12-11)
`docs/OPEN_ITEMS.md` lists only what is still open. When an item is logged, finished or changes status, update its line there as well as in PRODUCT_LOG.

## Design assets list (owner, 2026-11-02)
Whenever you build or change a visual element (icon, badge, animation, illustration, shareable image, empty state, branded email or page) **or a sound**, add or update its row in `docs/DESIGN_ASSETS.md`, with its tier (L1 / L2 / Later / Code) and spec. It is the brief for the openart theme (PRODUCT_LOG EW).

## Last session (2026-11-05 to 2026-11-10, work account)
Read the top of docs/HANDOVER.md ("Session 2026-11-05 to 2026-11-10"). **Whole-repo security review: items GD-GJ; GD, GE, GF, GG,
GH built and all their SQL run** (details in the git-ignored `docs/private/` on the work laptop). **Open: `refund-send` is not
deployed under that name (404)**; owner tests in `docs/TEST_QUEUE.md` (security ones first); GD step 4; GI; GJ. Product: **GK
trainee Training tab as a control panel**, GA camera first pass, EZ builder fixes + EZ-6 / 6b cumulative notes, FZ sounds (passed),
GC pull-to-refresh, EW openart brief. No SQL pending. Next item code: **GP** (GO = notification-tap fix, 2026-11-11; GL, GM, GN were used by the personal account on 2026-11-10 evening: Training-tab scroll fix, camera-denied steps, rest-timer pill).

## Session before (2026-11-04 night, personal account)
FU verified; FP refund push passed on the phone; EJ dispute tests 1-2; EJ part 3 (a card dispute cancels the goal and its payouts);
GA camera logged; GB weekly report logged. EJ part 3 test (fresh 0259 payment) still to do from the personal account.
## Brand name (owner, 2026-11-04)
Write **Formtrace** (not FormTrace) in all new text. Older text is swept under PRODUCT_LOG FV when the owner says go.

## Expense log (owner, 2026-11-04)
Whenever a cost starts, changes or stops (a subscription, a plan change, a domain, a fee), add or update its row in `docs/EXPENSES.md` (PRODUCT_LOG FW).

## Test queue (owner, 2026-11-05)
Every owner test that is built and waiting goes into `docs/TEST_QUEUE.md` (grouped by where the owner will be in the app). Tick or remove lines when the owner reports results, and mirror the result in PRODUCT_LOG.
**Test interview (owner, 2026-11-05):** when the owner says he has tested the app (e.g. after a workout), **interview him through every pending line of `docs/TEST_QUEUE.md`**, one group at a time in the file's order - ask what he saw for each test (pass / fail / not tried), ask a follow-up on any failure (device, screen, what happened, which side for GA-T4), then tick passes, log failures as findings in PRODUCT_LOG, and keep "not tried" lines in the queue.

## Security rules (review 2026-11-10)
- **Every `revoke execute on function` names `public, anon, authenticated`** - on Supabase `from public` alone locks nothing. Internal functions get no grant; functions the app calls get `grant execute ... to authenticated`.
- User-written text is inserted with `escapeHtml` / `textContent`, never raw; URLs built from user text use `encodeURIComponent`.
- New tables: row-level security on, and write access by column (like `profiles`), not `for all`.
- **While the repo is public, exploit detail goes in `docs/private/` (git-ignored), not in committed files.**
- **Edge Functions (2026-11-11):** redeploying means updating the EXISTING function - never create a second one (an old copy, `smooth-service`, kept running unprotected code for a day). A function's URL is fixed at creation and may differ from its name (`refund-send` = `/functions/v1/super-api`); test at the URL shown in the Edge Functions list. The deployed set must equal the six folders in `supabase/functions/`.
