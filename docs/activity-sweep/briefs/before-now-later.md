# before-now-later (NEW, P, PK.TIM.2 / mathematics.P.time parts of the day, before and after)

Source: tracker row `NEW:before-now-later` (ADD, #53) and the "NEW:before-now-later" section of `preschool-when-does-it-happen.md`. Needs scene group F2 (`slot-order`, `strip`).
Plugin id: `before-now-later` (no collision with an existing id).

## Objective
Child uses before, now and later for events in a small routine (wash hands, eat lunch, wipe the table). A different action from "When does it happen?" (sky) and "First, next, last" (order a whole routine): here one picture is the NOW and the child sorts the others as already happened (before) or still to come (later).

## Play
Ludic strip: one picture is already in the "Now" place; drag (or tap) the other pictures into the "Before" or "Later" places. No reading beyond the three place labels.

## Ladder (3 levels, >=4 seeded variants each)
- L1: two places; Now is given. Either "What happened before?" (Before + Now) or "What comes later?" (Now + Later), choosing between two pictures.
- L2: three places Before / Now / Later; Now in the middle is given; two pictures to place.
- L3: four places around Now (one before and two later, or two before and one later); three pictures to place, in the order they happen.
Six four-step routines, so each level has >=4 distinct variants.

## Misconception feedback (keys, en + fr)
- `slotOrder.bnl.putLater`: a picture from after Now was put in Before.
- `slotOrder.bnl.putBefore`: a picture from before Now was put in Later.
- `slotOrder.bnl.order`: right side of Now, wrong order within it.

## Reduced motion / a11y
Static strip; cards snap, no animation is needed. Cards and places are labelled with i18n keys (>=44px targets, tap-tap alternative from the slot-order scene).

## Acceptance
3 levels, >=4 distinct variants per level, deterministic, no Math.random, en+fr parity, row PK.TIM.2 reachable.
