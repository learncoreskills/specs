# Brief: preschool-shape-hunt (PK.GEO.1, K.GEO.1) — TWEAK

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:207`, bank `src/banks/shapes.ts` (`buildShapeHuntBank`).
Competency `math.geometry.preschool-shapes-2d` maps to `mathematics.P.59` (K.GEO.1). Sibling: `preschool-is-it-a-rectangle` (same competency).
Repos: `subjects/mathematics` (bank, strings), `app` (only if a shape tile renderer / SVG shape component is needed).

## Current state
Multiple choice, 3 levels, 24 items per level (4 targets x 3 looks x 2 phrasings): "Find the circle." / "Trouve le cercle." plus four
emoji glyphs, one per shape (circle, square, triangle, rectangle). Levels only swap emoji sets (colours, up/down triangle, tall/wide
rectangle outline); difficulty does not rise. Distractors are always the other three shapes, so there is no near-miss logic.
Glyphs are emoji and text characters: the rectangle is a thin outline character, sizes and orientations never vary (the bank
deliberately forbids tilted squares), no hexagon. K.GEO.1 asks for "any size or orientation" (and hexagon): partial. PK.GEO.1
(circle, square, triangle) covered. Child reads a sentence and taps a glyph; no scene, generic feedback. Rating: flat.
PK.GEO.2 (matching) and PK.GEO.3 (solids) are other cognitive actions, not covered here; not proposed as NEW from this activity.

## Objective
Child recognises a named shape whatever its colour, size and orientation, and can tell near-miss shapes apart.

## Target experience (keep multiple choice, no new scene type)
- Replace emoji with SVG shape tiles (>=72px, >=44px target, 2x2 grid), drawn on a neutral card so colour never gives the answer.
- Ladder: L1 circle/square/triangle, upright, big, distinct colours | L2 add rectangle, vary size and colour, rectangle wide and tall |
  L3 rotated shapes (tilted square still a square, triangle pointing any way), hexagon target, near-miss distractors
  (square vs rectangle, circle vs oval, triangle vs pentagon).
- Prompt short and spoken: "Find the circle." Keep 2 phrasings; target 4-5 shapes x >=3 seeded looks per level.
- Misconception feedback: on a wrong tap name what was tapped and a cue: "That is a square. A circle is round, no corners." /
  "C'est un carré. Un cercle est rond, sans coin."; square vs rectangle: "A square has 4 equal sides." Then highlight the right tile.
- Reward through existing Confetti.

## en + fr string keys
`shapeHunt.prompt.find`, `shapeHunt.prompt.tap` (both with `{shape}`), `shapeHunt.shape.circle|square|triangle|rectangle|hexagon`
(with article for fr: le cercle, le carré, le triangle, le rectangle, l'hexagone), `shapeHunt.feedback.generic`,
`shapeHunt.feedback.cue.<shape>` (one per shape), `shapeHunt.feedback.squareVsRect`, `shapeHunt.tile.aria` ("{shape}, {colour}").
French ~30% longer: check 360px wrap.

## Reduced motion / a11y
No tile bounce or rotation animation under reduced motion (show final state, outline highlight). Every tile has an aria-label
naming the shape; rotated tiles label by shape only, not orientation. Contrast >=3:1 for shape fills against the card.

## Acceptance
No emoji or text-character shapes remain; all strings in en+fr and tested for both locales; no duplicate options per entry; rotated and
hexagon items exist only at L3; near-miss feedback fires for each confusion pair; update `banks.test.ts` (A13 block near line 421)
and `FORBIDDEN_GLYPHS` check; coverage gate passes; targets >=44px.
