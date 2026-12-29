# Brief: preschool-roll-or-stack (PK.GEO.3) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:522`, bank `src/banks/geometryMore.ts` (`buildRollOrStackBank`, P.18).
Competency `preschoolRollOrStackCompetency` maps to `mathematics.P.18` (PK.GEO.3 "Explore solids": builds with blocks; notices some solids roll, others stack).
No sibling activity covers PK.GEO.3 (shape-hunt, name-shapes, match-shapes are 2D). Repos: `subjects/mathematics` (bank, strings), `app` (new scene).

## Current state
Multiple choice, 3 levels, 6 items per level (3 solids x 2 distractor rotations, ~18 total, many near-duplicates). Emoji only:
L1 "Which one ROLLS?" (sphere ball vs boxes), L2 "Which one STACKS easily?" (box vs balls), L3 "Which can ROLL and also STACK?" (cylinder
emoji vs ball/box). Child reads a sentence and taps an emoji. Emoji are not clean solids (🧊 ice cube, 🛢️ barrel, 🧻 toilet roll, 🎁 gift),
no cube/cone, no "build with blocks" action, no doing: the child never rolls or stacks anything. Generic feedback. Covered in words only:
partial; rating: flat. Text prompts uppercase words are not spoken.

## Objective
Child discovers by trying that spheres roll, cubes/boxes stack, cylinders do both (cones roll in a circle, stack only on their base).

## Target experience (new light scene `SolidsPlayScene`; no existing scene fits, reuse CountersScene tap/drag primitives and PickGroupScene bins)
- A tilted ramp and a flat shelf. A solid (SVG, >=72px) sits at the top. Tap/drag it onto the ramp: it rolls or stays; tap a second
  copy and drop it on top of another on the shelf: it stacks or topples. The child sees the result, then sorts the solid into two
  big bins (roll / stack / both) with >=44px targets. Prompt short and spoken: "Will it roll?" / "Va-t-il rouler ?"
- Ladder: L1 sphere vs cube, answer by watching (guided try), tap "rolls" | L2 add box and cylinder, predict before trying | L3 cylinder
  and cone: "both" bin and "which one would you use to build a tower?"; 3 solids per round, seeded order, >=8 distinct rounds per level.
- Misconception feedback (after trying): sphere stacked: "The ball rolls off. Try a flat side." / "La balle roule. Essaie une face plate.";
  cube on ramp: "A cube has flat sides, it slides but does not roll."; cylinder: "Stand it up to stack, lay it down to roll."
- Reward through existing Confetti; a built tower counts as completion.

## en + fr string keys
`rollOrStack.prompt.willRoll`, `.prompt.willStack`, `.prompt.tower`, `.bin.rolls|stacks|both`, `.solid.sphere|cube|box|cylinder|cone`
(fr articles: la sphère, le cube, la boîte, le cylindre, le cône), `.feedback.sphereStack`, `.feedback.cubeRoll`, `.feedback.cylinderBoth`,
`.feedback.coneRoll`, `.result.rolled|stayed|toppled|stacked`, `.solid.aria` ("{solid}, {state}"). French ~30% longer: check 360px.

## Reduced motion / a11y
Under reduced motion no rolling/toppling animation: show final state (ball at ramp bottom, tower of blocks) with an outline and text
label; stacking is tap-to-place, not drag. Every solid and bin has an aria-label; keyboard: select solid then bin. Contrast >=3:1 on SVG fills.

## Acceptance
No emoji solids; every item has en+fr strings tested in both locales; distinct options per item; all five solids appear, cone/cylinder
only at L3; each wrong-sort feedback fires; update `banks.test.ts` and `syllabus-coverage.test.ts` (P.18 mapping); scene unit test plus
reduced-motion test; coverage gate passes; targets >=44px.
