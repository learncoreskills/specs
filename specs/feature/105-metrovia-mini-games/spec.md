# 105 — Metrovia mini-games

Status: **built and pushed** (2027-01-01), awaiting the owner's review. 136 games; `baseline-direct-comparison` (unlisted)
was not converted. No full conformance run over all of them. No blog write-up yet.

## What
- All 137 activities of island `measurement` (K 17, G1 17, G2 25, G3 19, G4 19, G5 21, G6 19) become standalone games
  (spec 094) in a new world `metrovia`, hosted by Mètro. They replace the generators of `shared/world-games/metrovia.ts`
  and its family files.
- Same rules as specs 101 to 103: 10 different questions, 3 tries, chance never decides, phone first, lively opening
  and closing scene, en + fr.
- The K and G1 families that already have their own playable scene keep their play (a port, not a redesign).

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/measurement.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- The fixes and the catalogue / competency points in the Check section of the scene doc.
- `baseline-direct-comparison` has no grade and no catalogue row, and overlaps three other K games: keep (as K) or retire.
- The cylinder is "not a prism" in Prism or Not.
- Game count: 137 is a large release; it can ship grade by grade.

## Not in scope
- New activities. The only catalogue change is the row for `baseline-direct-comparison`.
- Changes to the app: Mètro is already drawn there.

## Done when
- The games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
