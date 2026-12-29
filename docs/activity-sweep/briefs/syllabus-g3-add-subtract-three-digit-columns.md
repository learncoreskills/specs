# Brief: syllabus-g3-add-subtract-three-digit-columns (G3)

Decision: REDESIGN (typed-answer text quiz -> place-value columns scene with regrouping). No NEW rows.
Refs: G3.AS.1 (primary: columns, regrouping across zero). G3.AS.2 (estimate + inverse check) is a sibling (syllabus-g3-checks-subtraction-with-inverse-addition), not this activity. G3.PV.1/PV.2 are siblings.

## Current state
- `createNumericAnswerPlugin` (syllabus-content-g3/src/content.ts:103), competency `math.addition.add-subtract-three-digit-columns` (frameworkSkillId mathematics.G3.8).
- Bank = 2 hard-coded items: ONE G3 item ("245 + 387 = ?" -> 632) and one G2 item ("603 - 258"). Every G3 session of 10 is the same question; no generator, no ladder, no distractors; subtraction and zero-regrouping never appear at G3 (the 603-258 item sits in the G2 bank).
- Presentation `{kind:"equation"}`, English prompt only; the child types a number. No columns, no regrouping shown, no feedback. French is a copy of the equation.
- Coverage: AS.1 PARTIAL/THIN (one addition with carries; zero-regrouping subtraction not at G3). Verdict THIN.

## Objective
Child adds and subtracts 3-digit numbers in columns, carrying/borrowing visibly, including across zero (503 - 278).

## Target experience
- Generator replaces bank: seeded (a,b), 10 distinct items per session, G3 range 100..999 (sums <= 999 at low rungs, up to 1000 at top; differences >= 0). G2 keeps its own bank.
- Ladder: 1) add no carry; 2) add carry in ones or tens; 3) add double carry; 4) subtract no borrow; 5) subtract with one borrow; 6) subtract across zero (500-137, 603-258).
- Scene: NEW scene type `PlaceValueColumnsScene` in app/apps/web/src/activity-engine/scenes/ (reuse the CountersScene drag/tap-tap mechanics and the TenFrame snap logic; no existing scene has H/T/O columns). Hundreds/tens/ones columns with base-ten blocks; child fills each column's answer using large digit keys, starting at ones. Carry: tap "10 ones" to trade for one ten (block animation); borrow: tap a ten to break into 10 ones. Mode "mental" at top rung: blocks hidden, columns only.
- Variants: add-columns, subtract-columns, across-zero, missing-digit.
- Targets >=44px, digit keys >=56px.

## Misconception feedback
- Forgot carry: highlight the 10 ones in the ones column and replay the trade.
- Smaller-from-larger (subtract 8-3 instead of 3-8): show the borrow on the top number.
- Borrow across zero left as 0/9 slip: animate hundred -> 10 tens -> 9 tens + 10 ones.
- Operation swap, column misalignment: flash the column header.
- Pick-mode distractors: no-carry sum, no-borrow difference, a-b digits reversed, off by 100.

## String keys (en + fr, keys only, no baked text)
activity.g3Columns.prompt.add / .subtract (with {a},{b})
.col.hundreds / .col.tens / .col.ones
.hint.carry / .hint.borrow / .hint.acrossZero / .hint.startOnes
.feedback.correct / .feedback.noCarry / .feedback.smallFromBig / .feedback.zeroSlip / .feedback.wrongOp
.action.trade / .action.break (aria + label)
.a11y.scene (aria-label "{a} plus {b}, hundreds tens ones") / .a11y.digitKeys / .a11y.carryLive
FR ~30% longer; sentences <= 10 words.

## Reduced motion / a11y
- prefers-reduced-motion: blocks swap instantly, no animation; feedback by static highlight + text.
- Scene aria-label plus live-region announcing carry/borrow steps; drag has tap-tap alternative; TTS prompt en/fr.

## Acceptance
- Session of 10 yields >=9 distinct equations at G3; deterministic per seed; all answers 0..1000, no negatives.
- All six ladder rungs reachable; across-zero items present in subtraction rungs.
- Competency id stable (mastery signals unchanged). Tests for generator, ladder, distractors; en/fr key parity passes.
- G2 bank behaviour not regressed.

## Repos touched
- subjects/mathematics (syllabus-content-g3 content.ts generator, template presentation mapping, i18n keys)
- app (new PlaceValueColumnsScene, engine scene registry, en/fr locale files)
- specs (this brief; coverage doc)
