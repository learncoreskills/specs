# Group 23 (g5) briefs
All six: 2 hand-written items, typed-number or T/F prompt, no scene, no teaching feedback. Engine scene types to be checked in app/apps/web/src/activity-engine/scenes/ and reused first. Every string en+fr as keys (fr ~30% longer); targets >=44px; reduced-motion = no slide/animate, instant state; every scene has an aria-label with the live value.

## syllabus-g5-rounds-decimals-to-given-places (G5.PV.3) REDESIGN
Objective: round decimals to 1 or 2 places by looking at the next digit. Scene: number-line/NumberLine scene, tap the nearer tick; highlight the deciding digit. Ladder: 1 place (x.x4/x.x6), 2 places, then the 5-boundary and 9-carry (7.096 -> 7.1). Seeded generator, 3 to 4 thousandths digits. Feedback: "the next digit is 5 or more, so go up"; distractor = truncating. Keys: round.prompt.places, round.hint.nextDigit, round.fb.truncate, round.fb.carry, round.aria.line.

## syllabus-g5-adds-subtracts-whole-decimals-columns (G5.AS.1) REDESIGN
Objective: line up the decimal point and carry/borrow. Scene: column grid, child drops digits per column with the decimal point fixed. Ladder: same decimal places, unequal places (pad zeros), subtraction with borrow across the point; up to thousandths. Misconception feedback: right-aligned digits (27.35 added to 348.6 as 348.6 + 2735) shows the misaligned columns; forgotten carry. Keys: columns.prompt.add, columns.prompt.sub, columns.fb.align, columns.fb.carry, columns.fb.borrow, columns.aria.grid.

## syllabus-g5-multiplies-four-digit-by-two-digit (G5.MD.1) REDESIGN
Objective: standard algorithm with partial products. Scene: guided multiplication grid (row by ones, row by tens with placeholder zero, add). Ladder: 3-digit x 1-digit, 4-digit x 10s, 4-digit x 2-digit with carries. Feedback: forgotten placeholder zero (answer 10x too small), misplaced carry. Keys: mult.step.ones, mult.step.tens, mult.step.sum, mult.fb.zero, mult.fb.carry, mult.aria.grid.

## syllabus-g5-divides-by-two-digit-expresses-remainder (G5.MD.2) REDESIGN
Objective: divide by 2-digit and state remainder as whole number (fraction/decimal later). Scene: chunking by repeated subtraction of multiples (tap 10x, 5x, 2x chunks of divisor), remainder appears and is checked < divisor. Ladder: exact, remainder, remainder-in-context (round up for buses). Feedback: remainder >= divisor means "keep sharing"; check quotient x divisor + remainder. Keys: div.prompt.share, div.chunk.label, div.fb.remainderTooBig, div.fb.check, div.aria.chunks.

## syllabus-g5-knows-divisibility-tests (G5.NUM.5) REDESIGN
Objective: apply tests for 2,3,4,5,6,9,10 (bank covers only 3, 9, 10). Scene: sort scene, drag numbers into "divisible by N" / "not" bins; digit-sum reveal as a tap. Ladder: 2/5/10, 3/9 digit sum, 4 (last two digits), 6 (2 and 3). Seeded numbers, near-miss distractors (digit sum 8, ends in 0 but 9 test). Feedback: show the digit sum or last two digits. Keys: divtest.prompt.sort, divtest.bin.yes, divtest.bin.no, divtest.hint.digitSum, divtest.hint.lastTwo, divtest.aria.bin.

## syllabus-g5-applies-order-of-operations (G5.MD.3) TWEAK
Objective: evaluate with brackets and x before +/-. Keep numeric answer but add a "tap the step to do first" stage, then type the result; ladder: brackets, x before +, mixed with subtraction left-to-right. Seeded generator, not 2 items. Feedback: show left-to-right wrong value vs correct. Keys: ooo.prompt.firstStep, ooo.fb.leftToRight, ooo.fb.brackets, ooo.aria.expr.
