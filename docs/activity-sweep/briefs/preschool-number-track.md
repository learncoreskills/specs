# Brief: preschool-number-track (grade p)

Decision: REDESIGN. Competency preschoolNumberTrackCompetency -> mathematics.P.36 (K.NUM.12 "Order 0-10").
Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:571, bank src/banks/countingSkills.ts:305.

## Current state
- Multiple choice, ~22 items: L1 track 0-5/1-5 with one "?" (7), L2 track 0-10 one "?" (9), L3 "Cards: 3 9 1 6" pick the sorted row (6).
- Everything is a text string ("0 1 ? 3 4 5" + "Which number is missing?"); the child reads digits and picks a button. No scene, no feedback, no aria.
- L1 has only 2 wrong options (50% guess); distractors m-1 / m+2 are arbitrary; L3 picks a row of digits (reading, not ordering).
- Missing slot never at 0 or the end; fixed tracks, little variety.

## Objective
Child puts numeral cards 0-10 in order on a track and finds the missing one (K.NUM.12: order and missing-number). Covered now: missing one (partial), ordering (weak, as reading). Siblings (neighbour-houses, what-comes-next, goes-in-the-middle) cover before/after, not full-track ordering, so this row stays owned here.

## Target experience
- Reuse NumberLineScene (track with a dashed empty slot) for L1-L2; reuse CountPathScene styling for a hop animation. For L3 a drag/tap-to-place card tray onto track slots (touch-once: tap a card, tap a slot; small OrderTrackScene only if NumberLineScene cannot take placeable cards).
- L1: track 0-5, one gap anywhere (incl. 0 and end), 3 big card options (outside-pattern distractors seeded). L2: track 0-10, 1-2 gaps, 4 options. L3: 3 then 4-5 shuffled cards placed in order smallest first on empty slots; self-check by hopping a counter along the track.
- Seeded gap index, start and card set; target >=50 distinct items. Cards show numeral plus dot pips at L1 as support (faded at L3).

## Misconception feedback
- Picks the neighbour (m-1/m+1, off-by-one): counter hops along track, "After 4 comes 5." highlights both neighbours.
- Places cards reversed (largest first): track direction arrow, "Start at 0, go up."
- Swaps two adjacent cards: highlight the pair, read the track aloud, wrong card bounces back.

## String keys (en + fr, short; fr ~30% longer)
- activity.numberTrack.prompt.missing ("Which card is missing?" / "Quelle carte manque ?")
- activity.numberTrack.prompt.order ("Put the cards in order." / "Mets les cartes dans l'ordre.")
- activity.numberTrack.feedback.correct, .afterN (param n, m), .startAtZero, .swapped
- activity.numberTrack.track.aria ("Number track {from} to {to}, {m} is missing" / fr)
- activity.numberTrack.card.aria ("Card {n}" / "Carte {n}"), .slot.aria ("Empty space {i}" / fr)
- No baked text or digits-in-sentence in the bank: store start, end, gap indices, card set.

## Reduced motion / a11y
- Hop and bounce replaced by instant placement plus colour outline and checkmark under prefers-reduced-motion.
- Cards and slots >=48px; track and cards labelled; not colour alone (pips plus numerals); keyboard select-then-place for L3.

## Acceptance
- No digit strings in prompts; L1 shows >=3 options; gap covers 0 and end; L3 is a placement interaction; >=50 unique seeded items; en/fr keys all present.
- Bank/tests updated (ladder, distractors, determinism); validate.ps1 passes.

## Repos touched
subjects/mathematics (syllabus-content-p bank, tests, i18n), app (NumberLineScene extension or small OrderTrackScene), specs (this brief).
