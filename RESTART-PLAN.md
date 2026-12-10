# Restart plan from 10 Dec 2026 (replaces the dates in RUNBOOK.md)

The steps in `RUNBOOK.md` still apply. **Their dates don't**: nothing has been reported since 13 Nov. This file puts the steps in a new order with new dates. **Skip any step you have already done.** The status answers in chat tell Claude which steps those are.

Base case below: **only the 13 Nov items are done** (brand, domain, email). If you're further along, the dates move earlier.

## What changed and why (decisions, 10 Dec)

| # | Decision | Why |
|---|---|---|
| 1 | **12.12 is dropped.** No stock and no listing yet, so there's no 12.12 test. **1.1 is also out.** The first campaign is **payday 25 Jan**. | Stock takes 9–16 days from payment. |
| 2 | **Shop applications move first** (Fri 11 Dec), ahead of suppliers. | Review takes 1–5 working days and is now the longest wait. Stock and approval then finish at about the same time. |
| 3 | **Projected Day 1 = Mon 4 Jan 2027** (if the order is paid by Mon 14 Dec). Day 1 is still **the day the listing goes live with stock in hand**. | Pay 14 Dec + supplier dispatch 1–3 days + China domestic 1–3 days + air 3–7 working days, with the Christmas holiday slowing customs and couriers → arrival **23 Dec – 4 Jan, target Mon 28 Dec**. Then QC, photos and listings take 2–3 days. |
| 4 | **Gate dates (if Day 1 = 4 Jan):** Day 7 = **10 Jan** · Day 21 = **24 Jan** · Day 30 = **2 Feb** · Day 45 = **17 Feb** · Day 60 = **4 Mar** · Day 90 = **3 Apr**. | Same gate rules, shifted. Set Day 1 in the dashboard and the dashboard recalculates every date. |
| 5 | **The 8 Jan pre-CNY sea order is cancelled.** It is replaced by a **CNY air top-up check on Mon 18 Jan** (Day 15): if the 7-day average is **3+ orders/day** or one video has **10+ orders**, air-order **100 kits** (about RM1,450, *assumption*) and pay by **Wed 20 Jan**. Otherwise, no reorder. | You'd have only 4 days of sales by 8 Jan, too little to justify a sea order. CNY is 6–7 Feb 2027. 1688 suppliers typically stop shipping about 2 weeks before and restart about 2 weeks after (*assumption, confirm with the supplier*). Stock ordered after ~20 Jan probably doesn't move until late Feb. |
| 6 | **The first order stays at 120 kits** (150 slickers + 130 two-sided combs + 130 face combs). | The hero is still unproven. The CNY risk is handled by decision 5, not by buying more upfront. |
| 7 | **Products are uploaded only once stock is in hand.** | The RM0.54/order Platform Support Fee waiver runs for 120 days from the **first product upload**. Uploading early burns waiver days and risks late-dispatch penalties. |
| 8 | **The RFQ gets one extra line** asking for the supplier's CNY shutdown dates (below). | Tells us whether the 18 Jan top-up is realistic before we pay. |

Extra line to add to the end of every 1688 RFQ (RUNBOOK 2C steps 4–5):
```
另外请告诉我：春节放假从哪天到哪天？1月20日下单的话，春节前还能发货吗？
```
("Also: what are your Chinese New Year holiday dates? If I order on 20 Jan, can you still ship before CNY?")

## Schedule (base case)

| Date | Do | RUNBOOK part | Time |
|---|---|---|---|
| **Thu 10 Dec (tonight)** | Collect Part 0: buy the SIM, SSM PDF, IC photos, bank proof, turn on overseas card use, address | 0.1–0.7 | 1 h |
| **Fri 11 Dec** | TikTok @takusut, then IG (1 h later), then FB Page | 1A–1C | 30 min |
| **Fri 11 Dec** | **Apply TikTok Shop + Shopee** | 2E | 60 min |
| **Sat 12 Dec** | Taobao/1688 account, Alipay (or skip it), supplier RFQs incl. the CNY line, forwarder WhatsApps | 2A–2D | 3 h |
| **Sat night / Sun 13 Dec** | 📤 Send quotes to Claude → Claude picks supplier A + backups + quantities | 2C | — |
| **Mon 14 Dec** | Pre-payment message → pay → "send the video before shipping" | 3B–3C | 1 h |
| **Mon 14 – Tue 15 Dec** | Order packaging, printer, Canva sticker + insert, print orders | 4 | 1.5 h |
| **Wed 16 Dec** | Deploy the dashboard + guide page; enter Capital + spend; Day 1 = `2027-01-04` | 5 | 40 min |
| **Wed 16 – Fri 18 Dec** | Accountant message; auto-replies once approved; snapshot 2 + commission screenshots (📤) | 6 | 1 h |
| **When all parcels show 已入库** | Consolidate → air → pay freight; log the PO | 6 (Fri) | 20 min |
| **Arrival (target Mon 28 Dec)** | QC → photos/B-roll → listings (📤 links + QC numbers) → affiliate → launch voucher | 7A–7E | 1.5 days |
| **Day 1 (target Mon 4 Jan)** | Go live; set the real Day 1 in the dashboard | 7F, 8 | — |
| **Mon 18 Jan** | `/reorder`: CNY air top-up yes/no (decision 5) | — | 10 min |

**Launch voucher (RUNBOOK 7E):** unchanged. RM5 off, min RM39, 300 claims, Day 1 to Day 14.
**Payday 25 Jan:** RM4 off, min RM39, 25–28 Jan.

## New "if stuck" fixes (on top of the RUNBOOK ones)

**SIM / phone verification (the 13 Nov blocker)**
- **The shop says the IC already has the maximum number of prepaid lines** → buy from another telco (Hotlink, Tune Talk, Yes, U Mobile, redONE are all separate).
- **TikTok still says "can't verify this number" on the new SIM** → sign up with **email** (takusut Gmail) instead of phone. Add the SIM later in Settings → Account → Phone. Use mobile data, not Wi-Fi, and have no VPN on.
- **TikTok "Maximum attempts" / ban-like message** → stop for 24 h. Don't create a second account in the meantime; multiple fresh accounts on one device get flagged.
- **SMS from Taobao/1688/Alipay never arrives on the new SIM** → some prepaid numbers block international short codes in the first 24 h. Wait a day, check that the SIM has credit (some telcos block incoming international SMS at zero balance), then retry.

**Shop applications**
- **TikTok Shop asks to link a TikTok account before it lets you finish** → finish 1A first, then link it with the "Link official account" step in 2E.
- **Shopee review takes longer than 5 working days** → Seller Centre → Help Centre → chat with the agent → "Business verification pending since [date], SSM [number]". Ask for an ETA. Don't resubmit; resubmitting resets the queue.
- **Either shop rejects the application** → 📤 send Claude the exact rejection text. Don't re-apply more than once without checking; repeat rejections can lock the SSM out.

**Stock timing**
- **The supplier says "we ship after 20 Dec" or asks for 7+ days to make the order** → ask: `现货可以发吗？` ("Can you ship from stock?"). If not, switch to backup B. Day 1 slipping past 11 Jan pushes Day 30 into the CNY week.
- **The forwarder's KL delivery stalls over 25 Dec / 1 Jan** → WhatsApp them: `Hi, tracking [no.], expected KL delivery date?` If it's beyond 6 Jan, 📤 tell Claude. Claude decides whether to launch with a partial batch.
