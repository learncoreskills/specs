# Brief: preschool-shapes-around (K.GEO.5) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:690`, bank `src/banks/geometryMore.ts` (`buildShapesAroundBank`, line 208).
Competency `math.geometry.preschool-shapes-around` -> `mathematics.P.63` (K.GEO.5 "Spot shapes": finds and names shapes in the environment). Test map: `syllabus-coverage.test.ts` "P.63".
Siblings on other competencies: shape-hunt (K.GEO.1), solid-or-flat / solid-match (K.GEO.3), roll-or-stack. None finds shapes inside a real scene.
Repos: `subjects/mathematics` (bank, strings), `app` (new/extended scene: see below).

## Current state
Multiple choice, 3 levels, ~6-8 items each. Prompt is text plus one emoji: "The wheel has the shape of a..." with 3-4 WORD buttons
(circle/square/triangle[/rectangle]; L3 sphere/cube/cylinder/cone). The child must read an English/French sentence AND read shape words: a
reading quiz for a 4-5 year old. Emoji are inconsistent shapes (pizza slice, tent, waffle). Items are few (one pass of a fixed list, no seeding
variety), the 4 options are always the same set, no near-miss logic, generic feedback, no scene. Coverage: PARTIAL-to-FULL of the row (2D and 3D
named, but only 1 object each, "box is a cuboid" absent); kid-friendliness: flat.

## Objective
Child looks at a familiar scene (room, kitchen, street) and TAPS the objects that have a named shape, then (L3) names solids by matching.

## Target experience (reuse PickGroupScene first; extend only if a multi-tap "find all" mode is missing)
- Scene card with 5-6 drawn objects (SVG/emoji-free, big): prompt "Tap the circles." / "Touche les cercles." Child taps every matching object (each
  tap is a >=44px target, wiggle + tick; correct set auto-completes with Confetti). Also spoken prompt, no word buttons at all.
- Ladder: L1 circle/square/triangle, 1-2 matches among 4 objects | L2 add rectangle, 2-3 matches among 6, square vs rectangle near-miss |
  L3 solids (ball=sphere, dice=cube, tin=cylinder, party hat=cone, box=cuboid): "Tap the one that rolls like a ball" or tap a shape silhouette
  icon (picture-to-picture matching, label shown as small text under the icon for reading support only).
- Variety: seeded scenes (kitchen, playground, classroom, bedroom) x target shape; >=12 distinct scenes per level.
- Misconception feedback on a wrong tap: name it and give the cue, e.g. "The door is a rectangle: 4 sides, 2 long and 2 short." / "La porte est un
  rectangle : 4 côtés, 2 longs et 2 courts."; "A clock is round like a circle, no corners." Pizza slice/tent: "Count the 3 corners: triangle."
  Wrong taps shake gently (no red), object stays tappable; after 2 misses highlight a correct one.

## en + fr string keys
`shapesAround.prompt.tap` ({shape} plural: circles/squares/triangles/rectangles), `shapesAround.prompt.solid.*` (ball, dice, tin, hat, box),
`shapesAround.shape.circle|square|triangle|rectangle|sphere|cube|cylinder|cone|cuboid`, `shapesAround.object.<id>` (name for aria-label),
`shapesAround.scene.kitchen|playground|classroom|bedroom|street`, `shapesAround.feedback.cue.<shape>`, `shapesAround.feedback.squareVsRect`,
`shapesAround.feedback.done`, `shapesAround.feedback.hint`. French ~30% longer: check 360px wrap; no baked text in SVG.

## Reduced motion / a11y
Tap wiggle and Confetti replaced by static outline + check mark under reduced motion. Each object has aria-label "{object}" and pressed state;
live region announces "{n} of {total} found". Targets >=44px; contrast >=3:1; not colour-only (tick shape).

## Acceptance
No child-facing sentence required to be read; all strings en+fr and tested for both locales; seeded scenes distinct and each has at least one
correct and one near-miss object; L3 includes cuboid ("box"); coverage gate and `banks.test.ts` updated; P.63 coverage test still maps.
