# Brief: preschool-name-the-thing (grade P, ref K.GEO.2 via mathematics.P.60)

Decision: REDESIGN (reading-and-picking quiz -> hear-and-touch scene). No NEW rows.

## Current state
- Plugin: `createMultipleChoicePlugin` in syllabus-content-p/src/content.ts:393; bank `buildNameTheThingBank` in src/banks/solids.ts.
- Prompt = one emoji + "What is this shape called?"; options = 4 written solid names (ball, cube, cone, cylinder).
- Levels 1/2/3 generate IDENTICAL items (same 4 solids x 2 phrasings); dedupe leaves ~8 unique items, no ladder.
- Emoji stand in for solids and are ambiguous (cone = party popper, cylinder = tin can); 4-option all-text answers for a non-reader.
- Coverage: names cube/cone/cylinder, but "ball" is used instead of "sphere" (reference wants sphere); flat/solid is covered by sibling solid-or-flat; sphere-in-world by solid-match. Row PARTIAL.
- UX: flat. Child reads words and picks a button; no feedback teaching, no spoken name.

## Objective
Child hears the name of a solid and taps the matching real-looking solid (and, later, sees one and picks among named cards with audio). Names: cube, sphere (ball as friendly alias), cylinder, cone.

## Target experience
- Reuse an existing engine scene (app/apps/web/src/activity-engine/scenes/) for picture choice / touch-once; if none draws shaded solids, add shaded SVG solids (not emoji) to the scene asset set.
- L1: audio+text label "Find the cube", 2 big solid cards (cube vs sphere), distinct silhouettes.
- L2: 3 cards, add cylinder; "Find the cylinder".
- L3: 4 cards incl. cone; also reverse mode: solid shown, tap one of 3 spoken/labelled names (icon + speaker button, short word).
- Real-world hint: after correct, solid wobbles/rolls and shows an everyday object (can, die, ice cream cone, ball) with the name.
- Seeded: target solid, distractor set and card positions vary so every level has >=12 distinct items.

## Misconception feedback
- Sphere vs circle: "A sphere is round like a ball. A circle is flat." Cube vs square likewise ("cube has faces you can hold").
- Cone vs cylinder: "A cone has a point on top. A cylinder has two flat circles."
- Correct tap: name spoken again + object pairing; wrong: gentle shake, highlight the correct solid, no penalty text.

## Strings (en + fr, keys only, no baked text)
solids.name.findPrompt ({name}), solids.name.whatIsThis, solids.name.cube, .sphere, .cylinder, .cone, solids.name.aliasBall,
solids.name.hearAgain (aria), solids.name.hint.sphere, .cube, .cone, .cylinder (everyday example), solids.name.fb.sphereNotCircle,
solids.name.fb.coneVsCylinder, solids.name.fb.cubeNotSquare, solids.name.fb.correct, solids.name.fb.tryAgain, solids.name.card.aria ({name}).
French ~30% longer (e.g. "cylindre", "Trouve le cylindre") - keep card labels single-word.

## Reduced motion / a11y
- Replace wobble/roll with a static outline + fade of the everyday-object picture under prefers-reduced-motion.
- Cards >=56px (min 44px), spoken name via TTS in en/fr, each card aria-label "{name}", focus order left-to-right, no colour-only cue.

## Acceptance
- No level repeats another's items; each level >=12 unique seeded items; sphere named (ball alias ok).
- en+fr key parity test passes; prompt text <=6 words at P.
- Existing tests in tests/name-the-thing.test.ts updated; validate.ps1 -Repo mathematics and app pass.

## Repos touched
subjects/mathematics (syllabus-content-p banks/content/tests, strings), app (scene asset: shaded solids if missing), specs (this brief).
