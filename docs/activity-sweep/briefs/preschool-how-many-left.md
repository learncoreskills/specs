# Brief: preschool-how-many-left (PK.AS.1) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:193` (A11, E17 A).
Repos: `subjects/mathematics` (bank `src/banks/arithmetic.ts`, strings, numeric-answer template), `app` (scene tweak only if needed).

## Current state
Numeric answer, 3 levels, starts 2-6 / 7-8 / 9-10, every (start, removed) with removed<start, answer keypad 0-10.
Prompt is a text block: row of emoji with removed ones pre-drawn as "❌" marks, then "How many left". Nothing is
taken away by the child: they read a glyph block, count the survivors by eye and type a number. Siblings:
`preschool-which-picture` (same prompt, multiple choice); no sibling uses a remove action. PK.AS.1 ("one more/one
less, set <=5, by recounting") is covered in range and goes well past it (to 10 = K.AS territory); also removes more
than one object, which is fine. Coverage FULL; format is the weakness. Visual is emoji text, no aria label, no teaching feedback.

## Objective
Child physically *takes away* objects from a small set and finds how many remain by recounting (PK.AS.1), then states it.

## Target experience
- Reuse scenes, no new scene first: `counters` (seeded layout via `layoutSeed`) for the start set; `count-path`
  (Touch Once, spec 050) to recount the remainder; answer via existing numeric keypad / number choices.
- Flow: start set shown in a tray -> prompt "Take away 2" -> child taps/drags exactly b objects out (they slide off
  to a "gone" pile, no cross marks) -> child touches each remaining object once -> picks/types the total left.
- Ladder: L1 start <=5 (core PK.AS.1, includes "one less") · L2 start 6-8 · L3 start 9-10. Keep every (start, removed)
  pair; >=4 distinct seeded layouts per pair; dedupe stays.
- No written equation at PK; drop the app's " = ?" suffix for this activity.

## Misconception feedback
- Answer = start (forgot to subtract): replay the removal, highlight the objects that left.
- Answer = removed (counted the gone ones): show remaining tray glowing, gone pile greyed.
- Answer = left +/-1: re-run Touch Once with numbers shown pad by pad.
- Wrong: count-up on the remainder, then reveal the number; never just "try again". Over-removing is blocked softly.

## en + fr string keys (both locales tested; French ~30% longer, check button fit)
`howManyLeft.prompt` ("How many are left?" / "Combien en reste-t-il ?"), `howManyLeft.takeAway` ("Take away {n}" / "Enlève {n}"),
`howManyLeft.countThem`, `howManyLeft.feedback.forgotRemove`, `howManyLeft.feedback.countedGone`, `howManyLeft.feedback.offByOne`,
`howManyLeft.feedback.reveal`, aria: start set with count and object ("5 apples" / "5 pommes"), per-object "take away" button, gone pile, remaining tray.
No baked text or ❌ glyphs in bank; scene data carries start, removed, emoji.

## Reduced motion / a11y
Removed objects vanish instantly under reduced motion (no slide); targets >=44px; screen reader announces "5 apples, take away 2, 3 left"
after the step rather than emoji noise; text-prompt fallback kept for unknown scenes.

## Acceptance
Remove step required before answering; exactly b removals accepted; recount is touch-once; all strings en+fr; deterministic seeds
(no `Math.random()`); answers 0-10 within the keypad; `preschool-which-picture` left as is.
