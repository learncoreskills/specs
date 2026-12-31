# 101 — Chancery mini-games and the welcome card

Status: built, awaiting the owner's review (2026-12-31). Not committed, not deployed.

## Why
Every activity should be a mini-game that belongs to its island and leads to the island's friend. Chancery is the
first island done this way.

## What
- All 45 Chancery games (G1–G6) are standalone games (spec 094), in the night-fair world `chancery`, hosted by Dédé.
  Design: `docs/activity-sweep/scenes/chancery.md`. Two games are new: Fill the Wizard's Bag (G1) and Prize Machine (G3).
- A world may own a shared frame, `worlds/<id>/shell.js`, copied into its games by `npm run game:assemble`.
  After changing a frame or theme, reassemble every game of that world.
- Each session is 10 rounds (every activity has 10 questions), 3 tries a round; a random result never decides whether the child was right.
- No Chancery content at grade K.

## Welcome card (amends 097, every island)
- A child who finishes one game on an island wins that island's friend, at the step of the island's first grade.
- Later steps still need three stars on every game of a grade. The gift is never the fully grown step.
- The grey and pale "appearing" cards no longer show: a friend is either unknown or won.

## Left out of this first version
Against the design: Dédé's per-game antics and first guess, most drag gestures and keyboard shortcuts, and most
right/wrong animations. Storm Watch Wheel is kept although the design proposes dropping it.

## Open
- Check the curriculum before keeping Maze of Branches in G6.
- Blog write-up, commit and deploy wait for the owner's review.
