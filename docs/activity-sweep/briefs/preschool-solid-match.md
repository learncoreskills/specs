# preschool-solid-match (grade p) - REDESIGN

Ref: K.GEO.2 (mathematics.P.60). Source: syllabus-content-p/src/content.ts:401, bank src/banks/solids.ts:96.

## Current state
- createMatchingPlugin; template-matching degrades to a choice-per-pair MC sequence (factory.ts:125). Child reads word, picks a text option.
- Bank is only 3 entries (L1 4 pairs, L2 5, L3 6): no seeded variety, same pairs every time.
- Items are text plus emoji ("the Earth", "an ice cube"); examples are abstract, not the solid itself.
- Ambiguity: "ball" and "sphere" both appear at L2/L3 (Earth vs football both spheres); pyramid is outside K.GEO.2.
- No visual scene, no teaching feedback, no misconception distractors. Reads as flat text quiz.

## Objective
Child names and recognises cube, sphere, cylinder, cone by seeing the solid and linking it to a real object (K.GEO.2). Keep flat-vs-solid in sibling solid-or-flat.

## Target experience
- New engine scene `SolidMatchScene` (drag/tap-to-link; reuse PickGroupScene tap mechanics as fallback). No existing matching scene, so extend scenes/ with a small one.
- Show 3D-shaded SVG solids (cube, sphere, cylinder, cone) on the left; real-object cards (dice, ball, can, party hat) on the right. Child drags or taps solid then object; correct pair locks with a gentle snap and speaks the name (audio key).
- Ladder: L1 2 pairs, distinct shapes, cube/sphere only; L2 3 pairs adding cylinder; L3 4 pairs incl. cone, plus a decoy object (box-shaped but flat picture). Drop pyramid/football-vs-Earth duplicates; use 3+ objects per solid, seeded random pick so rounds differ (>=12 distinct items).
- Cards >=44px (target 72px), labels icon-first, word only as caption <=3 words.

## Misconception feedback
- Square vs cube: "A square is flat. A cube has 6 faces you can hold."
- Cylinder vs rectangle / cone vs triangle: show solid rolling or standing beside the flat shape.
- Sphere: "Round all over, it rolls any way."

## String keys (en + fr, no baked text)
math.p.solidmatch.prompt (Match each solid to a thing that looks like it / Associe chaque solide a un objet semblable)
math.p.solidmatch.name.cube|sphere|cylinder|cone
math.p.solidmatch.obj.dice|icecube|ball|globe|can|tin|hat|cornet
math.p.solidmatch.hint.cubeVsSquare|cylinderVsRect|coneVsTriangle|sphereRolls
math.p.solidmatch.correct / .tryAgain
math.p.solidmatch.aria.solid / .object / .linked
French about 30% longer; allow wrapping.

## Reduced-motion / a11y
- prefers-reduced-motion: no snap/roll animation, instant lock with colour + check icon; tap-tap alternative to drag.
- Each solid and object has aria-label (name); linked pairs announced via live region. Colour not sole signal.

## Acceptance
- Child links by manipulation, not reading; no MC degradation.
- Seeded rounds produce varied items per level; en/fr keys complete; tests for bank levels and scene (coverage gate).
- Pair data has one object-solid mapping each (no ambiguity).

## Repos touched
- app (scene + engine wiring + i18n), subjects/mathematics (template-matching scene mode, syllabus-content-p bank), specs (spec note).
