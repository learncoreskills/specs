# 113 — Wayfinder Reach mini-games

Status: **built and pushed** (2027-01-01, 4fb76293), awaiting review. 83 games; the unlisted baseline activity was not converted. Screens not checked island-wide. No blog write-up yet.

## What
- All 84 activities of island `position-movement` (K 15, G1 9, G2 15, G3 9, G4 14, G5 16, G6 6) become standalone games
  (spec 094) in a new world `wayfinder-reach`, hosted by Bousso. They replace the games of
  `shared/world-games/wayfinder.ts`.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/position-movement.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- `baseline-positional-language` has no grade and no catalogue skill: build it as a K game (assumed) or retire it.
- Grid rows are now counted from the bottom, unlike the old engine.
- Changes from the plan: Fleet Finder gives clues instead of blind guessing; Name the Slide uses dials instead of
  cards; Plan Judge, Turn Match, Which Program and Shortest Way ask for more to stop guessing.
- The other fixes and the catalogue / competency points in the Check section of the scene doc.

## Not in scope
- New activities or catalogue rows.
- Changes to the app: Bousso is already drawn there.

## Done when
- The 84 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
