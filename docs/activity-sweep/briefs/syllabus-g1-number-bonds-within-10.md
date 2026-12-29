# syllabus-g1-number-bonds-within-10 (G1, refs G1.AS.1)

Decision: REDESIGN (text numeric-input quiz -> ten-frame "how many more to make 10" scene)

## Current state
- Plugin built with `createNumericAnswerPlugin` (template-numeric-answer), bank in
  `syllabus-content-g1/src/content.ts:88`. Bank has ONE G1 item ("6 + ? = 10", answer 4) and one
  grade-2 item. Every G1 session of 10 questions repeats the same item: zero variety, no ladder.
- toPresentation is just `{kind:"equation"}` text; child types a number. No scene, no feedback
  teaching, no distractors. Only one of the 11 pairs to 10 is ever asked.
- Sibling activities (add/subtract within 20, K "make 10" in syllabus-content-p numberFacts) do not
  cover recalling all pairs to 10 at grade 1. G1.AS.1 is partial at best (1 of 9 pairs).

## Objective
Child recalls every pair that makes 10 (0..10), shown concretely then abstractly.

## Target experience
- Template: multiple-choice/numeric via existing `TenFrameScene` (plugin-engine scene type
  `tenFrame`, `filled` + `emoji`). Seeded generator replaces the static bank: a in 0..10.
- Interaction: ten-frame shows `a` counters; big number-button row (0-10, >=48px) for "how many
  more to fill the frame?". Rung 3 hides counters (flashMs) so recall is from memory.
- Ladder: (1) frame visible, a in 5..9 (2) frame visible, a in 0..10 incl. 0 and 10 (3) frame flashed
  then hidden (4) bare "a + ? = 10" and "10 = ? + b" (missing-addend either position).
  Item id includes (a, rung) so 10 seeded items cover >=8 distinct pairs.
- Grade-2 stretch: remove the grade-2 text item; use bonds to 20 (a + ? = 20, tens) only if wanted.
- Distractors (for choice mode): 10 - a +/-1 (off-by-one count), a itself (repeats shown number),
  10 (confusing total with missing part).

## Misconception feedback
- Answered `a`: "Those are the ones already there. Count the empty squares."
- Off by one: wrong cell count highlight, empty cells pulse to be counted.
- Correct: empty cells fill with matching colour, shows `a + b = 10`.

## String keys (en + fr, no baked text)
activity.numberBonds10.prompt.frame ("How many more make 10?" / "Combien en faut-il pour faire 10 ?")
activity.numberBonds10.prompt.hidden, prompt.equation, prompt.missingFirst
activity.numberBonds10.feedback.correct ({a} + {b} = 10), feedback.countEmpty, feedback.sameNumber,
feedback.offByOne, a11y.frame ("{a} filled, {e} empty" / fr), a11y.answerButton

## Reduced motion / a11y
- No flash fade when reduced motion: counters stay visible (rung 3 falls back to rung 2 + bare equation).
- Scene aria-label announces filled/empty counts; buttons labelled with numeral.
- Short text only (<=8 words en, French ~30% longer fits).

## Acceptance
- 10 seeded G1 items show >=8 distinct pairs; deterministic per seed; all of 0..10 reachable.
- Uses TenFrameScene; targets >=44px; en+fr keys complete; tests for ladder, distractors, determinism.
- Mastery signals still emit for competency math.addition.number-bonds-within-10.

## Repos touched
subjects/mathematics (syllabus-content-g1 new bank/generator, tests, i18n keys); app only if
TenFrameScene needs an "empty cells highlight" prop (plugin-engine scene type + renderer).
