# Group 25 (g5) briefs

Common: all six are 2-item text NumericAnswer/FillInBlank banks (one per level, no seeded generator, no scene). Rows G5.MD.4, G5.DEC.4-7, G5.MEA.2-3. Siblings do not cover them. Target: seeded generators (>=12 distinct items per level), keep numeric entry but add a visual model first. Scenes available: Counters, NumberLine, TenFrame, PickGroup, CountPath; new scene types need an architect check. en+fr keys for every visible string; 44px targets; reduced-motion = no animated fills.

## syllabus-g5-multiplies-divides-decimals-by-whole-numbers (G5.MD.4) REDESIGN
- Objective: x and / hundredths by whole numbers using place-value chunks.
- Scene: NumberLine jumps (3.6 x 4 = four jumps of 3.6) plus tenths/ones blocks regrouped into groups; reuse Counters for equal groups.
- Ladder: L1 tenths x 1-digit; L2 hundredths x / by 2-digit-free whole; L3 division with decimal remainder. Seeded, avoid exact repeats.
- Feedback: 14.4 vs 12.24 (x each part) -> "multiply tenths, not digits"; digit-shift slip 1.44/144 -> estimate check ("about 4 x 4 = 16").
- Keys: act.decmul.prompt.{mul,div}, .hint.estimate, .fb.placeValue, .sr.jumps. A11y: aria-label per jump count.

## syllabus-g5-finds-any-percentage-of-quantity (G5.DEC.4) REDESIGN
- Objective: any % of an amount via 10%/1%/benchmark building.
- Scene: 100-square / bar model with tap-to-shade 10% strips (reuse TenFrame-style grid); child builds 15% = 10% + 5% then types value.
- Ladder: L1 10/25/50%; L2 5/15/20%; L3 any % (32% of 250) incl. odd amounts.
- Feedback: answer = percent number (15 for 15% of 60) -> "percent means out of 100"; add instead of multiply.
- Keys: act.pct.of.prompt, .hint.tenPercent, .fb.outOf100, .sr.bar. A11y: strips are buttons with labels "10 percent = N".

## syllabus-g5-calculates-percentage-increase-decrease (G5.DEC.5) REDESIGN
- Objective: new price after discount/rise.
- Scene: price-tag bar model: tap slice to remove/add the percentage amount, then enter final price.
- Ladder: L1 10/20/50% of round prices; L2 15/25%; L3 mixed increase/decrease, non-round.
- Feedback: gives only the change (8) not new price (32) -> "is that the discount or the price you pay?"; wrong sign.
- Keys: act.pctchange.prompt.{up,down}, .fb.changeVsNew, .fb.direction, .sr.tag.

## syllabus-g5-understands-ratio-shares-quantity (G5.DEC.7) REDESIGN
- Objective: share quantity in a:b.
- Scene: CountersScene drag to two trays in 3:1 pattern; total parts shown; reveals share size; then asks larger/smaller share.
- Ladder: L1 a:1; L2 a:b with divisible totals; L3 three-part ratios, ask for difference.
- Feedback: answers 3 or 5 (the ratio part) -> "count total parts first, then size of one part"; larger/smaller swap.
- Keys: act.ratio.prompt, .hint.parts, .fb.partsTotal, .fb.swap, .sr.trays.

## syllabus-g5-solves-simple-scaling-problems (G5.DEC.6) REDESIGN
- Objective: unitary method/scaling.
- Scene: ratio table / double number line (NumberLine variant) with unit value step; child fills the unit then target.
- Ladder: L1 find unit then multiply; L2 multiples (5->15 x3); L3 non-integer scale factor.
- Feedback: additive error (12 + 4 = 16) -> "buying more multiplies cost, not adds"; unit price missed.
- Keys: act.scale.prompt, .hint.unit, .fb.additive, .sr.table.

## syllabus-g5-calculates-volume-cuboid (G5.MEA.2, G5.MEA.3) REDESIGN
- Objective: volume as unit cubes, V = l x w x h; cm3-litre link.
- Scene: stacked unit-cube layers (Counters grid, layers tapped to add); then formula; L3 liters (1 l = 1000 cm3).
- Ladder: L1 cube-built boxes; L2 l x w x h up to 2-digit; L3 compound cuboid and litres.
- Feedback: adds dims (12) or gives area (12/15) -> "volume counts layers of cubes"; 2000 cm3 -> 2000 l or 20 l.
- Keys: act.volume.prompt, .hint.layers, .fb.addDims, .fb.litre, .sr.cube. A11y: layer count announced.
