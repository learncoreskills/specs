# 103 — Proportia mini-games

Status: **built and pushed** (2026-12-31), awaiting the owner's review. All 67 assemble and validate; the full
conformance run was skipped at the owner's request. No blog write-up yet.

## What
- All 67 activities of island `decimals-percent-ratio` (G3 13, G4 13, G5 23, G6 18) become standalone games (spec 094)
  in a new world `proportia`, hosted by Loupiot. They replace the games of `shared/world-games/proportia.ts`.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/proportia.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- The fixes and the catalogue / competency points in the Check section of the scene doc. Notably, Round Lock and Plank
  Bridge are G3-range games that are also primary in G4 skills.

## Not in scope
- New activities or catalogue rows: all 67 ids already have a catalogue row.
- Changes to the app: Loupiot is already drawn there.

## Done when
- The 67 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
