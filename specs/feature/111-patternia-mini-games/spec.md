# 111 — Patternia mini-games

Status: **built and pushed** (2027-01-01, 018dde7b), awaiting review. 103 games. Old shared tests of converted activities were removed. Screens not checked island-wide. No blog write-up yet.

## What
- All 103 activities of island `patterns-algebra` (K 12, G1 13, G2 17, G3 10, G4 13, G5 18, G6 20) become standalone
  games (spec 094) in a new world `patternia`, hosted by Trilli. They replace the play screens and generators behind
  `shared/world-games/patternia.ts`; the 25 that already have a rich screen are ports of it, not redesigns.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr. Sound is never required.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/patterns-algebra.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- Porting the 25 existing screens changes their frame (10 rounds, check button, island look); say if any should stay
  as they are.
- The fixes and the catalogue / competency points in the Check section of the scene doc (notably: two-step equations
  and several G6 games are filed under "writes expressions with a letter"; 53 and 62 are G4 ranges reused by G3).
- 55 Highlighter Hunt judges only the sentence, not the colouring.

## Not in scope
- New activities or catalogue rows: all 103 ids already have a catalogue row.
- Changes to the app: Trilli is already drawn there.

## Done when
- The 103 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
