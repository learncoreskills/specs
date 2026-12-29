# Group 7 (G3) briefs. All six are text prompts; none has a visual scene. Reuse existing engine scenes first (app/apps/web/src/activity-engine/scenes/). Every string needs en+fr keys; no baked text. Targets >=44px, reduced-motion = no animation (instant placement), aria-label on every scene.

## syllabus-g3-finds-area-by-counting-squares (REDESIGN, G3.MEA.5)
- Objective: child sees area as covering, then rows x columns. Today: 7 text word problems, no grid.
- Scene: grid/array scene; tap squares to shade/count, row/column labels. L1 count a drawn grid (3x4), L2 only edge lengths shown (6x4, 9x3) then fill rows. Add unit toggle cm2/m2.
- Misconception feedback: perimeter instead of area (adds sides) -> show covering squares; counts only one row -> highlight rows.
- Keys: area.grid.aria, area.count.prompt, area.rows.label, area.cols.label, area.hint.perimeter, area.hint.row, area.unit.cm2, area.unit.m2 (en+fr).
- A11y: numeric keypad answer, grid cells are buttons with row/col labels; reduced-motion: no fill animation.

## syllabus-g3-estimates-measures-with-benchmarks (TWEAK, G3.MEA.6)
- Keep MultipleChoice but add an object picture per item (door, bottle, pencil, sugar bag, mug, field) and benchmark-ruler cue. 7 items only; add 4-5 (e.g. a car, a paper clip, a pot of water) with seeded variety.
- Distractors are correct-number wrong-unit (good); add feedback "A door is about 2 m: a bit more than a tall adult" naming the benchmark.
- Keys: est.item.<slug>.alt, est.feedback.<slug>, per-option unit labels (en+fr). Fix unsure 'tasse'/mug amount (250 ml) wording.

## syllabus-g3-converts-hours-minutes-seconds (TWEAK, G3.TIM.3)
- Pure recall of x60 facts. Reuse a clock/number-line scene: drag hand or tap a sweep of 60 ticks; multiples 1-5 h, with 60 x n scaffold.
- Leap-year item (366) is off-skill for the activity and should move to a calendar item or be kept as a rare L2.
- Feedback: "1 hour = 60 minutes, so 3 hours = 60+60+60". Reverse items (180 s -> min) show grouping into 60s.
- Keys: time.convert.hint.groups, time.convert.hint.reverse, time.leap.hint (en+fr). Text short; ok for G3.

## syllabus-g3-writes-money-in-decimal-notation (REDESIGN, G3.MON.1)
- Objective: build amounts with coin/bill tray, see $ and cents parts form $4.05. Today: "$4.05 is how many cents?" text only.
- Scene: money/coin tray (reuse place-value or counting scene with coin art); child taps coins/bills, display shows decimal live. Ladder: L1 dollars+cents to cents, L2 $12.40, 475c -> $4.75, zero-cent tens digits ($6.08, 309c).
- Misconception: 4.05 read as 45 cents -> show 5 cents in the cents column with a leading zero; 405 vs 450.
- Keys: money.tray.aria, money.coin.<denom>, money.display.label, money.hint.zeroCents, money.hint.dollarsToCents (en+fr).

## syllabus-g3-adds-subtracts-money-and-gives-change (REDESIGN, G3.MON.2)
- Objective: give change by counting on from the price. Today: 7 word problems, only a number box.
- Scene: shop scene with price tag, child drags coins/bills from till to count up to payment. Ladder: whole dollars, then cents (45+80), then 500-275 count-on.
- Misconception: adds instead of subtracts for change; cents/dollars mixed -> highlight units, show count-on steps ($6, +$1, +$1, +$1, +$1 = $10).
- Keys: change.shop.aria, change.price.label, change.paid.label, change.hint.countOn, change.hint.units (en+fr). Reduced-motion: coins snap, no flight.

## syllabus-g3-compares-prices-and-decides-affordability (TWEAK, G3.MON.3)
- Add price-tag visuals and a wallet showing the budget (shop scene); keep MC but sort/drag-to-cart variant for 'buy both'. Add unit-price items (5 for $10 vs 3 for $9).
- Distractors fine; add feedback with total shown ("$6 + $5 = $11 > $10"). 6 items thin: add 4 seeded items (change-left, cheapest of 3).
- Keys: price.tag.aria, price.wallet.aria, price.feedback.total, price.feedback.unit (en+fr).
