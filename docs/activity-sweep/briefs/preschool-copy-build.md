# Brief: preschool-copy-build (grade P, K.POS.3 / mathematics.P.66)

Decision: REDESIGN

## Current state
- Plugin `preschool-copy-build`, `createMultipleChoicePlugin`, bank `buildCopyBuildBank()` in
  `syllabus-content-p/src/banks/geometryMore.ts:322`.
- Items: L1 row of 3 emoji tiles, L2 2x2, L3 2x3; 6 models per level = 18 items. Model and options are
  emoji text rendered with newlines or " / ". Child reads and picks "exactly the same".
- Distractors: model with one tile colour shifted (2 per item). Reasonable, but it is visual matching,
  not rebuilding.
- Reference row K.POS.3 "Rebuilds a block construction or tile layout from a model" (Reproduction) is
  only recognised, never reproduced. No sibling covers it (routes = K.POS.2, directions = K.POS.1).

## Objective
Child places coloured tiles on an empty grid to copy a visible model.

## Target experience
- New engine scene `CopyBuildScene` (reuse tile/grid look of TenFrameScene and the drag or tap-once
  model of spec 050): model grid on top, empty grid below, a palette of 3-4 tile colours.
  Tap a colour, then tap a cell (or drag). Tap a placed tile to cycle or clear it.
- Model stays visible the whole time; auto-check when all cells filled. Wrong cells wobble.
- Ladder: L1 row of 3, 2 colours; L2 2x2, 3 colours; L3 2x3, 4 colours; L4 optional model hidden for
  3 seconds (peek) or mirrored layout. Keep the 18 seeded models, add shape variants (circles, stars)
  so items stay distinct.
- Keep the MC bank as fallback or as a "spot the copy" warm-up at L1.

## Misconception feedback
- Right colours, wrong order: highlight the first mismatched cell, say "Check the first block".
- Row/column swapped (2x3 built as 3x2): outline the model grid shape.
- Correct: short cheer, the two grids pulse together.

## Strings (en + fr, keys, no baked text)
copyBuild.prompt (Copy the build / Copie la construction), copyBuild.palette.label,
copyBuild.cell.empty, copyBuild.cell.filled (with colour), copyBuild.model.label,
copyBuild.hint.firstWrong, copyBuild.hint.shape, copyBuild.hint.missing, copyBuild.success,
copyBuild.color.red|blue|yellow|green. Allow about 30% more length in fr.

## Reduced motion / a11y
- No wobble or pulse under reduced motion; use a static outline and icon instead.
- Cells and palette buttons at least 44px; colours also differ by pattern or shape, not only colour.
- aria-label on every cell ("row 1, column 2, blue tile / vide") and live region for the result.

## Acceptance
- Child completes an item with taps only, no reading beyond the short prompt.
- 18 or more distinct seeded items, three levels plus ladder; en and fr keys complete.
- Mastery and answer events remain compatible with the existing plugin and coverage test.
- Unit tests for bank generation, scene check logic and reduced motion.

## Repos touched
app (scene + registry), subjects/mathematics (syllabus-content-p bank, plugin, strings), specs
(reference table row).
