# 106 — Zoomia mini-games

Status: **built and pushed** (2026-12-31, c6beea5), awaiting review. 108 games; the 4 unlisted mental drills were not converted. Screens not checked by screenshot. No blog write-up yet.

## What
- The activities of island `mental-fluency` become standalone games (spec 094) in a new world `zoomia`, hosted by Zwip:
  108 to build (K 8, G1 19, G2 30, G3 12, G4 13, G5 16, G6 10), and 4 plain drills designed but held (see below).
- About 25 K and G1 activities already have a hand-made interactive scene: those keep their mechanic and are ported.
- Same rules as specs 101 and 102: 10 different questions, 3 tries, chance never decides, phone first, lively opening
  and closing scene, en + fr.

## Where the details are
- Game designs and per-game build notes: `docs/activity-sweep/scenes/mental-fluency.md`.
- World, friend, frame helpers, build order and checks: [implementation.md](implementation.md).

## Timed play (Zoomia is a speed island)
- Today the app gives every Zoomia question a 30 second countdown, and Zwip's boost adds 10 seconds.
- A standalone game has no countdown and no crew powers. **Everything in this design is untimed.** The end screen
  still shows the total time.

## To confirm with the owner
1. **Speed** (decide before release). Recommended: stay untimed. Then Zwip's boost has no use on its home island (suggest
   another power), and the parent text "Games where speed is the point always have one" (timer setting) is no longer
   true for Zoomia. The other choice is a timer in the app around games: an app and protocol change, a separate spec.
2. **The four drills** `mental-addition`, `-subtraction`, `-multiplication`, `-division`: no grade, no catalogue row,
   five tiers, saved progress under the keys `addition` and so on. Recommended: leave them as they are.
3. **Tier 3 only:** the app always starts a standalone game at tier 3. The design makes each run climb from easy to
   hard. Fixing it in the app instead would affect every island.
4. **K repeats:** "doubles to 5 + 5" has only 5 facts, so its 10 rounds differ by layout, not by numbers.
5. The fixes and the catalogue points in the Check section of the scene doc.

## Not in scope
- New activities or catalogue rows.
- Changes to the app: Zwip is already drawn there, and the timer question above is separate.

## Done when
- The 108 games pass assemble, validate and conformance, plus the checks in implementation.md.
- The owner has answered points 1 to 3 and reviewed play and French wording.
- Blog write-up exists.
