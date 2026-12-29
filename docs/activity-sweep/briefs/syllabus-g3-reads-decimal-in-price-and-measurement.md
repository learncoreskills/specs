# Brief: syllabus-g3-reads-decimal-in-price-and-measurement

Decision: REDESIGN (G3, refs G3.DEC.1, G3.MON.1; competency mathematics.G3.30)

## Current state
- createNumericAnswerPlugin with a fixed bank of exactly 2 items (one per level): "$3.50 = how many cents" (350) and "2.75 m = how many cm" (275).
- No generator: seeded sessions only repeat 2 prompts. toPresentation is an `equation` text line. The child reads a sentence and types a number.
- No distractors, no visual, no teaching feedback. Only conversion to cents/cm is tested. Reading "the point separates whole from parts" (DEC.1) and writing decimal notation (MON.1) are not practised.
- No sibling activity covers G3.DEC.1 or G3.MON.1 notation. Rows are PARTIAL/THIN.

## Objective
Child reads a decimal on a price tag or ruler and shows what it means: whole units on one side of the point, parts on the other. Child also writes the decimal for a shown amount.

## Target experience
- Template/scene: new "decimal-split" scene reusing existing CountersScene and NumberLineScene (no new scene type if possible).
- Price: tag "$3.50" with the point highlighted. Child drags coins into two trays, "dollars" and "cents" (CountersScene). Drops 3 dollar coins and 50 cents (5 dimes or 2 quarters). Tag glows when correct.
- Measure: a ruler (NumberLineScene, 0 to 4 m or 0 to 4 in 0.25 steps). Child drags a ribbon end to "2.75 m". Whole-metre ticks snap first, then the cm marks.
- Reverse mode: a shown coin pile, with the child building the tag by tapping digit tiles (3 . 5 0).
- Ladder (seeded generator, no fixed bank):
  1. Whole dollars plus one tenth-step (1.50, 2.25 with quarters), prices up to $5.
  2. Prices to $20 with any cents, and measures to 1 decimal (1.5 m).
  3. Measures to 2 decimals plus cents conversion (2.75 m = 275 cm), and writing "4 dollars 5 cents" as 4.05.
- Variety: at least 30 distinct seeded items per level, with currency symbol and format by locale ($3.50 / 3,50 $; EUR variant).

## Misconception feedback
- Reads 3.5 as 3 dollars 5 cents: show 5 dimes filling the tray, "5 tenths is 50 cents".
- Reads 4.05 as 4.5: show the empty tenths slot (zero placeholder).
- Treats the point as a separator of two whole numbers (2.75 m = 2 m 75 m): the ruler shows 75 small marks inside the 3rd metre.
- Hint after the 2nd error: highlight the point and the two trays.

## String keys (en + fr; French about 30% longer, decimal comma in fr)
decimalRead.prompt.price, decimalRead.prompt.measure, decimalRead.prompt.build, decimalRead.tray.whole, decimalRead.tray.parts, decimalRead.tray.dollars, decimalRead.tray.cents, decimalRead.hint.point, decimalRead.fb.tenthsAsHundredths, decimalRead.fb.zeroPlaceholder, decimalRead.fb.pointSeparates, decimalRead.fb.correct, decimalRead.a11y.tag, decimalRead.a11y.ruler, decimalRead.a11y.coin. Number formatting through locale helper, never baked text.

## Reduced motion and accessibility
- Reduced motion: coins snap to trays and the tag highlights with no drag-fly or glow animation. Show a static check mark.
- Targets at least 44px; tap-to-place alternative for every drag (tap coin, then tap tray).
- Screen-reader labels spell the amount in words ("three dollars fifty cents") and announce tray counts.
- Short text only (G3, one sentence).

## Acceptance
- Generator replaces the 2-item bank. Same (grade, seed) gives the same item, and distinct seeds give varied items.
- All three ladder levels reachable. Wrong answers map to the named misconception distractors.
- en and fr keys complete. Unit tests cover the generator and validation. Reduced-motion path tested.
- MasterySignal contract unchanged (competencyId kept).

## Repos touched
- mathematics (plugin, new generator, content-g3 content.ts and index.ts)
- app (activity-engine scenes, locale strings)
- specs (this brief, sweep table)
