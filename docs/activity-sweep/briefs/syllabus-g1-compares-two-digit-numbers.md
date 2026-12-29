# Brief: syllabus-g1-compares-two-digit-numbers

Decision: REDESIGN. Grade g1. Ref rows: G1.NUM.6 (competency math.number-sense.compares-two-digit-numbers, G1.5). Coverage: PARTIAL.

## Current state
- createMultipleChoicePlugin, content.ts:1323. Fixed bank of 11 items ("Which sign makes this true? 12 ? 19"), 3 buttons "< > =". No seeding, no generation.
- Range 12..99 but only 11 fixed pairs; repeats within a session. Grade tags: 5 g1, 6 g2 (g2 pairs are not harder).
- No visual, no tens/ones meaning, no feedback beyond right/wrong. The child reads text and taps a symbol.
- Coverage: compares and records with < > = is covered for symbol choice only. Not covered: reasoning by tens then ones, reversed digits (41 vs 14) as a taught case, writing the sign, "which is greater" in words. Siblings (orders-numbers-to-100, one-more-less) do not cover comparison.
- Ux: flat. Prompt text is long for G1 and the sign is abstract.

## Objective
Child decides which of two 2-digit numbers is bigger by looking at tens and ones, then places the sign (the "hungry crocodile" mouth opens toward the bigger number).

## Target experience
- Scene: reuse an existing engine scene (CountersScene or TenFrameScene) to show each number as tens rods and ones cubes, side by side (new scene type only if neither can show rods; prefer extending). Large digits above each stack.
- Interaction: touch-once. Step 1 child drags/taps the sign tile (< > =) into the gap between the stacks; the stacks light up tens first, then ones, to show the reason.
- Ladder (seeded generator, 12+ distinct items per session, no repeats):
  1. Different tens, ones free, with blocks shown (range 10-50).
  2. Different tens, blocks hidden, digits only (to 99).
  3. Same tens, compare ones.
  4. Digit-swap pairs (27 vs 72) and equal pairs; blocks on demand.
- Variants: also "tap the bigger number" and "tap the smaller number" before the sign step, so the sign is not guessed.

## Misconception feedback
- Compares ones digit only (19 vs 21 answers "<" wrongly): highlight the tens rods first, "2 tens is more than 1 ten".
- Digit-swap (41 vs 14): show 4 tens vs 1 ten.
- Picks "=" when digits match in a different order: line up stacks to show they differ.
- Reverses sign direction: crocodile mouth animation shows open side faces the bigger number.

## String keys (en + fr, no baked text; fr about 30% longer)
compare.prompt.sign, compare.prompt.bigger, compare.prompt.smaller, compare.hint.tensFirst, compare.hint.onesNext, compare.hint.swapDigits, compare.hint.equal, compare.feedback.correct.<lt|gt|eq>, compare.label.tens, compare.label.ones, compare.sr.stack ("{n}: {t} tens and {o} ones"), compare.sr.sign.<lt|gt|eq>.

## Reduced motion and a11y
- Highlight sequence becomes static outline plus text hint; no crocodile animation (static mouth image).
- Targets >= 44px, sign tiles 64px; each stack has an aria-label via compare.sr.stack; keyboard alternative to drag (tap tile, then tap gap).

## Acceptance
- Seeded generator covers 10..99 with 4 ladder levels, >= 12 distinct items, distractor logic = ones-only and digit-swap pairs.
- Child manipulates (places the sign), not just reads text.
- en and fr keys complete; screen-reader labels; reduced-motion fallback tested.
- Existing competency id and scoring unchanged.

## Repos touched
subjects/mathematics (syllabus-content-g1 content.ts, index.ts, i18n strings), app (activity-engine scene/template if rods needed), specs (this brief).
