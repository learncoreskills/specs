# syllabus-g1-pays-for-an-item (G1, G1.MON.3) - REDESIGN

## Decision
REDESIGN: text yes/no quiz -> pay-at-the-shop scene (shared ShopScene with preschool-money-play).

## Current state
- createMultipleChoicePlugin, inline bank in syllabus-content-g1/src/content.ts:3891, 9 fixed items (not generated).
- 4 G1 items: "toy costs N, you have M, enough?" yes/no, N,M <= 12 (max 12, row says under 20), only 2 options (50% guess).
- 5 G2-grade items: coin combos, "how much more" (18 vs 15). Mixed into a G1 plugin, hard to read for age 6-7.
- Child reads a sentence and taps a button; no coins shown, no scene, no teaching feedback. Rating: flat.
- Coverage: G1.MON.3 partial (enough/not-enough only; never actually pays, no prices 13-19). G1.MON.2 sibling
  counts-coins-to-20 covers totals; G1.MON.1 sibling covers recognition. Verdict THIN.

## Objective
Child pays an item priced 1-19 units by choosing coins, and says whether the money is enough.

## Target experience
- Reuse CountersScene tap mechanics + PickGroupScene tray inside shared `ShopScene`: price tag on shelf item,
  purse of coins (1, 2, 5, 10), child taps coins into the tray; running total shown as counted coins; then taps "Pay".
- Ladder: L1 purse already on tray, tap Enough / Not enough (price <=10, 1-coin type); L2 pay exact price with
  1- and 2-coins (price <=12); L3 mixed 1/2/5/10 coins, price 13-19; L4 not enough: tap how many more
  units are missing (number line / counters, reuse NumberLineScene).
- Variants: >=12 seeded items (item x price x purse); G2 change items move to the G2 plugin.
- On-screen text <=4 words; prompts spoken via audio keys.

## Misconception feedback
- Compares number of coins, not value (2 coins vs a 5): coins fan out with values, counts total aloud.
- Not enough: slots stay empty, shows "need N more" with counters filling the gap.
- Too much: extras return to purse ("just enough"); equal counts as enough (price 10, have 10).

## String keys (en + fr)
money.pay.prompt.buy, money.pay.prompt.enough, money.pay.prompt.needMore, money.pay.btn.pay, money.pay.btn.enough,
money.pay.btn.notEnough, money.pay.hint.countValue, money.pay.hint.needMore, money.pay.hint.justEnough, money.pay.done,
money.pay.item.* (toy, ball, book, kite, apple), money.pay.aria.coin, money.pay.aria.tray, money.pay.aria.price,
money.pay.aria.purse. French ~30% longer: allow wrap, no fixed-width labels.

## Reduced motion / a11y
- Replace fan-out/bounce with static highlight and outline; total changes via text, no required motion.
- Targets >=44px (coins 56px); tap-to-place, no drag required; aria-live "total 7 of 10".
- Locale coin art mapped, neutral fallback.

## Acceptance
- All levels use the scene, none text-only MC; en and fr complete; prices up to 19 covered; seeded generator yields
  >=12 distinct items; G2 items relocated; unit tests for generator, coverage test G1.MON.3 updated, reduced-motion test.

## Repos touched
- app (ShopScene, registry, strings), subjects/mathematics (syllabus-content-g1 bank to generator, G2 relocation), specs.
