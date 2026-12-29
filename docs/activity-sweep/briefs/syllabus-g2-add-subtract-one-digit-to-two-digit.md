# syllabus-g2-add-subtract-one-digit-to-two-digit (G2) - REDESIGN

Refs: G2.MM.1 (frameworkSkillId mathematics.G2.21). Competency math.mental-mathematics.add-subtract-one-digit-to-two-digit.

## Decision
REDESIGN. A bare typed "34 + 8 = ?" never shows or lets the child do the bridging strategy the row names.

## Current state
- createNumericAnswerPlugin (template-numeric-answer), hand-written bank of 2 items: G1 "34 + 8", G2 "71 - 6". Every seeded item is identical.
- No scene, no strategy, no distractor/misconception feedback, no ladder. Prompt is baked identical in en and fr.
- Coverage THIN: crossing tens covered at one add and one subtract; no range, no non-crossing items, no bridging.
- Kid-friendliness flat: type a number, no visual, no teaching feedback.

## Objective
Child adds or subtracts a 1-digit number to/from a 2-digit number (20-99) mentally, crossing tens, and can bridge through the next/previous ten.

## Target experience
- Reuse an existing scene first (number-line / hundred-chart hop scene in app/apps/web/src/activity-engine/scenes/); else a ten-frame + jump-arrow variant.
- Interaction: tap-to-hop. Child splits the 1-digit number (8 = 6 + 2): taps the jump to the next ten, then the remainder; lands on the answer marker. Final answer chosen from big number tiles or entered on a keypad.
- Generator (seeded randInt), not fixed bank. Ladder: L1 no crossing (34 + 5); L2 add crossing a ten (47 + 8); L3 subtract crossing a ten (71 - 6); L4 mixed, hop hidden until a wrong try (answer first, scaffold on error). Digits 1-9, results 11-99, no duplicates in a session.
- Keep G1 bank items as L1/L2 so grade 1 stays available.
- Equation shown as numerals only; one short instruction.

## Misconception feedback
- Ignores regrouping (34 + 8 = 32 or 312): show jump to 40 then +2, "Make 40 first."
- Wrong direction (71 - 6 = 77): arrow goes backwards on the line, "We are going down."
- Off-by-ten (71 - 6 = 55): highlight the tens digit, "Which tens are we in?"
- Distractors: answer +-10, answer +-1, digit swap, operation reversed.

## Strings (en + fr, keys only)
activity.addSubOneToTwo.instruction.add / .subtract
activity.addSubOneToTwo.hint.makeTen / .goBackToTen / .tensDigit
activity.addSubOneToTwo.feedback.correct / .noRegroup / .wrongDirection / .offByTen
activity.addSubOneToTwo.hop.toNextTen / .toPrevTen / .remainder (aria "jump {n}")
activity.addSubOneToTwo.answer.label (aria "{a} plus {b}")
French about 30% longer; numbers and operators carry no baked words.

## Reduced motion / a11y
- Hop animation replaced by instant marker move plus colour outline under prefers-reduced-motion.
- Tiles and hop targets >=44px (target 64px); aria-labels read the equation per locale; non-drag, tap-only flow.

## Acceptance
- >=50 distinct seeded items per level; deterministic per seed; correct answer never equals a distractor.
- Each misconception hint has a test; every key exists in en and fr.
- Bank G1/G2 retained, competency id and plugin id unchanged; coverage gate passes.

## Repos touched
subjects/mathematics (template-numeric-answer or new generator in syllabus-content-g2, i18n), app (scene wiring only if needed), specs.
