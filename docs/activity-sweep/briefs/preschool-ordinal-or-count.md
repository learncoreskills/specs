# Brief: preschool-ordinal-or-count (grade P)

Decision: REDESIGN. Ref: K.NUM.14 (mathematics.P.38), Ordinal numbers, first to fifth, plus last. Coverage PARTIAL.

## Current state
- Plugin in `subjects/mathematics/packages/syllabus-content-p/src/content.ts:345`, bank `src/banks/ordinals.ts` `buildOrdinalOrCountBank`.
- Multiple choice. A row of 3 (L1) or 5 (L2, L3 reversed) emoji is baked into the prompt text.
- Each seed alternates "Which one is Nth?" with "How many are there?".
- Count distractors are size, size+1, size-1. Ordinal distractors are the other emoji.
- About 10 starts x 2 questions x 3 levels, deduped. The ordinal question is nearly identical to `preschool-who-is-nth`.
- The child reads a prompt and picks a button. There is no scene and no teaching feedback.
- "last" is not covered. Ordinals stop at 5th.

## Objective
The child tells ordinal position (which one) apart from cardinal count (how many) in one line of things. This is the skill that is distinct from the siblings who-is-nth and colour-the-nth. The activity also covers "last".

## Target experience
- Reuse an existing scene (`PickGroupScene` or `CountPathScene`). Draw a queue of animals walking to a slide.
- Prompt: a short voiced cue (audio first), either "Tap the 3rd" or "How many in line?".
- Ordinal prompt: the child taps the animal in that spot. The target glows, and the other animals show 1st..5th badges.
- Count prompt: the child taps the animals one by one and each taps count aloud. A final "5 in line" confirms the cardinal.
- Ladder:
  - L1: 3 animals, 1st/2nd/3rd and last.
  - L2: 5 animals, 1st-5th and last.
  - L3: row direction flipped (right to left), with mixed ordinal and count prompts.
- Variants: a different scene theme per seed (animals, cars, children). Keep at least 24 distinct seeded items per level.
- Do not repeat the same ordinal question as who-is-nth. Always pair it with a count contrast in the same round.

## Misconception feedback
- The child taps the Nth-from-the-wrong-end animal. Feedback: highlight and say "Start from the front. This one is 1st."
- The child answers a position with the total. Feedback: "5 is how many. 3rd is which one." Show both numerals and badges.
- The child counts to the Nth but answers with the total. Replay the tap-count and stop at N.

## Strings (en + fr, all keys, no baked text)
- `ordinalOrCount.prompt.ordinal` (with `{n}` ordinal word)
- `ordinalOrCount.prompt.count`
- `ordinalOrCount.prompt.last`
- `ordinalOrCount.ordinal.1` through `ordinalOrCount.ordinal.5` (1st/1er etc.)
- `ordinalOrCount.hint.front`
- `ordinalOrCount.hint.howManyVsWhich`
- `ordinalOrCount.feedback.correct`
- `ordinalOrCount.aria.queue`, `ordinalOrCount.aria.slot`, `ordinalOrCount.aria.countTotal`
- French strings run about 30% longer, so test the layout.

## Reduced motion and a11y
- Replace the walking animation with a static queue. The glow becomes an outline plus badge.
- Targets are at least 44px, and 56px at this grade.
- Each slot has an aria label such as "3rd of 5, cat". The queue region is labelled.
- Audio prompts have a visible replay button.

## Acceptance
- No text-only multiple choice. Both ordinal and count are answered by tapping in the scene.
- The ladder spans L1-L3 and includes "last".
- Seeded variety, with en and fr key parity tested.
- Existing test `tests/ordinal-or-count.test.ts` is updated.
- Repos touched: subjects/mathematics (syllabus-content-p, bank and tests), app (scene reuse and strings if needed), specs (tasks).
