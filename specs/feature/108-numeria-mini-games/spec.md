# 108 — Numeria mini-games

Status: **built and pushed** (2027-01-01, d217fec + 1415461), awaiting review. 155 games; the 10 unlisted activities were not converted. Screens not checked island-wide. No blog write-up yet.

## What
- The 165 activities of island `number-sense` (K 46, G1 22, G2 24, G3 16, G4 14, G5 17, G6 16, unlisted 10) become standalone
  games (spec 094) in the existing world `numeria`, hosted by Tizon.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr. K games work without reading.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/number-sense.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner
- The ten unlisted activities: leave them (recommended) or build them. Decide before building.
- The fixes and catalogue / competency points in the Check section of the scene doc, notably
  `preschool-count-in-order` in the K catalogue having no folder.
- "Numeria" (sea map) against "Numéria" (world.json, French).
- One engine test is relaxed (numeria theme tokens become a superset of the chronia ones).

## Not in scope
- New activities or catalogue rows.
- Changes to the app: Tizon is already drawn there.

## Done when
- The games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
