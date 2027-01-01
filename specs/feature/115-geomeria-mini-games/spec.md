# 115 — Geomeria mini-games

Status: **partly built** (2027-01-01): kindergarten to grade 2 pushed (f2b4e995, 72 games), awaiting review. Grades 3-6 next. The unlisted baseline activity was not converted. Screens not checked island-wide. No blog write-up yet.

## What
- All 159 activities of island `shapes-angles` (K 26, G1 18, G2 28, G3 19, G4 27, G5 22, G6 18, plus
  `baseline-shape-recognition`) become standalone games (spec 094) in a new world `geomeria`, hosted by Kubo. They
  replace the games of `shared/world-games/geomeria.ts`.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr. K games play without reading.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/shapes-angles.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- The K and G1 games already built on the old engine are ported, not redesigned (small fixes only).
- Inclusive shape definitions (a square is a rectangle, a parallelogram is a trapezoid); French usage to check.
- The fixes and the competency points in the Check section of the scene doc.
- Keep or delete `baseline-shape-recognition` (no grade, unlisted).
- Build all 159 at once, or grade by grade.

## Not in scope
- New activities or catalogue rows.
- Changes to the app: Kubo is already drawn there.
- Deleting the old engine and scenes.

## Done when
- The 159 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
