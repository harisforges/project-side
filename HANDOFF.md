# ⏸ TAKUSUT IS PAUSED (since 29 Dec 2026)

Haris paused the business "for a while until I say something". **Do no Takusut work and send no Takusut reminders until Haris says "start again".**

**When Haris says "start again":**
1. Day 0 = that day. Re-date everything from the checklist's **Get ready** section: Get ready (day 0) → social accounts + shop applications (day +1) → suppliers (day +2) → quotes (by day +5) → pay (day +7) → packaging (+7 to +8) → dashboard/admin (+9 to +11) → stock lands (~+17) → **Day 1 ≈ +21**. Gates follow Day 1 (+6, +20, +29, +44, +59).
2. Read the checklist artifact (https://claude.ai/artifact/6p5mwE9KG3WEZ3QHykprHb) state JSON. **Keep all ticks and status answers.** Currently nothing is ticked; Q1 = A, Q7 = A.
3. Recheck the calendar against the new dates: Chinese New Year (1688 shutdown ~25 Jan–22 Feb 2027), Ramadan (~8 Feb) and Raya (~10 Mar) 2027, paydays, mega sales. Redo the first-order size (decision 13) for whatever supply gap applies then. If the restart is after ~Mar 2027, the CNY logic no longer applies; size for normal air/sea lead times.
4. Re-verify fees and policies (TikTok commission rate, the Platform Support Fee waiver, SST on shipping) before relying on them; they will be stale.
5. Update RESTART-PLAN.md, rules.json (day1_default, supplier_shutdown), 0002_seed.sql timeline, the checklist (remove the PAUSED line in the subtitle, re-date the sections) and this file; commit and push to claude/new-session-6eyphe.
6. Then message Haris: open status questions (A–D), any spend decision, and the next steps from Get ready with if-stuck fixes.

The open spend decision from 28 Dec (first order: A 170 / B 200 / C 120 kits) was **not answered**. Re-ask it on restart with fresh numbers.

---

# Handoff: state of the project (written 10 Dec 2026, last confirmed progress 13 Nov 2026)

Read this right after `CLAUDE.md`. It tells a new Claude session where things stand.

## Where everything lives
- `CLAUDE.md`: operating brief (role, constraints, plan, rules)
- `RESTART-PLAN.md` (10 Dec): **new order and dates** for the RUNBOOK steps. 12.12 dropped, projected Day 1 = 4 Jan 2027, 8 Jan sea order replaced by an 18 Jan CNY air top-up check
- `RUNBOOK.md`: **the A-to-Z plan Haris follows.** Parts 0–8, with 📤 checkpoints where Haris reports back
- `decisions/00-decisions-log.md` + `decisions/01–11`: every decision with reasoning, sources and steps
- `research/`: item-1 validation data (`01-product-validation-template.xlsx/.csv`), supplier quote template
- `dashboard/`: Cloudflare Worker + D1 ops dashboard (built and tested locally; deploy steps in `README.md`). Thresholds in `dashboard/config/rules.json`
- `site/guide/`: public grooming guide for takusut.com/guide
- `data/seed/`: dashboard backups; slash commands read the newest one
- `.claude/commands/`: `/daily` `/weekly` `/gate` `/reorder` `/decide`

## Decided (13 Nov)
- **Hero:** long-hair self-cleaning slicker, sold as the **3-Step Kit** (slicker + two-sided comb + face comb). The fur roller was dropped. One listing with 3 variations: Kit RM39.90 / 2-Cat Kit RM54.90 / Brush only RM24.90.
- **Brand: TAKUSUT. CONFIRMED.** MyIPO, TikTok, Shopee, Lazada and TikTok Shop searches all clear. Still unconfirmed: whether the MyIPO search covered `KUSUT` and `TAKU` too.
- **Unit economics risk:** the TikTok pet-grooming commission may be **16.74%** after 31 Oct (inferred). That gives **RM8.48/kit**, which fails the RM10 rule; at 11.88% it is RM10.42. Haris must screenshot the Seller Center rate card (RUNBOOK Part 6, Thu 19). GMV Max floor is 2.6 until that is confirmed.
- **First stock:** 120 kits by air via 1688 + a Malaysian forwarder (about RM1,780). Last pre-CNY sea order must be paid by **8 Jan 2027**.
- **Spending choices made by Haris:** MyIPO trademark after the Day-45 gate only. takusut.com bought.

## Done by Haris (confirmed in chat up to 13 Nov)
- ✅ Brand availability checks
- ✅ takusut.com bought on Cloudflare (USD 11.17/yr)
- ✅ hello@takusut.com → takusut Gmail via Cloudflare Email Routing, tested
- ⛔ TikTok + Instagram sign-up **blocked by phone verification** → fix: a business prepaid SIM (RUNBOOK Part 0.1)

## Unknown: ask Haris first
Nothing has been reported since 13 Nov, and today is 10 Dec. Planned Day 1 was 26 Nov, but it moves with stock arrival. **Ask for a status update** before giving any advice:
1. Business SIM bought? TikTok / IG / FB accounts created?
2. TikTok Shop and Shopee: applied / approved / rejected?
3. Suppliers ordered? Stock arrived? QC result?
4. Dashboard deployed? Any backup in `data/seed/` newer than 2026-11-13?
5. Listings live? Actual Day 1 date? Orders, creators and samples so far?
6. Commission rate-card screenshots taken?
7. Item-1 snapshot 2 done (`sold_snapshot2` + `rating_count` in the research sheet)?

Then:
- recompute gate dates from the real Day 1
- check whether 12.12 (10–12 Dec) and the 8 Jan sea-order cut-off are still achievable
- continue from the first unfinished RUNBOOK step

## Working style Haris asked for
- One complete, detailed plan with "if stuck" fixes. **Avoid back-and-forth**; anticipate blockers.
- Decide; only ask (A–D, recommended first) for unrecoverable spend, account risk, or legal/tax.
- Haris uploads files to GitHub (web upload) or pastes in chat. Uploads sometimes arrive as `name (1).xlsx`; merge them into the canonical file.

## 10 Dec session
- Status questions sent to Haris; answers pending. Once they arrive: update `RESTART-PLAN.md` dates, set `last_sea_order_before_cny` in `dashboard/config/rules.json` to match decision 5 there, and log the 10 Dec decisions in `decisions/00-decisions-log.md`.

## Update 10 Dec (later)
- Haris: **restart the plan from scratch, starting around 28 Dec 2026.** RESTART-PLAN.md dates (Day 1 = 4 Jan) are superseded. A scheduled message fires 28 Dec 09:00 MYT to re-plan from Part 0.
- **Brand identity chosen 10 Dec:** Logo 4 Comb cat · Tagline 1 "Tak kusut lagi." · Theme A Oat & Ginger. See `decisions/12-brand-identity.md`; files in `site/brand/` (avatar, logo light/dark, mark, 5 cm sticker, header). Accent is now `#A9552C`.
- **Checklist re-dated 11 Dec:** Part 0 = Mon 28 Dec, pay stock Mon 4 Jan, arrival target Thu 14 Jan, **Day 1 = Mon 18 Jan 2027**. Gates: Day 7 = 24 Jan, Day 21 = 7 Feb (CNY), Day 30 = 16 Feb, Day 45 = 3 Mar, Day 60 = 18 Mar. First order expected ~170 kits (not 120) to last through the 1688 CNY shutdown; needs Haris's OK before paying. RESTART-PLAN.md and rules.json not yet updated (28 Dec run).

## 28 Dec 2026 (scheduled restart ran)
- Checklist state: **nothing ticked**; Q1 = A (no SIM/accounts), Q7 = A. Dates unchanged (Day 1 = **18 Jan 2027**).
- New: `decisions/13-restart-cny.md` (timeline, CNY shutdown ~25 Jan–22 Feb, first-order size options), `RESTART-PLAN.md` rewritten for the 28 Dec start.
- Dashboard: `rules.json` day1_default 2027-01-18, `inventory.supplier_shutdown` + `post_cny_reorder_check` replace the 8 Jan sea cut-off (rules.js alerts + ration message; tests 9/9 pass); no-transfer months Jan–Feb 2027; `0002_seed.sql` timeline/events re-dated. `/reorder` command updated.
- **Waiting on Haris:** first-order size (A 170 recommended / B 200 / C 120) before Mon 4 Jan; status Q2–Q6 assumed A because Q1 = A.
- Next Claude checkpoints: supplier quotes (~2 Jan) → pick supplier + final qty; shop application results.
