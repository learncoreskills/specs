# Brief: syllabus-g3-add-subtract-two-two-digit-mentally (G3)

Decision: REDESIGN (typed-answer text quiz -> number-line / partition strategy scene). No NEW rows.
Refs: G3.MM.1 (primary). G3.MM.2 bridging is a sibling (`syllabus-g3-bridges-through-10-and-100`); G3.MM.5 estimation is other.

## Current state
- Plugin via `createNumericAnswerPlugin` (syllabus-content-g3/src/content.ts:206), competency `math.mental-mathematics.add-subtract-two-two-digit-mentally` (mathematics.G3.18).
- Bank is 2 hard-coded items, tagged grade 1 ("34 + 28") and grade 2 ("71 - 39"). NO grade-3 entry: the factory throws "no content bank entries for grade: 3" so a G3 session likely fails or is mis-graded by grade tag. Real bug.
- Presentation `{kind:"equation"}` with English prompt only; child types a number. No scene, no strategy, no feedback, no distractors. French is a copy of the equation.
- Coverage: MM.1 partial (one add, one subtract; no partitioning/compensation shown; no variety).

## Objective
Child adds/subtracts two 2-digit numbers mentally by choosing and seeing a strategy (partition tens/ones, compensation), then answers with strategy support faded.

## Target experience
- Generator replaces bank (all items tagged grade 3): seeded a,b in 11..99, 10 distinct items per session, subtraction never negative, results 0..198.
- Ladder: 1) no regroup add (34+25); 2) add crossing a ten (34+28); 3) subtract no regroup (68-23); 4) subtract crossing (71-39); 5) near-multiple compensation (47+29 = 47+30-1; 63-48 = 63-50+2); 6) mental only, scene hidden.
- Scene: reuse an existing engine scene (number-line hops, or base-ten blocks/place-value scene if one exists in app/apps/web/src/activity-engine/scenes/; check first, glob found none by .ts so verify .tsx). Child taps/drags tens jump then ones jump on an open number line; compensation rung: tap "+30" then "-1" chips. Answer via tap-to-pick from 4 options or big number pad (keys >=56px), not keyboard.
- Variants: partition (tens then ones), compensation (round and adjust), subtract by counting up, hidden mode.
- Targets >=44px.

## Misconception feedback
- Tens/ones slip (34+28=52 or 512): show tens jump 30 then ones, highlight the lost ten.
- Subtract smaller from larger digit (71-39=48): replay on number line to show borrow as a bridge.
- Compensation sign error (47+29=75 by -1 wrongly +1 -> 77): show +30 overshoot then step back 1.
- Distractors: correct +/-10, +/-1, no-carry result, digit-wise reversed subtraction.

## String keys (en + fr, keys only)
activity.g3Mental2d.prompt.add / .subtract (with {a},{b})
.hint.partition / .hint.compensate / .hint.countUp
.feedback.correct / .feedback.tensSlip / .feedback.borrow / .feedback.compSign
.mental.hidden / .a11y.scene ("{a} then jump {tens} tens and {ones} ones") / .a11y.numpad / .a11y.options
FR ~30% longer; sentences <=10 words.

## Reduced motion / a11y
- prefers-reduced-motion: hops snap, no animation; static highlight plus text feedback.
- Scene aria-label with live-region reading of equation and current step; drag has tap alternative.
- Spoken prompt (TTS) en/fr.

## Acceptance
- Grade-3 session of 10 never throws; >=8 distinct equations; deterministic per seed.
- All rungs reachable; subtraction non-negative; answers verified by test.
- Competency id and mastery signal unchanged; en/fr key parity test passes.
- Do not duplicate bridges-through-10-and-100 content (that stays 1-digit bridging).

## Repos touched
- subjects/mathematics (syllabus-content-g3 content.ts/index.ts, template-numeric-answer or new generator and presentation mapping, i18n)
- app (activity-engine scene config; en/fr locale files)
- specs (this brief; coverage doc)
