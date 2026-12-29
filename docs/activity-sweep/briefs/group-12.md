# Group 12 (g4) briefs

Common: each bank has 2 fixed items (one per level); every plugin is a text quiz. Need seeded generators (>=8 distinct items/level), en+fr keys, 44px targets, reduced-motion = no animation (static end state), aria-label on every scene.

## syllabus-g4-finds-fraction-of-quantity (G4.FR.7) REDESIGN
- Objective: child splits a set of counters into equal groups and takes the shaded ones, then types the total.
- Reuse the engine grouped-objects/counter scene (check scenes/ dir); tap groups to shade numerator parts.
- Ladder: L1 unit fraction / denominators 2-5 of multiples; L2 non-unit (3/5 of 40, 5/6 of 72), word-problem context.
- Misconception: answer = denominator-group size only (forgot x numerator); 40/5=8 shown as 1 group, ask "how many groups do you take?"
- Keys: frac.qty.prompt, frac.qty.groupsHint, frac.qty.takeHint, frac.qty.correct, frac.qty.aria
- a11y: groups announced "group 2 of 5, shaded".

## syllabus-g4-tenths-hundredths-as-decimals-number-line (G4.FR.8, G4.DEC.1, G4.DEC.2) REDESIGN
- Objective: drag a marker onto a 0-1 number line split in tenths (then zoom to hundredths).
- Reuse the number-line scene with drag marker; fraction label shown beside the decimal.
- Ladder: L1 7/10 to 0.7 snap to tenths; L2 0.35 / 0.08 with zoomed hundredths, plus 1/4 = 0.25, 1/2, 3/4.
- Misconception: 0.07 vs 0.7 (feedback shows marker position in hundredths); 7.0 (off the 0-1 line).
- Keys: dec.line.prompt, dec.line.zoomHint, dec.line.tenthsFeedback, dec.line.hundredthsFeedback, dec.line.aria (en+fr use , decimal in fr)
- a11y: keyboard arrows move marker by 0.1 / 0.01 and announce value.

## syllabus-g4-add-subtract-decimals-two-places (G4.DEC.4) TWEAK
- Right format (numeric answer) but only 2 fixed items and no place-value support.
- Seeded generator: L1 add, no regroup/with one; L2 subtract with regrouping, money and measure contexts (price, metres).
- Show aligned decimal column / base-10 hundredths grid after wrong answer; misconception: not aligning the points (12.45+3.6=12.81).
- Keys: dec.addsub.prompt.money, dec.addsub.prompt.measure, dec.addsub.alignHint, dec.addsub.correct. fr uses comma; accept both separators.
- a11y: column cells labelled with place value.

## syllabus-g4-understands-percentage-as-out-of-100 (no G4 reference row; G5.MM.2 only, extension) REDESIGN
- Objective: shade squares on a 10x10 grid to show a given percent, or read the percent of a shaded grid.
- Reuse grid/array scene (10x10) with tap-to-shade; both directions.
- Ladder: L1 multiples of 10/25/50; L2 any whole percent, link to fraction /100 and decimal.
- Misconception: 60 shaded read as 6% or 16% (count by rows of 10 hint); "percent of 10".
- Keys: pct.grid.prompt.shade, pct.grid.prompt.read, pct.grid.rowsHint, pct.grid.correct, pct.grid.aria (fr uses "45 %" with space).
- a11y: announce "shaded n of 100".

## syllabus-g4-calculates-area-rectangle-compound (G4.MEA.2) REDESIGN
- Objective: see a drawn rectangle / L-shape on a grid, split it into rectangles, type the area.
- Reuse rectangle/grid scene; tap a cut line, then enter parts and total.
- Ladder: L1 rectangles up to 12x12, cm2; L2 L-shapes (add parts or subtract notch), m2 too.
- Misconception: perimeter instead of area (show unit squares); forgetting to subtract the notch.
- Keys: area.prompt.rect, area.prompt.lshape, area.splitHint, area.perimeterFeedback, area.correct, area.aria
- a11y: scene alt text gives dimensions.

## syllabus-g4-estimates-length-mass-volume (G4.MEA.5, G4.MEA.1) REDESIGN
- Objective: drag an object picture onto the correct unit/size range on a benchmark ruler (g/kg, cm/m, ml/l).
- Reuse the sort/drag-to-bin scene; pictures with a known benchmark (door about 2 m, litre bottle).
- Ladder: L1 length; L2 mass and capacity, close choices (500 g vs 1 kg).
- Misconception: unit magnitude errors (20 m door); show comparison object beside it.
- Keys: est.prompt.length, est.prompt.mass, est.prompt.capacity, est.benchmarkHint, est.correct, est.aria, object name keys per item.
- a11y: drop zones have labels, tap-to-place alternative to drag.
