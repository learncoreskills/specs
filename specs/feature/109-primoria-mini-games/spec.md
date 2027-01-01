# 109 — Primoria mini-games

Status: **built and pushed** (2027-01-01, 7823363), awaiting review. 72 games. Screens not checked island-wide. Known weakness: sweeping everything always wins sieve-sweep. No blog write-up yet.

## What
- The 72 catalogued activities of island `number-theory` (K 4, G1 6, G2 6, G3 5, G4 15, G5 17, G6 19) become
  standalone games (spec 094) in a new world `primoria`, hosted by Krista. They replace the games of
  `shared/world-games/primoria.ts` and its K modules.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/primoria.md` (74 designs).
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner
- The four K games are already hand-made mini-games (3.0.0, with slip feedback). Planned: rebuild them in the
  Primoria frame with the same task rules. Alternative: keep them as they are.
- `number-sense-primes-factors` and `number-sense-squares` are retired (unlisted): designed, not built.
- The fixes and the catalogue / competency points in the Check section of the scene doc (does not block the build).

## Not in scope
- New activities or catalogue rows.
- Changes to the app: Krista is already drawn there.

## Done when
- The 72 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
