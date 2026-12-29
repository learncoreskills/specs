# Group 35 briefs (grade 4, NumericAnswer stubs, 2 items each)

Common: bank has only 2 items (levels 1-2), plain text prompt + typed number. Replace with seeded generators (>=12 distinct items/level), keys not baked text, en+fr both, 44px targets, aria-label on every chart/scene, reduced-motion = no slide animation (instant snap).

## syllabus-g4-reads-writes-orders-to-million (REDESIGN) G4.NUM.1
Objective: build a number to 1,000,000 from words/digits and order several. Reuse place-value chart scene (columns HTh..Ones with digit steppers) + ordering/sort scene if present.
Ladder: L1 to 999,999 no zero gaps; L2 zero placeholders (2,030,005) and 1,000,000; L3 order 3-4 numbers with shared leading digits.
Feedback: zero-gap slip (2,305 for 2,030,005) -> highlight empty column needing 0; "thousand" misplaced -> comma groups shown.
Keys: g4.num.million.build.prompt, .order.prompt, .hint.zeroPlaceholder, .hint.commaGroups, .a11y.chart (en+fr; fr number spacing "2 030 005").
A11y: stepper buttons labelled with column name.

## syllabus-g4-extends-place-value-to-millions (REDESIGN) G4.PV.1
Objective: tap the digit, see its value; learn each place is 10x the right one. Reuse place-value chart scene with tap-to-select digit, then drag digit tile to value slot.
Ladder: L1 to hundred-thousands; L2 millions and repeated digits (6,060,606); L3 compare "value of 5 vs 5 in the next place" x10.
Feedback: face value vs place value (answer 8 for 80,000) -> chart shows digit sliding to its column with zeros.
Keys: g4.pv.million.value.prompt, .tenTimes.prompt, .hint.faceVsPlace, .hint.tenTimes, .a11y.digit (en+fr).
A11y: digits are buttons with place name in label; no motion needed.

## syllabus-g4-add-subtract-four-digit-across-zeros (TWEAK) G4.AS.1
Objective: keep numeric answer, widen to many seeded items and show column working on feedback. Ladder: L1 4,002-1,586 style (one zero); L2 5,000-2,347 and 10,000-x; L3 add with carries across zeros, 5-digit.
Distractors/feedback: "smaller minus larger digit" error (4,002-1,586=3,584/2,584) -> show regrouping animation 4,002 -> 3,9(10)(10)2 (static steps when reduced-motion).
Keys: g4.as.zeros.prompt, .hint.regroupAcrossZero, .hint.smallerFromLarger, .a11y.column (en+fr). Reuse column-arithmetic scene if present.

## syllabus-g4-knows-tables-to-12x12 (TWEAK) G4.MD.1
Objective: fluent recall incl. 11s/12s and division facts; fine as typed number, but needs full 12x12 coverage. Ladder: L1 mult facts 2-12; L2 division facts and missing factor (_ x 7 = 84). Seed from fact table, avoid repeats, weight 6-9,11,12.
Feedback: on miss show array/skip-count strip (e.g. 9x11 = 99 via 10x11 - 11). Keys: g4.md.tables.mult.prompt, .div.prompt, .missing.prompt, .hint.arrayStrip, .hint.nearFact (en+fr). Shared "x"/"÷" symbols OK; no baked text.
A11y: array has aria-label "9 rows of 11".

## syllabus-g4-multiplies-three-digit-by-one-digit (TWEAK) G4.MD.2
Objective: partial-products/area model in feedback and optional input steps. Ladder: L1 no regroup (213x4); L2 one regroup (348x6); L3 4-digit x 1-digit. Reuse area-model scene (split 348 = 300+40+8).
Distractors: forgotten carry (348x6=1,848), place-misaligned partial. Feedback: show three partial products 1,800+240+48.
Keys: g4.md.mult3x1.prompt, .hint.forgotCarry, .hint.partialProducts, .a11y.areaModel (en+fr). Coverage covers 4-digit x 1-digit and 2x2 only after widening (2x2 remains uncovered in this activity).
