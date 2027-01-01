# 114 — Puzzleton mini-games

Status: **built and pushed** (2027-01-01, 15b387bc), awaiting review. 104 games. Screens not checked island-wide. No blog write-up yet.

## What
- All 104 activities of island `problem-solving` (K 10, G1 13, G2 22, G3 15, G4 14, G5 18, G6 12) become standalone
  games (spec 094) in a new world `puzzleton`, hosted by Nouk. They replace the games of
  `shared/world-games/puzzleton.ts` and its K family files.
- Same rules as specs 101 to 103: 10 different questions, 3 tries, chance never decides, phone first, lively opening
  and closing scene, en + fr. K and G1 are playable without reading.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/problem-solving.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- The fixes and catalogue points in the Check section of the scene doc. Notably the old engine treats many tests as
  proof (G6), and "Which Order?" was always "it does not matter".
- The ten K games are already hands-on; they are rebuilt with the same mechanics, not redesigned (except
  `build-it-again` and `preschool-explain-answer`).
- The island is large (104 games): build it in one go or grade by grade.

## Not in scope
- New activities or catalogue rows: all 104 ids already have a catalogue row.
- Changes to the app: Nouk is already drawn there.

## Done when
- The 104 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
