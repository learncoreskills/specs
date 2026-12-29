# Brief: syllabus-g1-subtracts-multiples-of-ten (G1.AS.6; supports G1.PV.2) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-g1/src/content.ts:2201` (createNumericAnswerPlugin).
Repos: `subjects/mathematics` (g1 content/bank, strings, move to a seeded generator), `app` (scene: tens-bars/bundles on `counters` or `ten-frame`; new scene only if neither fits).

## Current state
Fixed 10-item bank, `numeric-answer` template: a bare equation ("70 − 30 = ?") rendered as text, child types a number. 5 items tagged grade 1
(30−10, 60−20, 50−30, 40−20, 90−10), 5 grade 2 (70−30, 90−40, 100−30, 80−60, 100−60). Prompts identical en/fr (symbols only). No distractors,
no scene, no teaching feedback, no aria label, same 5 items per grade so replays repeat. Range 10-100 matches G1.AS.6 (within 100), no 3-level ladder.

## Coverage
G1.AS.6 (multiple of 10 minus multiple of 10 within 100): covered in range, but only as symbolic recall; no link to tens as a unit (G1.PV.2).
Verdict PARTIAL for kid-friendliness reasons only; no uncovered row needing NEW.

## Objective
Child removes tens from a set of tens-bundles and sees that "7 tens - 3 tens = 4 tens = 40".

## Target experience
- Scene: row of ten-bundles (a "stick of 10" each) for the start number; prompt "Take away 3 tens" ; child taps bundles to remove them (Touch Once style), count of remaining bundles then answer via number pad or pick of 3 pictured totals.
- Ladder: L1 minuend 20-60, subtrahend 10 or 20, bundles pre-lined up · L2 minuend to 90, any tens, bundles scattered · L3 to 100 + missing subtrahend ("70 - ? = 40") and a no-picture equation as the transfer step.
- Variants: >=4 seeds per fact (bundle emoji/colour, layout), 20+ distinct facts, dedupe within session of 10.
- Show "7 tens - 3 tens = 4 tens" then "70 - 30 = 40" in the reveal; keep the numeric check for the final number.

## Misconception feedback
- Answer 4 (tens count not value) -> bundles collapse to "4 tens is 40".
- Answer 100 or sum of digits (e.g. 7+3 or 70+30): replay removal on screen, "taking away makes fewer".
- Off by 10 (removed one too few/many): recount bundles 10, 20, 30...
- After 2 misses auto-remove one bundle at a time; never plain "try again".

## en + fr string keys (French ~30% longer)
`subTens.prompt` ("Take away {n} tens" / "Enlève {n} dizaines"), `subTens.prompt.missing` ("How many tens to take away?" / "Combien de dizaines enlever ?"),
`subTens.equationTens` ("{a} tens - {b} tens = {c} tens" / "{a} dizaines - {b} dizaines = {c} dizaines"), `subTens.feedback.tensNotValue`, `subTens.feedback.added`,
`subTens.feedback.reveal`, aria: "bundle of ten, tap to remove", "{n} bundles left, {v}". No baked text in bank.

## Reduced motion / a11y
Removed bundles fade out instantly (no slide); targets >=44px; screen reader announces "7 bundles of ten, remove 3" and "4 bundles left, 40";
text-equation fallback if the scene type is unknown; number pad keys >=44px.

## Acceptance
Seeded generator (no `Math.random()`), L1-L3 ranges honoured, answer derived from taps or number pad check, all strings en+fr, replay gives new items,
syllabus-coverage test for G1.AS.6 still passes (update tests that read `en.prompt` equation), siblings `adds-to-two-digit-number` untouched.
