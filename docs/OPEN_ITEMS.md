# Formtrace - open items (extracted from PRODUCT_LOG, 2026-12-11 16:05)

Only items not yet done. (O) = owner, (C) = Claude. Codes link to `## XX.` sections in PRODUCT_LOG.md.

## 1. In progress - app redesign
| Item | What is open | Waiting on |
|---|---|---|
| **IY** 5-6 | Calendar session detail and replay redesigns | Owner screenshots |
| **JG** | Measurements tile reported "below Personal bests" (order unchanged since 25 Nov) | Owner screenshot |
| Older confirms | Line icons for 🎯 / ↩ / 📝 / ⭐ confirms - on the OpenArt shopping list (DESIGN_ASSETS) | Owner go to generate |
| **FZ** | Sound effects are placeholders (designed files / L2 later) | Later |

## 2. Go-live path (in order)
| # | Item | Status |
|---|---|---|
| 1 | Security owner tests **GD-T1, GF-T2..T4, GG-T1..T6, GH-T2..T5** | Pending (required before live keys) |
| 2 | **GI-2** add 4 Stripe webhook events; **GI-3** CSP behind `?csp=1` to switch on after testing | Owner steps / test |
| 3 | **GJ** code health - part 1 done (DB vs app all clear, `tools/db-check.mjs`); part 2a money tests done (`supabase/tests/money_rules.sql`); left: schema from live DB, payment catch logging, accessibility | In progress |
| 3b | **JU** weekly charge can exceed the weekly price (finding from the money tests; fix proposed) | Owner go |
| 4 | **DW** live keys and go-live (O + C) | Not started |
| 5 | **EG** live test payment with the **ED** code | After DW |
| 6 | **EB** flip `payments_via_stripe` to 1 | After EG |
| 7 | **EA** confirm processing rates on Stripe IE pricing (O) | Open |
| 8 | **ED** promo code: confirm redemption limit and expiry (O) | Open |
| 9 | **EJ** chargebacks: Radar rules | Next |
| 10 | **EI** business bank account | Postponed (owner) |
| 11 | **DX** Terms of Service: 28 bracketed items, lawyer review, publish + Stripe URL | Postponed (owner) |
| 12 | **FY** Stripe branding final (icon upload) | Open |
| 13 | **FT** make the repo private (GitHub Pro) - repo is still **public** | Owner step |

## 3. Pilot
**DK** pilot price and terms with coaches · **BU / DF** walk the test day · coach invitations + Founding grant SQL · **BP** seed trainee goals (remove the 12 demo goals from **HW** first) · **BL** first real transaction · **CB** launch timeline after the pilot.

## 4. Owner tests waiting
`docs/TEST_QUEUE.md`: **128 unticked lines** (security ones first, then GC pull-to-refresh, HA-HZ, IB-JR features). Added 2026-12-11: IA-T1 (Home bento), IZ-T1 (inline call Accept), JS-T1 (claims on a second device), JT-T1 (exact per-session price). Not yet queued: JN-JR (offer view, Library icon, confirm, counter offer, decline with reason).
SQL journal: 2 read-only checks still `given` (GE refund status, GI-2 test alert).

## 5. Logged, not started
**HA** one points reward system (daily / weekly / monthly) · **GU** goal-gradient effect · **FR** admin.formtrace.ie control panel · **FX** refine the sign-in emails · **FB** management calendar · **EH** DMARC -> quarantine.

## 6. Backlog (unordered)
**ET** macro-app connectivity · **FK** smartwatch steps / health metrics · **EV** onboarding walkthroughs · **EX** SEO · **EY** encouragement videos · **EZ** coach-experience refinement · **BH** marketplace polish · **CN** remaining test-day findings · tutorials planned: how to do macros, how to weigh yourself.

## 7. Later / blocked
Later: **BR / BS** rewards that need payments · **CZ** achievement tiers (after a month live) · **DE** equipment tag · VAT advice. Blocked: **CX** iPhone (no device) · **AA / AH** (need a repro).
Dated: **FA** 30 Sep 2027 - formtrace.ie renewal check (expires 30 Oct 2027). OpenArt plan: Plus, monthly - check the renewal date in OpenArt (not visible to Claude).
