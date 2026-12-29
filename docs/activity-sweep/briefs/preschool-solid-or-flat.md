# Brief: preschool-solid-or-flat (grade P, K.GEO.2 via mathematics.P.60)

Decision: REDESIGN. Sibling activities: preschool-name-the-thing (name solids), preschool-solid-match (solid <-> real object), count-the-sides (K.GEO.3). None cover the solid-vs-flat sort as a manipulation.

## Current state
- createMultipleChoicePlugin, bank `syllabus-content-p/src/banks/solids.ts` `buildSolidOrFlatBank`.
- 2 options only ("Solid (3D)" / "Flat (2D)"), 50% guess rate. Prompt is a single emoji plus a sentence.
- Items: L1 8, L2 16, L3 16 (after dedupe). Pairs: ball/circle, cube/square, cone/triangle, cylinder/rectangle.
- L3 only appends an English-only hint "(circle?)", which is not a harder task and is not localised (fr drops it).
- "3D/2D" jargon is too abstract for age 3-5. Emoji stand in for shapes (the 🔴 circle and ▭ glyph look inconsistent). The cylinder-to-rectangle pair is a poor model of a flat shape.
- Covers K.GEO.2 "says whether a shape is flat or solid" only as recognition by reading. There is no hands-on action.

## Objective
The child sorts shapes into "flat" (lies on paper) and "solid" (you can hold it, it rolls or stacks). Uses the PK.GEO.3 intuition: roll/stack.

## Target experience
- Template: new engine scene `SortBinsScene` (check first whether PickGroupScene can be reused with two target zones). Two big bins: a paper sheet (flat) and a toy box (solid). Renders SVG shapes, not emoji.
- Interaction: touch once, tap shape then tap bin, or drag. Shapes auto-lift. Targets >=64px.
- Ladder: L1 two shapes, ball vs circle (obvious contrast). L2 4 shapes, all four pairs, with a rolling demo. L3 6 shapes in a mixed tray plus the sphere/pyramid/triangle distractors. Seeded shuffle gives distinct items per session.
- Correct feedback: a solid shape rolls or stacks briefly, a flat one slides. The child sees the reason ("It rolls!").
- Misconception feedback: wrong bin gives a gentle wobble, then a demo: put the solid on the paper and it pops up. Confusion cues: cone/cylinder drawn as a triangle or rectangle look flat, and the shaded-circle ball is mistaken for a flat circle. Show the shaded 3D rendering vs the flat fill.
- Audio: prompt read aloud via the existing TTS keys.

## String keys (en + fr both required; fr ~30% longer)
`solidFlat.prompt.sort`, `solidFlat.bin.flat`, `solidFlat.bin.solid`, `solidFlat.hint.flat`, `solidFlat.hint.solid`, `solidFlat.fb.correctRolls`, `solidFlat.fb.correctStacks`, `solidFlat.fb.correctFlat`, `solidFlat.fb.tryAgainFlat`, `solidFlat.fb.tryAgainSolid`, `solidFlat.aria.shape` (param name), `solidFlat.aria.binFlat`, `solidFlat.aria.binSolid`, `solidFlat.shape.<ball|cube|cone|cylinder|circle|square|triangle|rectangle|sphere|pyramid>`. Use "Flat" / "Plat" and "Solid" / "Solide" without 3D/2D in the child text.

## Reduced motion / a11y
- prefers-reduced-motion: no roll or wobble. Show a static tilt and the label "rolls" / "stays flat" icon, and snap the shape into the bin.
- Each shape and bin has an aria-label. Keyboard: focusable shapes, Enter to pick, then bin.
- Not colour-only: bins carry icons plus text.

## Acceptance
- Only drag/tap sort UI. No MC text prompt remains. en and fr keys complete, with no baked text in the bank.
- Seeded item generation yields >=12 distinct items per level. The bank test `tests/solid-or-flat.test.ts` is updated.
- Unit tests for the scene (correct, wrong, reduced-motion). Coverage gate is green via scripts/validate.ps1.

## Repos touched
app (scene + engine), subjects/mathematics (syllabus-content-p bank, template wiring, tests), specs (spec note, sweep table).
