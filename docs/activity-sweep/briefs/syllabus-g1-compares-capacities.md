# Brief: syllabus-g1-compares-capacities (G1, ref G1.MEA.4; K.MEA.2 prereq)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin, static bank of 9 text prompts (content.ts:3263), no scene, no seeds.
- 5 grade-1 items (empty / half full / full vocabulary, bucket vs cup) and 4 grade-2 items (pour results).
- Long sentences ("You pour a full small cup into a big jug...") for a G1 reader; 3 buttons, no visual.
- Covers G1.MEA.4 only as reading; pouring and the full / half / empty states are never shown.

## Objective
Child compares capacities by pouring, and names full / half full / empty from what they see.

## Target experience
- New scene type `PourScene` in app/apps/web/src/activity-engine/scenes/ (none of the 5 existing scenes fits).
  Two containers drawn in SVG, with a water level.
- Level A (state): one container at 0, 1/2 or 1 level. Child drags a label tile (Empty / Half / Full) onto it, or taps a fill marker.
- Level B (fill): child drags or taps a "pour" button to fill the container to half or full (target shown by a line).
- Level C (compare): a full small container is poured into a big one. Water animates. Child taps the one that holds more or less, or "same".
- Level D (equal): the pour fills the target exactly, and child chooses "same".
- Variants are seeded: container pairs (cup, jug, bucket, bowl, bottle), sizes, fill levels and left/right order. At least 20 distinct items.
- Ladder: A -> B -> C -> D. Level D is the only grade-2 reach, so keep it capped.

## Misconception feedback
- "Taller means more": pour shows a tall thin container overflowing a wide short one. Feedback replays the pour.
- Half-full confused with full: level marker line flashes at the middle.
- "Same" never chosen: level D shows a full-to-the-brim animation.
- Wrong pick replays the pour, so the child sees the result instead of reading text.

## Strings (en + fr, keys only, no baked text)
- activity.capacities.prompt.state, .fill, .compare.more, .compare.less
- activity.capacities.label.empty, .half, .full, .same
- activity.capacities.container.cup, .jug, .bucket, .bowl, .bottle (fr: tasse, carafe, seau, bol, bouteille; check gender agreement)
- activity.capacities.feedback.pourReplay, .levelLine, .overflow, .exact
- activity.capacities.aria.container, .level, .pourButton (fr is ~30% longer; labels wrap, no truncation)
- Prompts are at most 8 words.

## Reduced motion / a11y
- prefers-reduced-motion: no water animation. Show before and after levels as two static frames and a result line.
- Targets are 44px or larger, drag has a tap alternative, and each container has an aria-label with its level in words.
- Sound cue is optional and the result is never conveyed by colour alone.

## Acceptance
- No prompt over 8 words, and the child acts in every item.
- Seeded generation covers all four levels and yields at least 20 distinct items.
- Item correctness and distractor logic are unit tested, and en/fr key parity passes.
- Grade-2 pour items still reachable at level D.
- scripts/validate.ps1 ends in ALL PASS.

## Repos touched
- app (PourScene, engine registration, i18n), subjects/mathematics (syllabus-content-g1 plugin and bank), specs (spec note).
