# Brief: preschool-name-shapes (PK.GEO.1) - TWEAK

Decision: TWEAK. Picture-picking at L1/L3 suits the skill; L2 (read a word, pick a word) does not suit a pre-reader.

## Current state
- Bank `buildNameShapesBank` in `subjects/mathematics/packages/syllabus-content-p/src/banks/geometryMore.ts:22`, template `createMultipleChoicePlugin` (content.ts:508).
- About 18 items, 3 levels, circle/square/triangle only. Shapes are emoji (colored circles, squares, only red triangles).
- Distractors are just the other two shapes. No misconception feedback.
- L2 shows an emoji and asks for a word answer, so the child must read "cercle/carré/triangle".
- Triangles are always upright (🔺/🔻), so "triangle = pointing up" is never challenged.
- Emoji rendering varies by device; 🔴 and 🟥 differ in size and glyph style.

## Objective
Child recognizes and names circle, square and triangle whatever the colour, size or orientation (PK.GEO.1).

## Target experience
- Reuse the existing choice template. Replace emoji with inline SVG shape tiles (>=64px, 44px+ tap targets) from a shared shape-tile component, so look and size are consistent.
- L1: hear "Find the circle" (TTS plus a short label), pick it from 2 tiles. Same colour for all tiles, so only shape matters.
- L2: a big shape is shown, 3 picture-plus-word buttons (shape icon plus the name, no word-only choices). Audio reads each name on tap or press-and-hold.
- L3: pick the named shape from 3 tiles with varied colour, size and rotation (rotated triangle, tilted square, tall and flat ones). Include "tricky" non-shapes such as an oval or a rectangle as distractors only after L2.
- Seed variety: shape x colour x rotation x size gives at least 30 distinct items (bank is currently thin).
- Optional follow-up (not required): shape-sort scene, dragging into matching holes. It would need a new scene type, so propose it only if the first pass reads as flat.

## Misconception feedback
- Square picked for a tilted square / "diamond": "Still a square. It has 4 equal sides, turn it and see."
- Rectangle or oval picked as a circle or square: gently show the outline tracing the sides.
- Upside-down or tilted triangle rejected: "A triangle can point any way. It has 3 corners." Show the corners lighting up one by one (1, 2, 3).
- Correct answer: count the sides or corners briefly (circle: round, no corners).

## String keys (en and fr, both mandatory; fr about 30% longer)
- `math.geo.nameShape.prompt.find.{circle|square|triangle}`
- `math.geo.nameShape.prompt.what`
- `math.geo.nameShape.name.{circle|square|triangle}`
- `math.geo.nameShape.fb.correct.{circle|square|triangle}` (e.g. "no corners" / "4 equal sides" / "3 corners")
- `math.geo.nameShape.fb.tiltedSquare`, `.fb.tiltedTriangle`, `.fb.rectangle`, `.fb.oval`
- `math.geo.nameShape.a11y.tile.{circle|square|triangle}` (screen-reader label per tile, including colour)

## Reduced motion / a11y
- The corner-lighting animation falls back to a static outline with the numbers 1-2-3 shown.
- Every tile has an aria-label (shape plus colour). Do not rely on colour alone to tell shapes apart.
- Audio of the prompt in EN and FR, with a replay button. Prompts of 6 words or fewer.

## Acceptance
- No emoji glyphs in the bank, and no word-only choices at L1/L2.
- At least 30 distinct seeded items across 3 levels. Every distractor is a plausible misconception.
- Rotated triangle and square appear at L3. A unit test checks each level has a correct answer and distinct options.
- en and fr keys are complete and fr strings fit at 360px width.
- Coverage test in `syllabus-content-p/tests/syllabus-coverage.test.ts` still passes.

## Repos touched
- subjects/mathematics (bank plus i18n keys)
- app (shape tile component, feedback rendering, only if a shared component is not already there)
- specs (tracker row)
