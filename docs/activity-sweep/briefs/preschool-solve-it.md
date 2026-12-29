# Brief: preschool-solve-it (PK.AS.1, PK.AS.2, K.AS.2) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:380` (A37, E19 B).
Repos: `subjects/mathematics` (bank `src/banks/storyProblems.ts`, strings, numeric-answer template), `app` (scene reuse only).

## Current state
Numeric answer, competency `math.problem-solving.preschool-story-problems` (mathematics.P.42 = K.AS.2). Generated from
`scenarios()`: L1 sums <=5 join-only, L2 <=8 join + take-away, L3 <=10 mixed, less telegraphed wording. Every (start, change)
pair, deduped; one text variant per pair (emoji repeated inline, e.g. "You have 3 🍎. You get 2 more. How many do you have now").
The child reads a sentence and types a number, app appends " = ?". No scene, no manipulation, no aria label, no teaching
feedback; text is 2 sentences + question, too long for a pre-reader. Sibling `preschool-story-plus-or-minus` (same
scenarios, picks + or -) is also text; `preschool-all-together` / `preschool-how-many-left` cover PK.AS.2 / PK.AS.1 (see their briefs).
Coverage: K.AS.2 range (within 10, join + separate) covered; PK.AS.1/2 partial (the <=5 set is L1). Verdict FULL on range, flat on format.

## Objective
Child acts out a short story with objects (joins or removes), recounts, and states the total (K.AS.2, "using objects or drawings").

## Target experience
- Reuse scenes: `counters` (seeded `layoutSeed`) for the start set + a "story" tray, `count-path` (Touch Once, spec 050) for the recount,
  existing numeric keypad / number choices for the answer. No new scene.
- Flow: start set appears with spoken line ("3 apples") -> narration "2 more come" -> child taps/drags exactly `change` objects in
  (join) or out (take-away, to a "gone" pile) -> touches each object once to recount -> picks the total.
- Spoken/short prompt via TTS keys; on-screen text <= 6 words; no " = ?" suffix, no written equation.
- Ladder: L1 start+change <=5 join-only (hands-on) · L2 <=8 join and take-away · L3 <=10 mixed, narration only (objects NOT pre-laid
  for the change set, child builds it). Keep all pairs; >=4 distinct seeded layouts and 2 narration variants per pair.
- Keep the typed/number answer but make it keypad 0-10, 44px keys.

## Misconception feedback
- Answer = start (ignored the change): replay the added/removed objects highlighted.
- Answer = change: show the final tray glowing, the story group dimmed.
- Wrong operation (start+change when take-away, or reverse): replay the action in the correct direction, then Touch Once.
- Off by one: re-run Touch Once with numbers shown; never plain "try again".

## en + fr string keys (both locales tested; French ~30% longer, check keypad/label fit)
`solveIt.prompt.join` ("{n} more come" / "{n} de plus arrivent"), `solveIt.prompt.take` ("{n} go away" / "{n} s'en vont"),
`solveIt.prompt.start` ("You have {n} {object}" / "Tu as {n} {object}"), `solveIt.question.now`, `solveIt.question.left`,
`solveIt.feedback.ignoredChange`, `solveIt.feedback.countedChange`, `solveIt.feedback.wrongOp`, `solveIt.feedback.offByOne`,
`solveIt.feedback.reveal`; aria: start set with count/object, per-object add/remove button, gone pile, recount path.
Bank carries numbers/object ids only; no baked emoji sentence, no baked text.

## Reduced motion / a11y
Objects appear/leave instantly under reduced motion (no slide); targets >=44px; screen reader announces "3 apples, 2 more, 5 now"
after the step; text-prompt fallback kept for unknown scene types.

## Acceptance
Action step required before answering, exactly `change` moves accepted; recount is touch-once; all strings en+fr; seeds deterministic
(no `Math.random()`); answers 1-10; `preschool-story-plus-or-minus` unchanged.
