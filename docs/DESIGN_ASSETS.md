# Formtrace — design assets for an openart theme (living list)

**Purpose:** every visual element **and sound** of Formtrace that could be replaced by a designed asset.
When it is time, take this list to openart.ai (PRODUCT_LOG **EW**) and ask for **one consistent theme across
all of it** — not one-off pieces.
**Keep it current:** whoever builds or changes a visual element or a sound adds or updates its row (rule in CLAUDE.md).
**Finalised for launch 2026-11-04** — every row has a tier and a deliverable spec.
**2026-11-23: OpenArt bought for one month - the step-by-step prompts and file names are in `docs/OPENART_BRIEF.md`.**

## How to read this list
**Tier** — **L1** = needed before the pilot coaches are invited (the openart month's must-do) ·
**L2** = launch nice-to-have, same month if time allows · **Later** = waits for a feature that is not built yet ·
**Code** = drawn by the app's code; no openart asset needed, only the theme's colours and motion applied after the theme exists.
**Status** — placeholder = stand-in today · current = acceptable but generic · future = not built yet.

**Theme constraints to give openart:** dark UI first (a light theme exists); signature accent **deep gold `#E8B923`** (owner 2026-11-23, until feedback suggests otherwise; was gold `#F0D231`)
(light theme `#B8960A`); **owner 2026-11-23: lime `#C8FF3D` is excluded from the brand - black and yellow are the identity** (the app's lime still to be replaced, HZ); status red `#FF5A5A`, amber `#FFC24A`, blue `#5AB0FF`,
violet `#B79CFF`; backgrounds `#0B0E11` / cards `#151B21`. Name: **Formtrace** (owner, 2026-11-04 - not FormTrace;
wordmark today: "FORM**TRACE**" with TRACE in gold). Display face in use on the landing page: Big Shoulders Display. **Wordmark (owner 2026-11-23): Montserrat ExtraBold 800**, files `docs/brand/logo/wordmark-*.svg`; live as `wordmark.svg` / `wordmark-light.svg`; landing display face is now Montserrat too (owner option 2).
Audience: trainees and coaches; fitness, form and progress; community. Must work small (16–24 px) and on phones;
animations need a calm reduced-motion version. North star: fitness + social life + a community brand (PRODUCT_LOG FS).

**Delivery rules (all images):** master files at 2x the largest use; PNG with a transparent background unless stated;
**icons, logo and badges also as SVG** (openart produces images — trace them to vector, or have a designer finish them);
one icon family on a 24 px grid with the same stroke weight; check every item on the dark and the light theme.
AI-only art may not be copyrightable — a designer should refine the final logo (trademark still possible; check with the
Terms lawyer, DX).

## L1 summary — the must-do list for the openart month
Logo + wordmark · app icons (4 files) · notification icon · favicon · Stripe icon + logo · share image 1200x630 ·
landing page look · tab and header icon family (13) · the core workout sounds and the achievement-unlock sound.

## 1. Brand core
| Asset | Where | Tier | Status | Deliverable spec |
|---|---|---|---|---|
| Logo mark + wordmark lock-up ("Formtrace", FORM / TRACE) | Home hero (`.logo`), sign-in, landing, emails, Stripe | **L1** | **done 2026-11-23** (traced-line F + Montserrat; `docs/brand/logo/`) | SVG + PNG; horizontal lock-up, stacked lock-up, mark alone; dark and light versions; legible at 24 px tall |
| App icons | `icon-192.png`, `icon-512.png`, `icon-512-maskable.png` | **L1** | placeholder | PNG 192 and 512; maskable 512 with the mark inside the central 80% safe zone; no transparency on the maskable one | **Done 2026-11-23 (EW): outline traced-line F, deep gold on #0B0E11 (the solid F is for small sizes only - favicon, badge)**
| Apple touch icon | `apple-touch-icon.png` | **L1** | placeholder | PNG 180 x 180, no transparency (iOS adds the corners) |
| Notification bar icon | `badge-96.png` | **L1** | placeholder (DJ) | PNG 96 x 96, **white silhouette on transparent** only (Android tints it) | **Done 2026-11-23 (EW): white solid F**
| Browser tab icon (favicon) | page head | **L1** | placeholder | SVG favicon + PNG 32 and 16 | **Done 2026-11-23 (EW): `favicon.svg` + `favicon-32.png` (the SVG covers 16)**
| Colour palette and type | CSS variables in `index.html` | L1 | current | The theme may refine, not replace, the gold; name the display and text faces |

## 2. Navigation and header icons (today: Unicode symbols / emoji)
One family, 24 px grid, same stroke weight, **SVG**, an outline and a filled (active tab) state. **Tier L1** for all. **Source (recommended 2026-11-05):** an open-source family - **Lucide** or **Phosphor** (MIT licence, commercial use) - styled in the theme colours, rather than generated (consistent at 24 px, no credits). Prompts for everything else: `docs/OPENART_BRIEF.md`.
| Icon | Today | Who |
|---|---|---|
| Home | ⌂ | both |
| Library | ✎ | coach |
| Open goals | ◎ | coach |
| Trainees | ◉ | coach |
| Training | ◉ | trainee |
| Goal | ◎ | trainee |
| Notifications | 🔔 | trainee |
| Social | 🤝 | both |
| Review | ★ | admin |
| Settings gear, back arrow, close, more (⋯) | symbols | both |

## 3. Badges, marks and status pills
| Asset | Where | Tier | Status | Deliverable spec |
|---|---|---|---|---|
| Achievement icons — 27 achievements in 6 families (Start, Discipline, Effort, Body, Journey, Social) | Profile grid, unlock animation (CY) | **L2** | placeholder (family colours) | SVG + PNG 256; one shape per family, one symbol per achievement; readable at 40 px |
| Consistency badge tiers Bronze → Silver → Gold → Platinum → Diamond | streak badge row (BW) | **L2** | placeholder | SVG + PNG 256, five tiers of one design |
| Founding coach badge | coach cards (BQ) | **L2** | placeholder | SVG, works at 18 px inline |
| Referral reward tiers | Profile referral card (BN/BW) | L2 | placeholder | SVG, same family as the consistency tiers |
| Streak flame chip ("🔥 1d") | top-right header | L2 | current (emoji) | SVG flame, normal + amber "at risk" state |
| "⚡ Reviews within a day" mark | coach card (EL) | L2 | current (text + emoji) | SVG, 16 px inline |
| Verified / certification badges | coach cards (`badgeSpans`) | Code | current (text pills) | Theme colours only |
| Top 1% coach gold frame + label | pitch rows (BY) | Code | current (animated gold frame) | Theme colours only |
| "Offer accepted" pill, red "to assign" / green "to review" counts, tab badge dots | Trainees list (FD), tab bar | Code | current | Theme colours only; **tab counters: brand gold #E8B923 circle, black number, dark ring, touching the icon's top-right (IC-2, 2026-11-23)** |
| **Personal bests card - next PB is waiting** (II) | trainee Training -> Personal bests | **L1** | **done 2026-11-24** - concept `docs/brand/pb-concept.png` | Trophy timeline, overdue sort, room-to-grow bars, Try tonight |
| **Body measurements card - body map** (IJ) | trainee Training -> Body measurements | **L1** | **done 2026-11-24** - preview `docs/brand/measures-preview.png` | Gold line figure, % callouts, quarter switcher, generated comment |
| **Tutorial button + sheet** (IJ) | any card (first: Body measurements) | **Code** | **done 2026-11-24** | Small outlined pill with an "i"; bottom sheet with numbered steps. Later: one small illustration per step |
| **Calls card - times that work for both** (IK) | trainee Training -> call card; availability sheet for both | **L1** | **done 2026-11-24** - `docs/brand/calls-concept.png`, `calls-availability-concept.png`, preview `calls-preview.png` | Incoming proposal card, shared-time chips, day pills, availability bottom sheet |
| **Vacation sheet - sunset postcard** (IL) | trainee Training -> Take a vacation | **L1** | **done 2026-11-24** - concept `docs/brand/vacation-concept.png`, SVGs `docs/brand/vacation/` (postcard, flame, card, dumbbell, calendar, palm), preview `vacation-preview.png` | Gold line art traced from the concept; reusable for the paused state / welcome-back |
| **Goal tab - progress ring hero** (IM) | trainee Goal tab, active goal | **L1** | **done 2026-11-24** - `docs/brand/goal-concept.png`, `goal-concept-20wk.png`, preview `goal-preview.png` | Ring, adaptive week strip / grid, Your plan, past-goals line |
| **Social tab - friends ring + cheer deck** (IO) | trainee Social tab, knock sheet, knock match, friend profile, event card | **L1** | **done 2026-11-25** - concepts `docs/brand/social/concepts/`, SVGs `docs/brand/social/` (event art + 9 icons, traced), preview `social-preview.png` | Gold confetti in code; event art reusable for emails / posters |
| **Top bar - profile, settings, streak buttons** (IO, owner 2026-11-25) | every tab's header | **L1** | **saved, not built** - reference `docs/brand/social/concepts/top-bar-crop.png`; needs the full-res OpenArt page-top screen to trace | Round profile photo left; centred title + subtitle; gold-outlined gear button; filled gold square with dark flame for the streak. Apply with HZ |
| **Settings - profile card + look and sound** (IQ) | Settings screen | **L1** | **done 2026-11-26** - `docs/brand/settings/` (concepts, 9 traced icons), preview `settings-preview.png` | Phone-thumbnail theme picker in CSS; gold install banner |
| **Check-ins card - then and now** (IH) | trainee Training -> Check-ins | **L1** | **done 2026-11-24** - OpenArt concept A; automatic pose alignment | Before / after divider, aligned timelapse, week thumbnails, + This week |
| **Macros card - target rings** (IG) | trainee Training -> Macros | **L1** | **done 2026-11-24** - concept `docs/brand/macros-concept-week.png` (Week design used for Day too) | Rings, missed-day banner, glowing + Log columns; coach UI can reuse |
| **Weight card - goal journey** (IF) | trainee Training -> Weight | **L1** | **done 2026-11-24** - concept `docs/brand/weight-card-concept.png` | Journey bar with runner icon, pace gauge, weekly bars, day bubbles; coach UI can reuse |
| **Training calendar - Weeks view + Month view** (IE, IE-2) | trainee Training -> Calendar | **L1** | **done 2026-11-24** - concepts `docs/brand/calendar-concept-B.png`, `calendar-concept-month.png` | **Owner: the coach UI reuses these** (weeks list, month grid with week rings, session panel, tile and tab icons, gold counters) when it is redesigned |
| **Training tab tile icons** (Calendar, Weight, Macros, Check-ins, Personal bests, Measurements, Calls, Vacation) | Training tab (GK) | **L1** | **done 2026-11-23 (ID)** - OpenArt motion-trace, rebuilt as clean single paths | Progress tile icon still to make |
| **Tab bar icons** (Home, Training, Goal, Notifications, Social; coach: Open goals, Trainees) | bottom bar | **L1** | **done 2026-11-23 (IC)** - OpenArt motion-trace set, inline SVG | Library and Review icons still to make in the same style |

## 4. Celebrations, motion and progress — drawn by code
All **Code**: keep the animation, apply the theme's colours and motion style; no openart files needed.
| Asset | Where | Notes |
|---|---|---|
| Achievement unlock animation (drop-squash, ring sweep, particles) | `playUnlock` (DA) | Family colours from the achievement icons (L2) |
| Streak level-up confetti | `sbConfetti` | |
| "Day complete" celebration (check pop + confetti) | Home checklist (ES / FH) | |
| Goal celebration screen | `s-celebrate` | Optional L2 illustration behind it |
| "Your journey" recap screen | `s-journey` | Later: an illustrated recap |
| Payment tracker steps map | goal payment card (DL) | Accepted → Deposit → Training → Complete |
| Rest timer pill (small ring green → red + countdown; GN 2026-11-10 replaced the large stopwatch) | workout screen, top-right in the streak badge's place (EU / GN) | 38 px high pill, 30 px ring, no crown |
| Analysis progress ring | after a set (`#analyze`) | |
| Glisten / guide pulse effects | calendar, cards, call walkthrough | |
| Loading spinner / app loading | everywhere | Could use the logo mark (L2) |
| Training tab control-panel buttons (Calendar, Weight, Macros, Check-ins, Personal bests, Measurements, Calls, Vacation) + the large Start a session button | trainee Training tab (GK, 2026-11-10) | **Emoji placeholders** - replace with icons from the tab / header family (L2), same 24 px grid |
| Undo bar ("Removed ... Undo", 5 s) | workout builder (EZ-5, 2026-11-05) | Theme colours |
| Pull-to-refresh indicator (round, gold arrow, flips, spins) | top of the main screens (GC, 2026-11-05) | Theme colours; the arrow could become the logo mark (L2) |

## 5. Shareable images (drawn by the app)
| Asset | Where | Tier | Status | Deliverable spec |
|---|---|---|---|---|
| **Share preview (Open Graph) image** | `og:image` (EX) | **L1** | placeholder (icon-512) | PNG/JPG **1200 x 630**, logo + one line ("A real coach for every rep you record"), readable as a small WhatsApp thumbnail |
| Referral invite image 720 x 960 | `referralShareImage` (DG) | L2 | current | A background/frame PNG 720 x 960 the app draws text onto |
| Referral QR card (lime frame, FT mark) | `renderQrInto` (DG) | L2 | current | The centre mark = the logo mark (SVG) |
| Check-in photo timelapse | `s-timelapse` | Code | current | Title card and watermark use the logo |
| Check-in photo guide (head and feet outline) | camera (CS) | Code | current | |

## 6. Empty states, placeholders and illustrations
| Asset | Where | Tier | Status | Deliverable spec |
|---|---|---|---|---|
| Empty-state illustrations (no goals, no offers, no trainees, no workouts, no friends, no notifications, no applications, no achievements yet) | `.empty .ic` on many screens | **L2** | placeholder (symbols) | 8 spot illustrations in one style, SVG or PNG 400 x 300, transparent, calm |
| Sign-in / consent screen artwork | `s-auth`, `s-consent` | **L2** | current (plain) | One hero image, PNG 1200 x 800, must not fight the form |
| Video thumbnail placeholder | exercise and goal cards (`.ex-thumb .ph`) | L2 | placeholder | SVG, 16:9 and 9:16 |
| Home hero background | `s-home .hero` | L2 | current (plain) | Subtle texture/PNG, works behind text |
| Coach application screen | `s-coach-apply` | L2 | current (plain) | Reuse the sign-in artwork style |
| Avatar fallback (initials) | everywhere | Code | current | |

## 7. Camera and recorder — drawn by code
| Asset | Where | Tier | Notes |
|---|---|---|---|
| Pose overlay skeleton (joints, lines) | recorder | Code | GA-2 (2026-11-22): all body landmarks (shoulders, elbows, wrists, thumb/index/pinky, hips, knees, ankles, heels, toes; head ring with eyes and nose); gold #F0D231 two-pass strokes (soft glow under a crisp core), ring joints with a white centre, small finger/foot dots, knee/elbow angle arcs, gradient torso panel, depth-weighted widths, visibility fades, One Euro smoothing. Burned into the recorded video. |
| Record button, countdown, take review; Mirror button; sideways turn of countdown / timer / icons (GA) | recorder (`#rec`) | Code | |

## 8. Outside the app
| Asset | Where | Tier | Status | Deliverable spec |
|---|---|---|---|---|
| **Landing page — the whole look** (layout, hero, section art, typography, button) | formtrace.ie for signed-out visitors (EX) | **L1** | current (built in code) | Owner 2026-11-04: keep the copy and structure, redesign the look within the theme; hero keeps the "traced form" idea (bodyweight squat, arms forward, hip and knee traces) |
| **Landing hero figure** (the squat stick figure, `.lp-fig`, lime dots) | landing hero (EX) | **L1** | placeholder | **Owner 2026-11-23: replaced entirely by OpenArt art** (brief step 4); deep gold, no lime |
| **Stripe branding: icon, logo, brand and accent colours** | Stripe → Settings → Business → Branding (EC, FY) | **L1** | placeholder (interim: icon-512, #F0D231 / #0B0E11) | Square icon PNG ≥ 128 x 128 (works on white), horizontal logo PNG; live account too |
| **Launch animation (IS)** | Installed app, first screen | **L1** | built: img/launch.mp4 (owner's OpenArt clip, 720x1280, 620 KB) + img/launch-poster.jpg; F drawn in code from docs/brand/logo | 9:16 MP4 H.264, muted, <1 MB; source docs/brand/launch/ |
| **Start a session sheet (IT)** | Training tab | **Code** | built: concept B in CSS, inline chevron + tick SVG | docs/brand/session/ |
| **Muscle-group icons (IU)** | Workout screen nodes | **L1** | built: 15 traced line icons (14 groups + other) from OpenArt | docs/brand/muscles/*.svg, viewBox 100, currentColor |
| **Camera rail icons (IV)** | Recorder | **Code** | built: 6 inline line SVGs (flip, lines, timer, orientation, mirror, touchless) + gold record button | docs/brand/camera/ |
| **Review after recording (IW)** | Recorder review | **Code** | built: filmstrip trimmer, mute / replay rail, gold check | docs/brand/camera/review-* |
| **Asset pack (IX)** | app-wide | **L1/L2** | built: achievements (27), empty states (8), goal (8) + shop (8) icons, video placeholders - SVG; consistency / referral / founding badges and celebrations - WebP; og-image 1200x630; email header + templates | docs/brand/pack/, img/badges, img/celebrate |
| **Profile concept C (IP)** | Profile | **L1** | built: Cork banner photo, gold ring, gold tiles, accordion rows | docs/brand/profile/ |
| **Notification icons + medal (IN)** | Notifications | **L1** | built: 16 traced line icons, medal-192.png | docs/brand/notifications/ |
| **Top bar (gear, flame)** | App header | **L1** | built: traced from the Social concept | docs/brand/social/topbar-*.svg |
| **Landing page (IR)** | formtrace.ie | **L1** | built: gold hero, phone wall (real screens + traced figure), video slots for the owner's clips | img/lp-*.webp, docs/brand/landing-*-preview.png |
| **Sign-in / password-reset emails** | Supabase Auth templates (FX) | **L1** | placeholder (Supabase default, no branding) | Logo PNG 2x (max 600 px wide), gold button, footer; must work in every mail client |
| Landing display typeface: ~~Big Shoulders Display~~ **Montserrat 700/800** | landing headlines (EX) | L1 | done 2026-11-23 | Owner chose Montserrat with the wordmark |
| Email signature | contact@formtrace.ie (Titan, EH) | L2 | future | Logo PNG, small |
| Social media profile and cover images | Instagram etc. | L2 | future | Profile 1080 x 1080 (round-safe), cover per platform |
| Onboarding walkthrough art | first-run tours (EV) | Later | future | |
| Encouragement-video frame / card | EY | Later | future | |
| **Level bar** - "Level N", lime progress bar, "x exp to level N+1" under the profile photo (HI) | Profile | L2 | placeholder (code: plain bar) | Level badge / number medallion family + a level-up animation (not built yet) |
| **Shop** - Shop button, shop sheet, item icons, empty state (HI) | Profile -> Shop | L2 | placeholder (code: 🛍 / 🎁 emoji) | Shop icon 24 px; item icon set 40 px; empty-state illustration |
| **Goal category icons** - one per goal focus on the Open goals bars (HX): muscle gain 💪, strength 🏋️, fat / weight loss 🔥, endurance 🏃, mobility 🧘, rehab 🩹, technique 🎯, other ⭐ | Open goals (coach) | L2 | placeholder (emoji - owner: "good enough", replace) | 8 icons in the app family, ~28 px, legible on dark and light |
| **New goal sticker** - lime "New" pill on the avatar's top right, goals from the last 12 hours (HX) | Open goals | Code | as built |
| **Call proposal card** - date tile (month / day), weekday + time, Accept call / Suggest another time / Decline (HV) | coaching calls | Code | as built; a calendar icon could replace the 📅 emoji |
| **Weekly quest celebration** - overlay: confetti, lime ✓ badge, per-quest headline, "+N points", Share / Nice; share image 1080x1920 (HL) | Home, a weekly quest paid | L1 | placeholder (code: ✓ circle, CSS confetti, canvas story) | One badge illustration per quest (12) + story background; 0.6 s pop |
| **Quest card flip** - Today card turns sideways to "This week" quests; ⇄ switch (HK) | Home (trainee and coach) | L2 | placeholder (code: CSS 3D rotateY 0.75 s) | Card-back texture / quest icons per quest (workouts, streak, PB, macros, scale, calories, photo, call, friend; coach: review, calls, assign, streaks) |
| **Points pop** - "+N points" lime chip rising from a completed daily task (HJ) | Home checklist | L2 | placeholder (code: CSS chip, 1.5 s rise) | Coin icon + number, 1-1.5 s; pairs with the success sound |
| **Daily budget card** - calories and protein tiles set by the coach, "Got it" (HH) | Home checklist -> See today's calorie budget | L2 | placeholder (code: 🔥 / 🥩 emoji tiles) | Two icons (calories, protein) 32 px in the app family; card layout as built |
| **Daily bonus badge** - "+10 points · daily bonus" pop on the Day complete overlay (HH) | Home, all daily tasks done | L2 | placeholder (code: lime pill, scale pop) | Points coin icon + pill, 0.5 s pop; matches the points icon (GZ) |
| **Weekly quest progress card** - quest icon, progress bar x -> x+1 of N, count bump (GZ) | after a personal best (workout) | L2 | placeholder (code: trophy emoji, lime bar, scale bump) | Quest icon 24 px family + a 0.8 s progress animation (Lottie or sprite); reduced-motion still frame |
| **Quest complete celebration** - "Quest complete +N points" burst (GZ) | when a weekly quest completes | L2 | placeholder (code: pop + 14 sparks, gold / lime) | 1.2 s celebration (Lottie), points coin icon; must sit inside a card, not full screen |
| **Points icon / coin** (GZ, FS) | Profile -> Points card, quest card | L2 | placeholder (text only) | 24 px icon + 64 px coin, SVG |
| Points, shop, Events, leaderboard art; cosmetic add-ons (avatar frames, themes, celebration styles) | FL / FS | Later | future | Second openart month |
| App-store screenshots and listing art | native app (deferred) | Later | future | |

## 9. Sounds (SFX) — owner, 2026-11-04 (PRODUCT_LOG FZ)
**Placeholders built 2026-11-05 (FZ):** every **L1** sound already plays as a synthesised tone (no files yet); designed files replace them one by one, same names. Before that the app had no sounds (vibration and spoken interval announcements only, both kept).
**Behaviour rules (build, FZ):** a **Sounds** switch in Settings (on by default) plus **Workout sounds** (on by default) so
people can keep the timers and silence the rest; **never play while a video is recording** (it would end up in the coach's
review video) — the countdown before recording is the exception; quiet by default; vibration stays as well; sounds
unlock on the first tap (browsers require it). A web app cannot detect the phone's silent switch reliably — hence the switch.
**Delivery spec (all sounds):** MP3 (or AAC .m4a), mono, 44.1 kHz; UI sounds ≤ 150 ms and ≤ 15 KB; celebration sounds ≤ 2 s
and ≤ 60 KB; loudness matched across the set (UI quiet, timers clear, celebrations a little fuller); no hard clicks at the
start or end; one sonic family (same instrument palette as the theme's mood). **Licence:** commercial use. openart's audio
tools focus on voice — if they cannot make sound effects, options are ElevenLabs Sound Effects (paid plans include commercial
use) or CC0 libraries (e.g. Kenney UI Audio, Freesound CC0). Until then the app can **synthesise placeholder sounds** in code.
| Sound | When it plays | Tier |
|---|---|---|
| Button tap (soft click) | primary buttons, toggles | **L1** |
| Success | saved, submitted, offer sent, workout submitted | **L1** |
| Error / blocked | failed save, "Take a break to rest before the next set" | **L1** |
| Recording countdown 3-2-1 + go | before a set starts recording | **L1** |
| Recording start / stop | recorder | **L1** (stop plays after recording ends) |
| Rest timer — last 3 seconds ticks | rest timer (EU) | **L1** |
| Rest over (bell) | rest timer ends | **L1** |
| Interval change (walk ↔ run) | interval exercises | **L1** (with the spoken cue) |
| Workout complete | last set submitted | **L1** |
| Achievement unlock (rising sparkle, matches drop-squash) | `playUnlock` | **L1** |
| Refresh | pull-to-refresh (GC) - placeholder built 2026-11-05 | L2 |
| Sheet open / close (very soft) | bottom sheets and panels | L2 |
| Tab switch (very soft, optional) | tab bar | L2 |
| In-app notification arrived | card appears while the app is open | L2 |
| Day complete | Home checklist (ES / FH) | L2 |
| Streak level-up / consistency tier up | streak badge row | L2 |
| Goal complete | celebration screen | L2 |
| Personal best | a new best is recorded | L2 |
| Offer accepted (coach) | a trainee accepts | L2 |
| Deposit received / payout sent (coin) | payments | L2 |
| Friend request accepted / congratulations received | Social | L2 |
| Points earned / shop purchase / Event rank change | FS | Later |

## OpenArt asks from the owner review 2026-11-27 (PRODUCT_LOG IY) - not yet requested
| Asset | Where | Tier | Status | Spec |
|---|---|---|---|---|
| **Weight-only log sheet** | Home daily task "Weigh yourself" | L1 | built 2026-11-27 (code, from docs/brand/home/weigh-sheet-sample.png) | one sample; weight field only, brand gold, bottom sheet |
| **Macros-only sheet (yesterday)** | Home daily task "Log yesterday's macros" | L1 | built 2026-11-27 (code, from docs/brand/home/macros-sheet-sample.png) | one sample; kcal / protein / carbs / fat for yesterday, date shown |
| **Submitted session detail** | Training -> Calendar -> submitted session (exercises, sets, set graphics) | L1 | built 2026-12-17 (KB, docs/brand/session/session-detail-concept.png) | one sample; replace the old-colour graphics |
| **Replay player from session detail** | same section, Replay | L1 | built 2026-12-17 (KC, docs/brand/session/replay-concept.png) | one sample; match the IV camera / IW review style |
| **Weight calendar** | Training -> Weight -> log an earlier day | Code | to build | calendar of logged / missing days (no art needed unless the owner asks) |
| **Post a goal (trainee)** | Goal tab -> + Post a goal (form and flow) | L1 | to request | one sample; brand gold, step-by-step |
| **Weekly quest complete pop** | Home -> quest claimed | L1 | built 2026-11-27 (code: SVG seal, from docs/brand/home/quest-complete-sample.png) | one sample; replace the plain tick circle; use the IX quest-complete art |

| **Coach Home icons (IZ)** | Coach Home: Needs you, trainee cards, Activity, call card | L1 | built 2026-11-27 | 8 traced gold line icons in the bottom-bar style: review, call, calendar, target, macros, workout, camera, flame; docs/brand/coach-home/ |
| **Library body map (JA)** | Coach Library: exercises per muscle group | L1 | built 2026-11-27 | front + back figure, 11 groups as separate paths + outline, traced from docs/brand/library/body-map-source.png; gold fill scaled by count, dashed when zero |
| **Workouts library rows (JB)** | Coach Library -> Workouts | Code | built 2026-11-27 | compact rows with muscle-group icons (existing set), trainee avatars, unused label + bin icon (code) |
| **Coach payments (JC)** | Library -> Payments | Code | built 2026-11-28 | hero run card with segmented bar, session chips (tick / clock / cross / empty), clock icon in code |
| **New exercise screen (JD)** | Coach exercise editor | Code | built 2026-11-28 | dashed video hero with camera icon, segmented type with dumbbell / stopwatch icons, body map (JA paths) lighting selected groups |
| **Weight trend (JE)** | Home + Training -> Weight | Code | 2026-11-30 | sparkline trace and fill in brand gold (--ch-weight) |
| **Day bonus claim animation (JF list)** | Home daily card, all tasks done -> Claim +10 | Code | built 2026-12-10 (claimBurst: ring, F-coin burst, rising +10) | celebratory claim moment for the 10-point day bonus |
| **Your journey screen (JF list)** | Goal complete -> Your journey | L1 | built 2026-12-10 (JH, docs/brand/journey/journey-concept.png) | redesign of the pre-OpenArt screen (docs/brand/journey/journey-current.png) |
| **Completed-goal survey (JF list)** | Survey after a goal ends | Code | built 2026-12-10 (JK: one question per screen, thin bar without numbers) | polish the survey UI |
| **Post a goal (JF list)** | Trainee Post a goal | L1 | built 2026-12-10 (JI, docs/brand/journey/post-goal-concept.png) | reimagine the form (docs/brand/journey/post-goal-current.png) |
| **Goal share image (JF)** | Your journey -> Share | Code | built 2026-12-10 | 1080x1920, gold line icons, traced F + formtrace.ie (docs/brand/journey/share-image-preview.png) |
| Coach Library tab icon (JO) | Code | Outline open book, 24-px stroked SVG, currentColor (grey / gold active); concept docs/brand/icons/library-book-concept.png |
| Confirm dialog + handshake icon (JP) | Code | Gold hairline card, traced handshake (docs/brand/icons/confirm-handshake.svg), check / warning line icons; concept docs/brand/journey/confirm-dialog-concept.png |
| Counter-offer card + balance-scale icon (JQ) | Code | Gold-bordered floating card, price stepper + slider, chips; concept docs/brand/journey/counter-offer-concept.png |
| **Confirm dialog line icons (JP follow-up)** | Confirms that still pass an emoji: "Mark this goal complete?" (trainee + coach, 🎯), "Reopen this goal?" (↩), "Send this review to X?" (📝), "Leave a review" (⭐) | L1 | built 2026-12-17 (KD, sheet docs/brand/icons/confirm-icons-sheet.png) | one sheet of 4 gold traced-line icons in the JP dialog style (docs/brand/journey/confirm-dialog-concept.png): target / goal complete, reopen arrow, review note, star; traced to SVG and added to `CF_IC` |
| Home bento tiles (IA phase 2) | Code | 3 + 3 tiles (Streak, Points, Level / Calories, Weight sparkline, Reviews), New review cards with gold play disc; concept docs/brand/home-concept-b-dark.png, preview docs/brand/home/bento-preview.png |
| Coach counter panel + arrows-balance icon (JV) | L1 | built 2026-12-11 | traced icon docs/brand/icons/counter-scale.svg; concept docs/brand/journey/coach-counter-concept.png |
| Coach calendar (JY) | Code | Weeks / Month as on the trainee tab; gold Assign, dashed calorie-goal / call chips; preview docs/brand/journey/coach-calendar-preview.png |
| Landing loop 1 - home push-up (JZ) | L1 | `img/lp/lp-pushup.mp4` + poster; owner's rep, OpenArt Recreate Video (person only, 480p), lines by our tracer (app drawFigure); 540x960, 4 s, no sound |
| Landing loop 2 - coach feedback (JZ) | L1 | `img/lp/lp-coach.mp4` + poster; traced RDL + Veo coach clip in gold corner frame, pause + gold circle on hips, "Maximise your squat depth"; 540x960, 7 s, no sound |
| Landing loop 3 - squat comparison (JZ) | L1 | `img/lp/lp-compare.mp4` + poster; owner's two squats, Recreate Video with room change (living room / studio, camera pinned), traced, split screen You | Your coach, gold foot circles, Heels lift / Heels down; 540x960, 5 s |
| Apply-to-coach card (KA) | Code | Trainee profile, under the level bar: gold whistle line icon in a ring, gold "Apply to coach" pill; pending variant |
| Coach application v2 (KE) | Code | Five gold-bordered sections with traced line icons (pin, rosette, speech bubbles, euro, star), language chips, dashed upload, euro inputs; restyled 2026-12-17 to the approved sample docs/brand/coach-apply/apply-v2-concept.png (ringed icons, inset labels, progress line) |
| Split screen + coach labels (KF) | Code | You / Coach tags, gold 2 px divider, gold circle + gold pill label (dark text) drawn on the canvas; label chips gold outline / filled; matches landing loop 3 |
