# Brief: preschool-all-together (PK.AS.2) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:179` (A09, E16 A).
Repos: `subjects/mathematics` (bank `src/banks/arithmetic.ts`, strings, numeric-answer template), `app` (scene tweak only if needed).

## Current state
Numeric answer, 3 levels, sums 2-6 / 7-8 / 9-10 (every a+b, a,b>=1), answer keypad 0-10. Prompt is a text block:
emoji rows for group A, the word "and"/"et", emoji rows for group B, then "How many altogether". No manipulation:
the child reads a glyph block, counts by eye and types a number. Sibling `preschool-how-many-altogether` is the same
prompt as multiple choice; no sibling uses a join action. Reference row PK.AS.2 is covered in range (and goes past
the <=5 total up to 10, which is K.AS.2 territory). Coverage FULL; the format is the weakness.

## Objective
Child physically *combines* two small groups and finds the total by counting all (PK.AS.2), then states it.

## Target experience
- Reuse engine scenes, no new scene first: `counters` for the two groups (seeded layouts via `layoutSeed`), `count-path`
  (Touch Once, spec 050) to count the merged set, answer by existing numeric keypad / number choices.
- Flow: two groups in two coloured trays -> child taps "Put together" (or taps/drags each group) -> objects slide into one
  tray -> child touches each object once to count all (count-path) -> picks/types the total.
- Ladder: L1 totals <=5 (core PK.AS.2) · L2 totals 6-8 · L3 totals 9-10. Keep every (a,b) pair; >=4 distinct seeded layouts
  per pair; dedupe stays. Commuted pairs (2+3 / 3+2) both kept.
- No written equation at PK; the app's " = ?" suffix is dropped for this activity.

## Misconception feedback
- Answer equals a or b (counted only one group): replay the merge, highlight the group that was skipped.
- Answer = sum +/-1 (double-counted or skipped one while counting): re-run Touch Once with numbers shown pad by pad.
- Wrong: show merged tray with count-up, then reveal the number; never just "try again".

## en + fr string keys (both locales tested; French ~30% longer, check button fit)
`allTogether.prompt` ("How many altogether?" / "En tout, combien ?"), `allTogether.putTogether` ("Put together" / "Réunir"),
`allTogether.countThem`, `allTogether.feedback.onlyOne`, `allTogether.feedback.offByOne`, `allTogether.feedback.reveal`,
group aria-labels with count and object ("3 apples" / "3 pommes"), merged-tray aria-label, join-button aria text.
Drop the baked "and"/"et" word from the bank; scene data carries the groups.

## Reduced motion / a11y
Merge is instant (no slide) under reduced motion; count-path pads stay big (>=44px) with number labels; screen reader
announces "3 apples and 2 apples, put together: 5" instead of emoji noise; text-prompt fallback kept for unknown scenes.

## Acceptance
Two-group scene shown, join step required before answering; counting is touch-once; all strings in en+fr; targets >=44px;
deterministic seeds (no `Math.random()`); answers stay within the 0-10 keypad; `preschool-how-many-altogether` left as is
(or later folded in as the multiple-choice variant of the same scene).
