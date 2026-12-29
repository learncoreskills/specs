# preschool-money-play (P, K.MON.1 / P.58) - REDESIGN

## Decision
REDESIGN: text multiple-choice quiz -> drag-coins-to-shop scene.

## Current state
- createMultipleChoicePlugin, bank `buildMoneyPlayBank` in syllabus-content-p/src/banks/dataLanguage.ts:208.
- ~20 items. L1 "which is money" (emoji coin/note vs 2 objects, 6 items); L2 "what do you give the shop"
  (word answers vs "a song/a hug", 6 items); L3 "enough coins?" yes/no sentence (cost 1-5 vs have 1-5, 8 items).
- Child reads sentences and picks a button. No scene, no coins moved, no teaching feedback. Rating: flat.
- Coverage: only ref row K.MON.1 (recognise coins/notes, money buys things). Partly covered: neutral emoji, not
  local coins/notes (row says "Local"). No sibling money activity at P. Verdict PARTIAL.

## Objective
Child recognises coins and notes, knows money buys things, and pays for an item with coins (role-play).

## Target experience
- New scene type `ShopScene` (reuse CountersScene drag/tap mechanics and PickGroupScene tray). Shelf item with price
  tag shown as N coin slots; child taps/drags coins from a purse into the slots, then taps the shopkeeper.
- Ladder: L1 tap the real money among 3 pictures (coin/note vs toys) using local coin/note art by locale;
  L2 pay one coin for a 1-coin item; L3 fill N slots (N 1-5) exactly; L4 purse has too few coins, child
  taps "need more" or picks the missing amount.
- Variants: >=12 seeded items (item x price x purse size), item art varied.
- Spoken prompts via audio keys; on-screen text <=4 words.

## Misconception feedback
- Gives a toy/leaf instead of coin: shopkeeper shakes head, coin glows ("Shops want money").
- Too few coins: empty slots pulse; child counts slots aloud, then adds one.
- Too many coins: extras bounce back to the purse ("just enough").

## String keys (en + fr)
money.play.prompt.which, money.play.prompt.buy, money.play.prompt.pay, money.play.prompt.needMore,
money.play.hint.shopWantsMoney, money.play.hint.countSlots, money.play.hint.justEnough, money.play.done,
money.play.item.* (apple, bread, bear, ball, icecream, book), money.play.aria.coin, money.play.aria.note,
money.play.aria.purse, money.play.aria.slot, money.play.aria.shopkeeper. French up to 30% longer: allow wrap.

## Reduced motion / a11y
- Replace shake/bounce/glow with static highlight and an outline; no required motion.
- Targets >=44px (coins 56px); tap-to-place alternative to drag; aria-labels per coin/slot with live region
  announcing "2 of 3 coins".

## Acceptance
- All 3 ladder levels use the scene, none is a text-only MC; en and fr keys complete; locale coin art
  mapped (fallback neutral); seeded generation gives >=12 distinct items; unit tests for generator and
  coverage test P.58 updated; reduced-motion test passes.

## Repos touched
- app (ShopScene, scene registry, strings), subjects/mathematics (syllabus-content-p bank/generator, coverage test), specs (spec note).
