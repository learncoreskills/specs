# Brief: preschool-how-many-altogether (PK.AS.2) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:185` (A10, E16 B).
Repos: `subjects/mathematics` (bank `src/banks/arithmetic.ts` `buildAltogetherBank`, strings), `app` (only if the shared scene needs a choice mode).
Companion brief: `preschool-all-together.md` (same scene, numeric keypad). Build once, share the scene.

## Current state
Multiple choice, 3 levels, sums 2-6 / 7-8 / 9-10 (every a+b, a,b>=1). Prompt is an emoji text block: group A rows, the word
"and"/"et", group B rows, "How many altogether?". Options: sum, a, b, sum+1 (or +2 if contiguous), seeded rotation.
The child reads a glyph block, counts by eye and taps a number button: no join action. PK.AS.2 (total <=5) is covered
and the bank overshoots to 10 (K territory, acceptable as upper ladder). Coverage FULL; format is a flat text quiz.

## Objective
Child puts two small groups together and finds the total by counting all (PK.AS.2), then picks the total.

## Target experience
- Reuse scenes: `counters` (two coloured trays, seeded `layoutSeed`), `count-path` (Touch Once, spec 050) for the merged set,
  then 3-4 big number choices. Do not write a new scene.
- Flow: two groups -> "Put together" button (or drag) -> one tray -> touch each object once, count-up -> choose total.
- Ladder: L1 totals <=5 (core) · L2 6-8 · L3 9-10. Keep all (a,b) pairs incl. commuted; >=4 distinct seeded layouts per pair.
- Differentiate from all-together: this one is the choice variant with picture-count options (small dot rows beside numerals)
  at L1, numerals only at L2-3. No written equation, drop baked "and"/"et".

## Misconception feedback
- Chose a or b (counted one group): replay merge, highlight the skipped group.
- Chose sum+1 / sum-1 (miscount): re-run Touch Once with numbers shown pad by pad.
- Any miss: show merged tray counting up, then reveal; never bare "try again". Keep distractors a, b, sum+1.

## en + fr string keys (French ~30% longer; check button fit)
`howManyAltogether.prompt` ("How many altogether?" / "En tout, combien ?"), `.putTogether` ("Put together" / "Réunir"),
`.countThem`, `.feedback.onlyOne`, `.feedback.offByOne`, `.feedback.reveal`, group aria-labels with count+object
("3 apples" / "3 pommes"), merged-tray aria-label, join-button aria text. Reuse `allTogether.*` keys where identical.

## Reduced motion / a11y
Merge instant under reduced motion; count-path pads and option buttons >=44px with number labels; screen reader reads
"3 apples and 2 apples, put together: choose the total" not emoji; text-prompt fallback for unknown scenes.

## Acceptance
Join step required before answering; counting is touch-once; en+fr strings tested; targets >=44px; deterministic seeds
(no `Math.random()`); options include a, b, sum+1 distractors; dedupe preserved.
