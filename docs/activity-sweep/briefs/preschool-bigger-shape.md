# Brief: preschool-bigger-shape ("Build a Bigger Shape")

Decision: REDESIGN. Grade P. Ref: K.GEO.4 (mathematics.P.62, math.geometry.preschool-bigger-shape). Date 2026-10-03.

## Current state
- `createMultipleChoicePlugin` over `buildBiggerShapeBank()` in `syllabus-content-p/src/banks/geometryMore.ts:163`. 18 items, 3 levels.
- L1: 6 items, emoji squares x2, "what shape do they make?" (answer always rectangle). L2: 6 word problems ("Four small squares make a 2 by 2 block"). L3: 6 "which pieces make X?".
- Child reads a sentence and taps a word. The shape is never built. Text is long for PK (L2 scene sentences, French longer).
- Distractors are circle/triangle/heart/"two circles". They are never plausible, so the child can answer without knowing the skill. L1 has effectively 1 distinct item (6 colour variants).
- Reference row: "Builds larger shapes from smaller ones (two triangles make a square; simple tangram outlines)". Nominally covered, in practice only by reading. No sibling activity does composition (siblings: name-shapes, match-shapes, count-the-sides).
- Coverage: PARTIAL (content right, action wrong). UX: flat.

## Objective
Child physically assembles pieces to fill an outline (drag or tap-to-place with snap), and sees the big shape appear.

## Target experience
- New engine scene `ShapeComposeScene` in `app/apps/web/src/activity-engine/scenes/` (none of the 5 existing scenes fits). It reuses the touch-once drag/tap pattern of CountersScene and PickGroupScene (spec 050).
- Screen: dotted silhouette plus a tray of coloured pieces. Child drags (or taps a piece, then taps the target slot) to fill it. Pieces snap, and the finished silhouette pops in one colour with a "ta-da".
- Ladder:
  - L1: 2 identical squares fill a rectangle. 2 pieces, a single obvious slot per piece.
  - L2: 2 right triangles fill a square or a rectangle, and 3-4 squares fill a long rectangle or a 2x2 block. Tray holds spare pieces.
  - L3: 4 small triangles fill a big triangle. Simple tangram outline of 3-4 mixed pieces (house, boat). Wrong pieces in the tray.
  - L3b (optional): given the pieces, tap which of 2 silhouettes they make (keep an MC fallback via PickGroup for a11y).
- Variants: seeded colours, orientation, piece order, 12+ distinct silhouettes per level so seeded items vary.
- Rotation of triangles is automatic on snap (no rotate control for P).

## Misconception feedback
- Piece does not fit slot (circle in a square hole, triangle the wrong way round): piece gently bounces back, the slot flashes, hint "It does not fit. Try another piece."
- Gaps or overlap: "Two squares touch with no gap." Correct build is replayed once.
- Child believes "two triangles are a bigger triangle" when they make a square: after 2 misses show a ghost overlay of the pieces joining.
- After success name the shape aloud: "Two squares make a rectangle."

## Strings (en+fr, keys, no baked text)
bigger.prompt.build, bigger.prompt.fill, bigger.prompt.pick, bigger.hint.noFit, bigger.hint.flip, bigger.hint.noGap, bigger.ok.made, bigger.ok.tada, bigger.shape.rectangle, bigger.shape.square, bigger.shape.triangle, bigger.shape.longRectangle, bigger.shape.house, bigger.shape.boat, bigger.piece.square, bigger.piece.triangle, bigger.a11y.slot, bigger.a11y.piece, bigger.a11y.done. All prompts at most 6 words, French checked for ~30% overflow.

## Reduced motion and a11y
- No fly-in or bounce under prefers-reduced-motion: pieces appear instantly in place, the success state is a static outline plus a check.
- Tap-to-place alternative to drag (select piece, select slot). Pieces and slots at least 44px. Keyboard focus order is tray then slots.
- aria-labels name the shape and colour ("red square", "empty slot, rectangle"). Live-region announcement on snap and on completion. Audio prompt read aloud via the TTS keys.

## Acceptance
- Child completes L1-L3 with no sentence reading. Shape is built by interaction.
- At least 12 distinct seeded items per level. Distractor pieces are plausible (same colour, near shape).
- Misconception hints fire on the right error. en and fr keys complete, snapshot test of French lengths.
- The competency id and P.62 mapping in syllabus-coverage.test.ts stay valid. The old bank is kept as an MC fallback for the screen-reader path or removed with tests updated.
- Coverage thresholds pass (scripts/validate.ps1).

## Repos touched
- app: `activity-engine/scenes/ShapeComposeScene.tsx`, engine scene registry, i18n en/fr.
- subjects/mathematics: `syllabus-content-p` (`content.ts:682`, `banks/geometryMore.ts`, `tests/syllabus-coverage.test.ts`).
- specs: add a short scene note under 049/050 follow-up.
