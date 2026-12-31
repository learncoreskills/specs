# Blockopolis: scene designs for the 96 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Blockopolis is a splashy building city on the water, made of cubes, rods, flats and big blocks. Plouf, the water friend, is building and needs the right blocks.

| Grade | Place | Where Plouf is | How the city grows |
|---|---|---|---|
| K | Window Pond | splashing below a ten-window house | ten-window towers, a shutter, floating counters |
| G1 | Stick Beach | on the sand, tying bundles | huts, a rod shop, a small crane |
| G2 | Hundred Harbour | on a pontoon beside the flats | warehouses, a lift, a water meter |
| G3 | Thousand Towers | on a crane hook | big cubes, a hill ramp, conveyors |
| G4 | Million Avenue | at the foot of the skyline | tall signs, canals, decimal fountains |
| G5 | Decimal Docks | in the lock between two canals | machines, sorting barges, zoom glass |
| G6 | Power Skyline | chief builder on the lighthouse | telescope, planet dome, shelves of powers |

Plouf is the only friend on the island.

## Shared by all games

- **Screen (390x700):** goal card with Plouf's request and a speaker button at the top, one building plot in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; counts, dials and markers have minus and plus buttons. Dragging and drawing are optional extras, never required. `answer()` is non-null as soon as anything is chosen or typed.
- **Plouf:** asks, stays off the objects, never hints.
- **Right:** the tower rises and water splashes round it. **Wrong:** a harmless wobble, Plouf splashes, the plot shows why and the blocks stay for another try.
- **No live readout of the judged quantity.** Mats, piles, dials and frames never show the number or count being asked for; it appears after Check.
- **Rounds:** 10 per game, all different, no time limit, 3 tries. Chance never decides right or wrong.
- **Blocks:** unit = small square cube, ten = a rod of 10 marked cubes, hundred = a 10 x 10 flat, thousand = a drawn 3D cube. Size and markings tell them apart; colour only helps (ones blue, tens green, hundreds red, thousands purple).
- **Notation (stated once):** English `4,306`, `3.45`. French `4 306` (no-break space), `3,45`. Standard form `4.5 x 10⁶` / `4,5 x 10⁶` (real multiplication sign on screen). Judged strings are language-neutral: digits, dot decimal, no separators; `judge()` also strips spaces and turns a comma into a dot.
- **K games:** no reading needed: the request is a picture sign with a big numeral, spoken by the speaker button (read aloud once on the first round).
- **Frame:** `worlds/blockopolis/` does not exist yet. Copy the Chartlands frame, one variant per grade. Helpers in [implementation.md](../../../specs/feature/112-blockopolis-mini-games/implementation.md).

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3). Rounds 1 to 3 use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number and variant of the question. The shell re-rolls a repeated id, so each tier needs far more than 10 possible ids, or at least 10 with the twists listed.
- **Answer strings:** one number `345`; several fields `a;b`; a list `a,b,c`; card sorting uses the `F.sorter` format `card:bin,...`.
- **Judging:** compute in integers (scale decimals to thousandths). Accept every correct build or number, not only `example`.
- "Engine" is the old `pv` family/kind in `shared/world-games/blockopolis.ts`: a source of ranges only. `index.ts` is deleted.

## Keepsakes: one shiny brick per skill

39 skills, 39 bricks; each brick carries the skill's small sign.

| Grade | Bricks (skill number: brick) |
|---|---|
| K | 1 Window |
| G1 | 1 Bundle, 2 Ten-rod, 3 Crane, 4 Picture, 6 Digit |
| G2 | 1 Flat, 2 Lantern, 3 Ring (zero), 4 Split, 5 Mosaic, 6 Ten-step, 7 Hundred-step |
| G3 | 1 Big cube, 2 Saw, 3 Frog, 4 Hill, 5 Bridge, 6 Slider, 7 Curtain |
| G4 | 1 Million, 2 Ladder, 3 Fountain, 4 Map, 5 Machine, 6 Crate |
| G5 | 1 Arrow, 2 Mirror, 3 Stack, 4 Lily, 5 Compass, 6 Pearl, 7 Buoy |
| G6 | 1 Spark, 2 Scissors, 3 Lens, 4 Planet, 5 Shelf, 6 Snowflake |

---

## K: Window Pond

Skill K-PV-1 (numbers to 10 as parts). The four games use the same two-floors-of-five frame.

### 1. Fill the Frame · `fill-the-frame`
- **Scene:** a house with 10 windows, 2 floors of 5, a lantern sign with a numeral.
- **Friend:** Plouf's ducklings wait to move in.
- **Play:** tap windows to light or darken them; then tap a card (1-10 as numeral plus dots) for how many stay dark.
- **Right / Wrong:** right, curtains wave. Wrong, windows are counted one by one with a chime.
- **Harder / 10:** T1 light n | T2 some windows already lit, finish to n | T3 all lit, switch off down to n.
- **Build:** towerframe; K-PV-1. n 1-9 (T3 1-9, T2 n 3-10); pre-lit 0 (T1), 1 to n-1 (T2). T1 ids also vary by which floor the sign points to (top/bottom first, not judged). Answer: `lit;dark`; any lit windows with the right count. id = tier+n+prelit+floor.

### 2. Hide the Counters · `hide-the-counters`
- **Scene:** a ten-frame barge half hidden by a wooden shutter; a big numeral says how many are aboard in all.
- **Friend:** Plouf pulls the shutter.
- **Play:** tap "add" to put one counter in a waiting tray for each hidden one; tap a tray counter to remove it. No tray total shown.
- **Right / Wrong:** right, shutter opens, counters jump in. Wrong, shutter opens and tray counters fill the gaps one by one, leaving extras or holes.
- **Harder / 10:** T1 total 10, hidden 1-4 | T2 total 10, hidden 1-9 | T3 total 7-9, empty spaces crossed.
- **Build:** shutter; K-PV-1. splits as in `shutter.ts` widened: T1 hidden 1-4, mirrored or not (8 ids) plus total 9 hidden 1-3; T2 hidden 1-9 mirrored (18); T3 [7-9, 3-7]. Answer: tray count `4`. id = whole+hidden+mirrored.

### 3. Flash and Tell · `preschool-ten-frame`
- **Scene:** a lighthouse front of 10 windows behind blinds.
- **Friend:** Plouf pulls the blind cord.
- **Play:** "Look" shows the lit windows for a moment; then tap a number card for lit, and one for dark. "Look again" is free.
- **Right / Wrong:** right, the beam turns. Wrong, the blinds open and both floors are counted.
- **Harder / 10:** T1 full top floor plus 1-4 (from either side) | T2 3-9, top first | T3 4-9 in pairs and scattered twos, shorter flash.
- **Build:** tellflash; K-PV-1. patterns as `tellflash.ts` tiers 1, 2, 4; flash 2.5 | 2.2 | 2.0 s. With reduced motion the blinds switch without sliding. Answer: `lit;dark`. id = sorted lit windows.

### 4. Which Frame Is Right? · `which-frame-is-right`
- **Scene:** a numeral on Plouf's flag and four ten-window rafts floating.
- **Friend:** Plouf holds the flag.
- **Play:** tap every raft that shows the number (one or two do), then Check.
- **Right / Wrong:** right, the matching rafts sail. Wrong, each chosen raft is counted aloud beside the numeral.
- **Harder / 10:** T1 top-first rows | T2 scattered windows | T3 rafts off by one, and "shows this many dark".
- **Build:** frame/read; K-PV-1. n 1-9; 4 rafts, 1-2 right (different patterns); wrong counts n±1, n±2, 10-n. Answer: sorted raft indexes `0,2`. id = ask+n+patterns.

---

## G1: Stick Beach

### 5. Bundle the Sticks · `bundle-the-sticks`
- **Scene:** loose sticks on the sand, a coil of rope.
- **Friend:** Plouf hands over the rope.
- **Play:** tap sticks to choose them, tap "tie" (ties only exactly 10); then set bundles and loose ones with steppers.
- **Right / Wrong:** right, bundles become a raft. Wrong, sticks line up in rows of ten and are counted.
- **Harder / 10:** T1 11-29 | T2 20-49 | T3 30-69, some bundles already tied, or 10 or more loose left to tie.
- **Build:** bundle; G1-PV-1 (reused by G1-PV-2, -3). T1 11-29 | T2 20-49 | T3 30-69. Sticks drawn in groups of at most 70 small buttons in a wrap grid; a "tie 10 chosen" button plus a "pick 10" helper keeps taps low. Answer: `tens;ones` with ones 0-9. id = n+pre-tied.

### 6. Trade Up for a Ten · `ten-frame-trade-up`
- **Scene:** a market stall, a ten-rod on the counter, baskets of loose cubes.
- **Friend:** Plouf is the trader.
- **Play:** tap every basket that is worth exactly what Plouf holds.
- **Right / Wrong:** right, cubes click into rods. Wrong, the chosen basket's cubes line up beside the rod.
- **Harder / 10:** T1 one rod against baskets of 8-12 | T2 rod plus cubes (13) | T3 two rods plus cubes; baskets mix a rod and cubes.
- **Build:** tradeUp; G1-PV-1. target T1 10 | T2 11-19 | T3 21-29; 4 baskets, 1-3 right, wrong values target±1, ±2; cubes drawn scattered (T1) or in fives. T1 target is fixed, so ids vary by basket set. Answer: sorted basket indexes `1,3`. id = target+basket contents.

### 7. Jump by Tens · `tens-hundred-square-jump`
- **Scene:** stepping stones laid as a hundred square (a 10 x 10 pond; 34 px cells are the buttons' minimum, so show only the 5 columns around the frog's column).
- **Friend:** Plouf rides the frog.
- **Play:** tap the stone where the frog should land after k jumps of ten; later set k for a given target.
- **Right / Wrong:** right, the frog splashes down. Wrong, the frog hops one row at a time counting in tens.
- **Harder / 10:** T1 from a whole ten | T2 from any number (23 + 4 tens) | T3 backwards, and "how many jumps to 73?".
- **Build:** step/hop, units [10]; G1-PV-2. start 1-60; k 1-4 | 1-6 | 1-8; landing ≤ 100 and ≥ 1. Answer: landing number, or k for count rounds. id = start+k+direction+ask.

### 8. Ten-Rod Shop · `ten-rod-shop`
- **Scene:** a beach shop, one item with a price tag, a box of rods.
- **Friend:** Plouf runs the till.
- **Play:** plus and minus rods on the counter; cubes are offered too from T2. No running total.
- **Right / Wrong:** right, the item is wrapped. Wrong, the counter is counted 10, 20, 30 against the tag.
- **Harder / 10:** T1 price 10-90 | T2 some rods already on the counter | T3 two items, pay both, or "what comes back from 100?".
- **Build:** build/tensOnly; G1-PV-2. price multiple of 10, 10-100; already 0 (T1), 1-price/10-1 (T2); T3 two items summing ≤ 100 or change. Answer: rods added (number). id = kind+price+already.

### 9. Build It with Blocks · `build-it-with-blocks`
- **Scene:** an empty plot with a number on the crane sign; rod and cube stacks.
- **Friend:** Plouf calls the number.
- **Play:** +/- rods and +/- cubes; blocks appear on the plot.
- **Right / Wrong:** right, the house stands. Wrong, rods are counted in tens then cubes on.
- **Harder / 10:** T1 numeral | T2 number in words, zeros in ones | T3 "use exactly N pieces" (e.g. 34 with 16 pieces).
- **Build:** build; G1-PV-3. T1 11-49 | T2 20-99 | T3 21-99 with N = digit sum + 9. Answer: `tens;ones`; without N any mix of the right value. id = n+form+N.

### 10. Crane Budget · `preschool-teen-numbers`
- **Scene:** a small crane with a load plate "no more than N pieces".
- **Friend:** Plouf works the crane.
- **Play:** tap rod or cube to hoist it, tap a placed piece to lower it.
- **Right / Wrong:** right, the floor is set. Wrong, the value is counted and the pieces are counted against N.
- **Harder / 10:** T1 teens, N generous | T2 teens, N tight (1 + ones) | T3 up to 49, N tight.
- **Build:** teen (widened); G1-PV-3. T1 11-19, N = 12 | T2 11-19, N = digit sum | T3 21-49, N = digit sum. Ten-rod or ten cubes both count when N allows. T1 has 9 numbers: add a "one already placed" variant (a rod or 2 cubes). Answer: `tens;ones`. id = n+N+preplaced.

### 11. Teen Towers · `teen-towers`
- **Scene:** four block towers, each with a number flag; one is wrong.
- **Friend:** Plouf inspects.
- **Play:** tap the wrong tower, then fix it with +/- cube and +/- rod.
- **Right / Wrong:** right, all flags flutter. Wrong, the chosen tower is counted.
- **Harder / 10:** T1 teens, off by cubes | T2 rod missing or doubled | T3 up to 39 and digit swaps (13 built as 31).
- **Build:** teen; G1-PV-3. T1-T2 11-19 | T3 11-39. Exactly one wrong. Answer: `towerIndex;tens;ones`. id = numbers+wrong index+error.

### 12. Place-Value Mat Flip · `place-value-mat-flip`
- **Scene:** rods and cubes on a two-column mat over two digit boards.
- **Friend:** Plouf covers the boards.
- **Play:** flip each board with +/- to the right digit.
- **Right / Wrong:** right, the boards glow. Wrong, each column is counted above its board.
- **Harder / 10:** T1 tidy blocks | T2 cubes scattered, zero ones | T3 cubes column left of rods, or 10 to 19 loose cubes.
- **Build:** compose; G1-PV-4. n 11-49 | 20-99 | 21-99 with cubes 10-18 (answer is the written number). Answer: `n`. id = n+layout.

### 13. Read the Blocks · `read-the-blocks`
- **Scene:** three block houses on the left, four number doors on the right.
- **Friend:** Plouf delivers the number plates.
- **Play:** tap a house, tap its door (tap again to change).
- **Right / Wrong:** right, three doors open. Wrong, the mismatched house is counted rod by rod.
- **Harder / 10:** T1 3 houses | T2 look-alikes (34, 43) | T3 4 houses, 5 doors, loose cubes over 9.
- **Build:** blocks; G1-PV-4. n 11-99; distinct values; extra door is a swap of one value. Answer: sorter string `h0:d2,h1:d0,...`. id = house values+door order.

### 14. Digit Value Detective · `digit-value-detective`
- **Scene:** a row of three number plates on beach huts; Plouf with a magnifying glass.
- **Friend:** Plouf names the clue: "find what is worth 40".
- **Play:** every digit is a button; tap every digit worth that amount, then Check.
- **Right / Wrong:** right, the huts light. Wrong, the chosen number splits into rods and cubes with the digit's share lit.
- **Harder / 10:** T1 2 huts, tens asked | T2 3 huts, the same digit in ones places as traps | T3 4 huts, words ("4 tens", "4 ones").
- **Build:** digit/value; G1-PV-6. digit 1-9; worth d or 10d; 1-3 right digits. Answer: positions `0t,2o`. id = numbers+worth.

### 15. Swap the Digits · `swap-the-digits`
- **Scene:** two cranes, the number built under one, empty plot under the other; a swap lever.
- **Friend:** Plouf pulls the lever.
- **Play:** pull the lever to swap the digit cards, build the new number with +/- rods and cubes, then tap the bigger tower.
- **Right / Wrong:** right, the taller tower gets a flag. Wrong, rods are compared first, then cubes.
- **Harder / 10:** T1 digits far apart | T2 digits one apart, "which is smaller" | T3 type how many more rods the bigger one has.
- **Build:** swap/duel; G1-PV-6. two different digits 1-9 (72 numbers). Answer: `tens;ones;a|b` (T3 `;k`). id = n+ask.

---

## G2: Hundred Harbour

### 16. Block Builder Trade Mat · `block-builder-trade-mat`
- **Scene:** a dock mat heaped with ten-rods and cubes, an empty flats bay.
- **Friend:** Plouf wants the fewest blocks.
- **Play:** "trade 10 rods for 1 flat" (and cubes for a rod) and its undo; when the child thinks it is fewest, type the number on the pad and Check.
- **Right / Wrong:** right, flats stack on the boat. Wrong, a remaining group of ten flashes, or the columns are read.
- **Harder / 10:** T1 rods only, 11-29 rods | T2 rods and 0-9 cubes | T3 also 10-19 cubes.
- **Build:** build; G2-PV-1. total 110-999. Answer: `h;t;o;number`, right when t, o ≤ 9 and number matches the heap. id = heap.

### 17. Bundle the Hundred · `bundle-the-hundred`
- **Scene:** a conveyor feeding a wrapping press; some rods already on the belt, clearly countable.
- **Friend:** Plouf stands by the press.
- **Play:** "+1 rod" and "take back" until the load is exactly the order; then press. No counter.
- **Right / Wrong:** right, the press wraps flats. Wrong, the rods are counted 10, 20, 30; extras roll off, gaps blink.
- **Harder / 10:** T1 order 100, k rods there (0-9) | T2 order 200 or 300 with flats already there | T3 rods and cubes: order 1 hundred from 4 rods 10 cubes.
- **Build:** bundle; G2-PV-1. T1 k 0-9 | T2 order 2-4 hundreds, start 110-390 in tens | T3 start with 10-30 loose cubes. Answer: rods added. id = order+start.

### 18. Slice the Skyscraper · `syllabus-g2-partitions-three-digit-numbers`
- **Scene:** a tall block tower with its number on the roof, a water saw.
- **Friend:** Plouf holds the saw.
- **Play:** tap the two cut lines, then type the worth of each slice on the pad (hundreds, tens, ones).
- **Right / Wrong:** right, three small towers float off. Wrong, each slice is counted and set beside the typed worth.
- **Harder / 10:** T1 no zeros | T2 a zero place (its slice is empty: type 0) | T3 reverse: slices given, type the number.
- **Build:** partition/std; G2-PV-1. n 111-999. Answer: `h00;t0;o`, or the number. id = n+direction.

### 19. Digit Spotlight · `digit-spotlight`
- **Scene:** a night quay, a 3-digit number on barrels, one lit by a spotlight.
- **Friend:** Plouf aims the lamp.
- **Play:** build the lit digit's worth with flats, rods or cubes.
- **Right / Wrong:** right, the lamp flashes. Wrong, the whole number is built and the lit place glows.
- **Harder / 10:** T1 digits differ | T2 zeros elsewhere | T3 two spotlights: build both.
- **Build:** digit/digit; G2-PV-2. n 111-999. Answer: worth `40` (T3 `300;5`). id = n+lit places.

### 20. Place Value Mystery Number · `place-value-mystery-number`
- **Scene:** a treasure chest with three digit dials, clue bottles floating.
- **Friend:** Plouf fishes out the clues.
- **Play:** tap a bottle to read its clue; set the dials.
- **Right / Wrong:** right, the chest opens. Wrong, the first clue that fails lights with what the dial says instead.
- **Harder / 10:** T1 "hundreds digit is worth 300" | T2 clues with blocks and zero | T3 relational ("ones = tens + 2", "a total of 9 ones and hundreds"), unique solution.
- **Build:** compose; G2-PV-2. n 101-999; 3 clues determining one number. Answer: `n`. id = n+clue types.

### 21. Biggest Number Builder · `syllabus-g2-digit-value-in-three-digit-number`
- **Scene:** a crane with hundreds, tens and ones slots; three digit crates.
- **Friend:** Plouf wants the tallest tower (or the smallest boat shed).
- **Play:** tap a crate, tap a slot.
- **Right / Wrong:** right, the tower of blocks rises. Wrong, their number and the best one are built side by side.
- **Harder / 10:** T1 biggest | T2 smallest, zero cannot lead | T3 "closest to 500", 4 crates, use 3.
- **Build:** digit/value (widened); G2-PV-2 (reused in G2-PV-3). distinct digits 0-9. Answer: `n`; T3 ties both accepted. id = digits+goal.

### 22. Swap the Zero · `swap-the-zero`
- **Scene:** three sliding rails with tiles such as 3, 0, 5 and the matching block display.
- **Friend:** Plouf shows a block picture to make.
- **Play:** tap two tiles to swap them until they match; a leading zero is allowed and shows a two-digit number. The block display of the tiles stays hidden until Check.
- **Right / Wrong:** right, the blocks click into place. Wrong, their number's blocks stand beside the picture.
- **Harder / 10:** T1 picture | T2 words ("three hundred five") | T3 "the biggest with an empty tens place".
- **Build:** swap/pick zero; G2-PV-3. two distinct non-zero digits plus 0 (72 sets, several targets). Answer: the three tiles as `305`. id = digits+target+start.

### 23. Zero Keeper · `zero-keeper-game`
- **Scene:** a block mat with one empty column; digit buoys 0-9.
- **Friend:** Plouf guards the zero buoy.
- **Play:** tap buoys into three slots to write the number.
- **Right / Wrong:** right, the zero buoy bobs happily. Wrong, the written number is built under the mat: without the zero the digits slide down a column.
- **Harder / 10:** T1 empty tens or ones | T2 column order swapped on the mat | T3 words, and two-digit traps (35 against 305).
- **Build:** compose zeros; G2-PV-3. n with at least one zero, 101-990 (171 values). Answer: `n`. id = n+form.

### 24. Regroup Shuffle · `regroup-shuffle`
- **Scene:** a shed with rods and cubes showing a 2-digit number; a hammer.
- **Friend:** Plouf orders "show it with 3 tens".
- **Play:** tap "break a rod" or "tie ten cubes"; then type the cube count.
- **Right / Wrong:** right, the new pile bounces. Wrong, the value is counted and compared.
- **Harder / 10:** T1 break one rod | T2 break two or three | T3 no blocks: "52 = 2 tens and ? ones".
- **Build:** tradeUp; G2-PV-4. n 31-99; tens asked 1 to t-1. Answer: `tens;ones`. id = n+tens asked.

### 25. Same Number Sorter · `syllabus-g2-partitions-in-non-standard-ways`
- **Scene:** two barges "makes 43" (tick) and "does not" (cross), crates labelled with tens and ones.
- **Friend:** Plouf pushes the crates along.
- **Play:** tap a crate, tap a barge; 4 crates.
- **Right / Wrong:** right, barges sail. Wrong, the crate is opened and counted.
- **Harder / 10:** T1 small regroup | T2 two tens broken, traps with digits swapped | T3 addition forms ("30 + 13") and "ones and tens" order.
- **Build:** partition/tens; G2-PV-4. n 21-99; 1-3 matching of 4. Answer: sorter string `c0:yes,...`. id = n+crate set.

### 26. Many Ways to Build · `many-ways-to-build`
- **Scene:** a trophy wall with three empty frames and a building plot.
- **Friend:** Plouf wants three different houses for one number.
- **Play:** +/- flats, rods, cubes; "hang it" saves a build; three different ones, then Check.
- **Right / Wrong:** right, the frames fill with water lilies. Wrong, each frame's value is shown; a repeat is marked twin.
- **Harder / 10:** T1 2-digit, 2 ways | T2 3-digit, 3 ways | T3 one way must have no rods, or over 10 cubes.
- **Build:** partition/ways; G2-PV-5. T1 20-99 | T2 101-499 | T3 101-999. Start the plot empty; counts 0-99. Answer: `h,t,o|h,t,o|h,t,o`; all equal n, all different. id = n+rule.

### 27. Partition Swap Puzzle · `partition-swap-puzzle`
- **Scene:** a split sign "352 = 3 hundreds + ? tens + 12 ones" on a jigsaw jetty.
- **Friend:** Plouf has the missing plank.
- **Play:** tap a number plank into the gap.
- **Right / Wrong:** right, the jetty is whole. Wrong, the split is built with blocks; water shows the shortfall or overhang.
- **Harder / 10:** T1 2-digit | T2 one hundred broken into tens | T3 numbers instead of words ("200 + ? + 12"), two gaps given one.
- **Build:** partition/tens; G2-PV-5. n 41-99 | 120-999. Six planks, near values. Answer: the missing count. id = n+split+gap.

### 28. Hundred Chart Ten Moves · `hundred-chart-ten-moves`
- **Scene:** a chart of lily pads (the rows around the token, 5 columns x 5 rows of buttons), a duck token.
- **Friend:** Plouf calls "ten more".
- **Play:** tap the pad where the duck goes.
- **Right / Wrong:** right, the duck paddles. Wrong, ten single steps are traced from the start.
- **Harder / 10:** T1 ten more/less under 100 | T2 two moves ("20 more") | T3 charts 201-300 and columns not labelled, only corner numbers.
- **Build:** step/hop [10]; G2-PV-6. start 11-90 | 11-80 | 100-980. Answer: the landing number. id = start+move.

### 29. Mystery Number Machine · `syllabus-g2-adds-subtracts-10-or-100`
- **Scene:** a water wheel machine with in and out chutes, two example pairs.
- **Friend:** Plouf turns the wheel.
- **Play:** tap the rule (+10, -10, +100, -100), then type what comes out for a new input.
- **Right / Wrong:** right, the wheel spins. Wrong, the chosen rule is run on the examples.
- **Harder / 10:** T1 no crossing | T2 crossing a hundred (295 + 10) | T3 one example and one backwards (output given, type the input).
- **Build:** step [10,100]; G2-PV-6. n 111-889. Answer: `rule;number`, rule `+10|-10|+100|-100`. id = rule+inputs.

### 30. Ten More, Ten Less Lift · `ten-more-ten-less-lift`
- **Scene:** a harbour lift with floor signs counting by tens, two missing.
- **Friend:** Plouf rides up.
- **Play:** tap a blank sign, type it on the pad.
- **Right / Wrong:** right, the lift dings. Wrong, the lift stops at each floor adding ten.
- **Harder / 10:** T1 going up under 100 | T2 going down | T3 across a hundred, 3 blanks.
- **Build:** step/pick [10]; G2-PV-6. start 3-50 | 40-99 | 75-960, 5 floors. Answer: blanks top to bottom `45,65`. id = start+direction+blanks.

### 31. Hundred Tower Builder · `hundred-tower-builder`
- **Scene:** a tower of flats, rods and cubes with a delivery barge.
- **Friend:** Plouf brings or takes a flat.
- **Play:** watch the barge's order (+1 or -1 flat), tap the flat onto or off the tower, type the new number.
- **Right / Wrong:** right, a floor rises. Wrong, hundreds are counted then the rest.
- **Harder / 10:** T1 add one | T2 take one | T3 two or three flats, tower number not shown before.
- **Build:** step/hop [100]; G2-PV-7. n 101-899 (result 1-999). Answer: new number. id = n+change.

### 32. Odometer 100 More · `odometer-100-more`
- **Scene:** a boat's log with three number wheels, +/- on each.
- **Friend:** Plouf steers.
- **Play:** turn the right wheel to make it 100 more or less, then Check.
- **Right / Wrong:** right, the boat surges. Wrong, the wheel turned is named by place and 100 is shown as a flat.
- **Harder / 10:** T1 +100 | T2 -100 | T3 ±200, ±300, and "back to before".
- **Build:** step/digit [100]; G2-PV-7. n 100-899 / 200-999, no rollover. Answer: the number on the wheels. id = n+change.

### 33. Spot the Slip · `syllabus-g2-adds-subtracts-100`
- **Scene:** a painted harbour board of four sums.
- **Friend:** Plouf painted them in a hurry.
- **Play:** tap each wrong sum and type its right answer.
- **Right / Wrong:** right, rain washes the board clean. Wrong, the sum is shown with flats.
- **Harder / 10:** T1 one wrong | T2 one or two, slips in the tens column | T3 up to three, missing-number forms (? + 100 = 540).
- **Build:** step [100]; G2-PV-7. n 101-899. Wrong values differ by 10, 1, 200 or wrong sign. Answer: `i:value,...` for the sums marked. id = sums+slips.

---

## G3: Thousand Towers

### 34. Thousand Tower Spotlight · `digit-spotlight-4-digit`
- **Scene:** four tower columns (thousands, hundreds, tens, ones) and three digit crates.
- **Friend:** Plouf calls a worth: "make 600".
- **Play:** tap a crate, tap a column.
- **Right / Wrong:** right, the column fills with blocks to that worth. Wrong, the built worth is shown beside the target.
- **Harder / 10:** T1 numeral targets | T2 words ("6 hundreds") | T3 two targets with two crates, plus "60 tens".
- **Build:** digit/digit; G3-PV-1. digit 1-9, place 0-3; 3 crates, one right. Answer: `digit;place` (T3 two, `6;2,4;0`). id = target+crates.

### 35. Digit Worth Cards · `digit-worth-cards`
- **Scene:** two or three crane containers, each a 4-digit number with one digit painted.
- **Friend:** Plouf wants the heaviest.
- **Play:** tap the containers in order of the painted digit's worth, biggest first.
- **Right / Wrong:** right, cranes lift in turn. Wrong, each painted digit drops into its column as blocks.
- **Harder / 10:** T1 2 containers | T2 3, a small digit in a big place | T3 4, same digit in different places.
- **Build:** digit/place; G3-PV-1. n 1000-9999, painted digit 1-9, worths distinct. Answer: order `2,0,1`. id = numbers+painted places.

### 36. Expand the Number · `syllabus-g3-digit-value-and-partitioning-4-digit`
- **Scene:** an empty sum bridge "? + ? + ? + ? = 4,306" and floating worth planks.
- **Friend:** Plouf needs to cross.
- **Play:** tap planks to lay them, tap to lift.
- **Right / Wrong:** right, Plouf crosses. Wrong, the planks' total is built as blocks against the number.
- **Harder / 10:** T1 no zeros | T2 zero places (fewer planks) | T3 planks in words ("43 hundreds", "6 ones").
- **Build:** digit/value; G3-PV-1 (reused G3-PV-2). n 1000-9999. 7 planks with traps (30 and 3 for 300). Answer: planks sorted descending `4000,300,6`; any set summing to n. id = n+form.

### 37. Slice the Number · `partition-puzzle`
- **Scene:** a brick wall showing a 4-digit number; a saw.
- **Friend:** Plouf is cutting it into parts.
- **Play:** tap gaps between digits to cut (all non-zero places), type each slice's worth.
- **Right / Wrong:** right, slices float into a sum. Wrong, a slice's blocks are shown beside what was typed.
- **Harder / 10:** T1 no zeros | T2 one zero | T3 two zeros, and unusual splits asked ("cut as hundreds and ones": 43 hundreds + 6).
- **Build:** partition/std; G3-PV-2. n 1000-9999. Answer: non-zero parts `4000,300,6` (T3 `4300,6`); "0" slices ignored. id = n+split.

### 38. Zero Placeholder Spot · `zero-placeholder-spot`
- **Scene:** three house numbers with zeros; a chalk slate "which one has no tens?".
- **Friend:** Plouf delivers post.
- **Play:** tap the house, then tap what happens when the zero is removed: build that number on the pad.
- **Right / Wrong:** right, the letter drops in. Wrong, the columns of the chosen house light, empty one dark.
- **Harder / 10:** T1 3 digits change place | T2 two zeros | T3 "which zero can go without changing anything" (0,340 and 4.0 forms excluded: whole numbers only, a leading zero).
- **Build:** zeroPlace; G3-PV-2. n 1000-9999 with 1-2 zeros, place 0-2. Answer: `houseIndex;numberWithoutZero`. T3: leading-zero plate `0340`, type `340`. id = houses+place.

### 39. Number Hop · `number-hop`
- **Scene:** lily pads over a canal, a start and a goal flag.
- **Friend:** Plouf rides the frog.
- **Play:** hop buttons +1, +10, +100, +1000 and their minus; "undo" removes the last hop. The frog's number is hidden until Check; hops are listed.
- **Right / Wrong:** right, the frog reaches the flag. Wrong, the running totals are written under each hop.
- **Harder / 10:** T1 one place, up to 3 hops | T2 two places | T3 down and up mixed, crossing a thousand.
- **Build:** step/hop [1,10,100,1000]; G3-PV-3. start 1000-8000; differences of 1-3 per place. Answer: final number. Any path counts. id = start+goal.

### 40. Rewind the Tape · `odometer-roll`
- **Scene:** a water meter after a jump, with a tape label "+100".
- **Friend:** Plouf rewinds.
- **Play:** set the four wheels to the reading before.
- **Right / Wrong:** right, the tape whirs back. Wrong, your reading plus the jump is shown beside the meter.
- **Harder / 10:** T1 no carry | T2 carry (-10 from 4005 region) | T3 two jumps on the tape.
- **Build:** step/pick [1,10,100,1000] (widened); G3-PV-3. before 1000-8999, result 1-9999. Answer: `before`. id = before+jumps.

### 41. Which Digit Changes? · `which-digit-changes-4-digit`
- **Scene:** four dials of a lock gate and a card "+10".
- **Friend:** Plouf opens the lock.
- **Play:** tap every dial that will change (none are turned), then Check.
- **Right / Wrong:** right, the gate opens. Wrong, both numbers stand in columns and differences glow.
- **Harder / 10:** T1 one digit | T2 carry over one place | T3 chains (3,999 + 1), subtraction.
- **Build:** step/digit [1,10,100,1000]; G3-PV-3. n 1000-8999; a third of T2-T3 rounds carry. Answer: changed places `1,2` (0 = ones), computed by comparing digits. id = n+op.

### 42. Biggest Jump Race · `syllabus-g3-adds-subtracts-1-10-100-1000`
- **Scene:** three boats at one buoy, each with a jump card.
- **Friend:** Plouf starts the race (no clock).
- **Play:** tap boats in order, smallest result first.
- **Right / Wrong:** right, flags go up in order. Wrong, each result is written and compared place by place.
- **Harder / 10:** T1 3 boats, adding | T2 with subtracting | T3 4 boats, double jumps ("+100 -1").
- **Build:** step [1,10,100,1000]; G3-PV-3. start 1100-8800; distinct results. Answer: order `1,0,2`. id = start+jumps.

### 43. Nearest Ten Sort · `nearest-ten-sort`
- **Scene:** number buckets on a water conveyor, two tanks labelled with tens.
- **Friend:** Plouf pumps.
- **Play:** tap a bucket, tap a tank; 4 buckets.
- **Right / Wrong:** right, tanks fill. Wrong, a number line shows the bucket between the tens.
- **Harder / 10:** T1 2-digit | T2 includes a 5 (sign "halfway goes up" shown) | T3 3- and 4-digit, three tanks.
- **Build:** round/sort 10; G3-PV-4. T1 11-99 | T2 11-999 | T3 100-9999. Answer: sorter string `347:350,...`. id = bucket set.

### 44. Round Rule Check · `syllabus-g3-rounds-to-nearest-10`
- **Scene:** a signal tower: the number on flags, two arrows up and stay.
- **Friend:** Plouf raises the signal.
- **Play:** tap the deciding digit, tap up or stay, type the rounded number.
- **Right / Wrong:** right, the signal goes up. Wrong, the number sits on a line between its tens.
- **Harder / 10:** T1 2-digit | T2 3-digit, 5 | T3 4-digit, carry (1,996).
- **Build:** round 10; G3-PV-4. T1 11-99 (not multiple of 10) | T2 101-999 | T3 1001-9999. Answer: `placeIndex;up|stay;rounded`. id = n.

### 45. Tip the Hill · `round-to-ten-hill`
- **Scene:** a ramp with a hilltop between two tens; ball numbers with the ones digit missing (`3_` and `4_`); six digit pebbles.
- **Friend:** Plouf wants every ball that rolls to 40.
- **Play:** tap every pebble that makes the shown ball round to the target ten.
- **Right / Wrong:** right, the balls roll in. Wrong, one chosen or missed number is placed on the line.
- **Harder / 10:** T1 roll up (target above) | T2 roll down (target below) | T3 3-digit hills, missing tens digit for rounding to the nearest 100 is not used: keep to tens, with carry (19_ to 200).
- **Build:** round/look 10 (widened); G3-PV-4. ball tens 1-9 (T3 10-99), target = that ten or the next; 6 of the 10 digits shown, 1-5 of them right. Answer: chosen digits `5,7,9`. id = tens+target+pebbles.

### 46. Round It Right · `round-it-right`
- **Scene:** a tide board of four numbers with their rounded hundreds.
- **Friend:** Plouf checks the board.
- **Play:** tap the wrong line, type its right hundred.
- **Right / Wrong:** right, the tide settles. Wrong, that number is shown on a line between two hundreds.
- **Harder / 10:** T1 3-digit | T2 a number ending 50 | T3 4-digit, wrong line rounded to ten or carried wrongly.
- **Build:** round/look 100; G3-PV-5. 101-949 | 101-999 | 1001-9999; exactly one wrong. Answer: `line;hundred`. id = numbers+wrong line.

### 47. Round-To Maker · `syllabus-g3-rounds-to-nearest-100`
- **Scene:** a bridge end marked "rounds to 700" and dials to make a number.
- **Friend:** Plouf needs a plank that fits.
- **Play:** turn the dials, then Check.
- **Right / Wrong:** right, the plank drops in. Wrong, your number is drawn on a line with its nearest hundred.
- **Harder / 10:** T1 any | T2 "the smallest" or "the biggest" | T3 4-digit targets, and "with tens digit 4".
- **Build:** round 100; G3-PV-5. target 100-900 | 100-900 | 1000-9900. Any number with floor(n/100 + 0.5) x 100 = target (and condition). Answer: `n`. id = target+condition.

### 48. Which Hundred Snap · `which-hundred-snap`
- **Scene:** a rope between two hundred posts, a float.
- **Friend:** Plouf throws the float.
- **Play:** move the float with ±1 and ±10 to where the number sits, then tap the nearer post.
- **Right / Wrong:** right, the float snaps to the post. Wrong, the distance to both posts is counted.
- **Harder / 10:** T1 tens numbers | T2 any, near the middle | T3 4-digit, no midpoint mark.
- **Build:** round/sort 100; G3-PV-5. T1 multiples of 10 | T2 101-999 | T3 1001-9999; .50 only with the halfway sign. Placement tolerance ±5. Answer: `position;hundred`. id = n.

### 49. Digit Slide · `digit-slide`
- **Scene:** a place-value dock grid with digit boats.
- **Friend:** Plouf pushes the lever x10 or x100.
- **Play:** "slide left" / "slide right" moves all boats one column; "0" drops a zero buoy in an empty column; then Check.
- **Right / Wrong:** right, boats moor. Wrong, one cube of each digit is shown becoming ten.
- **Harder / 10:** T1 x10, 2-digit | T2 x10 and x100 | T3 3-digit, numbers with zeros, ÷10 of round numbers.
- **Build:** shift/pick [10,100]; G3-PV-6. n 2-99 | 2-99 | 10-999; product under 100,000. Answer: the number in the grid. id = n+op.

### 50. Zero Count Forecast · `where-did-the-zero-go`
- **Scene:** a number and a multiplier buoy, empty lockers for digits.
- **Friend:** Plouf builds the lockers before the tide.
- **Play:** plus and minus lockers to the number of digits of the answer, then fill the digits.
- **Right / Wrong:** right, zeros float in. Wrong, digits shift column by column into place.
- **Harder / 10:** T1 x10 | T2 x100, inputs with zeros | T3 x1000 and "? x 100 = 4,500".
- **Build:** shift/undo [10,100] (1000 in T3); G3-PV-6. n 2-999. Answer: `lockers;number`. id = n+factor+direction.

### 51. Curtain Column Peek · `four-digit-place-peek`
- **Scene:** a block warehouse of 4 bays, one behind a curtain; the number is on the door.
- **Friend:** Plouf holds the curtain.
- **Play:** drop blocks into a tray for the hidden bay with +/-.
- **Right / Wrong:** right, the curtain rises. Wrong, it rises and tray blocks fill the bay, extra or missing shown.
- **Harder / 10:** T1 one bay | T2 hidden bay empty (zero) | T3 two curtains, or visible bay holds 10+ (regrouped).
- **Build:** compose zeros; G3-PV-7. n 1000-9999. Answer: hidden counts `3` or `3;0`. id = n+hidden bays+regroup.

### 52. Tallest Tower Rank · `thousand-block-stack`
- **Scene:** three block towers (cubes, flats, rods, units) without numbers.
- **Friend:** Plouf wants them from smallest to largest.
- **Play:** tap towers in order.
- **Right / Wrong:** right, water rises tower by tower. Wrong, the numbers appear and the first unequal column lights.
- **Harder / 10:** T1 differ in thousands | T2 same thousands, zero columns | T3 4 towers, one with more units but smaller.
- **Build:** blocks zeros; G3-PV-7. 1000-9999. Answer: order `2,0,1`. id = numbers.

---

## G4: Million Avenue

### 53. Million Number Words · `syllabus-g4-extends-place-value-to-millions`
- **Scene:** a big digit sign on a tower and floating word barges.
- **Friend:** Plouf is the announcer.
- **Play:** tap word chips in order to name the number (chip = a whole group, "three million").
- **Right / Wrong:** right, the sign lights. Wrong, the sign splits into millions, thousands and ones groups with each chip under its group.
- **Harder / 10:** T1 to 999,999 | T2 millions with an empty group | T3 reverse: words given, type the number.
- **Build:** digit/value; G4-PV-1. 10,000-999,999 | 1,000,000-9,999,999 | 1,000,000-99,999,999. French chips need correct agreement ("quatre-vingts", "cents", "millions"): build number-to-words for en and fr in the game. Chips: the right groups plus 2-3 traps. Answer: the number named `3482000`. id = n+direction.

### 54. Skyline Makeover · `digit-value-sort`
- **Scene:** a tall number sign with a tide mark "rise by 30,000".
- **Friend:** Plouf wants the tower changed with one digit.
- **Play:** tap a digit, dial it with +/-.
- **Right / Wrong:** right, floors slide up. Wrong, old and new stand in columns with the difference.
- **Harder / 10:** T1 rise, 5 digits | T2 fall | T3 7 digits, difference in words.
- **Build:** digit/place; G4-PV-1. difference d x 10^p with no carry. Answer: the new number. id = n+difference.

### 55. Squash the Sum · `expanded-form-builder`
- **Scene:** a press squeezing expanded planks into a number plate.
- **Friend:** Plouf works the press.
- **Play:** type the standard number on the pad.
- **Right / Wrong:** right, the plate stamps. Wrong, your digits and the planks line up by column.
- **Harder / 10:** T1 5 digits | T2 empty places and planks out of order | T3 forms like 4 x 100,000 and decimals to thousandths (also G5-PV-6 reuse).
- **Build:** expanded/type; G4-PV-2 (reused G5-PV-6). T1 10,000-99,999 | T2 to 9,999,999 | T3 products, or o.ttt decimals. Answer: `number`. id = terms.

### 56. Rung Multiplier · `ten-times-ladder`
- **Scene:** a lighthouse ladder; a number with two equal digits lit.
- **Friend:** Plouf climbs.
- **Play:** tap "climb" one rung per place from the right digit to the left one, then tap x10, x100, x1,000, x10,000.
- **Right / Wrong:** right, the lamp shines. Wrong, both digits drop into columns with their worths.
- **Harder / 10:** T1 neighbours | T2 gaps of 2-3 | T3 "÷" wording and decimals (3.3, 0.55).
- **Build:** tenTimes; G4-PV-2. digit 1-9; gap 1 | 1-3 | 1-4. Factor buttons include 2 distractors (x2, x20). Answer: factor. id = number+places.

### 57. Shade the Grid · `decimal-place-value-hundredths`
- **Scene:** fountain basins: whole squares, a 10 x 10 basin.
- **Friend:** Plouf asks for 2.71 buckets.
- **Play:** +/- wholes, +/- strips, +/- small squares.
- **Right / Wrong:** right, the fountain plays. Wrong, the shaded parts are read place by place.
- **Harder / 10:** T1 tenths | T2 hundredths with zero tenths (1.05) | T3 words and "13 tenths".
- **Build:** decimal/place upto 2; G4-PV-3. 0.1-2.9 | 0.01-3.99 | same. Answer: value `2.71`; any mix with that value. id = value+form.

### 58. Split the Block · `hundredths-magnifier`
- **Scene:** one big cube on a slipway with a water cutter.
- **Friend:** Plouf wants a piece of a certain size.
- **Play:** "cut in ten" goes down a size; then take pieces with +/- to make the asked amount; finally tap the piece's name.
- **Right / Wrong:** right, pieces float. Wrong, ten pieces rejoin to show the size.
- **Harder / 10:** T1 one cut, "3 tenths" | T2 two cuts, "4 hundredths", "20 hundredths" | T3 start from a block of ten; "how many hundredths in 3 tenths".
- **Build:** decimal/digit upto 2; G4-PV-3. counts 1-9 (T2-T3 up to 40). Answer: `cuts;count;name` with name `whole|tenth|hundredth`; any equivalent size and count accepted. id = ask.

### 59. Fix the Decimal Sum · `syllabus-g5-extends-place-value-right-of-decimal`
- **Scene:** a plank walk "3.47 = 3 + 4/10 + 7/10" with one rotten plank.
- **Friend:** Plouf will not step on it.
- **Play:** tap the wrong term, build the right one (numerator and denominator 10 or 100).
- **Right / Wrong:** right, the walk holds. Wrong, the terms are shaded on grids and compared.
- **Harder / 10:** T1 wrong denominator | T2 wrong digit or swapped | T3 decimals as terms (0.4 + 0.07), zero tenths.
- **Build:** decimal/value upto 2; G4-PV-3 (grade G4 in activity.json). 1.11-9.99; exactly one wrong. Answer: `termIndex;num/den`; equivalent fraction (40/100) accepted. id = number+error.

### 60. Because Landmark · `round-to-the-landmark`
- **Scene:** a canal map with two landmark lighthouses and a boat at the number.
- **Friend:** Plouf asks "why here?".
- **Play:** tap the lighthouse, then build the reason: tap the deciding digit and "5 or more" or "less than 5".
- **Right / Wrong:** right, the boat docks. Wrong, the midpoint buoy shows which side the boat is on.
- **Harder / 10:** T1 nearest 1,000 | T2 10,000 and 100,000 | T3 carry (398,500), nearest million.
- **Build:** round any; G4-PV-4. 1,000-9,999,999. Reason is two buttons and a digit, not a sentence. Answer: `landmark;placeIndex;hi|lo`. id = n+unit.

### 61. Which Place Was Rounded? · `rounding-place-chooser`
- **Scene:** a number goes into a tunnel and a rounded one comes out.
- **Friend:** Plouf watches the tunnel.
- **Play:** tap the column (tens to millions).
- **Right / Wrong:** right, the tunnel lights. Wrong, the number is rounded to the tapped place to show the other result.
- **Harder / 10:** T1 distinct results | T2 zeros in the number | T3 carry, and two numbers that share one place.
- **Build:** round any/look; G4-PV-4. 1,000-999,999 | to 9,999,999. Accept every place whose rounding gives the shown result. Answer: the unit `10000`. id = n+unit.

### 62. Double Machine Combo · `syllabus-g4-multiplies-divides-by-10-100-1000`
- **Scene:** two linked water mills with labels, one empty mill to replace both.
- **Friend:** Plouf wants to save a mill.
- **Play:** choose x or ÷ and 1, 10, 100, 1000 for the single mill, then type a test output.
- **Right / Wrong:** right, one mill does the work. Wrong, a number is run through both and yours.
- **Harder / 10:** T1 same direction | T2 opposite (x100 then ÷10) | T3 three mills, decimal inputs.
- **Build:** shift [10,100,1000]; G4-PV-5 (reused G3-PV-6, G4-PV-6). n 2-999; combined factor within 1/1000-1000. x1 is one button. Answer: `op;factor;output`. id = mills+n.

### 63. Fill the Machine Log · `digit-slider-machine`
- **Scene:** a mill with a rule plate and a log of three rows.
- **Friend:** Plouf records.
- **Play:** tap a blank row, type it.
- **Right / Wrong:** right, the log closes. Wrong, the row's digits slide across columns.
- **Harder / 10:** T1 x10, x100 | T2 ÷10, ÷100 whole results | T3 x1000, one blank input.
- **Build:** shift/pick [10,100,1000]; G4-PV-5. inputs 2-999 (whole results). Answer: blanks in row order `4500,70`. id = rule+inputs.

### 64. Whole or Point? · `shift-or-zero-trap`
- **Scene:** two chutes, a whole-cube chute and a split-cube chute (with a point).
- **Friend:** Plouf drops the cards.
- **Play:** tap a division card, tap a chute; 4 cards.
- **Right / Wrong:** right, water runs. Wrong, the digits slide and a point appears or not.
- **Harder / 10:** T1 ÷10 | T2 ÷10, ÷100, zeros that mislead (4,050 ÷ 100) | T3 includes ÷1000 and x cards.
- **Build:** shift/pick, ops widened to div; G4-PV-6. n 20-99,000; 1-3 whole per round. Answer: sorter string `c0:whole,c1:point`. id = card set.

### 65. Crate Packer · `undo-the-shift`
- **Scene:** a barge loaded with bricks, crates of 10, 100 (and 1,000).
- **Friend:** Plouf packs.
- **Play:** pick the crate size asked, +/- crates in big and small steps, Check.
- **Right / Wrong:** right, barge empties. Wrong, the crates' total is shown against the load.
- **Harder / 10:** T1 ÷10 | T2 ÷100 | T3 "? crates of 100 = 4,500" and two sizes.
- **Build:** shift/undo [10,100]; G4-PV-6. load = count x size, count 2-99 (T3 to 999, keypad). Answer: crate count. id = load+size.

---

## G5: Decimal Docks

### 66. Twin Totals · `digit-shift-machine`
- **Scene:** six rafts with expressions, three platforms.
- **Friend:** Plouf pairs the rafts.
- **Play:** tap a raft, tap a platform; equal values share one.
- **Right / Wrong:** right, platforms lock. Wrong, each raft's value appears in columns.
- **Harder / 10:** T1 whole numbers | T2 decimals | T3 ÷ and x by 1,000, one odd raft bin.
- **Build:** shift [10,100,1000] decimals; G5-PV-1. base 0.5-999; 3 distinct values. Answer: partition as `0:a,...` judged by grouping, platform names free. id = raft set.

### 67. Point Slip Hunt · `powers-of-ten-slider`
- **Scene:** a lock with four stepped pools, each a step of moving the point.
- **Friend:** Plouf follows the water.
- **Play:** tap the step that slipped, then type the right final answer.
- **Right / Wrong:** right, the lock drains. Wrong, digits move one column per step.
- **Harder / 10:** T1 x10, x100 | T2 ÷, wrong direction | T3 powers written 10³, one step too far.
- **Build:** shift/pow decimals; G5-PV-1. n 0.04-999.9. Exactly one slip. Answer: `step;value`. id = n+op+slip.

### 68. Grow or Shrink? · `bigger-or-smaller-sorter`
- **Scene:** a tide gauge with two boats, "bigger" (up arrow) and "smaller" (down arrow).
- **Friend:** Plouf watches the tide.
- **Play:** tap a calculation card, tap a boat; 4 cards, no results shown first.
- **Right / Wrong:** right, tide follows. Wrong, the result is worked and marked on the gauge.
- **Harder / 10:** T1 0.1 | T2 0.01 mixed with 10, 100 | T3 decimals times decimals by 0.1 and "same size" card (x1).
- **Build:** shift/size; G5-PV-2. n 2-99. Both kinds each round. Answer: sorter string `c0:up,...`. id = cards.

### 69. Same Job Twin · `scale-down-slider`
- **Scene:** a gear with "6 x 0.01" and a rack of gears to match.
- **Friend:** Plouf needs a twin gear.
- **Play:** choose x or ÷, choose 10 or 100, then type the value.
- **Right / Wrong:** right, gears mesh. Wrong, both run on a hundred grid.
- **Harder / 10:** T1 x0.1 | T2 x0.01, ÷0.1 | T3 decimal n, ÷0.01.
- **Build:** shift [0.1,0.01]; G5-PV-2. n 2-99 | 0.5-99.9. Answer: `op;k;value`. id = expression.

### 70. Stack the Tens · `exponent-tower-tens`
- **Scene:** a crane stacking "x10" blocks; a power on the flag such as 3 x 10⁴.
- **Friend:** Plouf counts floors.
- **Play:** +/- floors (no value shown), then type the value of the top.
- **Right / Wrong:** right, the tower lights. Wrong, each floor's value is written going up.
- **Harder / 10:** T1 10^1 to 10^6, and k x 10^e | T2 10⁰ and 10^a x 10^b | T3 value given, set the floors.
- **Build:** powers/read; G5-PV-3. e 0-7, k 1-9. Answer: `floors;value`. id = expression+direction.

### 71. Zero Counter Wall · `ten-power-match`
- **Scene:** a harbour wall painted 100,000; power buoys.
- **Friend:** Plouf counts with a paint roller.
- **Play:** tap zeros to mark them (optional), tap the power.
- **Right / Wrong:** right, the buoy ties on. Wrong, the power is unrolled as 10 x 10 x ...
- **Harder / 10:** T1 10 to 1,000,000,000 and 1 | T2 k x 10ⁿ | T3 words ("ten million") and 10 x 10 x 10 strips.
- **Build:** powers/write; G5-PV-3. e 0-9; k 2-9 in T2 and in half of T1 rounds from 4. Power buttons e±2. Answer: `k;e`. id = k+e+form.

### 72. Place Ladder Hop · `nearest-hundredth-hopper`
- **Scene:** three lily pads: ones, tenths, hundredths; a number 4.376.
- **Friend:** Plouf's frog waits.
- **Play:** type the rounding of the original number at each pad.
- **Right / Wrong:** right, the frog crosses. Wrong, a zoomed line shows that place's two neighbours.
- **Harder / 10:** T1 clear cases | T2 9s that carry (2.96) | T3 pads in mixed order, a trap where rounding twice would differ (2.447).
- **Build:** decLine/roundDec; G5-PV-4. 3 decimals, 0.001-99.999. Always round from the original (say so on screen). Keep zeros: `3.0`. Answer: `4;4.4;4.38`, compare by value. id = n+order.

### 73. Double Target Maker · `syllabus-g5-rounds-decimals-to-given-places`
- **Scene:** two harbour flags: "1 d.p. = 3.5" and "2 d.p. = 3.47".
- **Friend:** Plouf wants a boat number that fits both.
- **Play:** dial a number with three decimals.
- **Right / Wrong:** right, both flags rise. Wrong, the failing flag shows your number rounded.
- **Harder / 10:** T1 any | T2 "the smallest" or "biggest" | T3 targets ending 0 or 9 (3.0 and 2.97).
- **Build:** roundDec; G5-PV-4. choose n first so targets are compatible. Accept every 3-decimal number meeting both (and condition). Answer: `n`. id = targets+condition.

### 74. Precision Dial · `how-precise-is-enough`
- **Scene:** a job card with a number and its allowed error ("12.348 m, within 0.1 m"), a dial of places.
- **Friend:** Plouf wants the roughest rounding that still does the job.
- **Play:** turn the dial (1,000 to 0.001), type the rounded number.
- **Right / Wrong:** right, the plank fits. Wrong, the error of your rounding is drawn against the allowed gap.
- **Harder / 10:** T1 lengths, crowds | T2 money and time, tighter | T3 the rougher place also happens to work (value near a round number).
- **Build:** precision (widened with a stated tolerance); G5-PV-5. unit = largest power of ten with |round(x) - x| ≤ tolerance, so it is computed, not judged by taste. Answer: `unit;value`. id = x+tolerance.

### 75. Up, Down or Nearest · `round-to-fit-the-job`
- **Scene:** three signposts (up arrow, down arrow, both arrows), job cards with pictures.
- **Friend:** Plouf hands out jobs.
- **Play:** tap a card, tap a sign, then type the number for one card.
- **Right / Wrong:** right, jobs get done. Wrong, the job is acted out: not enough tiles, shelf too long.
- **Harder / 10:** T1 buy, fit | T2 report-a-number cards added | T3 decimals and "packs of" jobs.
- **Build:** precision; G5-PV-5. text pool of at least 8 jobs per kind in en and fr, numbers generated. 3 cards per round, one of each kind. Answer: `c0:up,c1:down,c2:near;value`. id = jobs+numbers.

### 76. Worth Row Writer · `decimal-place-value-chart`
- **Scene:** pearl shells in columns ones, tenths, hundredths, thousandths.
- **Friend:** Plouf counts pearls.
- **Play:** under each digit, set numerator and pick denominator 1, 10, 100, 1000.
- **Right / Wrong:** right, pearls string together. Wrong, that column is shaded on a grid.
- **Harder / 10:** T1 2 places | T2 3 places with a zero | T3 fraction row given, type the decimal.
- **Build:** decimal/place upto 3; G5-PV-6. 0.11-9.999. Equivalent fractions accepted. Answer: `n/d,...` or the decimal. id = number+direction.

### 77. Same Digit Lineup · `thousandths-magnifier`
- **Scene:** four buoys like 0.5, 0.05, 5, 0.005.
- **Friend:** Plouf lines them up.
- **Play:** tap buoys from least to most.
- **Right / Wrong:** right, buoys light in a row. Wrong, each is drawn under a magnifier in its column.
- **Harder / 10:** T1 3 buoys | T2 4, with 0.50 look-alikes | T3 words and fractions mixed (5 hundredths, 5/1000).
- **Build:** decimal/digit upto 3; G5-PV-6. digit 1-9; places 1 to -3. Answer: order `3,1,0,2`; equal values either way. id = digit+forms.

### 78. Decimal Duel · `decimal-order-duel`
- **Scene:** two water tanks with column gauges, no clock.
- **Friend:** Plouf referees.
- **Play:** tap the first column where they differ, then crown the bigger (or "same").
- **Right / Wrong:** right, the winner spouts. Wrong, columns compare left to right.
- **Harder / 10:** T1 same length | T2 different lengths (0.45, 0.5) | T3 three places, equal pairs (0.70, 0.7), "which is smaller".
- **Build:** compare/dec; G5-PV-7. 0-99 whole. Answer: `col;a|b|eq` (`none;eq`). id = pair+ask.

### 79. Zoom and Drop · `decimal-zoom-line`
- **Scene:** a line 0 to 1 with a zoom glass.
- **Friend:** Plouf drops an anchor.
- **Play:** tap zoom on a segment to go deeper, move the anchor with ± one tick, then drop.
- **Right / Wrong:** right, the anchor holds. Wrong, the line zooms to the right place.
- **Harder / 10:** T1 hundredths | T2 thousandths (0.305) | T3 wholes to 9, trailing zero forms (0.350).
- **Build:** decLine; G5-PV-7. T1 0.01-0.99 | T2 0.001-0.999 | T3 to 9.999. No coordinate readout on the anchor. Answer: value placed. id = target.

---

## G6: Power Skyline

### 80. Light the Real Digits · `digit-highlighter`
- **Scene:** a lighthouse sign, each digit a lamp.
- **Friend:** Plouf lights the lamps.
- **Play:** tap the significant digits.
- **Right / Wrong:** right, the beam turns. Wrong, the first non-zero digit is pointed out and counting runs from it.
- **Harder / 10:** T1 leading zeros | T2 inside zeros | T3 trailing zeros after a point (0.04050).
- **Build:** sigfig/catch; G6-PV-1. 1-5 figures; no whole numbers ending in 0. Answer: digit positions `2,3,4`. id = number.

### 81. Sig Fig Bins · `which-digits-count`
- **Scene:** number crates and bins 1, 2, 3, 4 figures.
- **Friend:** Plouf stacks the crates.
- **Play:** tap a crate, tap a bin; 4 crates.
- **Right / Wrong:** right, crates stack. Wrong, the counted digits light on the crate.
- **Harder / 10:** as game 80.
- **Build:** sigfig/count; G6-PV-1. 1-4 figures; at least 2 different bins per round; no ambiguous integers. Answer: sorter string `c0:3,...`. id = crate set.

### 82. Cut and Snap · `sf-snap`
- **Scene:** a long number on a plank and a water cutter.
- **Friend:** Plouf cuts.
- **Play:** tap a gap to cut after the n-th figure, then type the rounded number.
- **Right / Wrong:** right, the plank fits. Wrong, the next digit is lit with "5 or more goes up".
- **Harder / 10:** T1 1 s.f. | T2 2-3 s.f., small decimals | T3 carry (9.96 to 2 s.f. = 10), large numbers need zeros.
- **Build:** sigfig/round; G6-PV-2. 0.001-99,999. Answer: `cutIndex;value` by value. id = x+k.

### 83. Same Rounding Twins · `round-or-wrong`
- **Scene:** three pairs of buoys and a flag "2 s.f.".
- **Friend:** Plouf ties twins together.
- **Play:** tap every pair that rounds to the same value, then type that value for one.
- **Right / Wrong:** right, twins are roped. Wrong, both members are rounded under each pair.
- **Harder / 10:** T1 1 s.f. | T2 2 s.f. | T3 3 s.f., twins across a carry.
- **Build:** sigfig/round; G6-PV-2. 1-2 twin pairs among 3. Answer: `0,2;value`. id = pairs+k.

### 84. Quick Estimate Check · `measure-to-sf`
- **Scene:** a tile order "4.8 x 21" on a dock.
- **Friend:** Plouf needs a fast guess before buying.
- **Play:** type each factor rounded to 1 s.f., type the estimate; after Check the exact product sails in beside it.
- **Right / Wrong:** right, the order goes. Wrong, each rounding is shown on a line.
- **Harder / 10:** T1 whole numbers | T2 decimals | T3 division with friendly quotients, small factors (0.52).
- **Build:** precision (new numbers); G6-PV-3. factors 1.1-99 (T3 0.11-999). Answer: `a;b;estimate`. id = factors+op.

### 85. Too Exact Headline · `how-precise-headline`
- **Scene:** a newspaper of three headlines, each with its source ("counted by guessing, good to 2 figures" shown as a lens with 2 marks).
- **Friend:** Plouf is the editor.
- **Play:** tap each headline that claims more figures than its source, type the trimmed number.
- **Right / Wrong:** right, the paper prints. Wrong, the extra figures are smudged out.
- **Harder / 10:** T1 one bad | T2 up to two | T3 decimals and measures, a headline that is already fine but looks exact.
- **Build:** precision (with stated figures); G6-PV-3. k 1-3 from the lens. Text pool of 12 or more headlines, numbers generated. Answer: `i:value,...`. id = headlines+numbers.

### 86. Planet Distance Writer · `planet-scale-cards`
- **Scene:** a dome telescope with a planet and its distance in full.
- **Friend:** Plouf writes the log.
- **Play:** build A with digit buttons and point, set the exponent with +/-.
- **Right / Wrong:** right, the planet glows. Wrong, your value written in full is lined up with the distance.
- **Harder / 10:** T1 one decimal | T2 two decimals | T3 reverse: standard form given, type in full.
- **Build:** standard/toStd big; G6-PV-4. A 1.0-9.99; n 3-9. Made-up moons and probes, or rounded real distances marked "about". Answer: `A;n` or full number. id = A+n+direction.

### 87. Standard Form Sorter · `standard-or-not`
- **Scene:** two sheds "standard form" (tick) and "not yet" (cross), crates of numbers.
- **Friend:** Plouf sorts.
- **Play:** tap a crate, tap a shed; then repair one wrong crate by dialling A and n.
- **Right / Wrong:** right, doors shut. Wrong, the rule 1 ≤ A < 10 is shown on a ruler.
- **Harder / 10:** T1 clear | T2 A = 10 or 0.9 traps | T3 negative exponents and non-power-of-ten bases (2 x 5³).
- **Build:** standard/isStd; G6-PV-4. 4 crates, 1-3 correct. Answer: sorter string `...;A;n`. id = crates.

### 88. Exponent Shelves · `biggest-by-exponent`
- **Scene:** a shelf tower, one shelf per exponent, number jars.
- **Friend:** Plouf tidies.
- **Play:** tap jars from smallest to biggest; they fly to their exponent shelf.
- **Right / Wrong:** right, shelves light. Wrong, exponents are compared, then A on a shared shelf.
- **Harder / 10:** T1 3 jars | T2 4, two on a shelf | T3 negative exponents.
- **Build:** standard/order; G6-PV-5. A 1.1-9.9; n 3-9 (T3 -5 to 8). Answer: jar order `2,0,3,1`. id = jars.

### 89. Make It True · `giant-showdown`
- **Scene:** two giant block statues "3 x 10^? > 9 x 10⁷" with a sign.
- **Friend:** Plouf asks for the smallest exponent (or biggest).
- **Play:** +/- the exponent, Check.
- **Right / Wrong:** right, the statue grows past. Wrong, both are written in full, lined up.
- **Harder / 10:** T1 smallest with > | T2 < and biggest | T3 negative exponents, unknown on the right.
- **Build:** standard/compare; G6-PV-5. A, B 1.1-9.9; n 3-9 (T3 -5 to 8). One answer because smallest/biggest is asked; when A = B use ≥ never. Answer: exponent. id = A+B+n+side.

### 90. Tiny Power Pairs · `exponent-match-up`
- **Scene:** bubbles with powers on one side, decimals on the other (face up).
- **Friend:** Plouf pops matched bubbles.
- **Play:** tap a power, tap its number; 4 pairs.
- **Right / Wrong:** right, bubbles pop. Wrong, the power is unrolled as dividing by 10.
- **Harder / 10:** T1 10⁻¹ to 10² | T2 to 10⁻⁴ with 10⁰ | T3 fractions too (1/1000) and 3 x 10⁻².
- **Build:** powers/write neg; G6-PV-6. e -4..3; k 1-9 (T3, and half of T1 from round 4). Answer: sorter string `p0:d2,...`. id = card set.

### 91. Label the Columns · `place-value-ladder`
- **Scene:** a crane boom with five bare column plates and power tags.
- **Friend:** Plouf hangs the plates.
- **Play:** tap a tag, tap a column.
- **Right / Wrong:** right, the boom swings. Wrong, each column is shown as ten times the one to its right.
- **Harder / 10:** T1 10² to 10⁻² window | T2 other windows, one digit sitting in a column as anchor | T3 tags as decimals and fractions.
- **Build:** powers/read neg (widened); G6-PV-6. window of 5 (T1 4 to 5) inside 10⁵..10⁻⁴, one plate pre-labelled, 2 extra tags. Answer: exponents left to right `3,2,1,0,-1`. id = window+anchor+form.

### 92. Zoom Step Counter · `powers-of-ten-zoom`
- **Scene:** a ruler under water and a tiny shell labelled 0.003.
- **Friend:** Plouf zooms.
- **Play:** tap "zoom x10" until the shell fills one tick (or zoom out), then pick digit and power.
- **Right / Wrong:** right, the shell is named. Wrong, each zoom level shows its tick size.
- **Harder / 10:** T1 k x 10⁻¹..10⁻³ | T2 to 10⁻⁶ | T3 two figures (0.00045 = 4.5 x 10⁻⁴).
- **Build:** standard/fromStd (engine) for small numbers; G6-PV-6. k 1-9 (T3 1.1-9.9); e -1..-6. Answer: `k;e`. id = k+e.

---

## Unlisted practice games (no grade yet)

Four older drill activities are in `catalogue/unlisted.json`: no grade, no skill. They are designed so the island is complete; whether to build them is an open point. Proposed variant in brackets.

### 93. Power Pipes · `place-value-multiply-divide-ten` (g4)
- **Scene:** a plumbing panel: a number, a pipe label (x10, ÷100...), an empty output tank.
- **Friend:** Plouf turns the valve.
- **Play:** type the output; a chain of two pipes in later rounds.
- **Right / Wrong:** right, the tank fills. Wrong, digits shift across a column chart.
- **Harder / 10:** T1 x10, x100 | T2 x1000, ÷10, ÷100 | T3 ÷1000, decimals (4.7 x 100).
- **Build:** old tiers 1-5; n 1-999, one decimal in T3. Unlike 63: one free calculation, chains, no log. Answer: value. id = n+ops.

### 94. Tide Marks · `place-value-powers-of-ten` (g3)
- **Scene:** a tide pole with the water at a number; a wave card "+1,000".
- **Friend:** Plouf rides the wave.
- **Play:** dial the new tide mark.
- **Right / Wrong:** right, the water settles there. Wrong, the columns of old and new are compared.
- **Harder / 10:** T1 ±1, ±10 | T2 ±100 | T3 ±1,000 up to 999,999.
- **Build:** old tiers; operand 1-99 | 10-9999 | 100-999999; never negative. Answer: value. id = n+op.

### 95. Buoy Rounding · `place-value-rounding` (g4)
- **Scene:** a boat at a number on a line with two bare buoys.
- **Friend:** Plouf moors the boat.
- **Play:** type the two buoys, then tap the nearer one.
- **Right / Wrong:** right, the boat ties up. Wrong, the midpoint appears.
- **Harder / 10:** T1 nearest 10, 100 | T2 1,000 | T3 1 and 2 decimal places.
- **Build:** old tiers; 0-999 | to 99,999 | 0.00-9.999. Exact multiples are skipped. Answer: `low;high;chosen`. id = n+unit.

### 96. City Census · `place-value-understanding` (g4)
- **Scene:** a census desk with column bins and a number.
- **Friend:** Plouf counts residents.
- **Play:** alternate: fill columns with digit tiles from a description ("7 thousands, 2 ones"), or type one digit's value.
- **Right / Wrong:** right, the census is stamped. Wrong, the columns are read.
- **Harder / 10:** T1 to hundreds | T2 to millions | T3 ones to thousandths.
- **Build:** old tiers 1-5; distinct non-zero digits plus zeros by omission. Answer: number or value. id = kind+number+place.

---

## Check

### Maths, plan and engine problems (fixed in the designs above, to confirm)

| Game | Problem in the plan or engine | Fix |
|---|---|---|
| 17 Bundle the Hundred | Counting tens to 100 is the same question every time. | Rods already on the belt, larger orders, loose cubes. |
| 45 Tip the Hill | "Every ones digit that rounds up" is always 5-9: one question. | Roll up or down to a named ten, six random pebbles. |
| 70 Stack the Tens, 71 Zero Counter, 91 Columns, 92 Zoom | Only 4 to 9 different questions in the engine or plan. | Multiples k x 10ⁿ, more windows and exponents. |
| 8 Ten-Rod Shop, 10 Crane Budget | 9 prices and 9 teens: fewer than 10 questions. | Rods already paid; pre-placed pieces; price 100. |
| 1-3 K | The old scenes draw the slip tags and choose among cards. | Kept frames, child builds; 10 distinct patterns. |
| 61 Which Place Was Rounded | 398,500 gives 400,000 for two places. | Accept every place that gives the shown result. |
| 89 Make It True | Many exponents make the comparison true. | Ask the smallest or the biggest. |
| 74 Precision Dial | "Roughest that does the job" is a matter of taste. | A stated allowed error makes it computable. |
| 85 Too Exact Headline | "Falsely precise" is undefined. | Each headline states how many figures its source knows. |
| 78 Decimal Duel | The plan has a timer: no time limit allowed. | No clock. |
| 49, 62-66 powers of ten shifts | "Add zeros" is wrong for decimals. | Digits move columns; zeros only fill empty whole places. |
| 72 Place Ladder | Rounding the previous rounding gives wrong results (2.447). | Always round the original, shown on screen. |
| 73 Double Target | Two targets can be incompatible. | Targets are generated from a number. |
| 92 Zoom Step Counter | Engine `fromStd` is mostly large numbers. | Small numbers only, generated in the game. |
| 45, 46, 48 rounding | Halfway has no "nearer". | Half-up sign shown before any 5 round. |
| 25, 36, 57, 58 | Several writings of one value. | `judge()` accepts any correct build or equal fraction. |

### Can be won by guessing

- **Two or three choices:** 4, 15, 43, 61, 68. Fix: tap every matching raft (4), build the swapped number first (15), several cards per round (43, 68), round the tapped place (61 only after a wrong try).
- **Pick one of three or four:** 14, 29, 62, 82. Fix: several houses and tap all (14), rule plus output (29), type a test output (62), type the rounded number (82).
- **Yes or no:** 83 (three pairs plus a typed value), 25 (four crates), 87 (repair one crate).
- **Keep pressing until it works:** 5, 16, 92. Fix: the child decides when it is fewest and types the number (16); no live count (5); digit and power must still be chosen (92).

### Too alike (same engine family)

| Games | How they differ |
|---|---|
| 1, 2, 3, 4 ten-frames | Light windows / count the hidden part / recall a flash / pick matching rafts. |
| 9, 10, 11, 12, 13 G1 builds | Build / build within a limit / fix a wrong tower / name blocks / match. |
| 16, 24, 27 regroup | Make fewest blocks / break to a target / fill a missing count. |
| 17, 8 tens | Fill a hundred / pay a price. |
| 28, 29, 30, 31, 32, 33 step | Move on a chart / find the rule / fill floors / move a flat / turn a wheel / find wrong sums. |
| 39, 40, 41, 42 step | Choose hops / work backwards / predict changed places / order results. |
| 43-48 rounding | Sort / explain the rule / find digits / spot an error / make a number / place on a line. |
| 49, 50, 62-66 shifts | Slide digits / count digits / one mill for two / machine log / sort / pack crates / pair equal values. |
| 74, 75, 84, 85 precision | Allowed error / direction of rounding / estimate / trim headlines. |

16 and 24, and 80 and 81, are the closest; if fewer games are ever wanted, merge 81 into 80 first.

### Age fit

- **K:** all four play without reading (spoken request, numerals and pictures). Dark/lit counting to 10 is at the top of K.
- **G2:** games 20 and 29 need a short reading line: speaker button, one line per clue.
- **G3:** 37 T3 (43 hundreds) is the upper edge.
- **G4:** 53 number words are long in French: chips are whole groups.
- **G5:** 74 allowed-error wording is new for children: show it as a ruler gap.
- **G6:** 86 A x 10ⁿ and 90 negative powers: tier 1 stays positive.

### Catalogue and competency points (report only, nothing changed)

- The four unlisted games (93-96) have no grade, no skill and version 1.0.0; their competency ids (`math.place-value.multiply-divide-ten`, `powers-of-ten`, `rounding`, `understanding`) are not the grade-skill ones. They overlap the shift games (62-66) and the rounding and digit games: the owner may retire them instead, but `src/curriculum.ts` scores four place-value competencies from them, so retiring needs that changed too.
- `place-value-powers-of-ten` is in fact add and subtract 1, 10, 100, 1000: the id misleads.
- G5-PV-1 to -7 and G6-PV-6 skills list `math.decimals.rounds-decimals-to-given-places`; most of their activities use `math.place-value.extends-place-value-right-of-decimal`.
- `powers-of-ten-zoom` (G6, negative powers) claims the rounding competency.
- K games use `math.number-sense.preschool-ten-frame`; `preschool-teen-numbers` (G1) uses a number-sense id.
- `syllabus-g5-extends-place-value-right-of-decimal` is graded G4 (catalogue `regrade: g5`).
- `syllabus-g3-multiplies-by-10-100-mentally` is in the PV plan and reused by G3-PV-6, but its folder is on the `mental-fluency` island: not designed here.
- Catalogue `decision: REDESIGN` rows are covered by these designs; titles in `strings` should follow the plan.
