-- Seed data from CLAUDE.md §3 and decisions 01–13 (13 Nov 2026, re-dated 28 Dec 2026 for Day 1 = 18 Jan 2027). Safe to run once on an empty DB.

INSERT OR IGNORE INTO settings (key, value) VALUES
  ('day1', '2027-01-18'),
  ('brand', 'TAKUSUT'),
  ('tiktok_shop_status', 'not applied'),
  ('shopee_shop_status', 'not applied');

INSERT OR IGNORE INTO unit_econ VALUES
  ('tiktok', 39.90, 11.00, 16.74, 3.78, 0.54, 15, 60, 12, 2.12, 3, 'Commission 16.74% = conservative assumption (post-31 Oct 2026). Replace with Seller Center rate card. Landed RM11 = assumption until quotes.'),
  ('shopee', 39.90, 11.00, 15.00, 3.78, 0.54, 0, 0, 10, 2.12, 3, 'Commission ~15% incl SST = assumption. Ads only after 10 reviews.');

INSERT OR IGNORE INTO inventory (sku, name, on_hand, updated_at) VALUES
  ('SLK', 'Self-cleaning slicker brush (long-hair spec)', 0, '2026-11-13'),
  ('COMB2', 'Two-sided steel comb 19cm', 0, '2026-11-13'),
  ('COMBF', 'Face comb 10cm', 0, '2026-11-13');

INSERT OR IGNORE INTO budget_plan (category, planned, notes) VALUES
  ('Stock – first air batch (120 kits)', 1780, 'Decision 04: 150 slickers + 130 + 130 combs, goods + air freight'),
  ('Stock – reserve / 2nd batch', 220, 'Rest of the RM2,000 stock line'),
  ('Ads – first 30 days', 900, 'Decision 08: starts after 20 orders or 5 videos'),
  ('Air top-up reserve', 500, 'Decision 04: replaces local backup stock; spend only if cover < 10 days'),
  ('Creator samples', 480, 'Sample shipping + replacement kits, max 40 samples Phase 1'),
  ('Packaging', 310, 'Decision 10: mailers, stickers, inserts, fill, labels, tape'),
  ('Label printer', 200, 'A6 thermal'),
  ('Supplier samples', 150, 'Backup suppliers B and C'),
  ('Canva / stand / light', 120, 'Photo setup + packing-video phone holder'),
  ('Domain takusut.com', 45, 'Decision 02, from buffer'),
  ('Buffer', 295, 'RM400 less packaging overrun and domain');

INSERT OR IGNORE INTO decisions (num, date, title, status, confidence, outcome, worked) VALUES
  ('01', '2026-11-13', 'Hero = long-hair self-cleaning slicker sold as a kit; glove dropped', 'Final (GO)', 'High demand / Med-low kit price', '240k units sold in commodity tier; premium ~666', ''),
  ('02', '2026-11-13', 'Brand TAKUSUT; TM after Day 45; buy takusut.com', 'Confirmed', 'High', 'All availability checks clear (13 Nov)', ''),
  ('03', '2026-11-13', 'Kit = slicker + 2-sided comb + face comb; RM39.90 / RM54.90 / RM24.90', 'Decided', 'Med / Low profit', 'RM8.48/kit at 16.74% commission', ''),
  ('04', '2026-11-13', '1688 + forwarder; first air order 120 kits (13 Nov; see 13: ~170 kits proposed for CNY); sea reorders', 'Decided', 'Med-low prices', '', ''),
  ('05', '2026-11-13', 'Shop setup TikTok + Shopee on spare SSM', 'Decided', 'High', '', ''),
  ('06', '2026-11-13', 'Listings copy, images, B-roll', 'Decided', 'High', '', ''),
  ('07', '2026-11-13', 'Affiliate 15/20/10, tiers 22→25, manual samples', 'Decided', 'Med-high', '', ''),
  ('08', '2026-11-13', 'GMV Max RM30, ROI 3.0, floor 2.6; Shopee ads after 10 reviews', 'Decided', 'Med-high', '', ''),
  ('09', '2026-11-13', 'CS auto-replies, 10 quick replies, refund rules', 'Decided', 'High', '', ''),
  ('10', '2026-11-13', 'Kraft mailer, A6 QR insert, grooming guide page', 'Decided', 'High', '', ''),
  ('11', '2026-11-13', 'No API integration now; CSV + daily form; revisit TikTok in-house API after Day 45', 'Decided', 'Med-high', '', ''),
  ('12', '2026-12-10', 'Brand identity: Comb cat logo, Tak kusut lagi, Oat & Ginger (#A9552C accent)', 'Chosen by Haris', 'High', '', ''),
  ('13', '2026-12-28', 'Restart from 28 Dec: Day 1 18 Jan 2027; first order ~170 kits to last through 1688 CNY shutdown (pending Haris OK); post-CNY reorder 22 Feb', 'Proposed', 'Med', '', '');

-- Build plan (restart 28 Dec 2026 → Day 1 18 Jan 2027)
INSERT INTO tasks (date, title, phase, decision) VALUES
  ('2026-12-28', 'Get ready: business SIM, Gmail 2-step, SSM PDF, IC photos, bank proof, overseas card ON, brand files saved', 'Build', '05'),
  ('2026-12-29', 'TikTok @takusut, Instagram, Facebook Page (profile photo takusut-avatar.png)', 'Build', '12'),
  ('2026-12-29', 'Apply for TikTok Shop and Shopee with SSM (logo + banner from site/brand)', 'Build', '05'),
  ('2026-12-30', 'Taobao/1688 account; RFQs to 5 slicker + 3 comb suppliers (ask CNY close + reopen dates); WhatsApp forwarders', 'Build', '04'),
  ('2027-01-02', 'Send quotes to Claude; Claude picks supplier A + backups + final quantity', 'Build', '13'),
  ('2027-01-04', 'Confirm first-order size; before-paying message; pay 1688 orders (+2 samples of shortlist #2 as swap insurance)', 'Build', '13'),
  ('2027-01-04', 'Order mailers, label printer, labels, tape, fill; insert card in Canva; sticker + card prints', 'Build', '10'),
  ('2027-01-06', 'Deploy dashboard + grooming guide; enter capital + spend; Day 1 = 2027-01-18', 'Build', 'dashboard'),
  ('2027-01-06', 'Accountant message; auto-replies once approved; snapshot 2; commission screenshots', 'Build', '03'),
  ('2027-01-08', 'Forwarder: consolidate when all parcels arrive, ship by air, log PO', 'Build', '04'),
  ('2027-01-14', 'Stock arrives (target): QC checklist; photos + B-roll', 'Build', '04'),
  ('2027-01-15', 'Listings live-ready on TikTok Shop + Shopee; send links to Claude; affiliate setup', 'Build', '06'),
  ('2027-01-18', 'LAUNCH (Day 1): listings live, launch voucher RM5 off min RM39 (300 claims), first 10 creator invites', 'Phase 1', '03'),
  ('2027-01-19', 'Daily from now: 10 invites, approve samples, log KPIs, pack + drop off', 'Phase 1', '07'),
  ('2027-01-20', 'Before suppliers close (~25 Jan): confirm nothing else needs shipping from China', 'Phase 1', '13'),
  ('2027-01-22', 'Prepare payday voucher RM4 off min RM39 (25–28 Jan)', 'Phase 1', '03'),
  ('2027-02-05', 'Day 21 gate (7 Feb, CNY weekend): judge on the 7-day avg to 5 Feb; run /gate', 'Phase 1', '13'),
  ('2027-02-17', 'Phase 2: raise top creators to 22%; plan 2nd SKU', 'Phase 2', '07'),
  ('2027-02-22', 'Suppliers reopen (~22 Feb): /reorder for Raya stock (air, must land before ~10 Mar)', 'Phase 2', '13'),
  ('2027-03-03', 'Day 45 gate: continue or close; if passed, file MyIPO class 21', 'Phase 2', '02'),
  ('2027-03-19', 'Phase 3: systemise; hire packer if > 50 orders/day', 'Phase 3', '');

INSERT INTO events (date, end_date, title, type) VALUES
  ('2026-12-28', '2027-01-17', 'Build (restart)', 'phase'),
  ('2027-01-18', '2027-02-16', 'Phase 1 – Ignite', 'phase'),
  ('2027-02-17', '2027-03-18', 'Phase 2 – Scale', 'phase'),
  ('2027-03-19', '2027-04-17', 'Phase 3 – Systemise', 'phase'),
  ('2027-01-18', '2027-01-31', 'Launch voucher RM5 off', 'campaign'),
  ('2027-01-25', '2027-01-28', 'Payday (25th)', 'payday'),
  ('2027-01-25', '2027-02-22', '1688 suppliers closed for CNY (assumption)', 'holiday'),
  ('2027-02-02', '2027-02-02', '2.2 sale', 'campaign'),
  ('2027-02-06', '2027-02-08', 'Chinese New Year (6–7 Feb; 8 Feb holiday)', 'holiday'),
  ('2027-02-08', '2027-03-09', 'Ramadan (starts ~8 Feb, unconfirmed)', 'holiday'),
  ('2027-02-22', '2027-02-22', 'Post-CNY reorder check', 'campaign'),
  ('2027-02-25', '2027-02-28', 'Payday (25th)', 'payday'),
  ('2027-03-03', '2027-03-03', '3.3 sale', 'campaign'),
  ('2027-03-10', '2027-03-11', 'Hari Raya Aidilfitri (~10–11 Mar, unconfirmed)', 'holiday'),
  ('2027-03-25', '2027-03-28', 'Payday (25th)', 'payday');
