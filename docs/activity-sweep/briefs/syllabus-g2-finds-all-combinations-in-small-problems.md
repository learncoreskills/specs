# Brief: syllabus-g2-finds-all-combinations-in-small-problems (G2, G2.PSR.5)

Decision: REDESIGN

## Current state
- createNumericAnswerPlugin, 5 bank items (3 tagged grade 1, 2 tagged grade 2 + one 3x4), content.ts:3466.
- Child reads a one-sentence word problem and types a number. No scene, no pairing action, no teaching feedback.
- Range: only products 3-12 of two sets; no listing, no "did I find them all?" Only the count is checked, not the systematic work.
- No sibling activity covers PSR.5. Row is covered only as "multiply sets" (partial), not "finds all".

## Objective
Child builds every pairing (e.g. 2 shirts x 3 trousers) by dragging/tapping, sees a grid fill, and discovers when none are missing.

## Target experience
- New scene type `CombinationGridScene` (reuse CountersScene tap/drag + PickGroupScene visuals): rows = set A items (icons), columns = set B items (icons). Tap a cell to dress/dish the pair; a "found" counter shows N of ?. Ghost cells show the gaps.
- Step 1 (build): child makes pairs; duplicates gently bounce back ("Already made!").
- Step 2 (count): after the "I found them all" button, child taps the total from 3 big choices.
- Ladder: L1 2x2; L2 2x3, 3x2; L3 3x3, 4x2; L4 3x4 plus one "forbidden" pair (e.g. no red with blue = 11).
- Variants: outfits, ice cream, sandwiches, toys; seeded sizes and icons, at least 20 distinct items.

## Misconception feedback
- Added instead of multiplied (2+3=5): show the empty grid cells "These pairs are still missing".
- Stopped early / duplicates: highlight the unpaired row item, "Shirt 2 has no trousers yet".
- Counted only one set: replay the row-by-row fill animation.

## String keys (en + fr; no baked text, French ~30% longer)
combo.prompt.outfit / .icecream / .sandwich / .toy; combo.hint.tapPairs; combo.found (N of M, ICU params); combo.alreadyMade; combo.done; combo.missing.row; combo.askTotal; combo.feedback.added; combo.feedback.stopped; combo.feedback.correct; combo.aria.cell (item A with item B, made / not made); combo.aria.counter.

## Reduced motion / a11y
- Fill and bounce animations become instant state change plus a border colour; no required motion.
- Cells >= 56px, aria-label on each cell, counter in an aria-live region, keyboard Enter/Space toggles a cell.
- Text <= 8 words per prompt, with icons doing the work.

## Acceptance
- Child cannot finish without building all pairs; wrong total triggers misconception feedback.
- At least 20 distinct seeded items across 4 levels; en and fr parity test passes.
- Mastery signal still emitted with the existing competency id.
- Scene test and reduced-motion test in app; validate.ps1 ALL PASS.

## Repos touched
- app (new scene + engine wiring), subjects/mathematics (syllabus-content-g2 content.ts, i18n en/fr), specs (spec note).
