# 116 — Chronia mini-games

Status: **prepared, not built** (2026-12-31). No code has been written.

## What
- 85 of the 86 activities of island `time` (K 17, G1 16, G2 18, G3 11, G4 12, G5 11) become standalone games
  (spec 094) on one frame in the existing world `chronia`, hosted by Tictac. 84 replace the games of
  `shared/world-games/chronia.ts`; `chronia-station-clock-g2`, already standalone, is rebuilt on the frame.
- `baseline-calendar-time-basics` (no grade, unlisted) is left as it is.
- Same rules as specs 101 to 103: 10 different questions, 3 tries, chance never decides, phone first, lively
  opening and closing scene, en + fr. K games work without reading.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/time.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- Designs that differ from the plan to remove guessing or reflexes: Half Past (no timed tap), Clock Snap, Which
  Clock Is Later, Which Takes Longer, February Night Watch, Build the Quarter.
- K day-name games rely on the browser's voice.
- Seasons use northern meteorological months; time-zone games use invented towns.
- Station Master is rebuilt (same idea and hints), so its saved in-game look changes.
- Competency-id and catalogue points in the Check section of the scene doc.

## Not in scope
- New activities or catalogue rows: all 85 ids already have one.
- Changes to the app: Tictac is already drawn there.
- Removing the old generators.

## Done when
- The 85 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
