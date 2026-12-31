# Mintopia: scene designs for the 56 games

Draft for the owner (2026-12-31). Same shape as [chartlands.md](chartlands.md), plus a **Build** line per game. Island folder `money`, world `mintopia`. Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Mintopia is a sunny treasure market of stalls, tills and purses. Piécette, the coin-crab, runs a stall or goes shopping.

| Grade | Place | Where Piécette is | How the island grows |
|---|---|---|---|
| K | Penny Green | on a rug with one toy stall | made-up picture coins, no numbers |
| G1 | Treasure Table Market | at a treasure table by the swap machine | numbered coins and notes, no currency sign |
| G2 | Till Street | behind the first real till | dollars and cents, coin drawer, receipts |
| G3 | Price Tag Arcade | hanging tags in a covered arcade | decimal prices, change, comparing |
| G4 | Café Quay | waiting on tables and packing party bags | multi-step bills, estimates |
| G5 | Grand Bazaar | at the deal stall with scales and sale banners | unit prices, discounts, checking receipts |

No G6 games (no G6 MON skills). Piécette is the only friend on the island.

## Currency: English and French

**The currency is the same in both languages: Mintopia dollars and cents.** Only the writing differs (the app's French is `fr-CA`, live maths French already writes `8 $`, and the G3 catalogue writes `4,05 $`). Coins, notes, numbers in questions and answer strings are therefore identical in en and fr.

| | English | French |
|---|---|---|
| dollars | `$3.45`, `$2`, `$10.00` | `3,45 $`, `2 $`, `10,00 $` |
| cents | `45¢` | `45 ¢` |
| percent | `20%` | `20 %` |
| mass | `100 g`, `1.5 kg` | `100 g`, `1,5 kg` |
| words | dollar, cent, coin, bill (note) | dollar, cent (never "centime"), pièce, billet |

French spaces before `$`, `¢`, `%` are no-break spaces.

- **K:** picture coins and notes (colour, size, edge, emblem), no numbers, no currency.
- **G1:** coins 1, 2, 5, 10 and notes 5, 10, 20 as plain numbers, no sign (as the live games). Read as "the coin of five" / "la pièce de cinq".
- **G2 to G5:** coins 1¢, 5¢, 10¢, 25¢, 50¢, $1, $2; notes $5, $10, $20, $50, $100. Greedy gives the fewest coins with this set. There is no 2¢ or 20¢ coin.

(Owner alternative: euros in French. It is not only a sign change: the coin set, coin answers and ids would differ by language. Not recommended.)

## Shared by all games

- **Screen (390x700):** goal card with Piécette's request and a speaker button at the top, one market counter in the middle, controls under it, large "Check". No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; "drag" in the plans means tap-to-pick, tap-to-drop (dragging optional). Coins and items in a dish or basket are removed by tapping them. `answer()` is non-null as soon as anything is chosen.
- **Piécette:** asks, stays off the objects, never hints.
- **Right:** coins clink into Piécette's claws. **Wrong:** the till slides the coins back, the counter shows why, the child tries again.
- **No live readout of the judged quantity.** No running total in a dish, basket, budget meter, number track or change display; it appears after Check (inside `explain` or `celebrate`).
- **Rounds:** 10 per game, all different, no time limit. Chance never decides right or wrong. Yes/no questions come in groups of several cards per round.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond). Coins differ by size, edge and number as well as metal.
- **K:** no reading needed. Every instruction is spoken and shown by pictures; no text on any object to be chosen.
- **Frame:** `worlds/mintopia/` does not exist. Copy the Chartlands frame, one variant per grade (see implementation.md for helpers: `F.money`, `F.num`, `F.pct`, `F.pad`, `F.coin`, `F.note`, `F.tray`, `F.receipt`).

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3). Rounds 1 to 3 of a session use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number and variant of the question (`pay:17:5,2,1`). The shell re-rolls a repeated id, so each game needs far more than 10 ids per tier.
- **Money is integer cents** (G1: integer units) in all ids and answers. Never float arithmetic. Typed prices: the pad gives `3.45` (or `3,45`), `answer()` converts to `345`.
- **Answer strings:** one number `345`; coins `25,25,10,5` (largest first, order never matters to `judge`); several fields `a;b`; sorting uses `F.sorter` format `card:bin,...`.
- "Engine" is the old `mon` family in `shared/world-games/`: a source of ranges and mistake ideas only. `index.ts` is deleted.

## Keepsakes: one market token per skill

| Skill | Token | Skill | Token |
|---|---|---|---|
| K-MON-1 money buys things | Button | G3-MON-1 decimal notation | Ticket |
| K-MON-2 recognise and pay | Acorn | G3-MON-2 dollars and cents | Key |
| G1-MON-1 name coins and notes | Shell | G3-MON-3 add and subtract | Abacus |
| G1-MON-2 value of each coin | Pearl | G3-MON-4 change by counting on | Ladder |
| G1-MON-3 count one kind | Bean | G3-MON-5 compare prices | Scales |
| G1-MON-4 count mixed coins | Clover | G3-MON-6 what can be afforded | Wallet |
| G1-MON-5 pay for an item | Ribbon | G4-MON-1 totals and change | Till bell |
| G1-MON-6 enough money | Feather | G4-MON-2 multiply and divide | Teacup |
| G2-MON-1 symbols and writing | Quill | G4-MON-3 multi-step shopping | Basket |
| G2-MON-2 different coins | Kaleidoscope | G4-MON-4 estimate and check | Spyglass |
| G2-MON-3 fewest coins | Gem | G5-MON-1 unit price | Gold weight |
| G2-MON-4 totals to 100 | Lantern | G5-MON-2 discounts | Scissors |
| G2-MON-5 change to 100 | Bell | G5-MON-3 budget | Compass |
| | | G5-MON-4 receipts | Magnifier |

---

## K: Penny Green

Picture money only. Coins: copper, silver, gold; small or big; round, six-sided or holed; star, fish, leaf or moon. Notes: green, blue, pink with a drawing. Port the sets and fairness rules of `coinShop.ts`, `coinPairs.ts`, `shopkeeper.ts`, `coinFree.ts`.

### 1. Little Shopkeeper · `preschool-money-play`
- **Scene:** a toy shelf and a counter; three animal friends queue, each showing what is in its hand and a thought bubble of wanted toys.
- **Friend:** Piécette stands by the till.
- **Play:** tap a wished toy to put it in that friend's bag (tap the bag to put it back), then tap "bye". One coin or note buys one toy.
- **Right / Wrong:** right, the coins drop into the till. Wrong, the coins lift out one at a time, each pairing with a toy; unpaid toys or unused coins blink.
- **Harder / 10:** T1 one coin, note or empty hand, one wish | T2 two wishes, leaves, shells and flowers that are not money | T3 three wishes, three things in the hand.
- **Build:** mon/shopkeeper; K-MON-1. 4 toys of 6, 3 friends of 6; money count 0-1 / 0-2 / 0-3, never the same for all three. Answer `n.n.n` (toys per friend); any choice of wished toys with that count. id = faces+hands+wishes.

### 2. Coin or Free? · `what-can-i-buy`
- **Scene:** things float over a meadow; a shop basket and a patch of grass below.
- **Friend:** Piécette holds the basket.
- **Play:** each floating thing has to go to the basket (pay a coin) or the grass (free): tap the thing, tap the place.
- **Right / Wrong:** right, coins clink for the bought things. Wrong, each misplaced thing shows a shop sign or a sun and floats back.
- **Harder / 10:** T1 5 things, shop goods against sky and hug | T2 6, includes rides and haircut (paid) and leaf, pebble (free) | T3 the same thing in two places (shell in shop, shell on beach).
- **Build:** mon/coinFree; K-MON-1. Lists from `coinFree.ts`. Never all one bin. Answer sorter `teddy:pay,sun:free,...`. id = sorted card ids.

### 3. Coin Shop · `coin-match-shop`
- **Scene:** three toys, each with a tag showing a picture of a coin or note; the child's open purse below.
- **Friend:** Piécette is the shopkeeper with an open claw per toy.
- **Play:** tap a piece in the purse, then the toy it pays for.
- **Right / Wrong:** right, the toys are wrapped. Wrong, the handed piece is laid beside the tag picture and the first differing feature circles.
- **Harder / 10:** T1 4 very different pieces | T2 6 look-alikes, lying turned | T3 tags are grey rubbings (size, edge, drawing only).
- **Build:** mon/coinShop; K-MON-2. Toys 3, one price is always a note. Answer: sorter `toy1:c5,toy2:n1,toy3:c2`. id = prices+purse.

### 4. Coin Memory · `coin-memory`
- **Scene:** a row of face-down money and a row of face-down toys with price pictures.
- **Friend:** Piécette claps a claw on each found pair.
- **Play:** flip one of each; tap "same" (two equal claws) or "turn back" (arrow).
- **Right / Wrong:** right, all toys are paid. A wrong "same" claim ends the try: the two pieces are shown side by side with the difference circled. Luck of the flip is never judged.
- **Harder / 10:** T1 3 pairs, very different | T2 4 pairs, money turned | T3 5 pairs, price pictures without colour.
- **Build:** mon/coinPairs; K-MON-2. At least one note. Answer: sorted claimed ids joined by `+` (all of them = right); a wrong claim gives `money~picture`, sent at once as the answer (Check appears when all pairs are claimed or a claim is wrong). id = set.

---

## G1: Treasure Table Market

Plain numbers, coins 1, 2, 5, 10, notes 5, 10, 20 (`coinBelt.ts`).

### 5. Coin Snap · `coin-snap`
- **Scene:** coins and notes ride a belt; a "now" card shows and speaks the name asked for.
- **Friend:** Piécette works the belt lever.
- **Play:** tap the named piece as it passes (or while the belt is stopped); it drops into the tray. Tap the tray piece to put it back. Under reducedMotion the belt stands still.
- **Right / Wrong:** right, the tray rings. Wrong, the snapped piece and the asked name are compared: shape, then number.
- **Harder / 10:** T1 4 pieces, one call | T2 coin and note of the same number, two calls in order | T3 6 pieces, two such pairs, three calls.
- **Build:** mon/coinBelt; G1-MON-1. Answer: snapped ids in order `coin5.note10`. A missed pass is never wrong. id = belt+calls.

### 6. Name the Coins · `syllabus-g1-recognises-coins-and-values`
- **Scene:** pieces on a treasure table with an empty label under each; a box of name labels.
- **Friend:** Piécette polishes the table.
- **Play:** tap a label, tap a piece.
- **Right / Wrong:** right, the pieces shine. Wrong, the first misnamed piece shows its number and shape large beside the label.
- **Harder / 10:** T1 3 pieces, names with digits | T2 4 pieces, names in words, one spare | T3 6 pieces, words, one spare.
- **Build:** mon/nameMoney; G1-MON-1. A coin and a note of one number always present. Answer: sorter `p1:coin5,p2:note5,...` (identical pieces never occur). id = pieces+spare.

### 7. Coin Swap Shop · `coin-swap-shop`
- **Scene:** a customer's pile of small money above a swap machine with a shelf of single pieces.
- **Friend:** Piécette turns the machine's crank.
- **Play:** tap the one piece that is worth the same as the pile; it goes into the out-tray (tap again to take back).
- **Right / Wrong:** right, the pile pours in and the piece rolls out. Wrong, the pile is counted on in a row and set beside the chosen number.
- **Harder / 10:** T1 one kind of coin, total 2, 5, 10, 20 | T2 mixed 1, 2, 5, total 5, 10, 20 | T3 jumbled with 5-notes, total 10 or 20.
- **Build:** mon/coinSwap; G1-MON-2. Shelf T1 `c2 c5 c10 n20`, T2-3 `c2 c5 n5 c10 n10 n20`. Piles from `coinSwap.ts`, widened by shuffling order and adding random splits so 10 distinct ids per tier. Answer: the value (coin or note of that value both right). id = sorted pile.

### 8. Coin Value Shelves · `coin-value-sort`
- **Scene:** market shelves with value plates; little trays of money wait below.
- **Friend:** Piécette dusts the shelves.
- **Play:** tap a tray, tap the shelf of what it is worth.
- **Right / Wrong:** right, the shelves light. Wrong, the first misplaced tray spills and is counted on coin by coin.
- **Harder / 10:** T1 shelves 2, 5, 10, 4 trays | T2 5, 10, 20, 5 trays with notes | T3 2, 5, 10, 20, 6 trays.
- **Build:** mon/coinShelf; G1-MON-2. Handfuls and fairness rules from `coinShelf.ts`. Answer: sorter `t1:s5,t2:s10,...`. id = trays. Reference game.

### 9. Coin Row Race · `coin-row-race`
- **Scene:** a runner on a row of equal coins with flags.
- **Friend:** Piécette is the runner, small, sideways.
- **Play:** type the total passed at each flag on a number pad; each flag shows a box. The runner moves to the next flag after any entry (no check before the end).
- **Right / Wrong:** right, the runner wins. Wrong, the runner hops again coin by coin, saying each number up to the first wrong flag.
- **Harder / 10:** T1 rows of 3-7 coins, flag on each | T2 7-10 coins | T3 only 2-3 flags.
- **Build:** mon/coinRace; G1-MON-3. Values 2, 5, 10; totals to 50. Races from `coinRace.ts`, plus generated flag sets for T3. Answer `5_10_15`. id = value+flags.

### 10. Fill the Fives Purse · `count-the-fives-purse`
- **Scene:** a purse with a glowing target and a jar of identical coins.
- **Friend:** Piécette holds the purse open.
- **Play:** tap the jar to drop one coin (tap a coin to remove); coins fan out unlabelled by totals. Check when the purse is full.
- **Right / Wrong:** right, the clasp snaps. Wrong, the coins line up and are skip-counted; the count stops beside the target.
- **Harder / 10:** T1 5s or 10s to 30 | T2 2s, 5s, 10s to 50 | T3 targets to 50 with some coins already inside.
- **Build:** mon/purse same; G1-MON-3. value in {2,5,10}, n 2-10, target = value*n <= 50, start coins 0 (T3 1-3). Answer: number of coins added; `judge` = (pre+n)*value == target. id = value+target+pre.

### 11. Gnome's Miscount · `purse-total-puzzle`
- **Scene:** a garden gnome lays coins in a row, with a chain of signs showing his running totals.
- **Friend:** Piécette points a claw at the first coin.
- **Play:** tap the first sign that is wrong, then type what it should say.
- **Right / Wrong:** right, the gnome blushes and fixes the chain. Wrong, the signs are recounted coin by coin to the tapped sign.
- **Harder / 10:** T1 3 coins of 1, 2, 5, error at the end | T2 4 coins | T3 5-6 coins, later signs carry the error on.
- **Build:** mon/purse typed; G1-MON-4. Coins 1,2,5,10, total <= 20. Error: added 1 for a 2 or 5, skipped a coin's value, or counted a coin as another. Exactly one faulty step. Answer `sign;value` (`3;12`). id = coins+error.

### 12. Number Path Count · `syllabus-g1-counts-coins-to-20`
- **Scene:** a mixed purse and a path of stones 0 to 20.
- **Friend:** Piécette is the marker on the path.
- **Play:** tap a coin to set it aside, then tap the stone where Piécette should now stand (+1, −1 buttons too). The child moves the marker; it never jumps by itself. Check when coins are used.
- **Right / Wrong:** right, Piécette dances. Wrong, the coins are replayed one by one, each hop labelled, until the first difference.
- **Harder / 10:** T1 3 coins of 1, 2, 5 | T2 4-5 coins with a 10 | T3 6 coins, unsorted.
- **Build:** mon/purse; G1-MON-4. Coins 1,2,5,10, total 4-20 (T3 8-20). Answer: final stone. id = coin order.

### 13. Corner Shop Pay · `corner-shop-pay`
- **Scene:** a toy with a price tag; a till tray of coins; a mat on the counter.
- **Friend:** Piécette waits behind the toy.
- **Play:** tap tray coins onto the mat (tap to take back) until they pay exactly.
- **Right / Wrong:** right, the toy is wrapped. Wrong, the mat coins are counted on and the gap or extra shown.
- **Harder / 10:** T1 price 3-10 with 1, 2, 5 | T2 6-15 with 10 | T3 11-20 with limited supply (only two 5s, so another way is needed).
- **Build:** mon/pay; G1-MON-5. Answer: coins list; any set with the exact sum and within supply. id = price+supply.

### 14. Which Purse Pays? · `syllabus-g1-pays-for-an-item`
- **Scene:** three open purses beside a priced toy.
- **Friend:** Piécette hugs the toy.
- **Play:** tap the purse whose coins are exactly the price; in T2-3 tap each of two toys then its purse.
- **Right / Wrong:** right, the coins fly to the till. Wrong, the chosen purse is counted on next to the price.
- **Harder / 10:** T1 one toy, 3 purses | T2 two toys, 3 purses | T3 two toys, 4 purses, the fewest coins never being the clue.
- **Build:** mon/pay; G1-MON-5. Price 5-20, coins 1,2,5,10; wrong purses differ by 1, 2 or 5 and may hold the same number of coins. Answer `b` or `a;c`. Exactly one purse per toy. id = prices+purses.

### 15. Enough or Short? · `enough-or-short`
- **Scene:** a queue of customers, each with a purse of coins and a priced item; two lanes, "Go home" (coin with tick) and "Need more" (empty hand).
- **Friend:** Piécette manages the lanes.
- **Play:** tap a customer, tap a lane.
- **Right / Wrong:** right, the queue marches off. Wrong, the first misplaced purse is counted against the price.
- **Harder / 10:** T1 3 customers, to 10 | T2 4, to 20, one exact | T3 5, differences of 1, a purse with many small coins short.
- **Build:** mon/enough; G1-MON-6. Price 3-20; purse = price-4..price+4, at least 1; at least one of each lane. Answer sorter `c1:home,c2:more,...`. id = price/purse pairs.

### 16. Price Slider · `purse-or-price`
- **Scene:** one purse of coins shown; a shelf of prices with a sliding tag.
- **Friend:** Piécette holds the tag.
- **Play:** move the tag with −5, −1, +1, +5 buttons to the highest price the purse can pay; Check.
- **Right / Wrong:** right, the item at that price drops in. Wrong, the purse is counted and the tag marked "too dear" or "you could pay more".
- **Harder / 10:** T1 purse to 10 | T2 to 20 | T3 to 30 with a shelf offering only some prices: pick the highest affordable on the shelf.
- **Build:** mon/enough; G1-MON-6. 2-6 coins of 1,2,5,10. Tag starts at 1. T3 shelf of 4 prices. Answer: price. id = coins+shelf.

---

## G2: Till Street

Dollars and cents begin. Coins 1¢, 5¢, 10¢, 25¢, 50¢, $1.

### 17. Price Tile Train · `syllabus-g2-uses-currency-symbols-and-writes-amounts`
- **Scene:** a little train with empty wagons; tiles of digits, `$`, `¢` lie on the platform. The amount is spoken and written in words.
- **Friend:** Piécette is the driver.
- **Play:** tap tiles into wagons in order (tap a wagon to empty it).
- **Right / Wrong:** right, the train toots and the tag hangs. Wrong, the built tag is read aloud next to the wanted words.
- **Harder / 10:** T1 cents under a dollar (`45¢`) | T2 whole dollars (`$2`) and cents, symbol side matters | T3 dollars and cents (`$3.05`) with a point tile and a spare zero.
- **Build:** mon/symbol; G2-MON-1. Cents 5-99; dollars 1-20; T3 d 1-9, cc 05-95. Tiles = the right ones plus 2 decoys, and both `$` and `¢`. The expected tile order follows the language (`# Mintopia: scene designs for the 56 games

Draft for the owner (2026-12-31). Same shape as [chartlands.md](chartlands.md), plus a **Build** line per game. Island folder `money`, world `mintopia`. Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Mintopia is a sunny treasure market of stalls, tills and purses. Piécette, the coin-crab, runs a stall or goes shopping.

| Grade | Place | Where Piécette is | How the island grows |
|---|---|---|---|
| K | Penny Green | on a rug with one toy stall | made-up picture coins, no numbers |
| G1 | Treasure Table Market | at a treasure table by the swap machine | numbered coins and notes, no currency sign |
| G2 | Till Street | behind the first real till | dollars and cents, coin drawer, receipts |
| G3 | Price Tag Arcade | hanging tags in a covered arcade | decimal prices, change, comparing |
| G4 | Café Quay | waiting on tables and packing party bags | multi-step bills, estimates |
| G5 | Grand Bazaar | at the deal stall with scales and sale banners | unit prices, discounts, checking receipts |

No G6 games (no G6 MON skills). Piécette is the only friend on the island.

## Currency: English and French

**The currency is the same in both languages: Mintopia dollars and cents.** Only the writing differs (the app's French is `fr-CA`, live maths French already writes `8 $`, and the G3 catalogue writes `4,05 $`). Coins, notes, numbers in questions and answer strings are therefore identical in en and fr.

| | English | French |
|---|---|---|
| dollars | `$3.45`, `$2`, `$10.00` | `3,45 $`, `2 $`, `10,00 $` |
| cents | `45¢` | `45 ¢` |
| percent | `20%` | `20 %` |
| mass | `100 g`, `1.5 kg` | `100 g`, `1,5 kg` |
| words | dollar, cent, coin, bill (note) | dollar, cent (never "centime"), pièce, billet |

French spaces before `$`, `¢`, `%` are no-break spaces.

- **K:** picture coins and notes (colour, size, edge, emblem), no numbers, no currency.
- **G1:** coins 1, 2, 5, 10 and notes 5, 10, 20 as plain numbers, no sign (as the live games). Read as "the coin of five" / "la pièce de cinq".
- **G2 to G5:** coins 1¢, 5¢, 10¢, 25¢, 50¢, $1, $2; notes $5, $10, $20, $50, $100. Greedy gives the fewest coins with this set. There is no 2¢ or 20¢ coin.

(Owner alternative: euros in French. It is not only a sign change: the coin set, coin answers and ids would differ by language. Not recommended.)

## Shared by all games

- **Screen (390x700):** goal card with Piécette's request and a speaker button at the top, one market counter in the middle, controls under it, large "Check". No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; "drag" in the plans means tap-to-pick, tap-to-drop (dragging optional). Coins and items in a dish or basket are removed by tapping them. `answer()` is non-null as soon as anything is chosen.
- **Piécette:** asks, stays off the objects, never hints.
- **Right:** coins clink into Piécette's claws. **Wrong:** the till slides the coins back, the counter shows why, the child tries again.
- **No live readout of the judged quantity.** No running total in a dish, basket, budget meter, number track or change display; it appears after Check (inside `explain` or `celebrate`).
- **Rounds:** 10 per game, all different, no time limit. Chance never decides right or wrong. Yes/no questions come in groups of several cards per round.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond). Coins differ by size, edge and number as well as metal.
- **K:** no reading needed. Every instruction is spoken and shown by pictures; no text on any object to be chosen.
- **Frame:** `worlds/mintopia/` does not exist. Copy the Chartlands frame, one variant per grade (see implementation.md for helpers: `F.money`, `F.num`, `F.pct`, `F.pad`, `F.coin`, `F.note`, `F.tray`, `F.receipt`).

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3). Rounds 1 to 3 of a session use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number and variant of the question (`pay:17:5,2,1`). The shell re-rolls a repeated id, so each game needs far more than 10 ids per tier.
- **Money is integer cents** (G1: integer units) in all ids and answers. Never float arithmetic. Typed prices: the pad gives `3.45` (or `3,45`), `answer()` converts to `345`.
- **Answer strings:** one number `345`; coins `25,25,10,5` (largest first, order never matters to `judge`); several fields `a;b`; sorting uses `F.sorter` format `card:bin,...`.
- "Engine" is the old `mon` family in `shared/world-games/`: a source of ranges and mistake ideas only. `index.ts` is deleted.

## Keepsakes: one market token per skill

| Skill | Token | Skill | Token |
|---|---|---|---|
| K-MON-1 money buys things | Button | G3-MON-1 decimal notation | Ticket |
| K-MON-2 recognise and pay | Acorn | G3-MON-2 dollars and cents | Key |
| G1-MON-1 name coins and notes | Shell | G3-MON-3 add and subtract | Abacus |
| G1-MON-2 value of each coin | Pearl | G3-MON-4 change by counting on | Ladder |
| G1-MON-3 count one kind | Bean | G3-MON-5 compare prices | Scales |
| G1-MON-4 count mixed coins | Clover | G3-MON-6 what can be afforded | Wallet |
| G1-MON-5 pay for an item | Ribbon | G4-MON-1 totals and change | Till bell |
| G1-MON-6 enough money | Feather | G4-MON-2 multiply and divide | Teacup |
| G2-MON-1 symbols and writing | Quill | G4-MON-3 multi-step shopping | Basket |
| G2-MON-2 different coins | Kaleidoscope | G4-MON-4 estimate and check | Spyglass |
| G2-MON-3 fewest coins | Gem | G5-MON-1 unit price | Gold weight |
| G2-MON-4 totals to 100 | Lantern | G5-MON-2 discounts | Scissors |
| G2-MON-5 change to 100 | Bell | G5-MON-3 budget | Compass |
| | | G5-MON-4 receipts | Magnifier |

---

## K: Penny Green

Picture money only. Coins: copper, silver, gold; small or big; round, six-sided or holed; star, fish, leaf or moon. Notes: green, blue, pink with a drawing. Port the sets and fairness rules of `coinShop.ts`, `coinPairs.ts`, `shopkeeper.ts`, `coinFree.ts`.

### 1. Little Shopkeeper · `preschool-money-play`
- **Scene:** a toy shelf and a counter; three animal friends queue, each showing what is in its hand and a thought bubble of wanted toys.
- **Friend:** Piécette stands by the till.
- **Play:** tap a wished toy to put it in that friend's bag (tap the bag to put it back), then tap "bye". One coin or note buys one toy.
- **Right / Wrong:** right, the coins drop into the till. Wrong, the coins lift out one at a time, each pairing with a toy; unpaid toys or unused coins blink.
- **Harder / 10:** T1 one coin, note or empty hand, one wish | T2 two wishes, leaves, shells and flowers that are not money | T3 three wishes, three things in the hand.
- **Build:** mon/shopkeeper; K-MON-1. 4 toys of 6, 3 friends of 6; money count 0-1 / 0-2 / 0-3, never the same for all three. Answer `n.n.n` (toys per friend); any choice of wished toys with that count. id = faces+hands+wishes.

### 2. Coin or Free? · `what-can-i-buy`
- **Scene:** things float over a meadow; a shop basket and a patch of grass below.
- **Friend:** Piécette holds the basket.
- **Play:** each floating thing has to go to the basket (pay a coin) or the grass (free): tap the thing, tap the place.
- **Right / Wrong:** right, coins clink for the bought things. Wrong, each misplaced thing shows a shop sign or a sun and floats back.
- **Harder / 10:** T1 5 things, shop goods against sky and hug | T2 6, includes rides and haircut (paid) and leaf, pebble (free) | T3 the same thing in two places (shell in shop, shell on beach).
- **Build:** mon/coinFree; K-MON-1. Lists from `coinFree.ts`. Never all one bin. Answer sorter `teddy:pay,sun:free,...`. id = sorted card ids.

### 3. Coin Shop · `coin-match-shop`
- **Scene:** three toys, each with a tag showing a picture of a coin or note; the child's open purse below.
- **Friend:** Piécette is the shopkeeper with an open claw per toy.
- **Play:** tap a piece in the purse, then the toy it pays for.
- **Right / Wrong:** right, the toys are wrapped. Wrong, the handed piece is laid beside the tag picture and the first differing feature circles.
- **Harder / 10:** T1 4 very different pieces | T2 6 look-alikes, lying turned | T3 tags are grey rubbings (size, edge, drawing only).
- **Build:** mon/coinShop; K-MON-2. Toys 3, one price is always a note. Answer: sorter `toy1:c5,toy2:n1,toy3:c2`. id = prices+purse.

### 4. Coin Memory · `coin-memory`
- **Scene:** a row of face-down money and a row of face-down toys with price pictures.
- **Friend:** Piécette claps a claw on each found pair.
- **Play:** flip one of each; tap "same" (two equal claws) or "turn back" (arrow).
- **Right / Wrong:** right, all toys are paid. A wrong "same" claim ends the try: the two pieces are shown side by side with the difference circled. Luck of the flip is never judged.
- **Harder / 10:** T1 3 pairs, very different | T2 4 pairs, money turned | T3 5 pairs, price pictures without colour.
- **Build:** mon/coinPairs; K-MON-2. At least one note. Answer: sorted claimed ids joined by `+` (all of them = right); a wrong claim gives `money~picture`, sent at once as the answer (Check appears when all pairs are claimed or a claim is wrong). id = set.

---

## G1: Treasure Table Market

Plain numbers, coins 1, 2, 5, 10, notes 5, 10, 20 (`coinBelt.ts`).

### 5. Coin Snap · `coin-snap`
- **Scene:** coins and notes ride a belt; a "now" card shows and speaks the name asked for.
- **Friend:** Piécette works the belt lever.
- **Play:** tap the named piece as it passes (or while the belt is stopped); it drops into the tray. Tap the tray piece to put it back. Under reducedMotion the belt stands still.
- **Right / Wrong:** right, the tray rings. Wrong, the snapped piece and the asked name are compared: shape, then number.
- **Harder / 10:** T1 4 pieces, one call | T2 coin and note of the same number, two calls in order | T3 6 pieces, two such pairs, three calls.
- **Build:** mon/coinBelt; G1-MON-1. Answer: snapped ids in order `coin5.note10`. A missed pass is never wrong. id = belt+calls.

### 6. Name the Coins · `syllabus-g1-recognises-coins-and-values`
- **Scene:** pieces on a treasure table with an empty label under each; a box of name labels.
- **Friend:** Piécette polishes the table.
- **Play:** tap a label, tap a piece.
- **Right / Wrong:** right, the pieces shine. Wrong, the first misnamed piece shows its number and shape large beside the label.
- **Harder / 10:** T1 3 pieces, names with digits | T2 4 pieces, names in words, one spare | T3 6 pieces, words, one spare.
- **Build:** mon/nameMoney; G1-MON-1. A coin and a note of one number always present. Answer: sorter `p1:coin5,p2:note5,...` (identical pieces never occur). id = pieces+spare.

### 7. Coin Swap Shop · `coin-swap-shop`
- **Scene:** a customer's pile of small money above a swap machine with a shelf of single pieces.
- **Friend:** Piécette turns the machine's crank.
- **Play:** tap the one piece that is worth the same as the pile; it goes into the out-tray (tap again to take back).
- **Right / Wrong:** right, the pile pours in and the piece rolls out. Wrong, the pile is counted on in a row and set beside the chosen number.
- **Harder / 10:** T1 one kind of coin, total 2, 5, 10, 20 | T2 mixed 1, 2, 5, total 5, 10, 20 | T3 jumbled with 5-notes, total 10 or 20.
- **Build:** mon/coinSwap; G1-MON-2. Shelf T1 `c2 c5 c10 n20`, T2-3 `c2 c5 n5 c10 n10 n20`. Piles from `coinSwap.ts`, widened by shuffling order and adding random splits so 10 distinct ids per tier. Answer: the value (coin or note of that value both right). id = sorted pile.

### 8. Coin Value Shelves · `coin-value-sort`
- **Scene:** market shelves with value plates; little trays of money wait below.
- **Friend:** Piécette dusts the shelves.
- **Play:** tap a tray, tap the shelf of what it is worth.
- **Right / Wrong:** right, the shelves light. Wrong, the first misplaced tray spills and is counted on coin by coin.
- **Harder / 10:** T1 shelves 2, 5, 10, 4 trays | T2 5, 10, 20, 5 trays with notes | T3 2, 5, 10, 20, 6 trays.
- **Build:** mon/coinShelf; G1-MON-2. Handfuls and fairness rules from `coinShelf.ts`. Answer: sorter `t1:s5,t2:s10,...`. id = trays. Reference game.

### 9. Coin Row Race · `coin-row-race`
- **Scene:** a runner on a row of equal coins with flags.
- **Friend:** Piécette is the runner, small, sideways.
- **Play:** type the total passed at each flag on a number pad; each flag shows a box. The runner moves to the next flag after any entry (no check before the end).
- **Right / Wrong:** right, the runner wins. Wrong, the runner hops again coin by coin, saying each number up to the first wrong flag.
- **Harder / 10:** T1 rows of 3-7 coins, flag on each | T2 7-10 coins | T3 only 2-3 flags.
- **Build:** mon/coinRace; G1-MON-3. Values 2, 5, 10; totals to 50. Races from `coinRace.ts`, plus generated flag sets for T3. Answer `5_10_15`. id = value+flags.

### 10. Fill the Fives Purse · `count-the-fives-purse`
- **Scene:** a purse with a glowing target and a jar of identical coins.
- **Friend:** Piécette holds the purse open.
- **Play:** tap the jar to drop one coin (tap a coin to remove); coins fan out unlabelled by totals. Check when the purse is full.
- **Right / Wrong:** right, the clasp snaps. Wrong, the coins line up and are skip-counted; the count stops beside the target.
- **Harder / 10:** T1 5s or 10s to 30 | T2 2s, 5s, 10s to 50 | T3 targets to 50 with some coins already inside.
- **Build:** mon/purse same; G1-MON-3. value in {2,5,10}, n 2-10, target = value*n <= 50, start coins 0 (T3 1-3). Answer: number of coins added; `judge` = (pre+n)*value == target. id = value+target+pre.

### 11. Gnome's Miscount · `purse-total-puzzle`
- **Scene:** a garden gnome lays coins in a row, with a chain of signs showing his running totals.
- **Friend:** Piécette points a claw at the first coin.
- **Play:** tap the first sign that is wrong, then type what it should say.
- **Right / Wrong:** right, the gnome blushes and fixes the chain. Wrong, the signs are recounted coin by coin to the tapped sign.
- **Harder / 10:** T1 3 coins of 1, 2, 5, error at the end | T2 4 coins | T3 5-6 coins, later signs carry the error on.
- **Build:** mon/purse typed; G1-MON-4. Coins 1,2,5,10, total <= 20. Error: added 1 for a 2 or 5, skipped a coin's value, or counted a coin as another. Exactly one faulty step. Answer `sign;value` (`3;12`). id = coins+error.

### 12. Number Path Count · `syllabus-g1-counts-coins-to-20`
- **Scene:** a mixed purse and a path of stones 0 to 20.
- **Friend:** Piécette is the marker on the path.
- **Play:** tap a coin to set it aside, then tap the stone where Piécette should now stand (+1, −1 buttons too). The child moves the marker; it never jumps by itself. Check when coins are used.
- **Right / Wrong:** right, Piécette dances. Wrong, the coins are replayed one by one, each hop labelled, until the first difference.
- **Harder / 10:** T1 3 coins of 1, 2, 5 | T2 4-5 coins with a 10 | T3 6 coins, unsorted.
- **Build:** mon/purse; G1-MON-4. Coins 1,2,5,10, total 4-20 (T3 8-20). Answer: final stone. id = coin order.

### 13. Corner Shop Pay · `corner-shop-pay`
- **Scene:** a toy with a price tag; a till tray of coins; a mat on the counter.
- **Friend:** Piécette waits behind the toy.
- **Play:** tap tray coins onto the mat (tap to take back) until they pay exactly.
- **Right / Wrong:** right, the toy is wrapped. Wrong, the mat coins are counted on and the gap or extra shown.
- **Harder / 10:** T1 price 3-10 with 1, 2, 5 | T2 6-15 with 10 | T3 11-20 with limited supply (only two 5s, so another way is needed).
- **Build:** mon/pay; G1-MON-5. Answer: coins list; any set with the exact sum and within supply. id = price+supply.

### 14. Which Purse Pays? · `syllabus-g1-pays-for-an-item`
- **Scene:** three open purses beside a priced toy.
- **Friend:** Piécette hugs the toy.
- **Play:** tap the purse whose coins are exactly the price; in T2-3 tap each of two toys then its purse.
- **Right / Wrong:** right, the coins fly to the till. Wrong, the chosen purse is counted on next to the price.
- **Harder / 10:** T1 one toy, 3 purses | T2 two toys, 3 purses | T3 two toys, 4 purses, the fewest coins never being the clue.
- **Build:** mon/pay; G1-MON-5. Price 5-20, coins 1,2,5,10; wrong purses differ by 1, 2 or 5 and may hold the same number of coins. Answer `b` or `a;c`. Exactly one purse per toy. id = prices+purses.

### 15. Enough or Short? · `enough-or-short`
- **Scene:** a queue of customers, each with a purse of coins and a priced item; two lanes, "Go home" (coin with tick) and "Need more" (empty hand).
- **Friend:** Piécette manages the lanes.
- **Play:** tap a customer, tap a lane.
- **Right / Wrong:** right, the queue marches off. Wrong, the first misplaced purse is counted against the price.
- **Harder / 10:** T1 3 customers, to 10 | T2 4, to 20, one exact | T3 5, differences of 1, a purse with many small coins short.
- **Build:** mon/enough; G1-MON-6. Price 3-20; purse = price-4..price+4, at least 1; at least one of each lane. Answer sorter `c1:home,c2:more,...`. id = price/purse pairs.

### 16. Price Slider · `purse-or-price`
- **Scene:** one purse of coins shown; a shelf of prices with a sliding tag.
- **Friend:** Piécette holds the tag.
- **Play:** move the tag with −5, −1, +1, +5 buttons to the highest price the purse can pay; Check.
- **Right / Wrong:** right, the item at that price drops in. Wrong, the purse is counted and the tag marked "too dear" or "you could pay more".
- **Harder / 10:** T1 purse to 10 | T2 to 20 | T3 to 30 with a shelf offering only some prices: pick the highest affordable on the shelf.
- **Build:** mon/enough; G1-MON-6. 2-6 coins of 1,2,5,10. Tag starts at 1. T3 shelf of 4 prices. Answer: price. id = coins+shelf.

---

## G2: Till Street

Dollars and cents begin. Coins 1¢, 5¢, 10¢, 25¢, 50¢, $1.

### 17. Price Tile Train · `syllabus-g2-uses-currency-symbols-and-writes-amounts`
- **Scene:** a little train with empty wagons; tiles of digits, `$`, `¢` lie on the platform. The amount is spoken and written in words.
- **Friend:** Piécette is the driver.
- **Play:** tap tiles into wagons in order (tap a wagon to empty it).
- **Right / Wrong:** right, the train toots and the tag hangs. Wrong, the built tag is read aloud next to the wanted words.
- **Harder / 10:** T1 cents under a dollar (`45¢`) | T2 whole dollars (`$2`) and cents, symbol side matters | T3 dollars and cents (`$3.05`) with a point tile and a spare zero.
- **Build:** mon/symbol; G2-MON-1. Cents 5-99; dollars 1-20; T3 d 1-9, cc 05-95. Tiles = the right ones plus 2 decoys, and both `$` and `¢`.  first in en, last in fr; `¢` last in both). Answer: a correct order gives `45c` (cents) or `200d` (dollar amount, in cents) in both languages; any other order gives `x:` plus the tiles. id = value+unit.

### 18. Tag Fixer · `symbol-price-tags`
- **Scene:** a shop window of five price tags, some wrong.
- **Friend:** Piécette with a chalk.
- **Play:** tap a tag to select it, then choose its repair from a tray (move the sign, swap `$` and `¢`, add the point, or "it is fine").
- **Right / Wrong:** right, the window sparkles. Wrong, the first bad tag shows the coins its writing really means, beside the toy.
- **Harder / 10:** T1 3 tags, one wrong | T2 4 tags, two | T3 5 tags including `$45` for 45¢ and `0.45¢`.
- **Build:** mon/symbol; G2-MON-1. Each tag has a picture of its coins as truth. Errors are language specific: en `45$`, `¢45`; fr `$3,45`, `¢45`, `3.45 $`. Answer sorter `t1:ok,t2:move,...` using fix ids. id = amounts+errors.

### 19. Write the Amount · `write-the-amount`
- **Scene:** coins on a tray and a blank price tag.
- **Friend:** Piécette holds the string.
- **Play:** type the total on the number pad and tap `$` or `¢` to place the sign.
- **Right / Wrong:** right, the tag is tied on. Wrong, coins are grouped and counted; what the tag says is shown in coins beside them.
- **Harder / 10:** T1 2-4 coins under $1 | T2 to $2, mixed | T3 loonies and toonies with cents, answer in dollars with point.
- **Build:** mon/format write; G2-MON-1. Totals T1 6-95¢, T2 30-200¢, T3 105-650¢. Under 100 accepts `¢` form or `$0.45`; 100+ needs `$` (`$1.05`, or `105¢` also accepted). Answer: cents integer. id = coin multiset.

### 20. Another Way to Pay · `coin-combinations-same-amount`
- **Scene:** one paid dish on the left, an empty dish on the right, a coin drawer.
- **Friend:** Piécette compares the dishes.
- **Play:** tap drawer coins into the right dish to make the same amount differently.
- **Right / Wrong:** right, the scales balance. Wrong, both dishes are counted; if identical, the matching pairs are linked and marked "same way".
- **Harder / 10:** T1 to 30¢ | T2 to 75¢ | T3 to 150¢, "without using the biggest coin shown".
- **Build:** mon/coinSet; G2-MON-2. Target 10-150 multiple of 5 (T1 any). Judge: sum equal, multiset different from the first, ban respected. Answer: coins list. id = first set+ban.

### 21. Coin Slots · `coin-purse-fill`
- **Scene:** a purse with 3-5 round slots and a total embroidered on it.
- **Friend:** Piécette stitches.
- **Play:** tap a drawer coin to fill the next slot; tap a filled slot to empty it. All slots must be used.
- **Right / Wrong:** right, the purse snaps shut. Wrong, the slots are counted and the difference shown.
- **Harder / 10:** T1 3 slots to 50¢ | T2 4 slots to $1 | T3 5 slots to $1.50.
- **Build:** mon/pay; G2-MON-2. Target built from random coins of the slot count so it is solvable. Judge: count = slots and sum. Answer: coins list. id = slots+target.

### 22. Empty Coin Bins · `syllabus-g2-makes-amounts-with-different-coins-fewest`
- **Scene:** a till drawer with some bins empty (crossed, "empty").
- **Friend:** Piécette shrugs at the empty bins.
- **Play:** pay the amount using only full bins. Using as few coins as possible from those bins earns a gem, after Check.
- **Right / Wrong:** right, the till closes. Wrong, the total is counted against the price.
- **Harder / 10:** T1 one bin empty, to 40¢ | T2 two empty, to 100¢ | T3 two empty plus limited counts in one bin.
- **Build:** mon/coinSet; G2-MON-2 (reused G2-MON-3). Bins from 1,5,10,25,50; target always payable (keep 1¢ full unless multiple of 5). Judge: exact sum only; fewest is a bonus. Answer: coins list. id = target+bins.

### 23. Fewest Coins · `fewest-coin-challenge`
- **Scene:** an amount card, a dish, the drawer.
- **Friend:** Piécette wants a light pocket.
- **Play:** drop coins in the dish; a counter shows how many coins (not their value). Check.
- **Right / Wrong:** right (exact and fewest), a star. Wrong amount: counted. Right amount but too many: two coins that swap for one glow.
- **Harder / 10:** T1 to 30¢ | T2 to 99¢ | T3 to 199¢.
- **Build:** mon/pay fewest; G2-MON-3. Coins 1,5,10,25,50,100; fewest >= 2. Judge: sum and count = greedy count. Answer: coins list. id = target.

### 24. Biggest Coin First · `greedy-coin-hint`
- **Scene:** a coin-muncher jar with a "left to pay" card.
- **Friend:** Piécette feeds it.
- **Play:** tap the biggest coin that still fits; after each tap the child types or steps the new "left to pay" (the game does not compute it). Repeat to zero.
- **Right / Wrong:** right, the muncher burps. Wrong, the step where a bigger coin fitted, or the subtraction slipped, is shown.
- **Harder / 10:** T1 to 40¢ | T2 to 99¢ | T3 to 190¢.
- **Build:** mon/greedy; G2-MON-3. Judge: coins equal the greedy list and each remainder right. Offer remainder by − / + 1 and 10 buttons. Answer: `25,10,1;11,1,0`. id = target.

### 25. Basket Total Builder · `basket-total-builder`
- **Scene:** a basket with a target tag; a shelf of priced items.
- **Friend:** Piécette carries the basket.
- **Play:** tap two items into the basket (three in T3).
- **Right / Wrong:** right, the basket lifts. Wrong, the two prices are added as tens rods and ones cubes beside the target.
- **Harder / 10:** T1 tens and fives, to 60¢ | T2 any to 100¢ | T3 three items, to 100¢.
- **Build:** mon/basket items 3; G2-MON-4. 5-6 items; at least one solution; no two items the same price. Judge: exactly k items with the target sum. Answer: sorted prices. id = prices+target.

### 26. Shop Totals · `money-coin-shop-scene`
- **Scene:** two items whose prices are shown only as rods (10¢) and cubes (1¢); a till mat.
- **Friend:** Piécette pushes the till drawer.
- **Play:** push both price sets onto the mat, swap ten cubes for a rod (button), then type the total.
- **Right / Wrong:** right, the till rings. Wrong, rods then cubes are counted one by one.
- **Harder / 10:** T1 no regrouping | T2 one regroup | T3 three prices.
- **Build:** mon/basket; G2-MON-4. Prices 11-60, total <= 99. Answer: cents. id = prices.

### 27. Hidden Receipt · `syllabus-g2-finds-totals-and-change-within-100`
- **Scene:** a receipt with price (one or two lines), paid and change; one is under a cloth.
- **Friend:** Piécette peeks under the cloth.
- **Play:** type the hidden amount.
- **Right / Wrong:** right, the cloth flies off. Wrong, a 0 to 100 bar shows price and change as two pieces of paid with the typed value placed.
- **Harder / 10:** T1 total hidden | T2 change hidden | T3 price hidden.
- **Build:** mon/basket; G2-MON-4 (reused G2-MON-5). Prices 5-80, paid 50 or 100, total <= 100. Answer: cents. id = hidden+numbers.

### 28. Climb to the Coin · `count-up-change-till`
- **Scene:** a ladder from the price rung to the rung paid (50¢ or $1).
- **Friend:** Piécette climbs.
- **Play:** choose hop buttons (+1, +5, +10, +25) to climb to the top, then type the change (sum of hops is not shown).
- **Right / Wrong:** right, Piécette rings the top bell. Wrong, the hops are added one by one.
- **Harder / 10:** T1 price multiple of 5, paid 50 | T2 any price, paid 100 | T3 must land on a multiple of 10 first.
- **Build:** mon/change; G2-MON-5. Price 5-95. Hops past the top are refused. Judge: change = paid - price (hop path free). Answer: cents. id = price+paid.

### 29. Exact Change Bag · `exact-change-bag`
- **Scene:** a customer pays $1; three closed bags of change.
- **Friend:** Piécette is the shopkeeper.
- **Play:** tap a bag to tip it out (any number of times), tap "give" on the right one.
- **Right / Wrong:** right, the customer waves. Wrong, the price plus the bag's coins are counted up and miss or pass $1.
- **Harder / 10:** T1 price multiple of 10 | T2 multiple of 5 | T3 any price, bags with the same number of coins.
- **Build:** mon/coinSet; G2-MON-5. Price 15-90, wrong bags off by 1, 5 or 10. Exactly one right. Answer: the bag's total in cents. id = price+bags.

---

## G3: Price Tag Arcade

Decimal writing. All amounts built from cents.

### 30. Tag Dials · `price-tag-writer`
- **Scene:** a hanging tag with three drums (dollars, tens of cents, ones of cents); the price is spoken and written in words.
- **Friend:** Piécette reads it out.
- **Play:** spin each drum with − and +; drums start at 0.
- **Right / Wrong:** right, the tag swings onto the item. Wrong, the tag's amount is laid out in coins beside the spoken words.
- **Harder / 10:** T1 $1.25 | T2 zero in the tens (`$4.05`) | T3 cents only (`$0.07`) and dollars 10-30.
- **Build:** mon/format write; G3-MON-1. d 0-30, c 01-99 with zeros weighted. Answer: cents. id = cents.

### 31. Price Threads · `syllabus-g3-writes-money-in-decimal-notation`
- **Scene:** speech bubbles with words on the left, decimal tags on the right.
- **Friend:** Piécette holds the thread ball.
- **Play:** tap a bubble, tap its tag; a thread joins them (tap to unpick).
- **Right / Wrong:** right, threads turn into bunting. Wrong, the first bad pair shows coins for each side.
- **Harder / 10:** T1 3 pairs | T2 4 pairs with look-alikes (4.05, 4.50, 0.45) | T3 5 pairs plus one spare tag and "405 cents" bubbles.
- **Build:** mon/format write; G3-MON-1 (reused G3-MON-2). d 0-9. Answer sorter `words:tag`, tags distinct in value. id = amounts set.

### 32. Cents and Dollars Buckets · `cents-dollars-swap`
- **Scene:** cards in cents and dollars hang on balloons over three or four labelled buckets.
- **Friend:** Piécette carries the buckets.
- **Play:** tap a card, tap the bucket of equal value.
- **Right / Wrong:** right, balloons pop into coins. Wrong, the card breaks into dollar coins (100 cents each) and cents.
- **Harder / 10:** T1 whole dollars and halves | T2 4.05 against 405¢, 450¢, 45¢ | T3 amounts above $10 and "2 dollars 5 cents" cards.
- **Build:** mon/format toCents; G3-MON-2. 3-4 buckets with confusable values, 5-6 cards. Nothing falls on a timer. Answer sorter `c1:b2,...`. id = buckets+cards.

### 33. Column Till · `shopping-basket-total`
- **Scene:** two prices to stack in a column; a lined pad with a fixed column grid.
- **Friend:** Piécette ticks each column.
- **Play:** shift each price left or right until the points line up, then type the total digit by digit (rightmost first), with a carry button.
- **Right / Wrong:** right, the till prints. Wrong, the columns are added one at a time and the first wrong column glows.
- **Harder / 10:** T1 no carry | T2 carry in cents | T3 one price like `$12.5` written `$12.50`, three prices.
- **Build:** mon/basket dollars; G3-MON-3. Prices 0.75-14.95, total < 40. Judge the total (alignment is shown in explain). Answer: cents. id = prices.

### 34. Plus or Minus Levers · `syllabus-g3-adds-subtracts-money-and-gives-change`
- **Scene:** a short shop story with coins and items; two levers, `+` and `−`, on the till.
- **Friend:** Piécette is in the story.
- **Play:** pull a lever, then type the answer.
- **Right / Wrong:** right, the drawer pops. Wrong, a bar picture of the story shows whether the parts join or separate.
- **Harder / 10:** T1 one step, total or change | T2 "how much more" and "had left" | T3 two steps (two levers).
- **Build:** mon/basket dollars; G3-MON-3 (reused G3-MON-4). Amounts 1.05-20.00, 10+ story frames (buy two, pay with, save, spend, more than) x items. Answer `op;cents` (`sub;365`); both ops right order in T3 `add,sub;cents`. id = frame+numbers.

### 35. Count On Till · `shop-till-change`
- **Scene:** price on the till, a note in the customer's hand, a coin drawer.
- **Friend:** Piécette is the customer.
- **Play:** tap coins into the hand, counting on from the price; tap "done" when it reaches the note. No running display.
- **Right / Wrong:** right, the customer leaves happy. Wrong, the till counts on from the price coin by coin and stops short or passes the note.
- **Harder / 10:** T1 note $5, price multiple of 25¢ | T2 multiple of 5¢, $10 | T3 any cent, $20.
- **Build:** mon/change dollars; G3-MON-4. Coins 1,5,10,25,100,200 and notes 5,10. Judge: given sum = note - price. Answer: cents given. id = price+note.

### 36. Flag the Cheaper · `best-buy-pair`
- **Scene:** two similar items with close price tags.
- **Friend:** Piécette with a flag.
- **Play:** plant the flag on the cheaper one, then type how much cheaper.
- **Right / Wrong:** right, the flag waves. Wrong, the prices sit on a number line and the gap is marked.
- **Harder / 10:** T1 dollars differ | T2 4.50 against 4.05 | T3 one tag in cents (`390¢` against `$4.10`).
- **Build:** mon/compare; G3-MON-5. 1.00-9.99, difference 0.05-1.95. Answer `a;cents`. id = pair.

### 37. Price Ladder · `syllabus-g3-compares-prices-and-decides-affordability`
- **Scene:** loose tags on the floor and a ladder of shelves, cheapest at the bottom; a purse beside.
- **Friend:** Piécette holds the ladder.
- **Play:** tap tags onto rungs, then tap the highest rung the purse can pay.
- **Right / Wrong:** right, the tags hang firm. Wrong, the first wrong pair is compared dollars then cents, or the purse against the tag.
- **Harder / 10:** T1 3 tags | T2 4 with 4.05, 4.50, 4.00 | T3 5 tags, one in cents.
- **Build:** mon/compare; G3-MON-5. 0.45-19.99, distinct. Answer `list;top` (cents). id = tags+purse.

### 38. Fill the Basket · `can-i-buy-it`
- **Scene:** a wallet with a stated sum, items with prices, a basket.
- **Friend:** Piécette carries the wallet.
- **Play:** tap items into the basket to get as close to the sum as possible without going over. No bar or total until Check.
- **Right / Wrong:** right (best possible), a ribbon. Wrong, the total is added up against the wallet: over, or an unused item that still fits.
- **Harder / 10:** T1 4 items, whole dollars and 50¢ | T2 5 items, 5¢ steps | T3 6 items, best set is not greedy.
- **Build:** mon/budget; G3-MON-6. Wallet 5-20 dollars. Compute best sum by subsets; judge: sum = best (any set reaching it). Answer: sorted chosen prices. id = wallet+prices.

---

## G4: Café Quay

Multi-step shopping and estimating.

### 39. Two Pockets · `cashier-counter`
- **Scene:** two or three priced items; a receipt with a dollar pocket and a cent pocket.
- **Friend:** Piécette at the counter.
- **Play:** type the dollar sum, type the cent sum, then the total (regroup 100 cents).
- **Right / Wrong:** right, the receipt prints. Wrong, dollar coins and cent coins are gathered and every 100 cents turns into a dollar.
- **Harder / 10:** T1 cents under 100 | T2 one regroup | T3 three items and change from $20.
- **Build:** mon/basket items 3; G4-MON-1. Prices 1.05-9.95. Answer `dollars;cents;total` (T3 adds `;change`), all in cents units except the two pockets as integers. id = prices.

### 40. Torn Receipt · `change-count-back`
- **Scene:** a torn receipt: money handed over and change shown, one price missing.
- **Friend:** Piécette holds the two halves.
- **Play:** type the missing price.
- **Right / Wrong:** right, the halves join. Wrong, price typed plus change is added and compared with the money handed over.
- **Harder / 10:** T1 one item | T2 two items, one known | T3 "3 of the same", find one.
- **Build:** mon/change dollars; G4-MON-1. Paid 10, 20, 50; answer a multiple of 5¢. Answer: cents. id = paid+change+known.

### 41. Price Times · `price-times-quantity-shop`
- **Scene:** one item with a price and a number of copies in a box.
- **Friend:** Piécette presses the Buy button.
- **Play:** type the predicted total; Check presses Buy and the till adds them one by one.
- **Right / Wrong:** right, the box closes. Wrong, the till's repeated addition shows next to the prediction.
- **Harder / 10:** T1 2-4 x multiples of 10¢ | T2 3-6 x 5¢ steps | T3 6-9 x, then change from a note.
- **Build:** mon/times; G4-MON-2. Each 0.20-9.95. Answer: cents (T3 `total;change`). id = qty+price.

### 42. Split the Bill · `split-the-bill`
- **Scene:** a bill in the middle, friends' plates around it, a money tray.
- **Friend:** Piécette is one of the diners.
- **Play:** the number of friends is given. Tap notes and coins to deal one to every plate at once (tap a plate coin to take it back from all), then type the share.
- **Right / Wrong:** right, plates clink. Wrong, share times people is shown against the bill.
- **Harder / 10:** T1 2-4 people, whole dollars | T2 to 5 people with cents | T3 6 people, and "one friend pays nothing: split among the rest".
- **Build:** mon/split; G4-MON-2. Share 0.50-25.00 multiple of 5¢, bill = n x share. The plates show the coins put down, never their sum. Answer: cents per person. id = bill+n.

### 43. Party Planner · `party-shopping-list`
- **Scene:** a party card (guests, rule "2 juices each", budget), a shelf with pack sizes.
- **Friend:** Piécette wears a party hat.
- **Play:** set how many packs of each with − / +, then type the change. No total shown.
- **Right / Wrong:** right, the party starts. Wrong, guests are served one by one (someone is left out or packs are spare), then the bill adds line by line.
- **Harder / 10:** T1 2 items, packs of 1 | T2 packs of 2, 4, 6 | T3 3 items.
- **Build:** mon/times; G4-MON-3. Guests 3-12; prices 1.00-9.50; budget >= cost. Fewest packs covering the rule (required). Answer `n1,n2[,n3];change`. id = card+prices.

### 44. Step Cards · `syllabus-g4-solves-multi-step-shopping-problems-decimals`
- **Scene:** a shopping problem and three or four jumbled step cards on the café blackboard.
- **Friend:** Piécette with chalk.
- **Play:** tap cards in order, then type each step's result.
- **Right / Wrong:** right, the order is served. Wrong, the first card that needs a result not yet known (or the wrong result) glows.
- **Harder / 10:** T1 2 steps | T2 3 steps | T3 4 steps including a division.
- **Build:** mon/times; G4-MON-3. 6+ frames (tickets and snacks, buy and share, repeated item then change, two shops). Steps that may swap (independent) are both accepted. Answer `order;r1,r2,r3`. id = frame+numbers.

### 45. Round to Be Sure · `can-i-afford-it`
- **Scene:** a cart of items and a wallet.
- **Friend:** Piécette peers into the wallet.
- **Play:** for each price tap "round up" or "round down" to the whole dollar, type the estimated total, then tap "enough" or "not enough".
- **Right / Wrong:** right, the cart rolls through. Wrong, each price sits on a line between two dollars; the rounded sum is shown.
- **Harder / 10:** T1 3 items, clear margin | T2 4 items | T3 estimate close to the wallet: round all up to be sure.
- **Build:** mon/estimate enough; G4-MON-4. Cents never exactly .50; answer: round to nearest (T3 round up, stated on the card). The yes/no must be provably the same as the exact sum. Answer `u,d,u;est;yes`. id = prices+wallet.

### 46. Receipt Detective · `change-detective`
- **Scene:** four little receipts, each with total, paid and change.
- **Friend:** Piécette with a magnifier.
- **Play:** tap the receipt whose change cannot be right, then type a sensible estimate of its change.
- **Right / Wrong:** right, the receipt is stamped. Wrong, the tapped one is rounded and checked: total + change is about paid.
- **Harder / 10:** T1 error $5 or more | T2 about $2 | T3 two bad receipts.
- **Build:** mon/estimate total; G4-MON-4. Totals 2.05-48.95, paid 10, 20, 50; bad change off by >= 1.50. Answer `ids;estimate` (estimate accepted within 1.00 of the true change). id = receipts.

### 47. Guess the Bill · `syllabus-g4-estimates-total-cost-and-checks-change`
- **Scene:** a column of prices and a number line, the total hidden under a cloche.
- **Friend:** Piécette lifts the cloche.
- **Play:** move an estimate flag with −5, −1, +1, +5 buttons, Check; then the real total appears.
- **Right / Wrong:** right (within the window), the cloche rises. Wrong, each price is rounded and added beside the flag.
- **Harder / 10:** T1 2 prices, window 1 | T2 3 prices, window 1 | T3 4 prices and a given change to judge "right or wrong".
- **Build:** mon/estimate total; G4-MON-4 (reused G3-MON-6). Prices 0.95-19.95; accept from sum of rounded ±1 dollar. Flag starts at 0. Answer: dollars integer (T3 `est;ok|no`). id = prices.

---

## G5: Grand Bazaar

Unit price, discounts, checking.

### 48. Ribbon Split · `best-buy-shelf`
- **Scene:** two or three packs on a shelf; a gold ribbon.
- **Friend:** Piécette with shears.
- **Play:** tap a pack to split it into singles, type the price of one for each, then pin the ribbon on the best.
- **Right / Wrong:** right, the ribbon shines. Wrong, the pack's price is shared coin by coin and compared.
- **Harder / 10:** T1 2 packs, round prices | T2 3 packs | T3 the biggest pack is not the best.
- **Build:** mon/bestBuy; G5-MON-1. Sizes 2-6; unit price 0.40-4.00 multiple of 5¢; unit prices differ. Answer `u1,u2,u3;best`. id = packs.

### 49. Label Race · `per-100g-label-race`
- **Scene:** jars of different weights and prices on a conveyor that waits.
- **Friend:** Piécette with a label gun.
- **Play:** for each jar type the price per 100 g, then tap jars from cheapest to dearest.
- **Right / Wrong:** right, labels stick. Wrong, a bar is cut into 100 g slices with the price shared.
- **Harder / 10:** T1 2 jars, 200-500 g | T2 3 jars with 250 g | T3 3 jars with 1.5 kg and 750 g.
- **Build:** mon/perUnit; G5-MON-1. Per 100 g 0.40-4.00 so that price is a multiple of 5¢. Answer `p1,p2,p3;order`. id = jars.

### 50. Beat the Rival · `syllabus-g5-compares-offers-by-unit-price`
- **Scene:** a rival sign "one for $1.75"; your 3-pack sign with price drums.
- **Friend:** Piécette is your partner.
- **Play:** set your 3-pack price with − / + so that one costs less than the rival by the stated amount.
- **Right / Wrong:** right, customers cross over. Wrong, your price is shared into three and set beside theirs.
- **Harder / 10:** T1 "exactly 10¢ less each" | T2 rival is a 2-pack | T3 "highest price that is still cheaper" with 5¢ steps.
- **Build:** mon/bestBuy; G5-MON-1. Rival unit 0.60-4.00; steps 5¢; start at $1. Answer: cents (T3 = 3 x rival unit - 5). id = rival+rule.

### 51. Discount Ladder · `discount-ladder`
- **Scene:** a price bar cut into ten equal rungs under a sale banner.
- **Friend:** Piécette climbs down.
- **Play:** tap rungs to slice off the discount, then type the sale price. Rungs show no amounts.
- **Right / Wrong:** right, the slices drop into the bargain bin. Wrong, one rung's value is shown and counted down.
- **Harder / 10:** T1 10%, 50% | T2 20, 30, 40% | T3 25%, 5% with half rungs (a split button).
- **Build:** mon/sale off; G5-MON-2. Price $10-$200 giving whole cents. Answer `pct;cents`. id = price+pct.

### 52. Sale Sticker Dial · `sale-price-calculator-shop`
- **Scene:** item with old price, a target price sticker, a percent dial.
- **Friend:** Piécette is the shopkeeper.
- **Play:** turn the dial (−5 / +5, −1 / +1), type nothing; no sale price is shown until Check.
- **Right / Wrong:** right, the sticker is slapped on. Wrong, the dial's percent is taken off step by step and the result is compared with the target.
- **Harder / 10:** T1 10, 25, 50% | T2 steps of 5% | T3 percents like 15% and 35% on prices such as $48.
- **Build:** mon/sale; G5-MON-2. Price $12-$100; target = price x (100-pct)/100 in whole cents. Answer: pct. id = price+target.

### 53. Budget Shelf · `syllabus-g5-stays-within-budget-after-discount`
- **Scene:** items with discount stickers, a basket, $20 to spend.
- **Friend:** Piécette holds the note.
- **Play:** work out each sale price (type it under the item), then choose the basket closest to $20 without going over.
- **Right / Wrong:** right, the bag is packed. Wrong, the first wrong sale price is shown on a bar, or the basket total over $20 or an item still fits.
- **Harder / 10:** T1 3 items, 10 and 50% | T2 4 items, 20 and 25% | T3 5 items, best set not greedy.
- **Build:** mon/budget; G5-MON-3. Only chosen items need a typed price; prices $4-$24, whole cents after discount. Judge: typed prices right and total = best. Answer `ids;p1,p2`. id = items.

### 54. Basket Swap · `twenty-euro-basket`
- **Scene:** a full basket over the limit; a swap shelf with cheaper partners for each item.
- **Friend:** Piécette wheels the basket.
- **Play:** tap an item, tap its cheaper partner; keep as much as possible: fewest swaps that bring the total to the limit or less.
- **Right / Wrong:** right, the till opens. Wrong, the total adds line by line: still over, or one swap too many.
- **Harder / 10:** T1 one swap, sale prices printed | T2 one or two swaps, percent stickers | T3 two swaps, only one pair works.
- **Build:** mon/budget; G5-MON-3. Limit $20 (T2-3 $15-$30); 4-5 items. Judge: total <= limit and swap count = minimum (any such set). Answer: sorted swapped ids; none = empty is refused by answer null. id = prices+limit.

### 55. Rival Tills · `change-check-till`
- **Scene:** two printed receipts for the same basket side by side.
- **Friend:** Piécette with a red stamp.
- **Play:** tap the line where they differ, then stamp the till that is wrong.
- **Right / Wrong:** right, the bad till gets a cross. Wrong, the tapped line is worked out again.
- **Harder / 10:** T1 quantity x price line | T2 a discount line | T3 both change and total differ (first cause is the line).
- **Build:** mon/change dollars; G5-MON-4. 3-5 lines, one wrong value: added instead of multiplied, discount taken as cents, change miscounted. Answer `line;till`. id = basket+error.

### 56. Receipt Repair · `receipt-error-hunt`
- **Scene:** one long receipt curling out of the printer, with a wrong line.
- **Friend:** Piécette holds the paper.
- **Play:** tap the wrong line and type the right amount.
- **Right / Wrong:** right, the line reprints green. Wrong, the tapped line is recomputed on a scratch slip.
- **Harder / 10:** T1 quantity lines | T2 a percent discount line | T3 weight price (`250 g at $1.20 per 100 g`); total line must also be typed.
- **Build:** mon/receipt; G5-MON-4. 4-6 lines, exactly one wrong; totals follow the printed wrong line (T3 type the new total too). Answer `line;cents[;total]`. id = lines.

---

## Check

### Maths and design fixes applied

| Games | Problem in plan or engine | Fix |
|---|---|---|
| all G2+ | Engine shows `$` and point decimals in French. | `3,45 $`, `45 ¢`. |
| 12, 28, 33, 35, 38, 43, 52, 53, 54 and others | Marker, total, budget meter or sale price would solve the task. | Nothing shown until Check. |
| 1, 2, 4 | Engine builds answers as option lists. | Plain answer strings. |
| 4 | Memory flips are luck. | Only a wrong "same" claim is wrong. |
| 5 | A belt that moves on could punish a slow child. | A missed piece is never wrong; stop button. |
| 7 | Few hand-written piles: under 10 per tier. | Generate more piles. |
| 9 | 6-7 short races per tier. | Generate flag sets. |
| 14 | Three purses could be told apart by coin count. | Equal counts allowed. |
| 22 | A second "fewer coins" attempt breaks the 3-tries shell. | Fewest is a bonus after Check. |
| 24 | Engine shows the answer set; child only picks. | Child also works the remainder. |
| 27-29 | Engine pays with a 100 note in a currency of cents. | Pays with $1 (100¢). |
| 34, 44 | Story shape alone gives the operation. | "How much more" and independent steps included. |
| 41, 56 | Engine error lines could all be wrong or none. | Exactly one wrong line. |
| 45 | Engine estimate has no exact-sum check. | Verdict must match the exact sum. |
| 46, 47 | Engine rounds prices of $1-$6 to whole numbers only. | Wider prices and a stated window. |
| 54 | `twenty-euro-basket` uses dollars. | $20; the id keeps its old name. |

### Can be won by guessing

- 2-3 choices: 11 (find the sign, then type), 14 (two toys), 15 and 2 (several cards), 29 (one in three, three tries; with many-coin bags it needs counting), 36, 55 (choice plus line). 29 is the weakest: if kept strict, require typing the bag total in T3.
- "Keep pressing": 13, 20-23 show nothing until Check.

### Too alike

| Games | How they differ |
|---|---|
| 5, 6 | Hear and catch / label. |
| 7, 8 | Pile to one piece / trays to shelves. |
| 10, 12, 23 | One coin kind / mixed on a path / fewest. |
| 13, 14, 21 | Build freely / choose a purse / fill fixed slots. |
| 20, 22 | A second way / empty bins. |
| 25, 26 | Choose items / add rods. |
| 27, 28, 29, 35 | Hidden amount / ladder hops / choose a bag / count coins on. |
| 30, 31 | Set drums / match threads. |
| 38, 53, 54 | Fill a wallet / price then fill / swap down. |
| 45, 46, 47 | Round each / spot the impossible / place an estimate. |
| 48, 49, 50 | Per item / per 100 g / set a price. |
| 55, 56 | Two tills / one receipt repaired. |

27-29 and 55-56 are closest; if fewer games are wanted, merge 55 into 56 first.

### Age fit

- **K:** picture-only; instructions spoken. Coin Memory with 5 pairs (T3) is the upper edge.
- **G1:** 6 uses written words (T2-3) and 11 reads signs: speaker button, short text.
- **G2:** totals to 100¢ kept; 19 and 23 T3 go above $1 (still within G2.MON.1-2).
- **G3:** 34 and 44 are reading heavy: one short line, speaker.
- **G5:** 53 is the longest task: at most 5 items.

### Catalogue and competency points (report only, nothing changed)

- Currency is inconsistent in the catalogue: G3 uses `$` (French `4,05 $`), G4-G5 use `€` in both languages. These designs use dollars everywhere.
- G2-MON-2 and 3 examples use 20-coins (`20 + 20 + 10`): the coin set has no 20¢. Suggest `25 + 25` and `50 + 10 + 5`.
- G1 coins are unit-less while K-MON-2 and G1-MON-1 say "local coins"; Mintopia money is made up, not real Canadian or US coins.
- G1-MON-2, 6 and their games use `recognises-coins-and-values`; games 15, 16 are about paying.
- G3-MON-6 uses `estimates-total-cost-and-checks-change` though it is about affordability.
- G5-MON-2 and 4 (discounts, receipts) use `compares-offers-by-unit-price`.
- 56 of 56 folders have a catalogue row. No catalogue addition is needed; the design kit asks for none.
