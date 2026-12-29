# preschool-how-many-last-tag (A23, grade P) - REDESIGN

Reference: PK.NUM.3 (cardinality: last number said = how many). Competency `math.number-sense.preschool-cardinality` (mathematics.P.2), shared with A22 `preschool-how-many-all-together`.

## Current state
- Bank: `subjects/mathematics/packages/syllabus-content-p/src/banks/cardinality.ts` `buildHowManyLastTagBank`, template true-false.
- Levels: L1 n=1-5, L2 6-10, L3 11-20. Each n gives a true item plus off-by-one (false), rearranged (true), added-after (false at L3).
- Child reads an emoji string plus "Counting: ..., 5! There are 5." and presses True/False. No counting is done.
- Defects: "(moved around)" is baked English in the fr string; the "added-after" item is a reading trap (text says "still n"); L3 up to 20 is too hard for PK; the "claimed" total is a pure arithmetic guess.

## Objective
Child taps objects one by one, hears each number, then answers the "how many" question from the LAST number said (not by re-counting, not by the first or the pile size).

## Target experience
- Scene: reuse `CountersScene` (tap each counter, spoken number tag appears, last tag is highlighted and pulses) then a `PickGroupScene` or numeral buttons for "How many?".
- Step 1: child taps each object; each tap says and shows its number (touch once, 44px+ targets, large).
- Step 2: after the last tap, the final number glows; ask "How many?" with 3 big numeral buttons (>=56px).
- Ladder: L1 1-3 (2 choices), L2 1-5, L3 up to 10. Drop 11-20 from PK (move to K).
- Variants (seeded): row, scattered, two clusters; object type varies. Same count, different arrangement teaches conservation of count.
- Optional round: "Dino says 4 but counted to 5. Who is right?" as a true/false with the tagged scene, not text.

## Misconception feedback
- Chooses the first number (1) or the "pile" feel: replay the tap sequence, glow the last number: "The last number we say tells how many."
- Off-by-one (counted the first object twice or skipped one): replay with a hop animation and show the skipped object.
- Re-counts after rearranging: show the objects moving, the count still ends on the same number.

## Strings (en + fr, keys not baked text)
`howManyLastTag.prompt.tap`, `howManyLastTag.prompt.howMany`, `howManyLastTag.tag.number` (spoken numeral via number-word keys), `howManyLastTag.feedback.lastNumber`, `howManyLastTag.feedback.skipped`, `howManyLastTag.feedback.moved`, `howManyLastTag.feedback.correct`, `howManyLastTag.aria.object` ("object {n}, {total}"), `howManyLastTag.aria.answer`. fr about 30% longer; keep prompts under 6 words.

## Reduced motion / a11y
- Pulse and hop replaced by a static highlight ring and a number badge when `prefers-reduced-motion`.
- Each object is a labelled button; the spoken number is also a live-region text; audio for non-readers.

## Acceptance
- No emoji-string stems and no English text in fr.
- Child must tap every object before answering.
- At least 12 distinct seeded items per level; distractors include first-number, off-by-one, total±1.
- Tests updated in `tests/how-many-last-tag.test.ts` (competency wiring, determinism, ranges).

## Repos touched
subjects/mathematics (syllabus-content-p bank, tests, i18n keys); app (activity-engine scene config if CountersScene needs a "highlight last" option); specs (this brief).
