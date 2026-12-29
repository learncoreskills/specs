# corners-and-curves (grade p)
Refs: K.GEO.3. Coverage: PARTIAL alone; FULL across competency with siblings (overlap with corner-pop and sides-or-corners).
Decision: TWEAK (auto, 2026-10-11; UX + designer TWEAK, QA PASS). Owner to review.
Current: drag-sort shapes into "Has corners" / "Round" bins (banks/cornersCurves.ts). Good doing-action, 72px pieces, specific hints, both locales.
Changes:
1. Bin art: add art square to CORNERS_BIN, circle to ROUND_BIN (cornersCurves.ts:9-10) so pre-readers see exemplars.
2. Immediate feedback per drop (wrong piece snaps back and speaks its hint), not only after Done.
3. L3/L4: mixed-edge shapes (stadium, D-shape, semicircle) with a "Both" bin or a clear hint.
4. Seeded pool: >=8 distinct boards per level (currently 5-6 at L2/L3).
5. Differentiate from siblings: this is the sorting home; corner-pop becomes a warm-up (L1/L2 only); sides-or-corners drops its "no corners" L3 items. Owner decision needed on sibling changes.
Reward: bounce + pop cue on correct drop; reduced-motion = static tick.
Strings: en+fr already present; keep parity.
