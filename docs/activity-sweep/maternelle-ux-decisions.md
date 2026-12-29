# Maternelle (PK-core) UX decisions for spec 070

Common rules: en+fr keys together; layoutSeed (no Math.random); mastery 5/6 per level; reducedMotion honoured; aria-label per scene; wrong answer replays the truth, no score penalty, hint after 2 misses; ladder L1 2 items, L2 3, L3 4-5.

## OP / ALG / DAT / PSR review (ux-expert)
1. 11 proposed slugs have no pluginId yet and are not in spec 051: snack-nibbles, one-more-one-less, ab-bead-string, clap-stomp-copy, pattern-train, sort-the-laundry, shoe-shop-pairs, bigger-smaller-basket, bridge-builder, build-it-again, puzzle-try-again. Add them to spec 070 with pluginIds, register on the 051 scene vocabulary.
2. how-many-left: counters scene, tap.direction "down", tags "none" (no typed numeric input).
3. preschool-odd-one-out: OK L1-2; L3 (turned shapes, oddOneOut.ts:84-91) gated to older rung.
4. sort-and-count: tap-to-sort into bins (build-set sort-into-bins); keep MC as fallback.
5. quantity-words OK; verify tap target of group glyph (PickGroupScene.tsx:166 44px).
6. clap-stomp-copy: no microphone or motion. Two big tap buttons (clap, stomp) with icon + sound, copy-the-pattern replay, keyboard/switch path, optional audio with visible captions.
7. Check fr string scene.pick.groupAria (PickGroupScene.tsx:161). Verify no score penalty and replay-the-truth in numeric and MC plugins.

## Skill -> activities (target exactly >=3 ludic per skill)
K-OP-2: snack-nibbles, how-many-left (redesign), one-more-one-less. K-ALG-1: ab-bead-string, clap-stomp-copy, pattern-train.
K-DAT-1: preschool-odd-one-out, sort-the-laundry (+1). K-DAT-3: preschool-sort-and-count, shoe-shop-pairs (+1). K-PSR-1: preschool-quantity-words, bigger-smaller-basket (+1). K-PSR-4: bridge-builder, build-it-again, puzzle-try-again.
GEO/POS: keep name-shapes, match-shapes, roll-or-stack, bigger-shape, where-is-the-ball, robot-says; new shape-bingo/shape-sorter-box (GEO-1), shape-memory/shape-pairs-trail (GEO-3), ramp-race (GEO-8), tangram-two/fill-the-outline (GEO-9), put-it-there/teddy-room-tidy (POS-1), move-like-me/robot-dance-moves (POS-4); choose to exactly 3 per skill.
MEA/TIM (14): size-word-sort, which-word-fits (MEA-1); line-up-the-ends, build-a-longer (MEA-2); balance-play, heavy-light-bins (MEA-3); size-train (MEA-6); story-strip-order, what-comes-next (TIM-1); before-now-later, before-after-pairs, time-word-sort (TIM-2); sun-moon-sort, sky-clock-order (TIM-3).

## GEO / POS / MEA / TIM review (ux-expert) - applied
Source checks: which-word-fits belongs to G3, not K-MEA-1 (move out). build-a-longer, heavy-light-bins, sky-clock-order, time-word-sort have no source row: define with a source row (MATH-COMPETENCY-REFERENCE) or drop.
Scene gaps (spec 070 depends on spec 051): no memory-flip, ramp/race, or put-in/on/under scene. shape-memory, shape-pairs-trail, ramp-race, put-it-there need a new scene type or a mapping to an existing one first.
Rules for every scene: pre-readers get a replay-audio button (en+fr), icon tiles with aria-labels, picture/text fallback for spoken prompts; reduced motion shows a static end state for watch-and-decide scenes (balance-play, size-train, ramp-race, line-up-the-ends); non-motion reward (sticker row), optional sound with mute; every drag scene has tap-to-place, targets min 44px aim 64px; L1 uses 2 bins (before/after, day/night), 3-4 bins only L2-L3; bin/card labels are wrapping i18n keys; no text inside images.
Per skill: K-GEO-8 add solids-roll-bins (pick-group multi, roll/stack). shape-bingo: pick-group with art keys. shape-memory: 2x2 max, needs flip scene. shape-pairs-trail: 4-pair trail or merge with shape-memory. fill-the-outline: merge into tangram-two, or 4-piece fill with an outline other than bigger-shape L3 house/boat. robot-dance-moves: 3x3 grid-moves route, max 3 moves, tap-to-copy (overlaps K-POS-5 robot-grid-moves: keep distinct). move-like-me: tap-to-copy sequence, max 3 moves, not a body mirror. teddy-room-tidy: tap-to-place only (hide-the-teddy belongs to K-POS-2). size-train: 3/4/5 items per level, tap-to-place, static end state. sun-moon-sort: day/night L1, morning/evening L3.

## PM resolutions (2026-10-10, delegated by coordinator)
1. The 8 PK-core skills not named above are K-NS-1, 2, 3, 6, 7, 8, 9 and K-OP-1. They already have 3 built activities each; their ludic upgrade is carried by the spec 051 redesign groups (F1/F6/F7), so no new slugs are added. Each must be re-checked against ">=3 ludic" after 051 and any text-only leftover is redesigned under 051.
2. GEO/POS final 3 per skill (existing kept + new): GEO-1 name-shapes, shape-bingo, shape-sorter-box; GEO-3 match-shapes, shape-pairs-trail (4-pair, uses shape-board match, existing 051 F3), plus one of existing siblings; GEO-8 roll-or-stack, solids-roll-bins (pick-group multi), ramp-race DROPPED from this release (needs a ramp/race scene not in 051); GEO-9 bigger-shape, tangram-two (fill-the-outline merged into it), third = existing K-GEO-9 sibling; POS-1 where-is-the-ball, teddy-room-tidy (tap-to-place), put-it-there DROPPED (needs put-in/on/under scene); POS-4 robot-says, move-like-me (tap-to-copy, max 3), robot-dance-moves (3x3 grid-moves, distinct from K-POS-5). Dropped for missing scene: shape-memory, ramp-race, put-it-there. Where a skill then has only 2, use the third planned slug from the scope doc.
3. Third activities: DAT-1 sort-the-laundry, DAT-3 shoe-shop-pairs, PSR-1 bigger-smaller-basket.

## Third activities closed (PM, 2026-10-10)
Every PK-core skill is now at exactly 3 ludic activities. New ideas (not in K.md yet; added as 070 tasks, K.md and fr/K.json updated together in the syllabus task):
- K-GEO-3: match-shapes (redesign), shape-pairs-trail (shape-board match, 4 pairs), shape-shadow-match (shape-board: drop each shape on its silhouette).
- K-GEO-8: roll-or-stack (redesign), solids-roll-bins (pick-group multi), stack-the-tower (build-set: tap solids onto a tower; ones that roll fall back).
- K-GEO-9: bigger-shape (redesign), tangram-two (shape-board compose, includes fill-the-outline), two-make-one (shape-board compose: two pieces make a square/rectangle).
- K-POS-1: where-is-the-ball (redesign), teddy-room-tidy (tap-to-place), find-the-toy (pick-group: pick the picture where the toy is under/in/on/next to).
- K-MEA-1 third: size-word-match (measure-compare, icon tiles "show me the tall one"). K-MEA-2/3/6, K-TIM-1/2/3 totals resolved in 070 T041b.
