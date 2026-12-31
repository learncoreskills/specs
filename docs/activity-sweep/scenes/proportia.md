# Proportia: scene designs for the 67 games

Draft for the owner (2026-12-31). Same shape as [chartlands.md](chartlands.md), plus a **Build** line per game. Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Proportia is a warm market kitchen where recipes grow and shrink. Loupiot, the soup cook, has orders to fill: more guests, fewer guests, new prices.

| Grade | Place | Where Loupiot is | How the island grows |
|---|---|---|---|
| G3 | Price Tag Lane | behind the first soup cart, pricing jars | stalls, tag strings, a plank footbridge |
| G4 | Ribbon Quay | on the quay, stirring by the ribbon reels | photo-finish pier, tiled wall, a percent press |
| G5 | Great Pot Square | on a ladder over the big pot | converting ferries, sale fronts, a shared kitchen |
| G6 | The Grand Kitchen | head chef at the pass | multiplier ovens, gear conveyor, potion shelf |

No K to G2 games: the catalogue has no RP skills there. Loupiot is the only friend on the island.

## Shared by all games

- **Screen (390x700):** goal card with Loupiot's order and a speaker button at the top, one kitchen counter in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; markers, dials and dividers have minus and plus buttons (big and small step). Dragging is optional. `answer()` is non-null as soon as anything is chosen or typed.
- **Loupiot:** brings the order, stays off the objects, never hints.
- **Right:** the pot bubbles and Loupiot tastes. **Wrong:** Loupiot makes a face (too strong or too thin), the counter shows why, the child tries again.
- **No live readout of the judged quantity.** Jars, markers, levers and dials never show the running total being asked for; it appears after Check.
- **Rounds:** 10 per game, all different, no time limit. Chance never decides right or wrong.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **Notation (stated once):** English `3.45`, `$3.45`, `25%`. French `3,45`, `3,45 $` (amount, no-break space, sign), `25 %`, `12,5 %`. Ratios `6 : 4` in both. Judged strings are language-neutral: dot decimal, no `$`, `%` or unit; `judge()` also turns a comma into a dot.
- **Frame:** `worlds/proportia/` does not exist yet. Copy the Chartlands frame (newer than Chancery), one variant per grade. Add helpers `F.num(x)`, `F.money(x)`, `F.pct(x)` (language aware) and `F.pad()` (number pad: digits, decimal key shown as `,` or `.` but stored as `.`, delete).
- **Art:** pots, ladles, jars, price tags, drawn in SVG with theme tokens.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3). Inside a session, rounds 1 to 3 use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number and variant of the question (`duel:3.45:3.5`). The shell re-rolls a repeated id, so each game only needs far more than 10 possible ids per tier.
- **Answer strings:** one number `3.45`; several fields `a;b`; a list `a,b,c`; card sorting uses `F.sorter` format `card:bin,...`; ratios `a:b`.
- **Numbers:** judge with `Math.abs(x - y) < 1e-9` after parsing, so `0.30`, `.3` and `0,3` all count. Compute in integers (cents, thousandths) to avoid float noise.
- "Engine" is the old `rp` generator family/kind in `shared/world-games/proportia.ts`: a source of ranges only. `index.ts` is deleted.

## Keepsakes: one spice jar per skill

| Skill | Jar | Skill | Jar |
|---|---|---|---|
| G3-RP-1 point in prices and measures | Salt | G5-RP-1 converting forms | Saffron |
| G3-RP-2 decimal digit value | Pepper | G5-RP-2 ordering mixed forms | Cumin |
| G3-RP-3 compare to 2 places | Basil | G5-RP-3 percent of an amount | Cardamom |
| G3-RP-4 decimals on a line | Thyme | G5-RP-4 increase and decrease | Chilli |
| G3-RP-5 round to whole | Parsley | G5-RP-5 what percent | Sesame |
| G3-RP-6 tenths, hundredths | Dill | G5-RP-6 finding the whole | Clove |
| G3-RP-7 half and quarters | Mint | G5-RP-7 ratio notation | Fennel |
| G3-RP-8 add, subtract tenths | Chive | G5-RP-8 sharing in a ratio | Ginger |
| G4-RP-1 compare to 3 places | Paprika | G5-RP-9 scaling | Turmeric |
| G4-RP-2 order on a line | Oregano | G5-RP-10 rates and speed | Nutmeg |
| G4-RP-3 rounding | Bay leaf | G5-RP-11 converting units | Anise |
| G4-RP-4 money and measures | Cinnamon | G6-RP-1 multiplier | Vanilla |
| G4-RP-5 out of 100 | Sage | G6-RP-2 repeated change | Curry |
| G4-RP-6 linking forms | Rosemary | G6-RP-3 reverse percentages | Mustard |
| G6-RP-4 percent error | Coriander | G6-RP-7 constant k | Lemongrass |
| G6-RP-5 1 : n | Juniper | G6-RP-8 inverse proportion | Star anise |
| G6-RP-6 three-part shares | Sumac | G6-RP-9 add or multiply | Tarragon |

---

## G3: Price Tag Lane

### 1. Point Splitter · `point-meaning-sort`
- **Scene:** two price tags or ribbon labels on a cutting board; baskets "Whole units" (square) and "Parts" (triangle).
- **Friend:** Loupiot reads the labels out and hands over the snips.
- **Play:** tap each tag at the gap where the point is to snap it; the pieces shuffle; tap a piece, tap a basket.
- **Right / Wrong:** right, the baskets go to the shelf. Wrong, the tag rejoins and the point glows between the two sides.
- **Harder / 10:** two-digit wholes, cents like 05, the same digits on both sides (`4.40 $` against a `40` distractor).
- **Build:** decimal/pointSort; G3-RP-1. Money `w.cc` or measure `w.d` in m, kg, L. T1 w 1-9 | T2 w 1-20 | T3 w 10-99; cc 05-95, d 1-9. Pieces show their unit word after sorting only. Answer: sorter string `p1:whole,p2:part,p3:whole,p4:part` (card ids are positions, not digits); pieces with identical text are interchangeable. id = both tags.

### 2. Point It Right · `syllabus-g3-reads-decimal-in-price-and-measurement`
- **Scene:** a stall item with a tag showing digits only (`345`), beside 3 one-dollar notes and coins worth 45 cents, or a ruler or jug showing the measure.
- **Friend:** Loupiot's chalk lost its points.
- **Play:** tap a gap between digits to drop the point (tap again to move); zero-tiles can be added in T3.
- **Right / Wrong:** right, the item is bagged. Wrong, the tag's amount is drawn in notes and coins next to the pictured one.
- **Harder / 10:** `305` (3.05, not 30.5), amounts under 1 (`45` with no notes), metres with a ruler.
- **Build:** decimal/point; G3-RP-1. T1 w 1-9, cc 25/50/75 or d 1-9 | T2 w 0-20, cc 05-95 | T3 w 10-99, cc 01-99. Answer: the value `3.45`; `3.450` accepted. id = kind+value+unit.

### 3. Mat Builder · `decimal-place-value-mat`
- **Scene:** a three-column mat (ones squares, tenths rods, hundredths dots) and an order card.
- **Friend:** Loupiot calls the order.
- **Play:** plus and minus add or remove blocks in each column; the number is written only after Check.
- **Right / Wrong:** right, the blocks stack into the pot. Wrong, the columns are read aloud and set against the card's digits.
- **Harder / 10:** T2 zeros (`3.05`); T3 cards in words ("4 tenths and 2 ones") and columns in shuffled order on the card.
- **Build:** decimal/mat, places 2; G3-RP-2. T1 ones 1-5, tenths 1-9, hundredths 0 | T2 0-9 each | T3 same, plus cards like "12 tenths" (= 1.2). Answer: value of the built mat; any block mix with the same value counts (10 rods = 1 square). id = card text.

### 4. Digit Worth Tags · `syllabus-g4-says-value-of-decimal-digits-to-hundredths`
- **Scene:** three jars with numbers, each with one highlighted digit, the same digit in different places (`4.27`, `2.43`, `1.04`).
- **Friend:** Loupiot holds a string of tags.
- **Play:** tap a tag ("4 ones", "4 tenths", "4 hundredths"), tap its jar.
- **Right / Wrong:** right, the lids click. Wrong, the number splits into place blocks and the digit lights in its column.
- **Harder / 10:** T2 zeros beside the digit; T3 tags written as decimals (`0.04`) and a fourth jar with "4 tens".
- **Build:** decimal/value, places 2; G3-RP-2. Digit 1-9; other digits differ from it. T1 `o.t` | T2 `o.th` | T3 `to.th`. Answer: sorter string `tagOnes:jar2,...`. id = digit+three numbers.

### 5. Tenths-First Duel · `decimal-duel`
- **Scene:** two soup recipes in glowing place columns, ones, tenths, hundredths.
- **Friend:** Loupiot wants the bigger measure.
- **Play:** tap columns from the left until the first difference, then tap the crown on the winner (or "same").
- **Right / Wrong:** right, the winner's pot bubbles. Wrong, the columns are compared one by one, stopping at the first unlike pair.
- **Harder / 10:** different lengths (`3.45` / `3.5`), zero traps (`2.07` / `2.7`), ones differ, equal pairs (`1.4` / `1.40`), T3 "which is smaller".
- **Build:** decimal/duel, places 2; G3-RP-3. w 0-9; pair modes: hundredths differ, short against long, `0h` against `h0`, ones differ, equal (T3). Answer: `col;winner` with col in `ones|tenths|hundredths|none` and winner `a|b|eq`; `none;eq` for equal pairs. id = a+b+direction.

### 6. Neighbour Swap · `syllabus-g4-compares-orders-decimals-to-two-places`
- **Scene:** a row of crates with decimals on a market cart; a swap button between each pair.
- **Friend:** Loupiot pulls the cart and counts swaps.
- **Play:** tap a swap button to exchange two neighbours until smallest to largest. The fewest possible swaps earns extra bubbles but is never required.
- **Right / Wrong:** right, the cart rolls. Wrong, the first pair in the wrong order is compared column by column.
- **Harder / 10:** T1 3 crates | T2 4 | T3 5 and "largest first".
- **Build:** decimal/compare, places 2; G3-RP-3 (reused in G3-RP-4). w 0-9; values share a whole and nearby tenths; distinct by value; never start sorted. Answer: list in crate order `3.05,3.4,3.45`. id = starting order+direction.

### 7. Lily Line Hop · `decimal-number-line-jump`
- **Scene:** a pond line from one whole to the next with tenth posts; three lily pads wait on the bank (`2.7`, `2.07`, `2.75`).
- **Friend:** Loupiot's frog ladle wants to hop across.
- **Play:** tap a pad; move the marker with ±0.1 and ±0.01 buttons (a magnifier shows the current tenth cut in ten); tap "place".
- **Right / Wrong:** right, the frog hops in order. Wrong, the line zooms into the tenth and counts hundredths to the right spot.
- **Harder / 10:** T1 tenths only | T2 hundredths, with a zero trap | T3 lines like 14 to 15 and two pads in one tenth.
- **Build:** decimal/line, places 1 (widened to 2); G3-RP-4. base 0-9 (T3 0-20); 3 distinct pads strictly inside. Answer: placed values in pad order `2.7,2.07,2.75`. id = base+sorted pads.

### 8. Round Lock · `syllabus-g4-rounds-decimals-to-nearest-whole-number`
- **Scene:** a pantry vault: target "rounds to 7" over a number with one missing digit (`6.?` or `?.3`).
- **Friend:** Loupiot locked the flour in.
- **Play:** spin the digit wheel (plus and minus). Missing tenths rounds ask "smallest digit that opens" or "biggest"; then Check.
- **Right / Wrong:** right, the door swings. Wrong, a line shows the number you made and which whole it is nearer to; halfway goes up.
- **Harder / 10:** T1 "any digit that opens" | T2 smallest or biggest | T3 missing ones digit (`?.7` rounds to 5, so 4).
- **Build:** decimal/round; G3-RP-5 (also primary in G4-RP-3). Tenths only. whole T1 1-9 | T2 1-30 | T3 1-99. Answer: the digit. "Any": target w accepts 0-4, target w+1 accepts 5-9; smallest/biggest give one digit (0, 4, 5, 9). Missing ones: target minus 1 if tenths ≥ 5, else target. id = pattern+target+question.

### 9. Which Whole Snap · `which-whole-snap`
- **Scene:** a steel ladle ball between two whole-number magnets on a marked line.
- **Friend:** Loupiot flicks the ball along.
- **Play:** tap the magnet that is closer.
- **Right / Wrong:** right, clunk. Wrong, the tenths to each side are counted.
- **Harder / 10:** first rounds never `.5`; later rounds include `.5` with a sign "exactly halfway jumps up"; T3 the line has no tenth marks.
- **Build:** decimal/snap; G3-RP-5. whole T1 0-9 | T2 0-30 | T3 0-99; tenths 1-9. Answer: the chosen whole `7`. id = value.

### 10. Fraction Meter · `fraction-to-decimal-match`
- **Scene:** a fraction card (`7/100`), an empty hundred-square tray and a meter with three decimal labels.
- **Friend:** Loupiot sets the portion.
- **Play:** "+1 row" and "+1 square" fill the tray (minus too); then tap the meter label.
- **Right / Wrong:** right, the needle settles. Wrong, the tray is read as rows (tenths) and squares (hundredths).
- **Harder / 10:** tenths fractions (`3/10` = 3 rows), `0.07` against `0.7` labels, T3 up to 99.
- **Build:** fdp/fracDec, den 100 (tenths too); G3-RP-6. T1 n/10 n 1-9, n/100 n 1-9 | T2 n/100 1-49 | T3 1-99. Distractors n/10, n/1000-style shifts, digits swapped. Answer: `shadedSquares;decimal`, e.g. `7;0.07`. id = fraction.

### 11. Dial the Decimal · `syllabus-g4-tenths-hundredths-as-decimals-number-line`
- **Scene:** a kitchen scale with three digit wheels `0.00` under a sign with a fraction.
- **Friend:** Loupiot reads the sign.
- **Play:** plus and minus on each wheel.
- **Right / Wrong:** right, the scale dings. Wrong, the dialled amount and the fraction are drawn on one line from 0 to 1 (or 2).
- **Harder / 10:** T2 `40/100`; T3 fractions over 1 (`13/10`, `205/100`).
- **Build:** fdp/fracDec; G3-RP-6. den 10 or 100. T1 n 1-9 | T2 1-99 | T3 1-299 (den 100) or 1-29 (den 10). Answer: value `1.3`; `1.30` accepted. id = fraction.

### 12. Fold and Read · `half-quarter-decimal-cards`
- **Scene:** tablecloths (square, long, round) with fold lines, some parts stained with soup; whole cloths may sit beside.
- **Friend:** Loupiot folds them on the counter.
- **Play:** tap "fold" to see the creases, tap the stained parts to count them, then tap a decimal card.
- **Right / Wrong:** right, the cloth folds itself away. Wrong, it opens to halves and quarters and each quarter is counted as 0.25.
- **Harder / 10:** T1 one cloth: 0.5, 0.25, 0.75 | T2 eighths shaded in pairs, quarters in any position | T3 whole cloths plus a part (1.25, 2.5, 1.75).
- **Build:** fdp/bench (widened); G3-RP-7. Wholes 0 | 0-1 | 1-3; part .25/.5/.75. Cards: answer plus 3 near (0.2, 0.4, 2.5 style). Variety: 3 shapes, piece positions, orientation. Answer: the card value `1.25`. id = shape+whole+shaded positions.

### 13. Quarter Jar · `quarter-coin-decimals`
- **Scene:** a price tag above an empty jar; a saucer of quarters (25 cents), from T2 also half dollars and dollar coins.
- **Friend:** Loupiot rattles the jar.
- **Play:** tap a coin to drop it in, tap a coin in the jar to take it out. No total until Check.
- **Right / Wrong:** right, the lid screws on. Wrong, the coins stack in fours, each stack one dollar, and the total is counted.
- **Harder / 10:** T1 to $1.00 | T2 to $3.75 | T3 to $5.75 with "use exactly N coins".
- **Build:** fdp/bench, money (widened); G3-RP-7. Price = k × 0.25, k 1-4 | 2-15 | 5-23. T3 N is any reachable coin count. Answer: `total;coins`; any mix with the right total (and N when asked). id = price+N+coins offered.

### 14. Plank Bridge · `syllabus-g4-add-subtract-decimals-two-places`
- **Scene:** a stream with a gap labelled 1.2 m, one plank already laid, a pile of labelled planks (drawn to scale only after Check).
- **Friend:** Loupiot waits with the soup pot to cross.
- **Play:** tap planks to lay or lift them.
- **Right / Wrong:** right, Loupiot crosses. Wrong, the planks are laid to scale, short or overhanging by the difference.
- **Harder / 10:** T1 one missing plank | T2 two planks | T3 two planks laid too long: tap the pile plank equal to the piece to saw off, then the planks.
- **Build:** decimal/add, places 1; G3-RP-8 (also primary in G4-RP-4). Gap T1 0.5-2.0 | T2 1.0-9.9 | T3 2.0-30.0 m; pile of 5-6 distinct planks with at least one solution and near misses (e.g. digit slips). Answer: list of chosen planks `0.5,0.3`; any subset with the right sum counts. id = gap+laid+pile.

### 15. Tape Stretch · `tenths-tape-measure`
- **Scene:** a tailor's tape in tenths for apron strings; only whole numbers are written; a jump card ("+0.4 then +0.3").
- **Friend:** Loupiot's apron needs longer or shorter strings.
- **Play:** ±1 and ±0.1 buttons move the marker; type where it lands, or leave it there and Check.
- **Right / Wrong:** right, the apron ties. Wrong, each jump is replayed as arcs of tenths.
- **Harder / 10:** T1 one jump, below 2 | T2 two jumps, crossing a whole | T3 mixed plus and minus below 20, and "how far from 1.6 to 2.3?".
- **Build:** decimal/add, places 1, measure; G3-RP-8. Start 0.1-1.9 | 0.1-9.9 | 1.0-19.9; jumps 0.1-0.9 | 0.2-1.9 | 0.5-4.9; never below 0. Answer: marker value (a typed value overrides); for "how far", the difference. id = start+jumps.

---

## G4: Ribbon Quay

### 16. Digit Dealer · `decimal-duel-cards`
- **Scene:** Loupiot's card shows `3.45`; you have four digit cards and slots `_._ _ _` over a fixed point.
- **Friend:** Loupiot deals and waits.
- **Play:** tap a card then a slot (tap a slot to take it back).
- **Right / Wrong:** right, your dish wins the ribbon. Wrong, both numbers line up in place columns and the first difference is ringed.
- **Harder / 10:** T1 "beat it" | T2 "beat it by as little as you can" | T3 also "get under it, as close as you can".
- **Build:** decimal/duel, places 3; G4-RP-1. Target T1 2 places | T2-T3 3 places; 4 cards 0-9 (repeats allowed); deal so at least one arrangement wins and one does not. Empty trailing slots allowed (read as 0). Answer: the built number `3.504`. "Beat it": any arrangement greater; closest modes: the best over all arrangements (compute by brute force). id = target+cards+mode.

### 17. Photo Finish Fix · `syllabus-g5-compares-orders-decimals-three-places`
- **Scene:** a soup-carrier race board, fastest (smallest time) on top; one runner is out of place.
- **Friend:** Loupiot holds the finish ribbon.
- **Play:** tap the runner, then tap the gap where it belongs; a move can be redone.
- **Right / Wrong:** right, medals drop. Wrong, times are padded with zeros and compared place by place.
- **Harder / 10:** T1 4 runners, 2 places | T2 5 runners mixed lengths (`9.5`, `9.45`, `9.405`) | T3 6 runners, "longest first" for a jumping contest.
- **Build:** decimal/order, places 3; G4-RP-1. Times w 7-15; distinct values; exactly one element moved from sorted order. Answer: full list top to bottom; any move giving the sorted list counts (adjacent swaps have two). id = shown list.

### 18. Between Hunt · `decimal-between-hunt`
- **Scene:** a fish crate bobbing between two buoys (`0.4` and `0.5`) and a number dial.
- **Friend:** Loupiot wants that crate for chowder.
- **Play:** type any number on the pad; a hook drops there.
- **Right / Wrong:** right, the crate comes up. Wrong, both buoys and your number appear on a zoomed line, padded to the same places.
- **Harder / 10:** T1 buoys in tenths | T2 hundredths | T3 across a whole (`2.99` and `3`), and "the biggest with 3 places".
- **Build:** decimal/between, places 3; G4-RP-2. lo = k × step, step 0.1 | 0.01 | 0.01, k 1-80 (T3 also up to 9.99); hi = lo + step. Max 3 places typed. Answer: the number; any value strictly between counts (the "biggest" rounds: hi − 0.001 only). id = lo+hi+mode.

### 19. Zoom Lens Labels · `decimal-number-line-pins`
- **Scene:** a long ribbon measured on the quay, three unnamed pins, three name tags.
- **Friend:** Loupiot polishes the lens.
- **Play:** "zoom" and "zoom out" buttons step the lens from tenths to hundredths to thousandths around a tapped pin; tap a tag, tap a pin.
- **Right / Wrong:** right, the pins flutter flags. Wrong, the lens opens on the pin and counts its ticks.
- **Harder / 10:** T1 pins in tenths and hundredths | T2 `0.405, 0.45, 0.5` families | T3 all within one hundredth of each other, plus a spare tag.
- **Build:** decimal/line, places 2 (widened to 3); G4-RP-2. base 0-9; offsets from the same digits (4, 05, 5) so lengths mislead; pins distinct. Answer: labels in pin order, left to right `0.405,0.45,0.5`. id = sorted pins+spare.

### 20. Tag Inspector · `round-the-price-tag`
- **Scene:** a shelf of five price tags, each with a sloppy robot's whole-dollar sticker.
- **Friend:** Loupiot checks the robot's work.
- **Play:** tap a wrong sticker and fix it with plus and minus; leave the right ones.
- **Right / Wrong:** right, the shelf opens. Wrong, the tag that fails is shown between its two dollars with the halfway mark.
- **Harder / 10:** T1 tenths, 1-2 wrong | T2 cents (`6.48`, `6.50`) | T3 `9.95`, `0.49`, 0 to 3 wrong.
- **Build:** decimal/round, money; G4-RP-3. Price T1 1-9 | T2 1-30 | T3 0-99 with cents. Wrong stickers are floor, ceil or off by one. Answer: five stickers as a list `6,7,3,9,1` (half rounds up). id = five prices.

### 21. Ribbon Cutter · `measure-sum-lab`
- **Scene:** ribbon reels with lengths (cut) or two priced ribbons (join), scissors and a blank tag.
- **Friend:** Loupiot ties lids with ribbon.
- **Play:** tap "cut" or "join" to see the job drawn, then type the resulting length or price.
- **Right / Wrong:** right, a bow appears. Wrong, the numbers stack with points aligned and zeros filled in.
- **Harder / 10:** T1 same number of places | T2 `3.4 − 1.85` | T3 three pieces, or change from a note.
- **Build:** decimal/add, places 2, measure and money; G4-RP-4. T1 0.10-9.99 | T2 0.10-30.00 mixed lengths | T3 up to 99.99; results ≥ 0.01. Answer: the number `1.55`. id = operation+operands.

### 22. Grid Slider · `hundred-grid-painter`
- **Scene:** a tray of 100 dumplings and a steam strip with a percent.
- **Friend:** Loupiot says how much of the tray to steam.
- **Play:** ±10 and ±1 buttons (or the slider) paint squares; then type "__ out of 100".
- **Right / Wrong:** right, the painted dumplings puff. Wrong, the painted part is counted as rows of ten plus singles.
- **Harder / 10:** T1 tens and fives | T2 any percent | T3 "leave 35% unpainted".
- **Build:** percent/squares; G4-RP-5 (reused in G4-RP-6). p from 5-95 step 5 | 1-99 | 1-99 inverted. Answer: `painted;typed`, both equal to the target count. id = p+mode.

### 23. Percent Levers · `syllabus-g4-understands-percentage-as-out-of-100`
- **Scene:** a soup press holds a big amount; three levers 50%, 10%, 1% with pull counters; a target bowl.
- **Friend:** Loupiot needs exactly that much.
- **Play:** plus and minus set pulls on each lever; the output stays hidden until Check.
- **Right / Wrong:** right, the bowl fills to the line. Wrong, the amount splits into 100 equal cups and each lever lifts its share.
- **Harder / 10:** T1 levers 50% and 10% | T2 all three on hundreds | T3 targets like 49% (50% then take back 1%).
- **Build:** percent/paint (replaced by the plan's action); G4-RP-5. Amount 100 to 900 in hundreds (T3 also 1000-2000); percent p T1 multiples of 10 | T2 1-99 | T3 near 50 or 100. Lever counts may go negative in T3. Answer: `f;t;o`; any counts with 50f + 10t + o = p. id = amount+p.

### 24. Mosaic Tally · `syllabus-g5-understands-percent-out-of-100`
- **Scene:** a 10 by 10 tiled stall wall in three or four patterned colours, a label per colour.
- **Friend:** Loupiot tiled it and forgot the recipe.
- **Play:** tap tiles to mark them counted (optional), type the percent on each label.
- **Right / Wrong:** right, the wall shines. Wrong, that colour's tiles slide into rows of ten.
- **Harder / 10:** T1 2-3 colours in blocks | T2 scattered runs | T3 one label says "not blue".
- **Build:** percent/meaning; G4-RP-5. Counts ≥ 3 each, sum 100; T1 multiples of 5 | T2-T3 any. Answer: list in label order `37,25,38`. id = counts+layout.

### 25. Odd Form Out · `benchmark-percent-line`
- **Scene:** four jar labels, three naming the same amount of broth.
- **Friend:** Loupiot smells a wrong jar.
- **Play:** tap the odd one, then drag or plus-minus a fill line on a 100-mark jar to show the odd one's value in percent.
- **Right / Wrong:** right, the odd jar is relabelled. Wrong, all four are poured into equal jars side by side.
- **Harder / 10:** T1 1/2, 1/4, 3/4 | T2 fifths, tenths | T3 hundredths, near traps (`0.2`/`20%`/`1/5`/`1/2`).
- **Build:** fdp/line (replaced); G4-RP-6. Amounts from 1/2, 1/4, 3/4, k/5, k/10, n/100; three distinct forms among fraction, decimal, percent, n/100; odd differs in value. Fill step 5 (T3 1). Answer: `oddText;percent`. id = four labels sorted.

### 26. Amount Family · `percent-fraction-decimal-match`
- **Scene:** a family shelf: one amount given, two empty frames (the other two forms) and a heap of tiles.
- **Friend:** Loupiot wants the family dining together.
- **Play:** tap a tile, tap a frame.
- **Right / Wrong:** right, the three hug the pot. Wrong, hundred squares for each placed tile show which one differs.
- **Harder / 10:** T1 halves, quarters, fifths, tenths | T2 given form is decimal or percent | T3 hundredths, plus an n/100 frame.
- **Build:** fdp/match; G4-RP-6. Same amounts as 25; 6 tiles with traps (`0.7`/`7%`, `1/4`/`1.4`). Answer: sorter string `frameFrac:tileId,framePct:tileId` judged by value and form; any equivalent fraction tile counts. id = amount+given form.

---

## G5: Great Pot Square

### 27. Domino Chain · `fdp-card-match`
- **Scene:** recipe dominoes with two forms of different amounts; the first is fixed on the table.
- **Friend:** Loupiot lays the first one.
- **Play:** tap the next domino; "turn" flips it; tap the last one to take it back.
- **Right / Wrong:** right, the chain topples. Wrong, the unequal join opens as two filled squares.
- **Harder / 10:** T1 4 dominoes, halves, fifths, tenths | T2 20ths, 25ths | T3 eighths, 6 dominoes.
- **Build:** fdp/match; G5-RP-1. ROWS table: 2, 4, 5, 10, 20, 8, 25 denominators; all amounts in one chain distinct, so the order is unique. Answer: list of domino ids with orientation `d2a,d4b,d3a`; judge by checking every join is equal in value. id = amounts in order+first form.

### 28. Divide Cranks · `fraction-to-decimal-machine`
- **Scene:** a crank mill: top number in the hopper, bottom on the wheel, a paper strip for digits.
- **Friend:** Loupiot grinds with you.
- **Play:** each step, choose the next quotient digit with plus and minus and turn the crank; the machine shows the new remainder. Then type the percent.
- **Right / Wrong:** right, flour pours out. Wrong, the step shows digit × bottom against the remainder.
- **Harder / 10:** T1 halves, quarters, fifths, tenths | T2 20ths, 25ths | T3 eighths and tops over the bottom (`9/8`).
- **Build:** fdp/machine, to dec; G5-RP-1. Bottoms 2,4,5,10 | 20,25 | 8,40; top 1 to bottom−1 (T3 to 2×bottom), terminating only. Answer: `decimal;percent` `0.125;12.5`. id = fraction.

### 29. Form Ferry · `syllabus-g5-converts-fluently-fractions-decimals-percentages`
- **Scene:** three islets, Fraction, Decimal, Percent, and a ferry carrying a value card.
- **Friend:** Loupiot captains the ferry.
- **Play:** tap ferries labelled "divide top by bottom", "× 100", "÷ 100", "write over 100"; one decoy each round ("× 10", "swap top and bottom"). Then confirm the arriving value on the pad.
- **Right / Wrong:** right, cargo is unloaded. Wrong, the value card shows what that ferry really did.
- **Harder / 10:** T1 one hop | T2 two hops | T3 two hops with eighths or values over 100%.
- **Build:** fdp/machine (converting both ways); G5-RP-1. Values from ROWS plus 6/5, 3/2, 7/4 (T3); start and goal forms: 6 pairs. Answer: `route;value` e.g. `div,x100;12.5`; any route ending in the goal form with the right value counts; fraction goal accepts any equivalent. id = start+goal.

### 30. Half or Not · `closest-to-half-sorter`
- **Scene:** ingredient cards in mixed forms and three pots: below half (▲ down), exactly half (●), above half (▲ up).
- **Friend:** Loupiot keeps the middle pot.
- **Play:** tap a card, tap a gate; 6 cards a round.
- **Right / Wrong:** right, the pots simmer. Wrong, that card becomes a filled strip beside a half strip.
- **Harder / 10:** T1 clear cases | T2 `0.48`, `11/20`, `45%` | T3 `3/7`, `0.505`, `49.5%`, `13/25`.
- **Build:** fdp/half; G5-RP-2. Cards from forms of n/100 (and 3/7, 4/9, 5/11 in T3); each round has at least one per gate. Answer: sorter string `c0:below,c1:half,...`. id = sorted card texts.

### 31. Ranking Ladder · `fdp-ranking-ladder`
- **Scene:** climbers with flags (`3/5`, `0.58`, `61%`) under a kitchen ladder.
- **Friend:** Loupiot steadies the ladder.
- **Play:** tap a climber, tap a rung; smallest at the bottom.
- **Right / Wrong:** right, the top climber reaches the jar. Wrong, all flags turn into percents and the first unsorted pair sways.
- **Harder / 10:** T1 3 climbers | T2 4, gaps of 1-3 percent | T3 5 with eighths and over 100%.
- **Build:** fdp/order; G5-RP-2. Values T1 0.20-0.95 step 0.05 | 0.01 steps | add eighths, 1.05-1.25; distinct values, mixed forms. Answer: labels bottom to top; no ties. id = sorted labels.

### 32. Percent Blocks · `percent-by-building-blocks`
- **Scene:** a stack of 80 noodle bundles, a 10% block, a 5% block and (T3) a 1% crumb, each unlabelled for value.
- **Friend:** Loupiot orders 15%.
- **Play:** plus and minus blocks onto the plate, then type what the plate holds.
- **Right / Wrong:** right, noodles drop into the pot. Wrong, the whole is cut into ten and each block filled with its number.
- **Harder / 10:** T1 multiples of 10% | T2 with 5% | T3 with 1%, or 50% block for 65%.
- **Build:** percent/blocks; G5-RP-3. base 40,60,80,120,200 (T3 also 300,500); p 10-60 | 15-85 step 5 | 1-99; keep the total an integer. Answer: `percentBuilt;total`; any block mix adding to p counts. id = p+base.

### 33. Guess Then Gauge · `syllabus-g5-finds-any-percentage-of-quantity`
- **Scene:** a tall pot with marks only at 0, half and full (the whole amount written at the top).
- **Friend:** Loupiot asks for 48% of 200 ml by eye.
- **Play:** ±big and ±small buttons move the ladle mark to your estimate; Check reveals the exact gauge.
- **Right / Wrong:** within 5% of the whole is right, and the exact value is shown. Outside, the gauge marks 10% steps and 50% so the estimate can be rebuilt.
- **Harder / 10:** T1 near 10, 25, 50 | T2 any like 48%, 19% | T3 awkward wholes (360, 850) and over 100% on a double pot.
- **Build:** percent/of (estimation); G5-RP-3. p 10/25/50/75 | 1-99 | 1-150; base from 40-500 multiples of 10 | 40-900. Marker steps base/50, starts at 0. Answer: marker amount; accept |x − p·base/100| ≤ 0.05·base. id = p+base.

### 34. Sale Sign Puzzle · `sale-sign-puzzle`
- **Scene:** a shop sign with four slots: was, percent off, you save, now; two are filled.
- **Friend:** Loupiot's chalk smudged.
- **Play:** tap a gap, type its number (tiles also offered).
- **Right / Wrong:** right, the sign swings. Wrong, a price bar shows saved plus now making the old price.
- **Harder / 10:** T1 was and percent given | T2 save or now given | T3 work back to "was".
- **Build:** percent/sale; G5-RP-4. was 20,40,60,80,100,120,200,240; p 10,20,25,50 | 5-40 step 5 | 5-75 step 5; saved and now integers. Six possible given pairs. Answer: the two gaps in sign order `30;90`. id = was+p+given pair.

### 35. Grow or Shrink Garden · `syllabus-g5-calculates-percentage-increase-decrease`
- **Scene:** a kitchen herb pot, its height, and a weather card "+20% this week" or "−25%".
- **Friend:** Loupiot waters and waits.
- **Play:** type the new height, then press Check to watch it change.
- **Right / Wrong:** right, leaves unfold. Wrong, the old height is cut into parts and the change is added or removed.
- **Harder / 10:** T1 increases of 10, 25, 50 | T2 both directions | T3 "by how much did it grow?" and a given new height asking for the percent.
- **Build:** percent/change; G5-RP-4. height 20,40,60,80,100,120,200 cm; p 10,20,25,50 | 5-40 | 5-75; integer results. One change per question. Answer: the number. id = height+p+direction+question.

### 36. Score Showdown · `test-score-percent-cards`
- **Scene:** two cooks' tasting scores ("18 of 24", "30 of 50") on two plates.
- **Friend:** Loupiot judges with a hidden crown.
- **Play:** type each percent, then crown the better one (or "tie").
- **Right / Wrong:** right, the crown lands. Wrong, both scores are drawn as bars of the same length cut to 100.
- **Harder / 10:** T1 out of 10, 20, 50 | T2 out of 24, 40, 25 | T3 bigger raw score loses, or ties.
- **Build:** percent/whatPct; G5-RP-5. p in 5-95 with part = p·total/100 integer; totals 10,20,50 | 24,25,40 | 60,80,120,200. Answer: `p1;p2;winner` with winner `a|b|eq`. id = both fractions.

### 37. Wedge Winder · `what-percent-spinner`
- **Scene:** a round pie cut in 48 (or 20, 40 ...) slices, a handle, a blank dial.
- **Friend:** Loupiot orders 12 slices.
- **Play:** ±1 and ±5 buttons wind the wedge over the ordered slices; type its percent; the dial stays blank until Check.
- **Right / Wrong:** right, the slices are served. Wrong, the pie is grouped into equal chunks (quarters, tenths) and counted.
- **Harder / 10:** T1 quarters and halves | T2 fifths, tenths, 20ths | T3 eighths (12.5%) and "the rest, not eaten".
- **Build:** percent/whatPct; G5-RP-5. total 4-40 multiple of 4 | 20,25,40,50,60 | 8,16,40,48,80; p integer or .5. Answer: `slices;percent`. id = slices+total+mode.

### 38. Case Bar · `percent-detective`
- **Scene:** a case file "45 is 30% of the pot" and a long bread bar over an unknown total.
- **Friend:** Loupiot wears a detective's colander.
- **Play:** choose the slice size (10% or 5%), plus and minus fill slices up to the clue percent, type one slice's value, then the whole.
- **Right / Wrong:** right, the case closes. Wrong, the clue amount is shared over its slices and one slice is copied to 100%.
- **Harder / 10:** T1 10, 20, 50% | T2 30, 40, 75% | T3 5, 15, 35, 45%.
- **Build:** percent/whole; G5-RP-6. whole 20,40,50,60,80,100,120,150,200,240,300; p by tier; part and slice value integers. 12% dropped. Answer: `slice;whole`, where slice must match the chosen size; either size that fits counts. id = p+whole.

### 39. Who Marked It Down? · `reverse-the-sale`
- **Scene:** a sale pot "now $48, 20% off" and three shopkeepers each claiming an old price.
- **Friend:** Loupiot wants the honest one.
- **Play:** tap a claim, type how much 20% of it is, press "run it" to see claim minus your discount; change claim freely; then pick the honest keeper.
- **Right / Wrong:** right, the honest keeper bows. Wrong, the chosen claim runs through the discount and misses the sale price.
- **Harder / 10:** T1 10, 25, 50% | T2 20, 30, 40% | T3 claims include "now + 20%".
- **Build:** percent/reverse; G5-RP-6. old 20,40,50,60,80,100,120,150,200; wrong claims include now+p and now×(1+p/100) rounded, all distinct. Answer: `claim;discountOfThatClaim` (correct old price only). id = old+p.

### 40. Twin Towers · `ratio-tower-match`
- **Scene:** a tower of 6 dotted red and 4 striped blue jars on display, an empty shelf.
- **Friend:** Loupiot wants a second tower of another size.
- **Play:** plus and minus jars of each colour; then set the ratio card `_ : _` in the asked order.
- **Right / Wrong:** right, the towers bow. Wrong, both towers split into equal groups.
- **Harder / 10:** T1 build double | T2 smaller tower, order "blue : red" | T3 three colours.
- **Build:** ratio/write; G5-RP-7. base a:b from coprime 1-6 times g 1-3; offered size differs from shown; shelf max 24. Answer: `r,b;x:y`. Any tower that is a different multiple, any equivalent ratio card in the right order. id = shown tower+colour order.

### 41. Shrink Ray · `ratio-simplify-race`
- **Scene:** two or three glass jars with counts (`12 : 8`) and a ray with a divisor dial.
- **Friend:** Loupiot aims the ray.
- **Play:** choose a divisor 2-12, fire; "undo" restores; press Check when it cannot shrink more.
- **Right / Wrong:** right, the tiny jars chime. Wrong, a remaining common group is ringed in every jar.
- **Harder / 10:** T1 two parts, one firing | T2 bigger factors | T3 three parts.
- **Build:** ratio/simplify; G5-RP-7. coprime parts 1-9 times g 2-6 | 4-12 | 2-12; a divisor that does not divide all parts fizzles. Answer: `2:3` or `2:3:5` (current jars). id = starting ratio.

### 42. Share the Prize · `share-the-prize-ratio`
- **Scene:** a pile of soup-fair coins and two bags marked 3 and 1.
- **Friend:** Loupiot deals a round when you tap.
- **Play:** "deal one round" and "take back"; when the pile is gone, type each bag's total.
- **Right / Wrong:** right, the bags are tied. Wrong, the rounds lay out as rows of 3 + 1.
- **Harder / 10:** T1 pile ≤ 24 | T2 ≤ 60, deals of 2 coins per part allowed | T3 ≤ 160: predict the number of rounds first, no animation until Check.
- **Build:** ratio/share, money; G5-RP-8. a:b from 1:1, 2:1, 3:1, 1:3, 2:3, 3:2, 4:1, 3:5; k 2-6 | 4-10 | 10-20; pile (a+b)k. Answer: `first;second` (T3 `rounds;first;second`). id = ratio+pile.

### 43. Share Splitter · `syllabus-g5-understands-ratio-shares-quantity`
- **Scene:** one long loaf with a length or weight, a knife divider, two plates with guest cards.
- **Friend:** Loupiot sharpens the knife.
- **Play:** move the divider with ± big and small buttons (no share readout); Check.
- **Right / Wrong:** right, both plates are served. Wrong, the loaf is marked into a+b equal pieces.
- **Harder / 10:** T1 ticks at every part | T2 ticks in units only | T3 no ticks: type the two shares.
- **Build:** ratio/share; G5-RP-8. Same ratios plus 4:3, 5:2, 7:3; total (a+b)k, k 2-6 | 5-12 | 10-40 (g or cm ×10 in T3). Answer: `first;second`. id = ratio+total+unit.

### 44. Recipe Mixer · `recipe-ratio-mixer`
- **Scene:** a recipe card for 3 bowls with two or three ingredients, a guest table for 7, a big pot.
- **Friend:** Loupiot counts the guests.
- **Play:** plus and minus jars of each ingredient into the pot.
- **Right / Wrong:** right, seven bowls fill evenly. Wrong, the amount for one bowl is shown, then copied per guest.
- **Harder / 10:** T1 2 ingredients, double or triple | T2 any new servings | T3 3 ingredients, fewer servings.
- **Build:** ratio/recipe; G5-RP-9. servings a 2-6, b ≠ a, 1-12; per-serving unit 1-4 | 1-6 | 2-9 (stepper step = 1, T3 step 5 with units ×5). Answer: list per ingredient `14,7,21`. id = a+b+units.

### 45. Missing Cells · `syllabus-g5-solves-simple-scaling-problems`
- **Scene:** a price board table: jars and cost, with blanks, and a "1 jar" column that starts empty.
- **Friend:** Loupiot wipes the board.
- **Play:** tap a blank cell and type; the "1 jar" cell is judged too when asked.
- **Right / Wrong:** right, the board is chalked. Wrong, the known pair is split into single jars.
- **Harder / 10:** T1 one blank plus unit price | T2 two blanks, one is a quantity | T3 unit price in cents (0.75), no "1 jar" column.
- **Build:** ratio/scale; G5-RP-9. known a 2-6, unit 2-6 | 2-9 | 0.25-9.75 step 0.25; other quantities 1-12 distinct. Answer: blanks left to right `4;28`. id = table.

### 46. Speed Race · `speed-and-rate-race`
- **Scene:** a soup delivery cart on a road: "150 km in 3 h", a speedometer and a distance flag.
- **Friend:** Loupiot rides along with the pot.
- **Play:** set the speed with ±1 and ±10, then place the flag for 5 h the same way.
- **Right / Wrong:** right, hot soup arrives. Wrong, the road is cut into one-hour stretches.
- **Harder / 10:** T1 speed only, then 1 more hour | T2 any later time | T3 "how long to go 280 km?" and m/min for walkers.
- **Build:** ratio/rate, speed; G5-RP-10. rate 10-60 | 15-90 | 25-120 (multiples of 5 above 50); t 2-8; t2 t+1 to t+4. Answer: `speed;distance` or `speed;hours`. id = rate+t+t2+question.

### 47. Grocery Rates · `unit-rate-grocery`
- **Scene:** two packs of the same food on a shelf with different weights and prices.
- **Friend:** Loupiot holds the basket.
- **Play:** type the price of 1 kg for each pack, then tap the better buy (or "same").
- **Right / Wrong:** right, the pack drops in the basket. Wrong, each pack is cut into 1 kg slices with its price.
- **Harder / 10:** T1 whole dollars | T2 halves of a dollar, bigger pack sometimes dearer | T3 price per 100 g, ties possible.
- **Build:** ratio/rate, grocery; G5-RP-10. kg 2-6 (distinct), unit 2-9 | 1.50-9.50 step 0.50 | 0.20-2.00 per 100 g (packs 200-800 g). Answer: `u1;u2;best` with best `a|b|eq` (cheaper per unit). id = both packs.

### 48. Conversion Chain · `conversion-chain-builder`
- **Scene:** a value card (`72 km/h`), a goal unit, an empty rail and links "× 1000", "÷ 3600", "× 100", "÷ 60" ...
- **Friend:** Loupiot threads the sausages, link by link.
- **Play:** tap links to add to the rail (tap to remove), then type the result.
- **Right / Wrong:** right, the value rolls through. Wrong, the value travels and shows its unit after each link.
- **Harder / 10:** T1 one link (m to cm) | T2 two links (h to s, km to cm) | T3 km/h and m/s both ways.
- **Build:** ratio/convert, chain; G5-RP-11. T1 m,cm,km,g,kg,L,mL, value 2-60 | T2 two-step pairs | T3 km/h in 18,36,54,72,90,108,144 and m/s 5-40 reversed. Answer: `links;value` as `x1000,d3600;20`; any order or merged link with the same overall factor counts. id = from+to+value.

### 49. Unit Seesaw · `unit-conversion-ratio-puzzle`
- **Scene:** a balance with "250 cm" on one side, an empty pan with its unit, and a ratio strip "1 m = 100 cm".
- **Friend:** Loupiot reads the pan.
- **Play:** pick a weight-card amount by typing it on the pad, place it.
- **Right / Wrong:** right, the pans level. Wrong, they tilt toward the larger amount and a double number line lines up both units.
- **Harder / 10:** T1 big to small (3 m = 300 cm) | T2 small to big with decimals (250 cm = 2.5 m) | T3 to km and kg (3500 m, 750 g), min and h.
- **Build:** ratio/convert; G5-RP-11. factors 100, 1000, 60; T1 n 2-9 | T2 n×0.25 up to 25 | T3 results with ≤ 3 decimals (250 m = 0.25 km; min in multiples of 15). Answer: the number. id = amount+units.

---

## G6: The Grand Kitchen

### 50. Multiplier Machine · `multiplier-machine`
- **Scene:** an oven with an input tray (40), an output window showing the target (52) and a multiplier dial.
- **Friend:** Loupiot feeds the oven.
- **Play:** turn the dial with ±0.1 and ±0.05; Check bakes.
- **Right / Wrong:** right, out comes 52. Wrong, your result comes out beside the target, with the input cut in percents.
- **Harder / 10:** T1 rises to ×2 | T2 cuts and rises | T3 ×1.15, ×0.65, over ×2.
- **Build:** multiplier/apply; G6-RP-1. base 20,40,60,80,100,200; percent 110,120,150,200 | 105,115,125,130,175, 60-90 | 5-95 step 5 and 205-300; integer output. Dial 0.05-3.00, starts at 1. Answer: multiplier `1.3`. id = base+target.

### 51. Stamp the Sign · `percent-to-multiplier-match`
- **Scene:** three shop signs ("15% off", "130% of the price", "a fifth more") and four stamps.
- **Friend:** Loupiot inks the stamps.
- **Play:** tap a stamp, tap a sign.
- **Right / Wrong:** right, the shops open. Wrong, a price of 100 goes through stamp and sign side by side.
- **Harder / 10:** T1 rises and cuts of 10-50 | T2 `×1.05` against `×1.5`, `×0.2` as "80% off" | T3 "pays 85%", "double", "5% more".
- **Build:** multiplier/match; G6-RP-1. p from 5,10,15,20,25,30,40,50,75,80, both directions, also 100-150 "of the price"; three distinct values plus one trap stamp. Answer: sorter-style `sign0:1.15,...` judged by value. id = sorted signs.

### 52. Link the Changes · `chain-the-change`
- **Scene:** a start price, a target price and a tray of sausage links with multipliers.
- **Friend:** Loupiot ties the knots.
- **Play:** tap two links into the chain (tap to remove).
- **Right / Wrong:** right, the price rolls down the chain to the target. Wrong, the price after each link is written.
- **Harder / 10:** T1 two rises | T2 rise and cut | T3 links written as "+10%", two pairs look close (×1.2×0.8 is not ×1).
- **Build:** multiplier/chain; G6-RP-2. start 100,200,400,500,1000; factors 1.1,1.2,1.25,1.5,0.8,0.9,0.75,0.5 (two copies may appear); 5 links offered; target integer. Answer: `f1,f2`; either order, any offered pair with the right product. id = start+target+links.

### 53. Hill Ride Home · `why-not-back-to-start`
- **Scene:** a delivery cart on a hill with a start flag; a climb "+25%" and a fall dial.
- **Friend:** Loupiot holds on in the cart.
- **Play:** tap above, at, or below start for the given fall; in "bring it home" rounds, turn the dial to the fall that returns exactly.
- **Right / Wrong:** right, the cart stops at its door. Wrong, a price of 100 rides both legs and each step's base is shown.
- **Harder / 10:** T1 predict (+10 then −10) | T2 predict mixed pairs | T3 bring it home, also "fall first, which rise?".
- **Build:** multiplier/notBack; G6-RP-2. Predict pairs: ±10, ±20, ±25, ±50, (−20,+25), (+100,−50), (−50,+100), (+30,−20), (+20,−10), (−10,+20), (+25,−20). Bring home only exact pairs: +25/−20, +60/−37.5, +100/−50, +150/−60, +300/−75, +400/−80 and their reverses; dial step 0.5. Answer: `above|at|below` or the percent `20`. id = legs+mode.

### 54. Case of the Wrong Working · `sale-detective`
- **Scene:** a price tag "$48 after 20% off" and three cooks' chalk slates.
- **Friend:** Loupiot is inspector.
- **Play:** tap the wrong slate, then tap the reason ("took percent of the new price", "added dollars, not percent", "discounted again").
- **Right / Wrong:** right, the slate is wiped. Wrong, the chosen working is run forward with the discount to see if it gives 48.
- **Harder / 10:** T1 obvious extra discount | T2 `48 × 1.2` | T3 rises too, two right methods look different (`÷ 0.8` and `× 1.25`).
- **Build:** multiplier/reverse; G6-RP-3. p 10,20,25,30,40,50; old 20-200 list, now integer; two correct methods among `now÷m`, `now×(1/m)`, `now÷(100−p)×100`; one wrong whose value differs from the old price (skip "+p dollars" when old = 100). Answer: `slateId;reasonId`. id = old+p+direction+wrong method.

### 55. Run It Backwards · `undo-the-percent`
- **Scene:** a conveyor out of a gear "× 0.8" with "48" at the end, and a box of gears.
- **Friend:** Loupiot cranks in reverse.
- **Play:** tap the undoing gear, pull the lever, type the price at the start.
- **Right / Wrong:** right, the original dish rolls out. Wrong, your answer runs forward through the gear and misses.
- **Harder / 10:** T1 cuts | T2 rises | T3 two gears in a row, gears shown as percents.
- **Build:** multiplier/reverse; G6-RP-3. p 10,20,25,30,40,50; old 20,40,50,60,80,100,120,150,200 (T3 also 240,400,500); now integer. Gears `÷m`, `×m`, `÷(1−m)`, `×(2−m)`. Answer: `gear;old`; accept `÷0.8` and `×1.25` alike (any gear list equal to 1/m). id = old+gears.

### 56. Guess, Reveal, Measure Miss · `estimate-then-error`
- **Scene:** a covered jar of beans (or loaf, rope, jug) with its scale.
- **Friend:** Loupiot lifts the cover.
- **Play:** set a guess with plus and minus and lock it; the true amount is revealed; type the miss as a percent of the true value.
- **Right / Wrong:** right, the difference lights up as your percent. Wrong, the true bar is cut into 100 and the gap measured on it. The guess itself is never judged.
- **Harder / 10:** T1 true 50 or 100 | T2 20, 25, 200 | T3 40, 80.
- **Build:** multiplier/error; G6-RP-4. true value from the tier set, 8 objects (ids differ by object+value); guess step = true ÷ gcd(true,100), so the percent is whole (0 allowed). Answer: the percent. judge uses the locked guess. id = object+true value.

### 57. Error Bullseye · `percent-error-dartboard`
- **Scene:** a guess and a true value on two tags; a target with rings ≤5%, ≤10%, ≤20%, beyond (dots, stripes, checks, plain).
- **Friend:** Loupiot hands you a wooden spoon dart.
- **Play:** type the error percent, then tap a ring.
- **Right / Wrong:** right, thunk in the ring. Wrong, the difference is divided by the true value step by step.
- **Harder / 10:** T1 true 50, 100 | T2 boundary values (exactly 5, 10, 20 belong inside) | T3 guess above against below, "which value do you divide by" traps.
- **Build:** multiplier/error; G6-RP-4. true 20,25,40,50,80,100,200; e from 10,20,25,50 | 2,4,5,10,20,25 | 4,8,12,15,30, integer difference. Answer: `e;ring` with ring `r5|r10|r20|out`. id = guess+true.

### 58. Ratio Seesaw · `ratio-simplifier`
- **Scene:** a seesaw with unequal arms: 4 blocks far from the middle, 10 near it, level.
- **Friend:** Loupiot sits on the pivot.
- **Play:** "shrink left" sets the left pile to 1; plus and minus 0.5 (or 0.1) on the right pile until you judge it level; the beam moves only at Check.
- **Right / Wrong:** right, level and "1 : 2.5" is chalked. Wrong, it tips and the right pile is shared among the left blocks.
- **Harder / 10:** T1 whole n | T2 halves | T3 quarters and fifths, n below 1.
- **Build:** ratio/onen; G6-RP-5. a 2,4,5,8,10 (T3 20); n 2-6 | 1.5-5.5 step 0.5 | 0.2-6.5 multiples with b = a·n whole. Answer: n `2.5`. id = a:b.

### 59. Taste-Test Showdown · `which-mix-is-stronger`
- **Scene:** two jugs labelled "squash : water" with cups drawn after Check only.
- **Friend:** Loupiot waits with two glasses.
- **Play:** type each jug as `1 : n`, then tap the stronger (or "same").
- **Right / Wrong:** right, Loupiot sips and grins. Wrong, both jugs are poured in layers of 1 squash to n water.
- **Harder / 10:** T1 squash 1 or 2 | T2 squash 4, 5, both numbers differ | T3 more squash but weaker, and ties.
- **Build:** ratio/stronger; G6-RP-5. squash a 1,2,4,5,8; water b a to 8a with b/a ≤ 2 decimals; never identical labels. Stronger = smaller n. Answer: `n1;n2;winner` with `a|b|eq`. id = both ratios.

### 60. Three Potion Beakers · `ratio-recipe-split`
- **Scene:** a flask holding 1.5 L and three beakers marked 2, 3, 5.
- **Friend:** Loupiot brews a stock potion.
- **Play:** type one part in mL, then fill each beaker with ± 50 and ± 10 buttons (marks unnumbered).
- **Right / Wrong:** right, three colours and patterns glow. Wrong, the litres become mL and are cut into equal parts.
- **Harder / 10:** T1 totals in mL | T2 totals in L | T3 decimal litres like 2.4 L.
- **Build:** ratio/share3; G6-RP-6. ratios 2:3:5, 1:2:3, 1:1:2, 2:2:1, 3:4:5, 1:3:6, 1:4:5; one part 50-300 mL step 50 | 100-500 | 50-500 step 10. Answer: `part;v1;v2;v3` in mL. id = ratio+total.

### 61. One Share Known · `three-part-share`
- **Scene:** three friends' purses in ratio 2 : 3 : 5, only one pile of coins showing.
- **Friend:** Loupiot kept the tips jar.
- **Play:** type the two hidden piles and the total.
- **Right / Wrong:** right, all purses open. Wrong, the known pile is cut into its number of parts and the part copied.
- **Harder / 10:** T1 smallest pile known | T2 any pile | T3 "friend C gets $12 more than A" instead of a pile.
- **Build:** ratio/share3; G6-RP-6. same ratios; k 2-6 | 2-10 | 5-15; known index 0-2 (T3 difference of two unequal parts). Answer: the hidden values in purse order then total `18;30;60`. id = ratio+k+clue.

### 62. Tilt the Ray · `find-the-k`
- **Scene:** a grid of books against coins, a pinned point (3, 12) and a ray from the corner.
- **Friend:** Loupiot holds the string.
- **Play:** ±1 and ±0.5 tilt the ray until it hits the point; type k; type the price for a new quantity.
- **Right / Wrong:** right, the string twangs. Wrong, the ray's height at x = 1 is shown against the point's.
- **Harder / 10:** T1 k whole, small | T2 bigger axes | T3 half values of k, "how many for 36 coins?".
- **Build:** ratio/kpair; G6-RP-7. k 2-9 | 2-12 | 1.5-12.5 step 0.5; x 2-9 (even when k is half); new x 1-15 different. Answer: `k;value`. id = x+k+new x+question.

### 63. Rogue Row · `proportion-table-fill`
- **Scene:** five price tags on a conveyor (quantity, cost), one does not follow the rule.
- **Friend:** Loupiot stops the belt.
- **Play:** tap the rogue tag, type its right cost.
- **Right / Wrong:** right, the belt runs. Wrong, cost ÷ quantity is written under every tag.
- **Harder / 10:** T1 quantities 1-5 | T2 out of order, bigger | T3 rogue follows "add the same" so neighbours look right.
- **Build:** ratio/table; G6-RP-7. k 2-7 | 2-12 | 2.5-20 step 0.5; 5 distinct quantities 1-12 (even when k is half); rogue cost = right ± k, ± 1 or q + (k·q0 − q0). Exactly one rogue. Answer: `quantity;cost`. id = k+quantities+rogue.

### 64. Up Together or Opposite · `direct-or-inverse`
- **Scene:** situation cards with two little pictures each, bins "rise together" (two arrows up) and "one up, one down".
- **Friend:** Loupiot pins the cards.
- **Play:** tap a card, tap a bin; 4 cards a round.
- **Right / Wrong:** right, the arrows dance. Wrong, the card shows double the first thing and what happens to the second.
- **Harder / 10:** T1 everyday pairs | T2 kitchen tables of numbers | T3 numbers only (x, y pairs: constant ratio or constant product).
- **Build:** ratio/dirInv; G6-RP-8. Text pool of at least 12 direct and 12 inverse situations in both languages (engine has 5 + 5); T3 generated tables k 2-12. Each round has both kinds (1 to 3 of each). Answer: sorter string `s3:direct,s17:inverse,...`. id = sorted card keys.

### 65. Fixed Wall Builders · `workers-and-days`
- **Scene:** a bread-oven wall of 24 bricks shaped as a rectangle: columns are workers, rows are days; a start crew shown (4 workers, 6 days).
- **Friend:** Loupiot needs the oven ready.
- **Play:** the new number of workers is set by the order; plus and minus rows (days) until the same bricks are laid; the brick count is shown only after Check.
- **Right / Wrong:** right, the oven lights. Wrong, the old bricks move one by one into the new columns, leaving gaps or extras.
- **Harder / 10:** T1 half or double the crew | T2 any factor pair | T3 no bricks drawn: type the days; "how many workers to finish in 3 days?".
- **Build:** ratio/workers; G6-RP-8. product 12,24,36,48,60 (T3 72, 90, 120); w1, w2 distinct divisors 2-12. Answer: days (or workers). id = product+w1+w2+question.

### 66. Plus or Times Machine · `add-or-multiply-sort`
- **Scene:** a pasta machine with an in slot, an out slot and a two-way switch "+" or "×" with a number dial.
- **Friend:** Loupiot turns the handle.
- **Play:** one example is shown; feed it more test numbers (buttons), set switch and number, then type the output for a new input.
- **Right / Wrong:** right, the right shape of pasta comes out. Wrong, your rule is run on the examples and fails one.
- **Harder / 10:** T1 clear examples | T2 first example ambiguous (2 → 4) | T3 decimals (×1.5 against +2), start example 4 → 6.
- **Build:** ratio/addMult; G6-RP-9. plus n 2-9 | 2-15; times n 2-5 | 1.5, 2.5, 3; tests from 1-12 (first test is free, at least one needed). Answer: `op;n;output`, op `add|mul`. id = rule+first input+asked input.

### 67. The Watery Lemonade · `recipe-scaler-trap`
- **Scene:** a recipe for 2 jugs and a wrong one for 5 made by adding 3 to everything; the lemonade is pale.
- **Friend:** Loupiot pulls a face at it.
- **Play:** plus and minus each ingredient of the 5-jug recipe; then Check.
- **Right / Wrong:** right, the colour returns and Loupiot smiles. Wrong, the recipe is split into one-jug portions and copied.
- **Harder / 10:** T1 double and triple | T2 2 to 5 (times 2.5) | T3 three ingredients, scaling down (6 to 4).
- **Build:** ratio/trap; G6-RP-9. from a 2-6 to b ≠ a; per-jug amounts 1-5 | halves allowed with a even | 1-6; all totals whole, ingredients unequal. Shown wrong amount = old + (b − a). Answer: list `10,5,15`. id = a+b+amounts.

---

## Check

### Maths and engine problems (fixed in the designs above, to confirm)

| Game | Problem in the plan or engine | Fix |
|---|---|---|
| 8 Round Lock | A missing hundredths digit never changes rounding to a whole (any digit works), and G3 is tenths only. | Missing tenths or ones digit only. |
| 9 Which Whole Snap | At .5 neither magnet is closer. | Half-up rule shown before any .5 round. |
| 12, 13 Fold, Quarter Jar | `fdp/bench` draws from 3 rows (1/2, 1/4, 3/4): at most 3 different questions. | Shapes, positions, mixed numbers; prices to $5.75. |
| 64 Up or Opposite | Engine has 10 situations, the plan needs several per round. | Pool of 24 or more. |
| 53 Hill Ride | The fall that undoes +10% is 9.0909...%, not dialable. | "Bring it home" uses exact pairs only. |
| 38 Case Bar | Engine asks 12, 15, 35, 45%: tenths slices cannot show them. | 5% slices, 12% dropped. |
| 58 Ratio Seesaw | 4 and 10 blocks do not balance on equal arms. | Unequal arms drawn; scaling both keeps level. |
| 56 Measure Miss | A free guess gives endless decimals. | Guess step makes the percent whole. |
| 1 Point Splitter | Engine digit picking can repeat digits; "left = whole" needs no reading. | Pieces are shuffled; ids are positions. |
| 54 Wrong Working | `× 1.25` is a right method; "+20" is accidentally right when the old price is 100. | Listed as right; case skipped. |
| 3, 13, 15, 23, 37, 65 | A live total or readout solves the task for the child. | No live readout. |
| 36, 39 | The plan lets the machine do the percent. | Child types the percent or discount. |
| 47 Grocery | Engine asks one pack only. | Two packs and a comparison. |

### Can be won by guessing

- **Two or three choices:** 5, 9, 25, 30, 36, 47, 53, 59, 64. Fix: a showing step (5 first-difference column, 25 value of the odd one, 36/47/59 type both values) or several cards per round (30, 64); 9 and 53 predict rounds stay at 1 in 2 or 3 but never decide alone past tier 1.
- **Pick one of three:** 10, 39, 54. Fix: shade first (10), type the discount (39), give the reason (54).
- **Keep pressing until it works:** 6, 41, 53. Fix: the par swap bonus (6); 41 only counts when fully shrunk; 53 shows nothing until Check.

### Too alike (same engine family/kind)

| Games | How they differ |
|---|---|
| 1, 2 point | Snap and sort pieces / place a missing point. |
| 5, 16 duel | Read columns / build a number from cards. |
| 6, 17 ordering | Neighbour swaps / move one intruder. |
| 7, 19 line | Place pads on a line / zoom to name pins. |
| 8, 9, 20 rounding | Find the digit / pick the near whole / correct a robot. |
| 10, 11 fracDec | Shade then name / dial the digits. |
| 12, 13 quarters | Fold cloth / pay in coins. |
| 14, 15, 21 add | Combine planks / jump a marker / calculate a tag. |
| 26, 27 match | Fill frames / chain dominoes. |
| 28, 29 machine | Long division / choose conversion routes. |
| 32, 33 percent of | Build exactly / estimate by eye. |
| 36, 37 whatPct | Compare two scores / wind a wedge. |
| 38, 39 whole | Cut a bar / test claims. |
| 42, 43 share | Deal rounds / cut a loaf. |
| 44, 45 scaling | Fill a pot / fill a table. |
| 48, 49 convert | Chain operations / balance amounts. |
| 54, 55 reverse | Judge others' working / undo a gear. |
| 56, 57 error | Own guess / ring a given one. |
| 60, 61 share3 | Total to parts with units / one part to all. |

60/61 and 42/43 are the closest; if fewer games are ever wanted, merge 43 into 42 first.

### Age fit

- **G3:** hundredths are "explore" only in the catalogue: keep them out of tier 1 (7, 10, 11). 4 and 6 carry `g4` ids and `regrade` marks but sit in G3.
- **G4:** 23 is percent of an amount (a G5 skill) under "out of 100": amounts stay whole hundreds.
- **G5:** 33 above 100% only in tier 3. 49's "250 cm in km" (0.0025) is past thousandths: kept to 3 places. 40 and 41 (three-part ratios) are the upper edge.
- **G6:** 54 and 64 are reading heavy: one short line per card, speaker button.

### Catalogue and competency points (report only, nothing changed)

- G4-RP-6 (25, 26) is filed under `compares-orders-decimals-three-places`; it is about linking percent, fraction and decimal.
- G5-RP-5, 6, 7, 10, 11 (what percent, finding the whole, ratio notation, rates, units) all use `converts-fluently-fractions-decimals-percentages`.
- G3-RP-7 (halves and quarters) uses `reads-decimal-in-price-and-measurement`; G3-RP-4 reuses the compare competency.
- G3-RP-8 and its games are tenths only under `add-subtract-decimals-two-places`.
- Games 8 and 14 have activity grade G3 but are primary in G4 skills (rounding to 6.48, money to two places), which their G3 ranges do not cover; games 20 and 21 do.
- G3-RP-6 says "places them on a line": neither 10 nor 11 asks the child to place (11 only shows it on a wrong try).
- 24 (`syllabus-g5-...`, G4) uses `math.decimals.understands-percent-out-of-100` while its skill uses `math.percentages...`.
- G6 percent error sits under `calculates-percentage-increase-decrease`; G6 multiplier and reverse games under `finds-any-percentage-of-quantity`.
- Plan actions for 23, 25, 66 replace the old engine task; titles in `strings` should follow the plan.
