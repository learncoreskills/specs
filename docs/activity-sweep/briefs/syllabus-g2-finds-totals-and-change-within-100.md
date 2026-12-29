# Brief: syllabus-g2-finds-totals-and-change-within-100

Decision: REDESIGN (G2, ref G2.MON.3, mathematics.G2.45)

## Current state
- Bank in subjects/mathematics/packages/syllabus-content-g2/src/content.ts:2441, template-numeric-answer.
- 8 fixed word problems (3 G1, 5 G2): totals and change from 100 or 50. Prompt is an English sentence shown as an "equation".
- No generation. Variety is the 8 items only, so the child will see repeats.
- Answer is a typed number, so the child reads text and types a sum. Nothing is manipulated.
- No distractors, no teaching feedback. Change is always from 50 or 100, never from other amounts.
- Row status: PARTIAL. Totals and change are both present, but the range is thin and the amounts are not seeded.

## Objective
The child pays for items and gives change using coins, with all amounts within 100.

## Target experience
- Scene: new MoneyShopScene (coins and a price tag). Build it from the CountersScene drag/tap pattern.
  There is no existing coin scene, so this is a small new scene type, reusable by the sibling coins-fewest activity.
- Total mode: two priced items on a shelf. The child drags coins into a purse until the amount equals the total. A live total shows next to the purse.
- Change mode: price tag and a paid note or coin. The child taps coins to give change. A "count up" hint walks from the price to the amount paid.
- Ladder:
  1. Totals of multiples of 10 (G1).
  2. Totals with regrouping, such as 47+38.
  3. Change from 50 or 100.
  4. Change from a non-round payment, such as 75 minus 58.
- Seeded generation: price a in 5..95 (step 5 at first, then step 1), with the total capped at 100. Do at least 30 distinct items per level. Items must not repeat within a session.
- Coin set 1, 2, 5, 10, 20, 50 with a unit toggle (cents or pence from locale).
- Keep the typed numeric fallback for accessibility mode.

## Misconception feedback
- Added the digits without regrouping (47+38=75): show the tens and ones coins grouped, then regroup 10 ones into 1 ten.
- Subtracted the smaller from the larger digit by digit: show counting up from the price to the payment.
- Gave the price instead of the change, or the payment instead of the total: highlight the question word on the item.

## Strings (en + fr, keys only)
- money.shop.total.prompt
- money.shop.change.prompt
- money.shop.purse.label
- money.shop.coin.label (parameterised by value and unit)
- money.shop.unit.cents
- money.shop.unit.pence
- money.shop.hint.regroup
- money.shop.hint.countUp
- money.shop.feedback.correct
- money.shop.feedback.tooMuch
- money.shop.feedback.tooLittle
- money.shop.item.* (apple, pear, book, pen, toy, ball, cake, sticker)
- Keep prompts under 10 words. French runs about 30% longer, so give the layout room.

## Reduced motion and accessibility
- Coin drag has a tap-to-add alternative. Motion is limited to a short fade or scale when reduced-motion is set.
- Coins and buttons are at least 44px.
- aria-live announces the running total. The purse has an aria-label with its contents.
- No baked text in the scene art.

## Acceptance
- Seeded generator yields at least 30 distinct items. Each level covers total and change.
- Answer validation is unchanged (exact number).
- All strings exist in en and fr, and the keys are covered by the i18n test.
- Scene has tests for tap, drag and the reduced-motion path.
- Existing mastery signals and the competency id are unchanged.

## Repos touched
- subjects/mathematics (syllabus-content-g2, possibly template-numeric-answer)
- app (activity-engine scenes, i18n)
