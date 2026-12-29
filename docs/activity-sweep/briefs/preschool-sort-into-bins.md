# preschool-sort-into-bins (NEW, P, PK.DAT.1 / mathematics.P.21 sorting)

Source: tracker row `NEW:preschool-sort-into-bins` (ADD, #55). Needs scene group F1 (`build-set`, `sort` variant).
Plugin id: `preschool-sort-into-bins` (no collision; `preschool-sort-and-count` is K.DAT.1 and counts).

## Objective
Child sorts a mixed pile into bins by what looks alike (kind, then colour), before any counting. Complements `preschool-odd-one-out` (spot the one that differs) and `preschool-name-the-group` (name the rule) by doing the sorting itself.

## Play
Ludic sort: the pile sits on the table, each bin starts with one sample. Tap or drag the pile things into the bin of their kind. No reading beyond the short prompt; the running count is hidden.

## Ladder (3 levels, >=4 seeded variants each)
- L1: two kinds (apples, dogs...), 2-3 of each.
- L2: three kinds, 2-3 of each.
- L3: four colours of the same round shape, 2-3 of each.

## Misconception feedback (keys, en + fr)
- `scene.build-set.sortLeft`: things are still in the pile.
- `scene.build-set.sortMix`: a bin holds two kinds (look at the sample on top).

## Reduced motion / a11y
Static scene; no animation is needed for the learning goal. Items and bins come from the build-set scene (>=44px targets, tap-to-move alternative).

## Acceptance
3 levels, >=4 distinct variants per level, deterministic, no Math.random, en+fr parity, row PK.DAT.1 reachable.
