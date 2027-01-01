# 112 — Blockopolis mini-games

Status: **built and pushed** (2027-01-01, 2b981957), awaiting review. 92 games; the 4 unlisted activities were not converted. Screens not checked island-wide. No blog write-up yet.

## What
- All 96 activities of island `place-value` (K 4, G1 11, G2 18, G3 19, G4 13, G5 14, G6 13, unlisted 4) become
  standalone games (spec 094) in a new world `blockopolis`, hosted by Plouf.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively opening
  and closing scene, en + fr, K games playable without reading.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/place-value.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## To confirm with the owner (do not block the build)
- The fixes and the catalogue / competency points in the Check section of the scene doc.
- The four unlisted drills (`place-value-multiply-divide-ten`, `-powers-of-ten`, `-rounding`, `-understanding`): build
  as games (designed, built last) or keep as they are / retire. They feed competencies in `src/curriculum.ts`.
- French number words to millions (Million Number Words) need a French read-through.

## Not in scope
- New activities or catalogue rows.
- `syllabus-g3-multiplies-by-10-100-mentally`: in the PV plan but its folder is on the `mental-fluency` island.
- Changes to the app: Plouf is already drawn there.

## Done when
- The games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has reviewed play and French wording.
- Blog write-up exists.
