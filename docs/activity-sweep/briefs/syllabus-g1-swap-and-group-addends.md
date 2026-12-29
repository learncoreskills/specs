# syllabus-g1-swap-and-group-addends (G1, refs G1.AS.4)

Decision: REDESIGN (text numeric-input quiz -> "swap the groups" counters scene + friendly-pair grouping)

## Current state
- `createNumericAnswerPlugin` bank at `syllabus-content-g1/src/content.ts:1987`. 10 fixed items:
  5 G1 swaps ("3 + 8 = 8 + ?", answers are just the other addend), 5 grade-2 three-addend items
  ("Find a friendly pair first. 3 + 7 + 5 = ?", sums 15..19, always a pair to 10 + one number).
- toPresentation is `{kind:"equation"}` text; child types a number. No scene, no feedback, no distractors.
- Swap items are solved by copying a number (no understanding of why it is equal). Grouping appears only
  as an English/French sentence hint. Bank of 5 means a 10-question session repeats items.
- Siblings (add/subtract within 20, number bonds) do not cover commutativity or regrouping three addends.
  G1.AS.4 is PARTIAL: both halves named in text, neither performed.

## Objective
Child sees that swapping order keeps the total, and groups a friendly pair first to add three numbers.

## Target experience
- Reuse an existing counters scene (two-colour counter / ten-frame `TenFrameScene` in plugin-engine;
  check `app/apps/web/src/activity-engine/scenes/` first). Seeded generator replaces static bank.
- Part A (swap): a red + b blue counters in a row; child taps a "flip" button (or drags groups) so the
  groups swap sides, then answers "a + b = b + ?". Same total stays visible.
- Part B (group): three groups a, b, c; child taps the two that make 10 (or the pair to bracket), they
  merge, then enters the total. Child does the grouping, not read a hint.
- Ladder: (1) swap, a,b <=9, counters shown (2) swap, bare equation, a+b to 20 (3) three addends,
  friendly pair adjacent, total <=20 (4) friendly pair split (a + x + b), (5) no 10-pair, pick any pair.
  Keep within 20 for G1; drop the grade-2 sums that overflow 19 only if above 20.
- Variants: pair order and which addend is missing randomised; item id includes (a,b,c,rung);
  10 seeded items must differ (>=8 distinct).
- Distractors (choice mode): sum instead of missing addend (a+b), the same-position number (a),
  total off by one, forgetting third addend (a+b).

## Misconception feedback
- Typed a+b for "a + b = b + ?": "That is the whole total. Which number is left to swap?"
- Typed same number a: "Swap them: the groups trade places."
- Three addends, forgot one: highlight the unused group and pulse it.
- Correct: groups slide into new order, equation lights up "same total".

## String keys (en + fr, no baked text)
activity.swapGroup.prompt.swap ("Swap the groups. Same total?"), prompt.missing, prompt.group
("Tap the two that make 10"), prompt.total, button.flip, feedback.correct, feedback.wholeTotal,
feedback.sameNumber, feedback.forgotThird, feedback.noTenPair, a11y.scene ("{a} and {b} counters"),
a11y.flipButton, a11y.group. French ~30% longer.

## Reduced motion / a11y
- Slide/merge animations replaced by instant swap with a colour flash outline; no timing dependence.
- Scene aria-label reads groups and total; buttons >=44px (48 preferred), labelled by numeral/action.
- Text <=8 words en.

## Acceptance
- Seeded, deterministic; >=8 distinct items per 10; both swap and three-addend items reachable per grade.
- Targets >=44px; en+fr keys complete; tests for ladder, distractors, determinism, mastery signal for
  math.addition.swap-and-group-addends.

## Repos touched
subjects/mathematics (syllabus-content-g1 generator/tests/i18n); app only if a swap/merge interaction
is not expressible by existing scene types.
