# Brief: syllabus-g2-splits-shapes-into-equal-shares

Decision: REDESIGN (new scene NEW:shape-splitter). Ref: G2.FR.1 (also feeds G1.FR.1 review).

## Current state
- createTrueFalsePlugin, 6 static statements (3 G1, 3 G2) in syllabus-content-g2/src/content.ts:1478. No visuals.
- Child reads a sentence and taps True/False. Never splits anything, never sees a shape.
- Thirds absent except one negative item; halves/quarters only as text; no non-identical equal shares (e.g. 4 squares vs 4 triangles).
- Coverage: partial/thin. Sibling reads-writes-fractions covers notation, not splitting. No fraction scene exists in activity-engine/scenes.

## Objective
Child splits a whole (circle, rectangle, square) into 2, 3 or 4 EQUAL shares by acting, and recognises that equal shares can look different.

## Target experience
- New scene type `ShapeSplitScene` in app/apps/web/src/activity-engine/scenes/ (reuse scene registry, touch-once pattern of spec 050).
- Mode A (cut): drag/tap to place cut lines on a shape with snap guides; target N shares. Check: shares equal area.
- Mode B (spot): 3 cut pictures, tap the one with equal shares (thirds / quarters).
- Mode C (same-different): two wholes cut differently (4 squares vs 4 triangles); tap "both quarters" yes/no via big pictures.
- Ladder: L1 halves of circle/rectangle (spot); L2 quarters + reject unequal; L3 thirds; L4 cut it yourself; L5 equal shares that look different. Seeded variants: shape x N x cut style x unequal decoy (>=30 distinct items).
- Targets >=44px, shapes >=120px, colour plus pattern per share (not colour only).

## Misconception feedback
- Unequal pieces: overlay the small piece onto the big one, animate "too small", then offer re-cut.
- "4 parts = quarters": show 4 uneven parts, snap-compare sizes.
- "Equal must look identical": slide a triangle pair onto a square pair to show same area.
- Thirds made as 2+1: highlight the halved piece.

## Strings (en + fr, keys only, short, FR ~30% longer)
activity.splitShapes.prompt.cut, .prompt.spot, .prompt.same, .prompt.thirds
activity.splitShapes.feedback.equal, .unequal, .tooMany, .tooFew, .looksDifferent
activity.splitShapes.label.half, .third, .quarter, .share, .whole
activity.splitShapes.a11y.shape (shape, N shares, equal/unequal), .a11y.cutLine, .a11y.pick
activity.splitShapes.button.check, .recut

## Reduced motion / a11y
- Overlay comparison becomes static side-by-side with outline, no animation under prefers-reduced-motion.
- Each shape has aria-label with shape name and share count; cut lines operable by keyboard (arrow keys, Enter) and tap alternative (pick preset cut).
- Audio read-out of prompt via existing TTS keys.

## Acceptance
- No text-statement True/False items remain; every item shows a shape.
- Covers halves, thirds, quarters and equal-but-different shares.
- Each distractor type has its own feedback key; en+fr present; unit tests for equal-area check and seeded generator; coverage gate passes.

## Repos touched
app (scene + registry), subjects/mathematics (plugin/bank + i18n), specs (this brief, catalogue row).
