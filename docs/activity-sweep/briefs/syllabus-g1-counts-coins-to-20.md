# syllabus-g1-counts-coins-to-20 (G1, G1.MON.2) - REDESIGN

## Decision
REDESIGN: typed-number word problem -> tap-to-count coin tray (reuse ShopScene/purse from preschool-money-play).

## Current state
- createNumericAnswerPlugin, 11 fixed items in syllabus-content-g1/src/content.ts:3784 (no generator, no seed variety).
- 6 items G1 (same-value 3x2, 4x1, 2x5, 3x5; mixed 5+2), 5 items G2 (3-4 denominations, totals 15-18).
  All totals within 20. Prompt is a sentence ("You have 3 coins of 2...") - child reads and types a number.
- No coin picture, no counting action, no feedback. Rating: flat.
- Coverage: G1.MON.2 (same and mixed values up to 20) covered in range but only as text arithmetic. Siblings
  recognises-coins (G1.MON.1) and pays-for-an-item (G1.MON.3) do not cover totals. Verdict PARTIAL.

## Objective
Child counts a collection of coins of mixed value (1, 2, 5, 10) and states the total, up to 20.

## Target experience
- Scene: coin tray showing coin art (locale coins, neutral fallback) with value printed on each coin.
  Child taps each coin once; running total chip updates ("5, 7, 8"). Then answers with number pad/choice of 3.
- Ladder: L1 3-5 same coins of 1 or 2 (skip count); L2 same coins of 5 or 10; L3 two denominations,
  total <=15; L4 three denominations, total <=20; L5 tap to order big coins first then count on.
- Variants: seeded generator (denomination multiset x layout), >=16 distinct items; prompt <=6 words.
- Replace the G2 text items; keep G1 pool within 20.

## Misconception feedback
- Counted coins not values (3 coins of 5 -> 3): coins flip to show value, "Count the value, not the coins".
- Ignored a coin / double counted: tapped coins dim, untapped coins pulse; "tap each once".
- Added wrong order slip (5+2 = 8): replay count-on with total chip.

## String keys (en + fr)
money.count.prompt.total, money.count.prompt.tapEach, money.count.hint.value, money.count.hint.tapOnce,
money.count.hint.countOn, money.count.done, money.count.aria.coin (value), money.count.aria.tray,
money.count.aria.total (live region). French ~30% longer: wrap, no fixed widths.

## Reduced motion / a11y
- Replace flip/pulse with static outline and tick mark; total announced via aria-live.
- Coins >=56px tap targets, keyboard Enter/Space to count; tap alternative to drag.

## Acceptance
- No level is text-only; en+fr keys complete; generator yields >=16 distinct seeded items, totals <=20;
  G1.MON.2 coverage test updated; reduced-motion test passes.

## Repos touched
- app (coin-count scene or ShopScene reuse, strings), subjects/mathematics (syllabus-content-g1 generator), specs.
