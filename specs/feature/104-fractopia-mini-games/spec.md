# 104 — Fractopia mini-games

Status: **built and pushed** (2026-12-31), awaiting the owner's review. The 127 games assemble and validate; no full
conformance run over all of them. No blog write-up yet.

## What
- 127 activities of island `fractions` (K 7, G1 16, G2 29, G3 16, G4 20, G5 22, G6 17) become standalone games
  (spec 094) in a new world `fractopia`, hosted by Miettou. They replace the games of `shared/fractopia-games/`.
- The K and most G1 games already exist as good bundle games: they are ported (same rules), not redesigned.
- Same rules as specs 101 to 103: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/fractions.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- The fixes and the catalogue / competency points in the Check section of the scene doc. Notably: the three bins of
  Shrink or Grow (102), the ratio face of Five Faces (127), and Shrink Machine (110) becoming a one-press game.
- The 3 retired quizzes (`count-the-halves-hop`, `fraction-of-a-quantity-check`, `syllabus-g1-half-and-quarter`) stay
  untouched.
- Whether 130 activities is too many for one release: it can ship grade by grade.

## Not in scope
- New activities or catalogue rows: all 127 ids already have a catalogue row.
- Changes to the app: Miettou is already drawn there.

## Done when
- The 127 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
