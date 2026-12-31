# 107 — Mintopia mini-games

Status: **built and pushed** (2027-01-01, 0e4a7c0), awaiting review. 56 games. Screens not checked by screenshot. The old shared coin logic and scenes are left in place. No blog write-up yet.

## What
- All 56 activities of island `money` (K 4, G1 12, G2 13, G3 9, G4 9, G5 9) become standalone games (spec 094) in a
  new world `mintopia`, hosted by Piécette. None is a standalone game yet; they replace the games of
  `shared/world-games/mintopia.ts` and its siblings.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr.
- Currency: Mintopia dollars and cents in **both** languages; only the writing differs (`$3.45` / `3,45 $`,
  `45¢` / `45 ¢`). K uses picture coins, G1 plain numbers.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/money.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (defaults apply if not answered)
- Dollars in French too (default), or euros. The catalogue uses `$` in G3 and `€` in G4-G5.
- Coin set 1¢ 5¢ 10¢ 25¢ 50¢ $1 $2 (no 2¢ or 20¢), and unit-less 1, 2, 5, 10 coins in G1.
- The fixes and catalogue points in the Check section of the scene doc.

## Not in scope
- New activities or catalogue rows: all 56 ids already have a catalogue row. Catalogue wording is not changed.
- Changes to the app: Piécette is already drawn there.

## Done when
- The 56 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
