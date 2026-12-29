# syllabus-g1-unknown-start-change-or-result (G1, refs G1.PSR.2)

Decision: REDESIGN (text story + typed number -> story scene with counters, hidden-group "mystery bag")

## Current state
- `createNumericAnswerPlugin`, static bank at `syllabus-content-g1/src/content.ts:4845`, framework skill G1.53.
  10 items: 5 grade-1 (all change-unknown, totals <= 10), 5 grade-2 (3 start-unknown, 1 change-unknown).
- Presentation is `{kind:"equation", equation: prompt}`: a whole sentence (18-25 words, longer in French) is
  shown as text and the child types a digit. No scene, no model, no teaching feedback, no distractors.
- Coverage: reference says start, change or result unknown within 20. Start-unknown only appears in the
  grade-2 pool items (start <= 16), result-unknown (plain add/take) belongs to sibling
  `choose-addition-or-subtraction`. So G1 pool itself never shows start-unknown; items 4/6 repeat a pattern.
  Row: PARTIAL (all three positions present only via grade-2 items, 2 stories reused, tiny pool).
- Kid-friendliness: flat (read and type). Text far too long for G1.

## Objective
Child models a short story with counters and finds the hidden start or hidden change within 20, for both
"get more" and "give away" stories, then types or taps the answer.

## Target experience
- Reuse `CountersScene` (hidden group = cloth/bag) with `TenFrameScene` for totals > 10; `NumberLineScene` as
  a hint after a miss. Seeded generator replaces static bank (item id = story + position + numbers).
- Interaction: scene plays the story in 2 beats (counters in, counters join or leave). The unknown part is a
  covered bag showing "?"; child taps the counters to count the part they can see, then picks the number
  (>=48px buttons). Cloth lifts on success and the full story equation is spoken.
- Ladder: (1) change unknown, total <= 10 (3 + ? = 8); (2) start unknown, adds (? + 4 = 9), <= 10;
  (3) start unknown, takes away (? - 3 = 5) and change unknown take-away, <= 15; (4) all three, up to 20,
  scene collapses to short sentence + equation. Grade-2 items dropped from G1 pool or kept as rung 4 only.
- Variants: >= 6 story themes (sweets, marbles, birds, stickers, apples, stars), names from a small set.
- Distractors: sum of the two shown numbers (adds when should subtract), difference when should add,
  the larger shown number, answer +/-1.

## Misconception feedback
- Added the two numbers on a take-away story: "Birds flew away. Start with more." counters fly back in.
- Subtracted on a start-unknown add story: "She got more. Before, she had fewer." cloth shows the part.
- Off by one: counters numbered 1..n one by one.
- Correct: full story replays with the answer in place.

## String keys (en + fr, no baked text; <= 8 words en, French ~30% longer must fit)
activity.unknownStart.story.{sweets,marbles,birds,stickers,apples,stars}.{start,change,result} (with {n}, {name}),
prompt.findChange, prompt.findStart, feedback.correct, feedback.addedInstead, feedback.subtractedInstead,
feedback.offByOne, feedback.hintLine, a11y.scene ("{a} visible, hidden group, total {c}" / fr),
a11y.answerButton, a11y.hiddenBag.

## Reduced motion / a11y
- Join/leave animation replaced by instant before/after panels; cloth lift is an instant reveal.
- Scene aria-label narrates the story and counts; buttons labelled with numerals; hidden bag labelled "mystery".
- Story is also read aloud via existing speech hook if present.

## Acceptance
- 10 seeded G1 items cover change-unknown and start-unknown, add and take-away, totals up to 20, >= 8 distinct
  stories; deterministic per seed; no sentence over ~10 words.
- Existing scene types only; targets >= 44px; en+fr keys complete; tests for ladder, distractors, determinism.
- Mastery signals still emit for math.problem-solving.unknown-start-change-or-result.

## Repos touched
subjects/mathematics (syllabus-content-g1 generator, tests, i18n keys); app only if CountersScene needs a
hidden-group prop (scene type + renderer + a11y label).
