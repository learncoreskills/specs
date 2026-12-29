# syllabus-g1-finds-missing-number (G1, refs G1.ALG.2)

Decision: REDESIGN (typed-number text equation -> ten-frame / number-line "what is hidden?" scene with seeded generator)

## Current state
- `createNumericAnswerPlugin` (template-numeric-answer), static bank at `syllabus-content-g1/src/content.ts:2930`.
  10 hard-coded items: 5 grade-1 (8+?=11, 5+?=9, 6+?=10, 7+?=12, ?+4=9), 5 grade-2 (?-3=5, 9-?=4, ?+6=14,
  15-?=9, ?-7=6). Only the prompt text "8 + ? = 11" is shown; child types a digit. No scene, no
  teaching feedback, no distractors, no ladder. Grade-2 items are mixed into the G1 pool.
- Range: reference says within 20, any position, add and subtract. Bank: totals <= 15, 1 subtract-result-unknown
  position missing (?-3 only grade 2), addend-first only 1 item, nothing in 16..20.
- Sibling `syllabus-g1-unknown-start-change-or-result` covers story form only; `equals-means-the-same-as`
  covers = meaning. Neither covers symbolic missing number with a concrete model. Row: PARTIAL (thin variety).

## Objective
Child finds the hidden number in a + ? = c, ? + b = c, c - ? = b, ? - b = c within 20, linking a concrete
model to the equation, then solving with a bare equation.

## Target experience
- Reuse `TenFrameScene` (and `NumberLineScene` for subtract) from `app/apps/web/src/activity-engine/scenes/`.
  Seeded generator replaces static bank (deterministic per seed, item id includes shape+values).
- Interaction: scene shows total c with a counters already placed and the rest covered by a cloth; child taps
  number buttons (>=48px) or taps the covered cells to count them, then answers. Equation shown big with a
  glowing box in the hidden slot; answer drops into the box.
- Ladder: (1) a+?=c, c<=10, frame visible; (2) c<=20 on two frames; (3) ?+b=c (position swap) and
  c-?=b on number line (hop back); (4) ?-b=c, bare equation, no scene, typed/button answer.
  Mix of positions from rung 3. Grade 2 items dropped (belong to syllabus-g2 finds-missing-number-in-equation).
- Distractors (button mode): c (the total), a or b (repeat shown number), a+b (adds instead of finds the part),
  true answer +/-1.

## Misconception feedback
- Answered a+b: "We know the whole. Count what is hidden, do not add." Hidden cells pulse.
- Answered c or shown number: "That number is already on the page."
- Off by one: hidden cells numbered 1..n one by one so child recounts.
- Correct: cloth lifts, equation reads fully ("8 + 3 = 11").

## String keys (en + fr, no baked text)
activity.missingNumber.prompt.frame, prompt.numberLine, prompt.equation, prompt.hiddenBox
activity.missingNumber.feedback.correct ({a} + {b} = {c}), feedback.dontAdd, feedback.alreadyShown,
feedback.offByOne, feedback.subtract, a11y.scene ("{a} shown, {h} hidden, total {c}" / fr), a11y.answerButton,
a11y.hiddenBox. Text <= 8 words en; French ~30% longer must fit.

## Reduced motion / a11y
- Cloth lift / pulse replaced by instant reveal and static outline. Number line hops shown as static arrows.
- Scene aria-label announces counts and the equation; buttons labelled with numeral; hidden box labelled "missing".

## Acceptance
- 10 seeded G1 items cover all four positions, totals up to 20, >=8 distinct equations; deterministic per seed.
- Uses existing scene types; targets >=44px; en+fr keys complete; tests for ladder, distractors, determinism.
- Mastery signals still emit for competency math.algebra.finds-missing-number.

## Repos touched
subjects/mathematics (syllabus-content-g1 generator, tests, i18n keys); app only if TenFrameScene needs a
covered-cells prop (plugin-engine scene type + renderer).
