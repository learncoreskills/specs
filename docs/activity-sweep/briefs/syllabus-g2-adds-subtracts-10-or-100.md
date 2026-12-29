# syllabus-g2-adds-subtracts-10-or-100 (G2, G2.PV.4; also G1.NUM.5 for the G1 half)

Decision: REDESIGN

## Current state
- createNumericAnswerPlugin with a fixed bank of 7 items (3 G1, 4 G2), content.ts:945.
- Prompts are bare equations ("345 + 100 = ?"). The child types a number. No scene, no teaching feedback.
- With 7 fixed items there is no seeded variety. Range is 46..905, which is thin against "any number to 1000".
- No borrow or carry across a place (199+1, 90+10, 1000-100 boundary), and no distractors that show a misconception.
- en and fr strings are identical numeric prompts, so there is no localisation risk, but no spoken or visual support.

## Objective
The child sees that +/-10 changes only the tens digit and +/-100 only the hundreds digit. This is a place-value action, not a recalled fact.

## Target experience
- Reuse an existing scene: a TenFrame/Counters-style place-value mat, or NumberLineScene with jumps of 10 or 100.
- Show a base-ten board (hundreds flats, tens rods, ones cubes) for the start number. The child taps "+10"/"-10"/"+100"/"-100" buttons, or drags a rod or flat on or off the board. The digits update live.
- Then the child confirms the result with a digit-wheel or a pick of 3 numbers.
- Seeded generator replaces the bank.
  - Level 1: +/-10 within 100, no regrouping (G1).
  - Level 2: +/-10 within 1000 without crossing a hundred.
  - Level 3: +/-100 within 1000.
  - Level 4: +/-10 crossing a hundred (890+10, 905-10), and +/-100 with a zero in the tens place.
  - Level 5: mixed, plus "what was added?" (345 -> 445 = +?).
  - About 40 distinct seeded items.

## Misconception feedback
- Wrong digit changed (345+100=355): highlight the hundreds column and say "100 is a hundreds flat".
- Ones digit changed instead of tens (46+10=47).
- Crossing a hundred (890+10=800 or 8100): animate the 10 rods trading for a flat.
- Subtracting when adding: show direction arrows.
- Distractors are built from these errors.

## String keys (en + fr, no baked text)
- act.pv10100.prompt.add10, .sub10, .add100, .sub100
- act.pv10100.hint.tens-column, .hundreds-column, .trade-ten-rods, .direction
- act.pv10100.feedback.correct, .whichDigit
- act.pv10100.aria.board (describes "3 hundreds, 4 tens, 5 ones")
- act.pv10100.btn.plus10, .minus10, .plus100, .minus100
- French is about 30% longer, so buttons must wrap or use icons plus a number.

## Reduced motion and a11y
- With reduced motion, the trade and slide animations become an instant swap and a highlight flash.
- Targets are at least 44px.
- The board has an aria-label that reads the current number.
- Numbers are not conveyed by colour alone.

## Acceptance
- Items are seeded and unique across levels, with at least 3 misconception distractors.
- G1 and G2 ranges are both covered, up to 1000.
- en and fr keys are complete, and the lint for missing keys passes.
- A unit test covers the generator boundaries (0, 1000, crossings).
- `scripts/validate.ps1` ends in ALL PASS.

## Repos touched
- mathematics (syllabus-content-g1, syllabus-content-g2, locales)
- app (activity-engine scene reuse or small extension)
