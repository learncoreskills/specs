# 102 — Chartlands mini-games

Status: built, awaiting the owner's review (2026-12-31). Not committed, not deployed.

## What
- All 98 data activities (K–G6) are standalone games (spec 094), in the survey-town world `chartlands`, hosted by
  Barbu. Design: `docs/activity-sweep/scenes/chartlands.md`. They replace the games of the older shared engine.
- The world's frame (`worlds/chartlands/shell.js`) adds a bar chart, tally marks and a table that games may draw with.
- The frame's own messages are changed by a game only with a `ui_` key, so a game's own strings cannot replace them
  by accident.
- Each session is 10 different questions, 3 tries each; chance never decides whether the child was right.

## Left out of this first version
Against the design: most of Barbu's per-game antics, most drag gestures and animations. Some games ask a narrower
question than designed (line graphs with two series, misleading graphs, same data in several graphs).

## Open
- Owner review of the play and of the French wording.
- `correlation-or-cause` has 18 claims and `hidden-third-thing` 12 scenarios, so replays repeat cards.
- A few number buttons are narrower than the usual touch size (the two line-plot games of G2).
- The older shared engine (`shared/world-games/chartlands.ts` and its two helpers) no longer has a user.
- Design notes to confirm: three games of G4 skills are played in G3 and one G4-marked game sits in G5.
- Blog write-up, commit and deploy wait for the owner's review.
