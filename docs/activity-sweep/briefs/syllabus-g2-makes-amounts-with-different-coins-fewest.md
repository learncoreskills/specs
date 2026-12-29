# syllabus-g2-makes-amounts-with-different-coins-fewest (G2, G2.MON.2) - REDESIGN

## Decision
REDESIGN: typed-number word problem -> build-the-amount purse (drag/tap coins onto a tray), fewest-coins challenge.
Plus NEW:coin-combinations-same-amount (same row, "same amount different ways" is uncovered).

## Current state
- createNumericAnswerPlugin, 7 fixed items in syllabus-content-g2/src/content.ts:2392 (no generator, no seed variety).
- 3 items are grade 1 "coin worth 10 + another = 15, value?" (missing addend; not the skill). 4 G2 items:
  "Coins are worth 1,2,5,10,20,50. Fewest coins for 7/35/18/65?" -> 2/3/4/3. Long sentence, type a number.
- No coin art, no building, no feedback, no distractor logic. Rating: flat.
- Coverage: G2.MON.2 "fewest coins" partial (numeric only, totals <=65, no >65, no greedy-trap cases);
  "same amount with different combinations" uncovered. Siblings (symbols G2.MON.1, totals/change G2.MON.3) do not cover it. Verdict THIN.

## Objective
Child builds a target amount (<=100) from coins 1,2,5,10,20,50 using as few coins as possible, and can make the
same amount a second way.

## Target experience
- Scene: reuse purse/coin tray from preschool-money-play / ShopScene (see syllabus-g1-counts-coins-to-20 brief);
  coin stack source, target price tag, running total chip. Tap a coin to add, tap in tray to remove. Coin counter shows "coins used".
- Ladder: L1 targets <=10 (1,2,5); L2 <=30 with 10/20; L3 <=60 incl. 50; L4 <=100 greedy-trap targets (e.g. 30 = 20+10, 40 = 20+20,
  15 = 10+5, 6 = 5+1); L5 "beat the shopkeeper": build then re-build with fewer coins.
- Variants: seeded generator of targets x layout, >=16 distinct per level range; prompt <=6 words ("Make 35").
- Done when total matches; star if coin count == minimum, otherwise "Can you use fewer coins?" retry. Drop the G1 missing-addend items.

## Misconception feedback
- Used all 1s / small coins: coin counter flashes next to minimum; hint "Start with the biggest coin that fits".
- Greedy overshoot (50 for 45): total chip turns over target; tray coin bounces back, "Too much".
- Counted coins not value: chip shows value running total on each add.
- Stopped at valid-but-not-fewest: gentle retry, show optimal build as ghost coins after 2 tries.

## String keys (en + fr)
money.make.prompt (amount), money.make.hint.biggest, money.make.hint.fewer, money.make.over, money.make.done,
money.make.star, money.make.coinsUsed (n), money.make.aria.coin (value), money.make.aria.tray, money.make.aria.total (live).
NEW: money.ways.prompt, money.ways.another, money.ways.same. French ~30% longer: wrap, no fixed widths.

## Reduced motion / a11y
- Replace bounce/flash with static outline + text badge; total and coin count in aria-live; coins >=56px; Enter/Space to add/remove, no drag required.

## Acceptance
- No level text-only; en+fr complete; generator >=16 distinct seeded items per level; min coin count computed (DP), not hard-coded;
  tests cover greedy-trap targets; G2.MON.2 coverage test updated; reduced-motion test passes.

## Repos touched
- app (coin build scene or ShopScene reuse, strings), subjects/mathematics (syllabus-content-g2 generator), specs.

## NEW: coin-combinations-same-amount (G2.MON.2)
Show a target (e.g. 20); child builds it two different ways (10+10, 5x4, 20) and sees both listed as chips; count of distinct ways
grows by level (<=20, <=50). Same purse scene; different action (variety, not minimum).
