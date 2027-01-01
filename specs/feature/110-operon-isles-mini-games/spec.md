# 110 — Operon Isles mini-games

Status: **built and pushed** (2027-01-01, a178baa + 62b363f1), awaiting review. 167 games; the unlisted baseline activity was not converted. Old shared tests of converted activities were removed. Screens not checked island-wide. No blog write-up yet.

## What
- All 168 activities of island `operations` (K 25 with the two ungraded, G1 28, G2 39, G3 20, G4 28, G5 18, G6 10; see the scene
  doc) become standalone games (spec 094) in a new world `operon-isles`, hosted by Mossu. They replace the games of
  `shared/world-games/operon.ts`.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr. K games work without reading.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/operations.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- `how-many-left` and `baseline-concrete-addition-subtraction` have no grade or catalogue skill: the design treats them
  as K. `how-many-left` nearly duplicates `preschool-how-many-left` (drop it, or keep it uncatalogued).
- The K activities are already hand-made scenes of `shared/world-games`: they are rebuilt in the island frame, keeping
  their interaction.
- Placeholder competency ids listed in the Check section of the scene doc: keep or fix in a later spec.
- Size: 168 games is a large single build; it can ship grade by grade.

## Not in scope
- New activities or catalogue rows.
- `syllabus-g2-adds-subtracts-multiples-of-10` (plan "Tens Machine Rule"): lives on island `mental-fluency`.
- Changes to the app: Mossu is already drawn there.

## Done when
- The 168 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
