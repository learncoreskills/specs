# Fractopia: scene designs for the 127 games

Draft for the owner (2026-12-31). Same shape as [chartlands.md](chartlands.md) and [proportia.md](proportia.md), with a **Build** line per game. Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed. The folder holds 130 activities: 127 are designed here, 3 are [retired](#retired-activities-3-not-built).

## The island in one page

Fractopia is a cosy bakery country of fair shares. Miettou, a small bread mouse, and friends are waiting for equal shares of bread, cakes, pizzas, strips and bricks.

| Grade | Place | Where Miettou is | How the island grows | Games |
|---|---|---|---|---|
| K | Crumb Corner | under the table, waiting for a crumb | a tablecloth, two plates | 7 |
| G1 | Bun Lane | at the first bakery window | stalls, a knife board, stepping stones | 16 |
| G2 | Slice Market | at the market counter | brick wall, a little train, a ruler path | 29 |
| G3 | Brick Oven Yard | by the oven with a peel | hundred trays, a washing line, a running track | 16 |
| G4 | Pastry Workshop | rolling dough on the workbench | towers, jugs, balance scales | 20 |
| G5 | Great Bakery Hall | head baker on a stool | two-way grids, a slicer machine, metronomes | 22 |
| G6 | Night Bakery | counting the till under the moon | helium balloons, snail race, remainder log | 17 |

Miettou is the only friend on the island.

## Shared by all games

- **Screen (390x700):** goal card with the order and a speaker button at the top, one bakery counter in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; lines, markers and dials have minus and plus buttons. Dragging is optional. `answer()` is non-null as soon as anything is chosen.
- **Miettou:** brings the order, stays off the objects, never hints.
- **Right:** everyone gets the same crumb and Miettou nibbles. **Wrong:** the pieces are laid over each other (or side by side on one bar) so the difference shows; the child tries again.
- **No live readout of the judged quantity.** No counter, meter or label shows the number being asked for before Check.
- **Rounds:** 10 per game, all different, 3 tries, no time limit, no reaction speed. Chance never decides right or wrong.
- **Sorting rounds** hold several cards (4 to 6) with at least two different bins used, so one guess cannot win.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond; shaded parts also carry hatching).
- **K games:** no reading needed: pictures, icons on buttons, speaker button reads the goal.
- **Notation:** fractions are drawn stacked (`F.frac`); mixed numbers as whole plus stacked part. Judged strings are language-neutral: `3/4`, `1 1/2`, `-1/6` (ASCII minus), decimals with a dot. French screens show decimals with a comma (`0,333…`); `judge()` also turns a comma into a dot. The speaker reads fractions as words ("trois quarts", "three quarters"), never "3 slash 4". No money formats on this island: coins are fraction coins (`1/2`, `1/4`).
- **Frame:** `worlds/fractopia/` does not exist yet (only `worlds/Fractopia.md`). Copy the Chartlands frame; one variant per grade; helpers listed in the spec's implementation.md.
- **Art:** bread, cakes, pizzas, strips and bricks drawn in SVG with theme tokens.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3). Inside a session, rounds 1 to 3 use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number, picture and variant of the question. The shell re-rolls a repeated id, so each tier of each game needs well over 10 ids.
- **Answer strings:** one value `3/4`; several fields `a;b`; lists `a,b,c`; card sorting uses `F.sorter` format `card:bin,...`. "By value" means any equivalent fraction counts; "exact" means the written form matters.
- Compare fractions by cross-multiplying integers, never with floats.
- "Source" is the old file in `shared/fractopia-games/` (`families.ts`, `arith.ts`, or the named family file): ranges only. `index.ts` is deleted by the builder; the shared files are not.
- **Port** (all K and most G1 games): the mechanic already exists as a good bundle game (React scene in `shared/scenes/fractopia/games/`). Keep its rules and tier tables, redraw it in the frame. None has a `game.html` yet.
- Denominator pools ("P(n)") are `denPool(n, tier)` of `arith.ts`: P2 = {2,3,4} | {2,3,4,6,8} | {2,3,4,5,6,8,10}; P3 = {2,3,4,5,6,8} | {2,3,4,5,6,8,10} | {2..10,12}; P4+ = {2,3,4,5,6,8} | {2,3,4,5,6,8,10,12} | {3..10,12}.

## Keepsakes: one little pastry per skill

| Grade | Skill number: pastry |
|---|---|
| K | 1 crumb roll, 2 jam tart, 3 pretzel, 4 sugar bun |
| G1 | 1 sesame bun, 2 cinnamon swirl, 3 madeleine, 4 croissant, 5 shortbread, 6 apple puff, 7 brioche, 8 gingerbread |
| G2 | 1 pizza bite, 2 waffle, 3 ladyfinger, 4 long eclair, 5 macaron, 6 donut, 7 cannelé, 8 pancake, 9 strudel, 10 cupcake, 11 biscotti |
| G3 | 1 churro, 2 sugar cube cake, 3 baklava, 4 mille-feuille, 5 fruit slice, 6 kouign-amann, 7 financier, 8 baguette, 9 sablé, 10 tartlet, 11 linked rings, 12 whole loaf |
| G4 | 1 layer cake, 2 petit four, 3 scale cookie, 4 opera cake, 5 stacked choux, 6 marble loaf, 7 linzer, 8 clafoutis, 9 checker biscuit, 10 muffin, 11 market pie |
| G5 | 1 twin cherries, 2 plaited loaf, 3 roulade, 4 croquembouche, 5 galette, 6 flapjack, 7 lattice pie, 8 slicer wafer, 9 nesting tarts, 10 half moon, 11 meringue |
| G6 | 1 star biscuit, 2 frost cookie, 3 pocket pie, 4 double decker, 5 snail roll, 6 cross bun, 7 spiral danish, 8 gold crown cake |

G3 skills in this table follow catalogue ids `G3-FR-1` to `G3-FR-12`; others follow their ids in order.

---

## K: Crumb Corner

All seven are **ports** of existing, live bundle games; no reading needed.

### 1. Fair Cake Check · `fair-cut-or-not`
- **Scene:** two (T3: three) cut cake pieces on a cloth. **Friend:** Miettou and a second plate wait.
- **Play:** tap a piece, then another, to lay one on the other ("turn" button from T2); tap the two-equal-plates button (fair) or the one-big-one-small button (not fair).
- **Right / Wrong:** right, both are served. Wrong, the pieces are laid corner on corner and the extra part glows.
- **Harder / 10:** big difference, same way | one turned, smaller difference | three pieces, turned, small difference.
- **Build:** source `cakeCheck.ts` (shapes strip, corner, slant, wedge; SIZE and GAP tables). Answer `fair|unfair`. About half fair. id = shape+sizes+turns.

### 2. Fold It Flat · `fold-the-half`
- **Scene:** a pastry sheet with numbered corner dots. **Friend:** Miettou holds the rolling pin.
- **Play:** tap a corner, then a target dot; the sheet folds (unfold to try again); tap "they match".
- **Right / Wrong:** right, one side is named "a half" aloud. Wrong, the overhang stays coloured and striped.
- **Harder / 10:** upright sheets | turned sheets, slanted fold lines | one fold already there, find a different one.
- **Build:** source `foldFlat.ts` (TIERS shapes and turns). Answer `half` when the fold matches, else `uneven|sticks|old`. id = shape+turn+old crease.

### 3. Half Baskets · `half-or-not`
- **Scene:** biscuits on a belt, one part iced; baskets "a half" (half-moon icon) and "not a half" (crossed icon). **Friend:** Miettou waits at the belt's end.
- **Play:** tap a biscuit, tap a basket.
- **Right / Wrong:** right, the baskets are carried off. Wrong, the wrong biscuit's two sides are laid on each other.
- **Harder / 10:** 4 biscuits, 4 parts or 2 | 5 biscuits, 3 or 4 parts | 6, turned. Every round has an unequal two-part cut.
- **Build:** source `halfBaskets.ts` (LEVELS). Answer: one letter per biscuit `ynny`. id = biscuit set.

### 4. Fold Twice, Find Four · `fold-halves-quarters`
- **Scene:** a pastry and a sliding fold line. **Friend:** Miettou and three friends.
- **Play:** move the line with minus and plus and a "turn line" button, tap "fold", again on the folded pastry, open it, tap one part, tap the quarter card (four friends icon).
- **Right / Wrong:** right, four friends each get one. Wrong, the four parts are stacked and the leftovers stick out.
- **Harder / 10:** square or rectangle | diamond and circle, turned | the quarters must be squares, strips or triangles (shown as a picture).
- **Build:** source `quarterFold.ts`. Answer `quarter|half|whole|uneven|shape`. id = shape+turn+start lines+target.

### 5. Fill the Pizza Box · `pizza-quarters`
- **Scene:** an empty box, loose slices of several sizes, 2 or 4 friend faces. **Friend:** Miettou holds the lid.
- **Play:** tap a slice to put it in, tap it to take it out; then tap the picture card: one of two, or one of four.
- **Right / Wrong:** right, each friend takes a slice. Wrong, slices are laid over each other or the gap is striped.
- **Harder / 10:** round box, halves and quarters | thirds and sixths as decoys | long box, fifths too.
- **Build:** source `pizzaBox.ts` (SIZES in sixtieths). Answer `15+15+15+15=q` (slices biggest first, `h|q`). Only 2 or 4 friends: vary topping (8), box colour and offered sizes so rounds differ. id = friends+topping+sizes order+shape.

### 6. Toy Box Deal · `half-of-my-toys`
- **Scene:** toys and two boxes (star, heart). **Friend:** Miettou and a pal wait by the boxes.
- **Play:** tap a box to drop the next toy (tap a toy to take it back), then tap a number button.
- **Right / Wrong:** right, both friends hug their box. Wrong, the two boxes' toys line up in two rows, one to one.
- **Harder / 10:** up to 8 on spots | up to 10, heaped | lids shut.
- **Build:** source `toyDeal.ts`; widen T1 totals to 2,4,6,8, T2 4-12, T3 6-12; 5 toys. Answer `4+4=8`-style `star+heart=said`, right when star = heart = said = total/2. id = total+toy.

### 7. The Missing Plate · `half-the-set`
- **Scene:** one plate with half of the snacks, one empty, a snack basket. **Friend:** Miettou owns the empty plate.
- **Play:** tap the basket to add, tap a snack to remove.
- **Right / Wrong:** right, both friends eat. Wrong, the plates' snacks pair up and the odd ones hop.
- **Harder / 10:** ten-frame spots, total up to 8 | heaped, up to 10 | first half under a lid, total spoken and drawn as dots.
- **Build:** source `missingPlate.ts`; widen halves to 1-4 | 2-5 | 2-6; 5 snacks. Answer: number on the second plate. id = half+snack.

---

## G1: Bun Lane

Fifteen are ports of existing bundle games; Find the Whole is new.

### 8. Fair or Left Over? · `fair-halves-sort`
- **Scene:** three toy baskets and two friends; bins "fair halves" and "one left over". **Friend:** Miettou rolls the baskets in.
- **Play:** tap two toys (or "pair them") to line them up; for each basket pick the number each friend gets, or "one left over".
- **Right / Wrong:** right, the friends wheel off. Wrong, the basket's toys line up in two rows.
- **Harder / 10:** 2-10 toys, pair them | 7-15, tick them | 9-20, number only.
- **Build:** source `pairOff.ts` (PAIR_LEVELS). Answer per basket `4-x-3`. id = sorted sizes+toys.

### 9. Strip Stack · `fold-and-compare`
- **Scene:** a half strip on the table and a pile of quarter strips. **Friend:** Miettou holds the end.
- **Play:** tap the pile to lay a quarter strip, tap a strip to take it back.
- **Right / Wrong:** right, the edges line up and snap. Wrong, too short or too long shows against the goal strip.
- **Harder / 10:** slide straight onto the strip | pile waits until Check | goal is a written card (`1/2`, `2/4`, "a half").
- **Build:** source `stripStack.ts` (STRIP_CASES, PILE_MAX 6). Answer `2q`. Cases are few: vary strip flavour (6), round or long loaf and head start so 10 rounds differ. id = case+flavour+shape.

### 10. Flip and Pair · `fraction-card-match`
- **Scene:** face-down cards: unit fraction signs and shaded pictures. **Friend:** Miettou flips with you.
- **Play:** tap two cards; a pair stays up. When the signs are paired, name the spare picture with a sign button.
- **Right / Wrong:** right, the cards become biscuits. Wrong, the two cards are laid over each other.
- **Harder / 10:** circles, 2 pairs | 3 pairs, mixed shapes, one unequal-shading decoy | word cards, unequal-part decoy.
- **Build:** source `flipPair.ts` (halves, thirds, quarters). Answer: the spare's fraction `1/3` (only after all pairs). id = shapes+signs+spare.

### 11. Slice It Right · `fraction-pizza-orders`
- **Scene:** a ticket, a plate with slices, spare plates. **Friend:** Miettou is the customer.
- **Play:** tap a plate (four equal, three equal, four unequal), tap spaces to add or remove slices; T3 also name what was served.
- **Right / Wrong:** right, order up. Wrong, served slices are laid on a four-quarter outline.
- **Harder / 10:** ticket in digits | in words, choose the plate | "leave 1/4 empty", name the served part.
- **Build:** source `sliceFix.ts`. Answer `four:3` or `four:3:3`. id = ticket+outline+start plate and slices.

### 12. Name the Stone · `g2-count-halves-quarters`
- **Scene:** a hopper on stepping stones. **Friend:** Miettou is the hopper.
- **Play:** "hop", then tap the right name of the landing stone among three.
- **Right / Wrong:** right, the stone lights. Wrong, a quarter ruler under the path counts the hops.
- **Harder / 10:** halves | quarters (2/4 or 1/2) | hops of mixed size. 5 hops a round.
- **Build:** source `stoneNames.ts` (STARTS, HOPS). Answer: landing values in quarters `3-4-5-6-7`. id = start+hops.

### 13. Build the Part · `quarter-the-cubes`
- **Scene:** an order "1/4 of 12", a heap of sugar cubes, plates, a tower spot. **Friend:** Miettou brings the order.
- **Play:** tap the heap to stack a cube, tap the tower top to remove. No count shown.
- **Right / Wrong:** right, the tower gets icing. Wrong, the cubes deal into d equal plates.
- **Harder / 10:** heap already in d columns | plates to share on, also 2/3 and 3/4 | loose heap only.
- **Build:** source `buildPart.ts` (PART_LEVELS). Answer: cubes in the tower. id = n+d+total.

### 14. Look-Alike Cuts · `same-share-different-shape`
- **Scene:** square cakes cut in many ways; boxes Halves, Thirds, Quarters, and from T2 "not equal". **Friend:** Miettou carries the boxes.
- **Play:** tap a cake, tap a box.
- **Right / Wrong:** right, lids close. Wrong, that cake's pieces are lifted and stacked.
- **Harder / 10:** plain cuts, 3 boxes | grid shown, "not equal" | one hard shape per tray.
- **Build:** source `shareSort.ts` (LEVELS, CUTS). Answer: one letter per cake `hqtqn`. id = tray.

### 15. Paint Three Quarters · `shade-three-quarters`
- **Scene:** cupboard doors made of tiles. **Friend:** Miettou holds the paint.
- **Play:** choose a door (T2+), tap three parts to paint, then set the sign `_/_` with two dials.
- **Right / Wrong:** right, the door swings open. Wrong, the painted parts move next to three equal quarters.
- **Harder / 10:** strips or windows | with one unequal door | three doors, two nearly equal.
- **Build:** source `doorPaint.ts`. Answer `a:3:3/4`. Target is always 3/4 (the skill): vary layouts, turns, door order, paint colour. id = layouts+turns+colour.

### 16. Line Cutter · `shape-splitter`
- **Scene:** a sandwich or pizza and a knife. **Friend:** Miettou and 1 to 3 friends wait.
- **Play:** tap a mark to place a knife line, tap it to remove.
- **Right / Wrong:** right, equal shares slide to friends. Wrong, the biggest and smallest share are laid over each other and the food wobbles.
- **Harder / 10:** squares shown, halves | plain sandwich or pizza, halves to quarters | stepped sandwich (count squares).
- **Build:** source `lineCutter.ts`. Answer: share sizes biggest first `4+4+4`. id = mode+shares+heights.

### 17. Ring the Groups · `syllabus-g1-half-and-quarter-of-a-set`
- **Scene:** animals on the sand. **Friend:** Miettou shepherds them.
- **Play:** tap animals then "ring" to close a group ("undo" removes); half first, then quarters, giving the number each time.
- **Right / Wrong:** right, the groups march off. Wrong, the rings line up side by side.
- **Harder / 10:** rows of four | scattered | say the number before ringing.
- **Build:** source `ringGroups.ts`; widen T1 totals to 4,8,12; T2 8,12,16; T3 12,16,20; 6 animals. Answer `4.4-4-2.2.2.2-2` (rings and numbers). id = total+animal+spots.

### 18. Fill the Track Labels · `syllabus-g2-counts-in-halves-and-quarters`
- **Scene:** a boardwalk of posts with missing number signs. **Friend:** Miettou walks it.
- **Play:** tap a sign card, tap an empty post (two cards are extra).
- **Right / Wrong:** right, Miettou walks to the end. Wrong, the steps are counted aloud from the first sign.
- **Harder / 10:** 6 posts, 2 empty, step told, pizza pictures | quarters, 3 empty | 7 posts, 4 empty, step not told.
- **Build:** source `trackLabels.ts` (GAPS). Answer: placed quarter values `3-5`. id = start+step+gaps.

### 19. Find the Whole · `syllabus-g2-finds-fraction-of-a-quantity`
- **Scene:** a small tray of cubes labelled "this is 1/4 of my pile", an empty table. **Friend:** Miettou lost the rest.
- **Play:** tap "add one more tray" or "take one back"; then Check. No running total or fraction shown.
- **Right / Wrong:** right, the pile is wrapped. Wrong, the built pile splits into d plates, too many or too few.
- **Harder / 10:** 1/2 and 1/4, group 2-3 | 1/3, group 2-4 | also type the whole's size, and 3/4 of the pile shown (find one quarter first).
- **Build:** new; replaces the `ofSet` question. d in 2,3,4; group 2-6. Answer: whole size `12` (trays × group). id = n+d+group+cube colour.

### 20. Write the Sign · `syllabus-g2-reads-writes-fractions-and-matches-pictures`
- **Scene:** a shaded cake and an empty two-box sign. **Friend:** Miettou writes the shop sign.
- **Play:** tap a box, tap a digit.
- **Right / Wrong:** right, the sign hangs. Wrong, the picture's parts are counted, then the shaded one.
- **Harder / 10:** captions "coloured / all" | no captions, digits to 6 | unequal-looking layouts that are fair (count equal parts).
- **Build:** source `signWrite.ts` (d 2,3,4; circle, bar, square). Answer `1/3` exact. id = shape+d+shaded position.

### 21. Fix the Wobbly Cut · `syllabus-g2-splits-shapes-into-equal-shares`
- **Scene:** cut food with one line in the wrong place. **Friend:** Miettou pulls a face.
- **Play:** tap a line to pick it up, move it with minus and plus, only one line may move.
- **Right / Wrong:** right, shares slide apart. Wrong, the pieces are laid over each other.
- **Harder / 10:** bar in halves | quarters, find the bad line | thirds, no squares, one share is double.
- **Build:** source `wobblyCut.ts`. Answer: share sizes `4+4+4`. id = food+cuts.

### 22. Pick the Cutter · `syllabus-g2-thirds-quarters-fifths`
- **Scene:** a loaf and a shelf of cutters. **Friend:** Miettou orders "thirds".
- **Play:** tap a cutter, tap the loaf to stamp; Check.
- **Right / Wrong:** right, the pieces are handed out. Wrong, the stamped pieces are stacked.
- **Harder / 10:** straight slices | squared loaf, different fair shapes | two loaves, same name cut two ways.
- **Build:** source `cutterPick.ts`. Answer one code per loaf `4e+3e`. id = order+shelf.

### 23. Coin Swap · `two-quarters-make-a-half`
- **Scene:** a swap machine, a purse of `1/2` and `1/4` coins (round half and quarter shapes). **Friend:** Miettou feeds the machine.
- **Play:** read the order (only halves, only quarters, fewest coins, exactly n coins); plus and minus coins in the out tray; Check.
- **Right / Wrong:** right, the machine pays out. Wrong, both trays' coins are assembled into circles side by side.
- **Harder / 10:** whole-coin swaps, shaped coins | mixed purse, fewest coins | coins labelled only, exact count.
- **Build:** source `coinSwap.ts` (SWAP_CASES, max 4 halves, 7 quarters). Answer `2h1q`. Widen cases so each tier has 12 or more rule+purse pairs. id = rule+purse+n.

---

## G2: Slice Market

### 24. Plate Showdown · `bigger-slice-battle`
- **Scene:** two plates of same-size slices with fraction flags. **Friend:** Miettou referees.
- **Play:** write each plate's fraction with a top-number dial, then tap the plate with more (or "same").
- **Right / Wrong:** right, the winner's flag rises. Wrong, slices line up one to one.
- **Harder / 10:** d 3-6 | d to 8 with equal pairs | only flags, no slices until Check.
- **Build:** source `compare` (use same denominator, the G2-FR-6 skill); d from P2, at least 3. Answer `a;b;winner` (`a|b|eq`). id = d+tops.

### 25. Fix the Fraction Ticket · `colour-the-fraction`
- **Scene:** a bakery ticket (`3/4`) beside a cake picture that disagrees. **Friend:** Miettou frowns at it.
- **Play:** change one thing: top dial, bottom dial, or tap pieces to shade.
- **Right / Wrong:** right, the ticket is stamped. Wrong, parts are counted (bottom), then shaded ones (top).
- **Harder / 10:** shading wrong | a number wrong, picture fixed | either may be fixed.
- **Build:** source `shade`; d from P2, n 1 to d−1. Picture or ticket off by one slip (top, bottom, rest). Answer `top;bottom;shadedCount;partCount`; right when top = shaded and bottom = parts, keeping the locked side. id = ticket+picture+shape.

### 26. Odd Slice Out · `equal-or-not-split`
- **Scene:** four identical cakes cut differently, one slice lit on each, all called `1/d`. **Friend:** Miettou was promised that slice.
- **Play:** tap the cake whose lit slice is not really `1/d`; "lay on the others" rotates a copy.
- **Right / Wrong:** right, the fair three are served. Wrong, the slices are laid on a fair `1/d`.
- **Harder / 10:** clearly unequal | strips and triangles look different yet fair | lit slice has the right shape but wrong size.
- **Build:** source `fairCut`; d 2-4 | 2-6 | 3-8. Exactly one odd. Answer: cake index `c2`. Then tap the reason icon ("too big" / "too small") from T2: `c2;big`. id = d+four cuts+order.

### 27. Fold for Twins · `fold-and-match-halves`
- **Scene:** a strip shaded one half (T2+: other fractions). **Friend:** Miettou holds one end.
- **Play:** tap "fold in 2/3/4" to make finer creases, then dial the new name `_/_`.
- **Right / Wrong:** right, the twin strip appears. Wrong, your fraction is drawn under the strip, edge against edge.
- **Harder / 10:** halves to 4, 6, 8 | 1/3, 1/4 doubled | 2/3, 3/4 with the target bottom given only.
- **Build:** source `catch eq`; bases 1/2 (T1) | 1/3,2/3,1/4,3/4 | plus 2/5, 3/5; factor 2-4, bottom ≤ 16. Answer exact `n/d` with the folded bottom. id = base+factor+colour.

### 28. Spot the True Bar · `fraction-bar-match`
- **Scene:** a fraction card over four bars. **Friend:** Miettou holds the card.
- **Play:** tap the one bar that shows it; "lay against ruler" is not offered before Check.
- **Right / Wrong:** right, the bar is bagged. Wrong, parts are checked for equal size, then counted.
- **Harder / 10:** wrong counts | one bar with unequal parts | two unequal bars and a swapped top/rest.
- **Build:** source `nameIt bar`; d P2, n 1 to d−1. Distractors: unequal, wrong count, complement. Answer `b0..b3`; T3 rounds ask two cards, `b1,b3`. id = fraction+four bars.

### 29. Crate Shop · `fraction-of-a-set-shop`
- **Scene:** a stock of rolls and crates. **Friend:** Miettou is the shopper.
- **Play:** plus and minus the number of crates (rolls deal out evenly), then tap how many crates to hand over.
- **Right / Wrong:** right, crates are loaded. Wrong, crates and share are compared with the card's two numbers.
- **Harder / 10:** 1/2, 1/4 | 1/3, 3/4 | 2/3, 3/5, total up to 40.
- **Build:** source `ofSet`; d 2-5, each 2-8, total ≤ 24 | 40. No count label on the crates handed over. Answer `crates;given` (`4;3`) where crates must be d or a multiple that splits n/d exactly; judge by rolls handed = n/d of total. id = n+d+total+goods.

### 30. Line Up the Cars · `fraction-order-train`
- **Scene:** train cars with same-bottom fractions out of order. **Friend:** Miettou drives.
- **Play:** tap a car, tap a coupling slot.
- **Right / Wrong:** right, the train leaves. Wrong, each car fills with its pieces and the first wrong pair bumps.
- **Harder / 10:** 3 cars | 4 | 5, biggest first.
- **Build:** source `order sameDen`; d in 5,6,8,10,12. Answer: list `1/8,3/8,5/8`. id = d+tops+direction.

### 31. Slide to the Spot · `fraction-ruler-slider`
- **Scene:** a 0 to 1 bread ruler with equal ticks. **Friend:** Miettou sits on the marker.
- **Play:** minus and plus move the marker one tick.
- **Right / Wrong:** right, a flag pops. Wrong, the parts from 0 are counted.
- **Harder / 10:** all ticks labelled faintly (T1 halves, quarters: only 0, 1) | ends only | ruler cut finer than the card (2/3 on sixths).
- **Build:** source `hopTo max 1`; d P2, target 1..d. Never label the target tick. Answer: value by value. id = fraction+ticks.

### 32. Snap the Strips · `fraction-strip-join`
- **Scene:** two strips of the same parts. **Friend:** Miettou brings the glue.
- **Play:** tap "snap", then dial the joined strip's fraction.
- **Right / Wrong:** right, one long loaf. Wrong, parts are counted one by one; bottom stays.
- **Harder / 10:** d 3-4 | to 8 | to 10, second strip hidden until snapped.
- **Build:** source `bricks add`; d≥4 from P2 (T1 also 3), sum < d. Answer exact `n/d` (same bottom). id = a+b+d.

### 33. Add a Wagon · `fraction-train-past-one`
- **Scene:** unit wagons `1/d`, a station sign with the target. **Friend:** Miettou loads.
- **Play:** "add wagon" and "remove"; wagons carry no running count.
- **Right / Wrong:** right, the train whistles. Wrong, wagons group into wholes of d.
- **Harder / 10:** targets up to 1 | past 1 (5/4) | target as mixed number.
- **Build:** source `hopTo max 2 den 2,3,4`; widen d to 2,3,4,5,6; target 1..2d. Answer: wagons count as `n/d`. id = target+d.

### 34. Wall Twin Hunt · `fraction-wall-twins`
- **Scene:** a fraction wall. **Friend:** Miettou on a ladder.
- **Play:** one brick run glows (`1/2`); tap bricks in another row to build the same length.
- **Right / Wrong:** right, both rows light. Wrong, a plumb line drops from the glowing end.
- **Harder / 10:** halves and quarters | thirds and sixths | 3/4, 2/5 and pick which row works.
- **Build:** source `bricks eq`; bases 1/2,1/3,2/3,1/4 | plus 3/4,1/5,2/5,3/5,5/6; k 2-4, bottom ≤ 12. Answer `row;count`. id = base+row asked.

### 35. Program the Climber · `half-step-staircase`
- **Scene:** a staircase of half steps, a robot baker, a flag. **Friend:** Miettou holds the remote.
- **Play:** set direction (up or down) and number of half steps; "run".
- **Right / Wrong:** right, robot reaches the flag. Wrong, it walks there and names each step.
- **Harder / 10:** up only | down too | flag given as a mixed number, start not on a whole.
- **Build:** source `count den 2`; start and flag 0 to 4 (T3 6) in halves, different. Answer `up|down;steps`. id = start+flag.

### 36. Because Card · `justify-the-bigger`
- **Scene:** two cakes with the same top number. **Friend:** Miettou asks "why?".
- **Play:** tap the bigger (or smaller) one, then tap a reason picture-card ("fewer cuts, bigger pieces", "more cuts, smaller pieces", "bigger number, bigger piece").
- **Right / Wrong:** right, the card is pinned. Wrong, one piece of each is laid over the other.
- **Harder / 10:** top 1 | top 2-3 | "which is smaller", reasons shuffled.
- **Build:** source `compare sameNum`; n 1-4, d P2, different. Answer `a|b;reason`. id = n+d1+d2+asked.

### 37. Count and Name · `pizza-slice-names`
- **Scene:** a pizza cut into 6, 8 or 10 (and 3, 4, 5, 12). **Friend:** Miettou counts along.
- **Play:** tap slices to mark them counted (no number appears), then tap the card naming one slice.
- **Right / Wrong:** right, a slice goes to Miettou. Wrong, the slices are numbered.
- **Harder / 10:** 3-6 slices | 6-10 | two slices shaded, name the shaded amount.
- **Build:** source `nameIt pizza`; cards: answer, 1/(d±1), d/1. Answer exact `1/8`. id = d+shaded+topping.

### 38. Catch the Wrong Hop · `quarter-step-line-hop`
- **Scene:** a frog's landing flags along a line in quarter steps, one wrong. **Friend:** Miettou watches with a net.
- **Play:** tap the wrong flag, then move it with minus and plus quarter buttons.
- **Right / Wrong:** right, the frog hops through. Wrong, hops are replayed one quarter at a time.
- **Harder / 10:** starts at 0 | crosses a whole | starts above 1, mixed numbers, 5 flags.
- **Build:** source `count den 4`; start 0 to 8 quarters, 4-6 flags, one off by ±1 or ±2 (never the first). Answer `index;value`. id = start+bad.

### 39. Guess the Share · `share-in-four-groups`
- **Scene:** a pile of acorn buns and 2, 3 or 4 squirrel plates. **Friend:** Miettou keeps the pile.
- **Play:** type how many each gets, then they deal out.
- **Right / Wrong:** right, squirrels munch. Wrong, the deal stops short or runs out.
- **Harder / 10:** 6, 8 on 2 plates | 12 on 3, 4 | 20 and 24, "three plates' worth" as well.
- **Build:** source `ofSet share`; d 2,3,4 (T3 5), each 2-6. Answer number. id = d+each+asked plates.

### 40. Mystery Top Number · `syllabus-g3-add-subtract-fractions-same-denominator`
- **Scene:** bar pictures of a sum or difference with one top number under a lid. **Friend:** Miettou dropped the lid.
- **Play:** dial the hidden top.
- **Right / Wrong:** right, the lid lifts. Wrong, bars are joined or cut with your number.
- **Harder / 10:** result hidden | second term hidden | first term hidden.
- **Build:** source `oven addSame` (and subSame); d P2 ≥ 3, result 1..d. Answer number. id = a+b+d+op+hidden.

### 41. Fits in the Gap · `syllabus-g3-compares-fractions-same-numerator-denominator`
- **Scene:** two fraction posts with a gap. **Friend:** Miettou is the builder.
- **Play:** tap every card that fits between them (1 or 2 of 4), then Check.
- **Right / Wrong:** right, planks bridge the gap. Wrong, all are drawn as bars in a column.
- **Harder / 10:** same bottom | same top | gap of one side given as 0 or 1.
- **Build:** source `compare sameDen` widened to sameNum. Posts differ by at least 2 steps. Answer: sorted chosen list; all fitting cards required. id = posts+cards.

### 42. Pour the Tenths · `syllabus-g3-counts-in-tenths`
- **Scene:** jars marked only empty and full, a ladle of `1/10`. **Friend:** Miettou pours jam.
- **Play:** "pour" and "pour back"; no number on the jar until Check.
- **Right / Wrong:** right, lid on. Wrong, the jar's tenth lines appear and are counted aloud.
- **Harder / 10:** up to 10/10 with faint tenth lines | no lines | past a whole into a second jar (13/10, `1 3/10`).
- **Build:** source `count den 10`; target 1-9 | 1-10 | 11-20. Answer tenths as `n/10`. id = target+written form+jam.

### 43. Hundred Grid Columns · `syllabus-g3-finds-equivalent-fractions-simplifies`
- **Scene:** a tray of 100 small squares and a tenths card. **Friend:** Miettou fills the tray.
- **Play:** tap a column to fill it (tap to empty), then dial the hundredths name.
- **Right / Wrong:** right, the two names sit together. Wrong, columns are counted by tens.
- **Harder / 10:** n/10 to n/100 | halves and fifths (1/2, 2/5) | given hundredths, find tenths.
- **Build:** source `oven simplify` replaced by the plan; n 1-9; T2 halves, fifths; T3 n0/100 to n/10. Answer `columns;number`. id = start+direction+colour.

### 44. Bakery Leftovers · `syllabus-g3-finds-quarter-and-three-quarters-of-20`
- **Scene:** trays of buns and a story card with icons ("3/4 sold"). **Friend:** Miettou minds the shop.
- **Play:** tap trays to clear the sold ones, type how many buns are left.
- **Right / Wrong:** right, the shutter closes. Wrong, one tray's buns are counted and copied.
- **Harder / 10:** 1/4 of 8, 12, 20 | 3/4 sold | 1/3, 2/3 of 6 and 12, "how many sold?".
- **Build:** source `ofSet`; d 3,4; total 8,12,16,20,24 (and 6,9,15). Answer `cleared;number`; judged by the number and trays = n. id = n+d+total+question.

### 45. Tick Mark Cards · `syllabus-g3-fraction-as-number-on-number-line`
- **Scene:** a 0 to 2 line with empty tick tags, fraction cards. **Friend:** Miettou pegs cards.
- **Play:** tap a card, tap a tick.
- **Right / Wrong:** right, tags flap. Wrong, unit steps are counted from 0.
- **Harder / 10:** halves | quarters with 4/4, 8/4 | thirds and sixths, two names on one tick.
- **Build:** source `readLine` widened (line to 2); d P2 ≤ 8; 4 cards. Answer sorter `3/4:t3,...` judged by value. id = d+cards.

### 46. Stack the Pieces · `syllabus-g3-understands-unit-and-non-unit-fractions`
- **Scene:** a tray with a target card (`3/4`) and piles of unit tiles of several sizes. **Friend:** Miettou carries the tray.
- **Play:** tap a pile to add a tile, tap a tile to remove. No counter.
- **Right / Wrong:** right, baked. Wrong, your tiles lie on the target's outline.
- **Harder / 10:** right size only offered first | three sizes offered | equivalent builds allowed (two 1/8 for 1/4).
- **Build:** source `nameIt`; d P2, n 2 to d−1 (T1 n from 1). Answer: tile list; right when sum equals target (T1-T2 also all of size 1/d). id = target+piles.

### 47. Slice Removal · `take-away-slices`
- **Scene:** a strip with 5 of 7 parts filled. **Friend:** Miettou asks for 2/7.
- **Play:** tap parts to lift them off, then dial what is left.
- **Right / Wrong:** right, Miettou takes the pieces. Wrong, lifted and left parts are counted.
- **Harder / 10:** from a whole | from a part | only the numbers, strip appears after Check.
- **Build:** source `bricks sub`; d≥4 P2, a 2..d−1 (or d), b < a. Answer `lifted;left` (`2;3/7`). id = a+b+d.

### 48. Hops to the Mark · `tenth-hop-line`
- **Scene:** a lily path 0 to 1 in tenths, a flag labelled `7/10`. **Friend:** Miettou rides the frog.
- **Play:** tap "hop" (and "hop back"); no hop counter, ticks unlabelled.
- **Right / Wrong:** right, landing splash. Wrong, hops are numbered in tenths.
- **Harder / 10:** flag as fraction | flag in words | path to 2, start not at 0 ("from 4/10, land on 11/10").
- **Build:** source `hopTo den 10`; target 1-9 | 1-10 | 1-20 with start. Answer landing `n/10`. id = start+target+wording.

### 49. Fill the Tenth Gaps · `tenths-strip-count`
- **Scene:** a row of tenth tiles with gaps. **Friend:** Miettou dropped some.
- **Play:** tap a gap, tap a card (or dial the top).
- **Right / Wrong:** right, the row clicks. Wrong, counting on from the last given tile.
- **Harder / 10:** one gap, below 1 | two gaps, crossing 10/10 | three gaps, counting back.
- **Build:** source `nameIt tenths`; start 0-15, row of 5-7; gaps 1-3. Answer list of filled `n/10` by value. id = start+direction+gaps.

### 50. Read the Flag · `which-fraction-is-this`
- **Scene:** a flag on a 0 to 1 line cut in equal parts. **Friend:** Miettou planted it.
- **Play:** dial `_/_` for the flag's place.
- **Right / Wrong:** right, the flag waves. Wrong, parts counted (bottom), then steps from 0 (top).
- **Harder / 10:** d 2-4 | to 8 | a line to 2, only 0, 1, 2 labelled.
- **Build:** source `readLine`; d P2 ≤ 8. Answer by value. id = d+position+line length.

### 51. Guess Then Stack · `which-pizza-more`
- **Scene:** two same-size pizzas cut differently, one slice (or n) lit on each. **Friend:** Miettou is hungry.
- **Play:** tap a guess, press "stack them", then tap the bigger one as the final answer (guess is never judged).
- **Right / Wrong:** right, Miettou takes the bigger. Wrong, the overlap is outlined.
- **Harder / 10:** unit slices | same top 2-3 | no stacking button: stack only after Check.
- **Build:** source `compare sameNum` (G2-FR-7 skill); n 1-3, d P2. Answer `a|b`. id = n+d1+d2+asked.

### 52. Less, One or More · `whole-as-fraction-sort`
- **Scene:** fraction cards dropping onto a shelf with three baskets (less than 1, exactly 1, more than 1; half, full, overflowing loaf icons). **Friend:** Miettou catches.
- **Play:** tap a card, tap a basket; 5 cards.
- **Right / Wrong:** right, baskets leave. Wrong, that card is built in whole loaves.
- **Harder / 10:** d 2-4 | d to 8, `3/1` | near misses (`7/8`, `9/8`, `8/4`).
- **Build:** source `catch whole` (three bins); d P2 and 1, tops 1..2d. Answer sorter string. id = card set.

---

## G3: Brick Oven Yard

### 53. Keep It Bigger · `bigger-slice-duel`
- **Scene:** a balance with a fixed fraction and `?/8` (or `3/?`). **Friend:** Miettou steadies it.
- **Play:** toggle every number chip that keeps the named side heavier, then Check.
- **Right / Wrong:** right, the beam holds. Wrong, a wrongly chosen or missed value is drawn as bars under the fixed one.
- **Harder / 10:** same bottom | same top | the other side must stay heavier, chips 1-12.
- **Build:** source `compare diffDen` replaced by the plan (same top or bottom only). Chips 1..12 (tops ≤ d for proper). 2 to 6 correct chips. Answer sorted list `5,6,7`. id = fixed+form+side.

### 54. Piece Machine · `build-the-fraction`
- **Scene:** a dough machine with two dials, "size of one piece" and "how many". **Friend:** Miettou pulls the lever.
- **Play:** set both, press "bake"; the bar appears only after Check.
- **Right / Wrong:** right, the loaf slides out. Wrong, your pieces come out beside the target outline.
- **Harder / 10:** target card `5/6` | target in words | target as a picture, or as a sum of unit fractions.
- **Build:** source `bricks build`; d P3 ≥ 3, n 2 to d−1. Answer `size;count` exact (`6;5`). id = n+d+form.

### 55. Zoom Lens Rocket · `fraction-hop-past-one`
- **Scene:** a 0 to 2 line with whole ticks only, a lens. **Friend:** Miettou flies a bread rocket.
- **Play:** plus and minus parts per whole, then plus and minus the rocket one tick.
- **Right / Wrong:** right, parks with a puff. Wrong, the steps are numbered in your cut.
- **Harder / 10:** halves, quarters | thirds to eighths, past 1 | mixed-number targets and cuts that are multiples (park 3/4 with eighths).
- **Build:** source `count den 2` replaced by the plan; d P3, target 1..2d, cuts 2-10. Answer position by value. id = target+form.

### 56. Find the Start · `fraction-line-lander`
- **Scene:** a line with only two pins (`3/4`, `5/4`) and flags 0, 1, 2 to place. **Friend:** Miettou has the flags.
- **Play:** tap a flag, move it tick by tick with minus and plus.
- **Right / Wrong:** right, flags wave. Wrong, unit steps from one pin are counted to your flag.
- **Harder / 10:** halves, quarters, one flag | two flags | thirds, fifths, pins not symmetric, three flags.
- **Build:** source `hopTo max 2`; d P3, two distinct pins. Ticks shown, unlabelled. Answer tick positions `0,4,8`. id = d+pins+flags asked.

### 57. Odd One Out of Line · `fraction-order-line`
- **Scene:** fraction cards pegged in order on a washing line, one misplaced. **Friend:** Miettou hangs washing.
- **Play:** tap the stray card, tap the gap where it belongs. "Bars underneath" only after Check.
- **Right / Wrong:** right, washing dries. Wrong, bars drop under each card.
- **Harder / 10:** same bottom, 4 cards | same top, 5 | mixed via halves-quarters-eighths, 6.
- **Build:** source `order unlike` restricted to the skill (same top or same bottom, T3 also benchmark halves). Exactly one moved. Answer final list. id = shown list.

### 58. Gap Finder · `fraction-take-away`
- **Scene:** two bars of tenths or eighths, one above the other. **Friend:** Miettou with a tape.
- **Play:** move two gap markers to the ends, then dial the difference.
- **Right / Wrong:** right, the gap piece pops out. Wrong, matched parts fade and the rest are counted.
- **Harder / 10:** eighths | tenths, sixths | a bar of more than one whole.
- **Build:** source `bricks sub`; d 4-10 (P3), a > b. Answer `n/d` with the same bottom. id = a+b+d.

### 59. Cover the Brick · `fraction-wall-match`
- **Scene:** one brick on a wall, a tray of brick sizes. **Friend:** Miettou the mason.
- **Play:** pick a size, lay copies end to end (plus, minus), then dial how many.
- **Right / Wrong:** right, mortar glows. Wrong, the overhang or gap is striped.
- **Harder / 10:** 1/2 in fourths, sixths, eighths | 1/3, 1/4, 2/3, 3/4 | some sizes cannot fit: choose one that does.
- **Build:** source `bricks eq` (half brick widened as listed); bottoms ≤ 12. Answer `size;count` (any size that fits, count matching). id = brick+offered sizes.

### 60. Stamp the Hundredths · `hundredths-grid-count`
- **Scene:** a tray of 100 squares and a card (`37/100`). **Friend:** Miettou holds the stamp.
- **Play:** "stamp a row of 10", "stamp one", "lift". No counter.
- **Right / Wrong:** right, sugar falls. Wrong, rows and singles are counted.
- **Harder / 10:** below 20 | any | card as tenths plus hundredths ("3 tenths and 7 hundredths") or `4/10`.
- **Build:** source `concept decToFrac` replaced by the plan; n 1-19 | 1-99 | 1-99. Answer stamped count. id = n+card form.

### 61. Lap Runners · `over-the-whole-wall`
- **Scene:** a round bread track in d sections, start line, lap flag. **Friend:** Miettou runs.
- **Play:** move the runner forward section by section for both legs, then dial where it ends as a fraction (laps included). The lap flag shows only that the start was passed, not a count.
- **Right / Wrong:** right, medal. Wrong, the two runs are laid on a straight line.
- **Harder / 10:** sum just past 1 | past 1 with bigger d | three legs, up to 2.
- **Build:** source `oven toImproper` replaced by the plan (G3-FR-6 add beyond one); d P3 ≥ 3, each term < 1, sum > 1. Answer by value (`7/5` or `1 2/5`). id = terms.

### 62. Chain Links · `parts-of-one-over-b`
- **Scene:** chains of unit links and fraction hooks. **Friend:** Miettou the chain smith.
- **Play:** tap a chain, tap a hook; 3 chains, 4 hooks.
- **Right / Wrong:** right, chains clink up. Wrong, links are counted and one link's size read.
- **Harder / 10:** bottom 2-5 | to 8 | hooks with same top but different bottom as traps, sums beyond 1.
- **Build:** source `shade unit`; d P3, count 1..d (T3 to d+2). Answer sorter string. id = chains+hooks.

### 63. Two Plates Full · `pizza-pieces-add`
- **Scene:** an empty box of 8 (or d) slices and 4 or 5 plates of slices with their fractions. **Friend:** Miettou has the box.
- **Play:** tap two plates to tip them in (tap to take back).
- **Right / Wrong:** right, lid shuts exactly. Wrong, gap or overflow shown.
- **Harder / 10:** fill a whole, plates with pictures | numbers only | fill a given part (`7/10`).
- **Build:** source `bricks add`; d 4,5,6,8,10,12; at least one pair works. Answer the two plate values sorted; any correct pair. id = target+plates.

### 64. Sticker Order Maker · `share-the-stickers-fractions`
- **Scene:** a sheet of stickers (20, 24...) and fraction cards. **Friend:** Miettou's friend needs exactly 15.
- **Play:** tap a card, "try it": stickers move; change freely, then Check.
- **Right / Wrong:** right, parcel sent. Wrong, the sheet splits into the card's d groups.
- **Harder / 10:** unit cards | non-unit | pick the card and type how many one group holds.
- **Build:** source `ofSet`; d 2,3,4,5,6,8,10, group 2-8. Since trying moves stickers, the try shows groups but no total. Answer card by value (T3 `card;group`). id = total+order+cards.

### 65. Rows of Ten · `ten-hundredths-make-a-tenth`
- **Scene:** loose hundredth squares and a board of ten rows. **Friend:** Miettou sweeps.
- **Play:** "fill a row" takes ten loose squares into a tenth strip; leftovers stay; type tenths and hundredths.
- **Right / Wrong:** right, strips stack. Wrong, one strip breaks back into ten.
- **Harder / 10:** 20-59 squares | 10-99 | 100-150 (a whole tray too: wholes, tenths, hundredths).
- **Build:** source `oven tenthsToHundredths` replaced by the plan. Answer `tenths;hundredths` (T3 `ones;t;h`). id = count.

### 66. Tenths Shadow Lines · `tenths-to-hundredths-zoom`
- **Scene:** two stacked lines, tenths above, hundredths below. **Friend:** Miettou holds a lamp.
- **Play:** move the top marker to the given tenth, then move the lower marker by ±10 and ±1; shadow shown after Check.
- **Right / Wrong:** right, the shadow lands on it. Wrong, the shadow falls and shows the true tick.
- **Harder / 10:** n/10 to ?/100 | past 1 (13/10) | hundredths to tenths (`70/100`).
- **Build:** source `oven tenthsToHundredths`; n 1-19 each tier so ids suffice. Answer `n/100` or `n/10` by value plus top marker: `7;70`. id = n+direction.

### 67. Catch the Whole · `whole-as-fraction-match`
- **Scene:** fraction cards on a cooling rack, one basket labelled `2`. **Friend:** Miettou holds the basket.
- **Play:** tap every card naming that point (tap again to drop), then Check. Nothing moves on a timer.
- **Right / Wrong:** right, basket full. Wrong, the card is built in whole loaves.
- **Harder / 10:** whole 1 | 1-3 | 1-5 with near misses (`9/4`, `6/2` for 2).
- **Build:** source `catch whole`; d 1-8, 6 cards, 2-3 correct. Answer sorted list. id = whole+cards.

### 68. Slice the Whole · `whole-wall-slices`
- **Scene:** whole bricks and a cutter. **Friend:** Miettou orders "cut into sixths".
- **Play:** plus and minus cuts, then type the fraction that all the slices make.
- **Right / Wrong:** right, slices rejoin with a click. Wrong, slices are counted against the brick.
- **Harder / 10:** one brick | two bricks (`12/6`) | three or four, or order given backwards ("`15/5` is how many bricks?").
- **Build:** source `oven wholesSlices`; d 2-12, wholes 1-4. Answer `cut;n/d` exact (T3 backwards: `n`). id = d+wholes+mode.

---

## G4: Pastry Workshop

### 69. Multiplier Gate · `syllabus-g4-generates-equivalent-fractions-and-simplifies`
- **Scene:** a fraction walks up to gates `×2 ×3 ×4 ×5 ×6`. **Friend:** Miettou opens gates.
- **Play:** tap a gate, then type the new top number.
- **Right / Wrong:** right, it passes with bars showing same length. Wrong, the bars are compared.
- **Harder / 10:** target bottom up to 12 | up to 30 | target top given instead, or simplify through a `÷` gate.
- **Build:** source `catch eq` replaced by the plan; base from 1/2,1/3,2/3,1/4,3/4,2/5,3/5,4/5,5/6,3/8; k 2-6. Answer `gate;n/d` exact. id = base+k+clue.

### 70. Peel It Down · `factor-peel-simplifier`
- **Scene:** `12/18` in a dough bubble, factor buttons 2, 3, 5, 7. **Friend:** Miettou peels.
- **Play:** tap a factor to divide both; "undo"; Check when nothing more works.
- **Right / Wrong:** right, the bubble pops. Wrong, a shared factor is ringed on both numbers.
- **Harder / 10:** one peel | two peels | three, including 7 and whole results over 1 excluded.
- **Build:** source `oven simplify` (base list in `arith.ts`), factor product 2-3 | 4-6 | 8-30. A factor not dividing both only shakes. Answer the current fraction, exact lowest terms. id = start.

### 71. Bundle Up · `syllabus-g5-simplifies-fractions-lowest-terms`
- **Scene:** a bar of 18 small parts, 12 shaded, and boxes. **Friend:** Miettou packs.
- **Play:** choose a bundle size with minus and plus, "box" it (boxes drawn; a wrong size leaves a broken box), dial the new fraction.
- **Right / Wrong:** right, ribbons tie. Wrong, the boxes show mixed colours or a bigger bundle still possible.
- **Harder / 10:** bundles 2-3 | 4-6 | unshaded parts matter, up to 36.
- **Build:** source `oven simplify`; total ≤ 24 | 30 | 36. Answer exact lowest-terms `2/3`. id = shaded+total.

### 72. Just Over Half · `fraction-duel-cards`
- **Scene:** `?/7` beside a half loaf. **Friend:** Miettou holds the half marker.
- **Play:** dial the smallest top that is just over one half (T2+ also "just under"), Check.
- **Right / Wrong:** right, the bar passes the marker. Wrong, both bars drawn with the half line.
- **Harder / 10:** even bottoms | odd bottoms | benchmark 1/4 or 3/4, or "exactly half or nothing".
- **Build:** source `order unlike` replaced by the plan (benchmark skill); bottoms 3-25; benchmarks 1/2, 1/4, 3/4; over or under. Answer the top number. id = bottom+benchmark+direction.

### 73. Half Machine · `half-or-more-sort`
- **Scene:** a machine with three chutes (under, exactly, over a half; ▼ ● ▲). **Friend:** Miettou feeds cards.
- **Play:** 5 cards: tap a card, dial double of its top, tap a chute.
- **Right / Wrong:** right, chutes empty. Wrong, that card's bar is laid over a half bar.
- **Harder / 10:** bottoms to 8 | to 12 | to 25, near halves (7/13, 6/13).
- **Build:** source `catch half` (three bins). Answer sorter string `c0:under:..`; the doubled number is a helper, not judged. id = card set.

### 74. Rename in Twelfths · `common-denominator-lineup`
- **Scene:** three fraction loaves and a converter set to 12 (or 24). **Friend:** Miettou runs it.
- **Play:** dial each new top, then tap the three from smallest to largest.
- **Right / Wrong:** right, the queue marches. Wrong, bars in twelfths are stacked.
- **Harder / 10:** bottoms 2,3,4,6 | 24ths with 8 | the child first picks the common bottom (10, 12, 18, 20, 24).
- **Build:** source `compare diffDen` replaced by the plan; three distinct values. Answer `t1,t2,t3;order`. id = fractions.

### 75. Slot It In · `syllabus-g4-compares-orders-fractions-different-denominators`
- **Scene:** a ladder with 3 or 4 fractions in order and a new card. **Friend:** Miettou steadies it.
- **Play:** tap the gap; "rename tool" lets the child type a common bottom and see that one rung redrawn.
- **Right / Wrong:** right, the card clips in. Wrong, all rungs turn into bars.
- **Harder / 10:** one bottom divides the other | unlike bottoms | 4 rungs, close values (5/8 vs 7/12).
- **Build:** source `compare diffDen`; P4; distinct values. Tool redraws only one card at a time. Answer gap index. id = ladder+card.

### 76. Tower Builder · `mixed-number-stack`
- **Scene:** a pile of quarter blocks and tower plates. **Friend:** Miettou the builder.
- **Play:** "new tower" moves d blocks into one; dial wholes and leftover top.
- **Right / Wrong:** right, towers get flags. Wrong, towers are rebuilt and counted.
- **Harder / 10:** halves, quarters | thirds to sixths | eighths, up to 5 wholes.
- **Build:** source `oven toImproper` replaced by the plan (to mixed); d as listed, wholes 1-5, rest 1..d−1. Answer `w n/d` exact. Number of blocks is drawn, not written, from T2. id = count+d.

### 77. Unpack the Crates · `syllabus-g4-converts-improper-fractions-mixed-numbers`
- **Scene:** crate `3 1/2` with whole bars and a part. **Friend:** Miettou unpacks.
- **Play:** tap each whole to break it, then type the improper fraction.
- **Right / Wrong:** right, parts fill the shelf. Wrong, parts are counted whole by whole.
- **Harder / 10:** halves, quarters | to sixths | eighths, only the label (crate closed).
- **Build:** source `oven toMixed` replaced by the plan (to improper); d 2,3,4,5,6,8, w 1-5. Answer exact `7/2`. id = mixed number.

### 78. Regroup and Read · `fraction-strip-add`
- **Scene:** two strips of eighths and a whole-token tray. **Friend:** Miettou snaps tokens.
- **Play:** tap pieces from both strips into a tray; every d pieces snap into a token; dial whole plus part.
- **Right / Wrong:** right, tokens ring. Wrong, pieces are laid end to end over whole marks.
- **Harder / 10:** sum just over 1 | two wholes | subtraction: break a token into pieces.
- **Build:** source `oven subSame` replaced by the plan (add and subtract same bottom); d P4, terms may exceed 1. Answer by value, mixed or improper. id = a+b+d+op.

### 79. Complete the Whole · `wholes-and-parts-puzzle`
- **Scene:** a bar with `3/8` filled and part tiles. **Friend:** Miettou finishes the loaf.
- **Play:** tap the tile that fills the rest; T3 two tiles.
- **Right / Wrong:** right, the loaf is whole. Wrong, gap or overhang.
- **Harder / 10:** same bottom tiles | tiles in other equal names (`1/4` for `2/8`) | two tiles, bar drawn after Check.
- **Build:** source `oven complement`; d P4; 4-5 tiles with near misses. Answer chosen tiles; sum = 1 − a. id = a+d+tiles.

### 80. Cut and Add · `denominator-match-builder`
- **Scene:** a bar of thirds and a bar of sixths, a cutter. **Friend:** Miettou cuts.
- **Play:** choose "cut each piece in 2 or 3" for one bar, "join", dial the total.
- **Right / Wrong:** right, one loaf. Wrong, pieces of two sizes wobble and do not count.
- **Harder / 10:** halves and quarters | thirds and sixths, fifths and tenths | totals over 1, simplest asked.
- **Build:** source `oven addRelated`; pairs (2,4),(3,6),(4,8),(5,10),(3,9),(2,8), (4,12). Answer by value. id = terms.

### 81. Balance the Sixths · `syllabus-g4-adds-subtracts-related-denominator-fractions`
- **Scene:** a balance: `2/3 + [ ]` against `5/6`. **Friend:** Miettou minds the scale.
- **Play:** tap a weight piece into the slot (two pieces in T3).
- **Right / Wrong:** right, level. Wrong, tips and both sides are redrawn in the smaller parts.
- **Harder / 10:** halves, quarters | thirds, sixths, tenths | the slot is subtracted, or mixed values.
- **Build:** source `oven addRelated` as missing addend. Answer chosen pieces; judged by sum. id = sides.

### 82. Unlock a Whole · `mixed-number-borrow`
- **Scene:** `3 1/4` as bars, `1 3/4` to take away. **Friend:** Miettou has the key.
- **Play:** "unlock" a whole into d parts, tap parts and wholes to remove, type what is left.
- **Right / Wrong:** right, remainder boxed. Wrong, removed pieces are compared with the order.
- **Harder / 10:** from a whole (4 − 1 3/4) | from a mixed number with unlocking | related bottoms (3 1/2 − 1 3/4).
- **Build:** source `oven subMixed`, widened to the plan; d 2,3,4,5; w 2-6. Answer by value, mixed or improper. id = terms.

### 83. Measuring Jug · `recipe-mixed-totals`
- **Scene:** two recipe cards and a jug with whole marks and part ticks. **Friend:** Miettou pours.
- **Play:** "+1 cup" and "+1 part cup" (and minus); no level label.
- **Right / Wrong:** right, batter rises. Wrong, the two recipes are poured separately in two colours.
- **Harder / 10:** same bottom below a whole part | parts pass a whole | related bottoms (halves and eighths).
- **Build:** source `oven addMixed`; d 2,3,4,5,8; totals ≤ 8. Answer the level by value. id = cards.

### 84. Tile the Bar · `fraction-split-puzzle`
- **Scene:** a bar with `3/8` marked, tiles of unit sizes. **Friend:** Miettou the tiler.
- **Play:** tap tiles to lay them, tap to lift; from T2 "find a way without using only 1/8 tiles".
- **Right / Wrong:** right, grout shines. Wrong, gap or overlap striped.
- **Harder / 10:** same size tiles allowed | mixed sizes required | exactly n tiles.
- **Build:** source `oven decompose` replaced by the plan; targets n/d with d 4,6,8,10,12. Answer tile list; right when sum and rule hold. id = target+rule.

### 85. Split Line · `syllabus-g4-decomposes-fraction-into-sum`
- **Scene:** a bar with `5/8` shaded and a knife. **Friend:** Miettou holds the knife.
- **Play:** move the line, then dial the two fractions of the sum sentence.
- **Right / Wrong:** right, two portions served. Wrong, each side's parts are counted against your sentence.
- **Harder / 10:** free split | "one part twice the other" or "one part is 1/d" | three parts, two lines.
- **Build:** source `oven decompose`; d P4 ≥ 4. Answer `n1/d+n2/d`; must match the lines, sum to the target, and meet the rule. id = target+rule.

### 86. Basket Tank · `fraction-groups-builder`
- **Scene:** baskets holding `2/5` of a jar each and a tank marked in wholes. **Friend:** Miettou pours.
- **Play:** tap to tip k baskets in (order card says k), then type the total.
- **Right / Wrong:** right, tank cap. Wrong, fifths are counted basket by basket.
- **Harder / 10:** below 1 | overflows past 1 | given total, find how many baskets (not the same as 87: by pouring).
- **Build:** source `oven multWhole`; d 3-10, n 1-3, k 2-7. Answer by value. id = k+n/d+mode.

### 87. How Many Times? · `syllabus-g4-multiplies-fraction-by-whole-number`
- **Scene:** a machine: `2/5` in, `6/5` out, hidden dial. **Friend:** Miettou listens to the clanks.
- **Play:** set the dial, Check runs the machine.
- **Right / Wrong:** right, gears chime. Wrong, your output drops beside the real one.
- **Harder / 10:** unit fraction | non-unit | output in mixed form (`2 2/5`), or hidden input.
- **Build:** source `oven multWhole`; d P4 ≥ 3, k 2-9. Answer the hidden whole (or input by value). id = in+k.

### 88. Bar Model Shop · `syllabus-g4-finds-fraction-of-quantity`
- **Scene:** a story card with pictures ("3/5 of 40 apples are red"), a long bar. **Friend:** Miettou keeps the stall.
- **Play:** set how many parts, type one part's value, tap parts to shade, type the total.
- **Right / Wrong:** right, apples to the crate. Wrong, the bar's parts are added one by one.
- **Harder / 10:** unit | non-unit | "how many are not red", bigger totals.
- **Build:** source `ofSet`; d 2-10, each 2-12, total ≤ 120. Answer `parts;each;total`. id = n+d+total+question.

---

## G5: Great Bakery Hall

### 89. Beat Together · `common-denominator-matcher`
- **Scene:** two metronomes (every 3, every 4) and two fraction cards. **Friend:** Miettou conducts.
- **Play:** "next beat" steps time; tap "both ring here" on the shared beat (no timing), then type both new tops.
- **Right / Wrong:** right, both bells. Wrong, the two beat rows are lined up.
- **Harder / 10:** one divides the other | 3 and 4, 4 and 6 | bigger: 6 and 8, 4 and 10; smallest shared beat required.
- **Build:** source `oven commonDen` pairs. Answer `beat;t1;t2`; smallest common multiple. id = both fractions.

### 90. Grid Cutter · `fraction-wall-find-the-match`
- **Scene:** bars `2/3` and `3/4`, a grid cutter with a size dial. **Friend:** Miettou sharpens.
- **Play:** set the number of cuts and "cut both"; lines that do not fit a shaded edge show jagged; read both new fractions.
- **Right / Wrong:** right, grids match. Wrong, the misfit edge is ringed.
- **Harder / 10:** 2 and 4-type | unlike pairs | any grid that fits counts, then "which is bigger".
- **Build:** source `oven commonDen`; 2 to 12 per bottom, cut 2-40. Answer `g;t1;t2`; any common multiple. id = pair.

### 91. Step Order Race · `fraction-sum-race`
- **Scene:** a track with stage tokens (rename, add or subtract, tidy) and a sum. **Friend:** Miettou waves the flag.
- **Play:** tap stages in order, then at each stage type its numbers.
- **Right / Wrong:** right, runner finishes. Wrong, the run stops at the first stage that fails.
- **Harder / 10:** addition | subtraction | a "tidy" stage that is needed, with one decoy token ("add the bottoms").
- **Build:** source `oven subUnlike` (and addUnlike), `unlikePair`. Answer `stages;bottom;tops;result`; any common bottom; result by value, lowest terms. id = sum.

### 92. Guess the Sum · `syllabus-g5-adds-subtracts-fractions-different-denominators`
- **Scene:** a line 0 to 2 and two bars. **Friend:** Miettou places a pin.
- **Play:** drop an estimate pin (not judged), cut both bars with a dial, then type the answer.
- **Right / Wrong:** right, pin and answer flag compared. Wrong, shared-cut bars are joined.
- **Harder / 10:** halves to sixths | sevenths, fifths | subtraction with near 1.
- **Build:** source `oven addUnlike`/`subUnlike`. Answer by value in lowest terms. id = sum.

### 93. Regroup Rescue · `mixed-number-error-hunt`
- **Scene:** a chalk board with 3 or 4 working lines, one wrong. **Friend:** Miettou has the sponge.
- **Play:** tap the faulty line, then type its correct value.
- **Right / Wrong:** right, the board is clean. Wrong, both versions are drawn in bars.
- **Harder / 10:** forgot to regroup | wrong renaming | related or unlike bottoms, the last line follows the error.
- **Build:** source `oven addMixed` replaced by the plan (subtraction); d 2-6, w 2-6. Faults: no borrow, borrowed 10 instead of d, top and bottom subtracted wrongly. Answer `line;value`. id = sum+fault.

### 94. Between Which Wholes · `fraction-number-line-sorter`
- **Scene:** fraction shots and lanes `0-1, 1-2, 2-3, 3-4`. **Friend:** Miettou at the catapult.
- **Play:** tap a shot, tap a lane; 5 shots.
- **Right / Wrong:** right, targets fall. Wrong, that number is stepped on a line.
- **Harder / 10:** improper halves, quarters | mixed and improper mixed | near wholes (11/4, 12/5, 17/6).
- **Build:** source `hopTo` replaced by the plan; d 2-6, value 0 to 4, never exactly whole. Answer sorter string. id = shot set.

### 95. Biggest Bracket · `syllabus-g5-compares-orders-fractions-mixed-numbers`
- **Scene:** a knockout bracket of pies, 4 then 8. **Friend:** Miettou crowns.
- **Play:** tap the larger in each match; winners move up; Check at the end (no early feedback).
- **Right / Wrong:** right, crown. Wrong, the first wrong match is drawn in bars.
- **Harder / 10:** 4 entries | 8, mixed and improper | close values with the same whole.
- **Build:** source `order mixed`; d 2-6, values distinct, 0 to 4. Answer winners per match in order. id = entries.

### 96. Pizza Party Share · `share-pizzas-fairly`
- **Scene:** a few pizzas and guest plates. **Friend:** Miettou and guests.
- **Play:** set cuts per pizza, "deal" slices with plate plus and minus, then type one share.
- **Right / Wrong:** right, party. Wrong, plates are stacked to show unequal shares or leftovers.
- **Harder / 10:** fewer pizzas than guests | more (mixed number) | cuts may be a multiple (6 pizzas, 4 guests).
- **Build:** source `oven divAsFrac` replaced by the plan; a 1-9, b 2-8, not divisible. Answer the share by value a/b. id = a+b.

### 97. Story Setter · `syllabus-g5-interprets-fraction-as-division`
- **Scene:** a target share `7/3`, a pizza counter and a friends counter. **Friend:** Miettou writes the story.
- **Play:** set pizzas and friends, "share them" only after Check.
- **Right / Wrong:** right, each gets 7/3. Wrong, the sharing plays and shows the share.
- **Harder / 10:** proper | improper | mixed-number target (`2 1/3`), or "with exactly 6 friends".
- **Build:** source `balloons divAsFrac` replaced by the plan; targets n 1-11, d 2-8, max 24. Answer `pizzas;friends`; any pair with the right quotient. id = target+condition.

### 98. Quickest Route · `fraction-of-a-crowd`
- **Scene:** `3/5 of 20` and two roads (divide first, multiply first). **Friend:** Miettou walks either.
- **Play:** tap a road, type the middle number, then the answer. Either road is right.
- **Right / Wrong:** right, arrival, with the other road's numbers shown small. Wrong, the road is walked with a crowd picture.
- **Harder / 10:** whole divides | answer only from divide-first being tidy | answer not whole (`2/3 of 20`).
- **Build:** source `ofSet` replaced by the plan (fraction × whole); d 2-10, whole 4-60. Answer `route;middle;result` by value. id = n+d+whole.

### 99. Guess the Bars · `times-whole-bar`
- **Scene:** a line 0 to 6 and bars of `2/3`. **Friend:** Miettou stacks.
- **Play:** tap the gap between two whole numbers as an estimate (not judged), stack k bars, type the total.
- **Right / Wrong:** right, the stack lands on the line. Wrong, bars joined end to end.
- **Harder / 10:** unit fraction | non-unit | k up to 8, result as mixed number.
- **Build:** source `oven multWhole`; d 3-8, k 2-8. Answer by value. id = k+fraction.

### 100. Overlap Grid · `area-model-fraction-grid`
- **Scene:** a square cake, horizontal and vertical cuts. **Friend:** Miettou pipes icing.
- **Play:** set cuts and shaded strips each way; type the overlap.
- **Right / Wrong:** right, double-iced part glows. Wrong, rows and columns are counted.
- **Harder / 10:** unit × unit | non-unit | result asked in lowest terms.
- **Build:** source `oven multFrac`; bottoms 2-6, 8. Answer `rows/d1;cols/d2;product`: grid must match the factors (either way round). id = both factors.

### 101. Mystery Side · `syllabus-g5-multiplies-fraction-by-whole-or-fraction`
- **Scene:** a sheet with `3/4` down the side, target overlap `1/2`, an empty across edge. **Friend:** Miettou has the other edge.
- **Play:** set the across cuts and width; dial the hidden fraction; area not shown until Check.
- **Right / Wrong:** right, overlap fits. Wrong, your overlap is drawn over the target.
- **Harder / 10:** simple grids | cuts must be chosen | product given simplified.
- **Build:** source `oven multFrac`; choose both factors proper with bottoms 2-6, show one and the product. Answer the missing factor by value. id = factors.

### 102. Shrink or Grow Bins · `smaller-or-bigger-product-sorter`
- **Scene:** multiplication cards and bins "smaller than both numbers", "between the two", "bigger than both". **Friend:** Miettou at the oven.
- **Play:** tap a card, tap a bin; 5 cards. T2+ one card must also be checked by shading.
- **Right / Wrong:** right, cards bake. Wrong, that card's area is drawn beside each factor.
- **Harder / 10:** proper × proper, whole × proper | improper × proper | improper × improper, `1 ×` as a trap (equal to one of them goes to "between").
- **Build:** source `concept productSize` widened per the fix. Answer sorter string. id = cards.

### 103. Slice the Slice · `share-a-slice-fairly`
- **Scene:** a `1/3` slice and k friends; a whole pizza ghost. **Friend:** Miettou has the knife.
- **Play:** set cuts in the slice, "lay a piece back" shows it on the pizza outline (unlabelled), dial the fraction of the pizza.
- **Right / Wrong:** right, friends munch. Wrong, the whole pizza is cut all round in that size and counted.
- **Harder / 10:** halves, quarters | slice 1/5, 1/6, 2-4 friends | "how many friends if each gets 1/12?".
- **Build:** source `oven wholeDivUnit` replaced by the plan (unit ÷ whole); n 2-8, k 2-5. Answer `1/12` by value (or k). id = n+k+mode.

### 104. Slicer Machine · `syllabus-g5-divides-unit-fractions-and-wholes`
- **Scene:** a slicer: cuts-per-whole dial, pizzas in, a bin out. **Friend:** Miettou feeds it.
- **Play:** set the dial for the order `4 ÷ 1/3`, type how many pieces will come out, run.
- **Right / Wrong:** right, pieces stack. Wrong, one pizza is cut and counted, then the next.
- **Harder / 10:** 1/2, 1/4 | 1/3 to 1/8 | unit ÷ whole rounds (`1/4 ÷ 3`: the dial cuts the piece).
- **Build:** source `oven divUnit` and wholeDivUnit; wholes 2-6, d 2-10. Answer `cut;result`. id = expression.

### 105. Strip Fit · `fraction-strip-division`
- **Scene:** a long strip and a small one (`1/4`, `2/3`). **Friend:** Miettou lays.
- **Play:** tap to lay copies, take back; dial copies (and leftover fraction of a copy).
- **Right / Wrong:** right, exact fit. Wrong, overhang or gap striped.
- **Harder / 10:** whole ÷ unit | fraction ÷ unit fraction | non-unit divisor with leftover (`2 ÷ 3/4` = 2 and 2/3 copies).
- **Build:** source `oven wholeDivUnit` widened to the plan; long 1-4 or n/d, small d 2-8. Answer copies by value (mixed). id = expression.

### 106. Right-Size Carriages · `how-many-fit-tracks`
- **Scene:** a track of `3/4` and a tray of carriage lengths. **Friend:** Miettou the engineer.
- **Play:** tap a length; "couple" copies; must be exactly k carriages.
- **Right / Wrong:** right, the train fits. Wrong, gap or overhang.
- **Harder / 10:** unit results | non-unit | given the carriage, type how many fit.
- **Build:** source `oven fracDivUnit` widened; track n/d with d 2-8, k 2-6. Answer the length by value (T3 count). 4 to 5 lengths offered. id = track+k.

### 107. Stretch the Bar · `find-the-whole-bar-puzzle`
- **Scene:** 3 filled of 5 parts worth 30 coins. **Friend:** Miettou counts coins.
- **Play:** type one part's value, add the missing parts, type the whole.
- **Right / Wrong:** right, purse full. Wrong, 30 coins deal into the filled parts.
- **Harder / 10:** unit | non-unit | the worth is of the empty parts.
- **Build:** source `oven findWhole`; d 2-8, each 2-12. Answer `part;whole`. id = n+d+value+which.

### 108. Tune the Total · `part-to-whole-restorer`
- **Scene:** a tuner knob for the total, a meter for `3/5` of it, hidden. **Friend:** Miettou listens.
- **Play:** turn the total with big and small steps, "lock"; the meter shows only at Check. Scratch bar with d parts to help.
- **Right / Wrong:** right, the radio sings. Wrong, the meter reads `3/5` of your total against the goal.
- **Harder / 10:** friendly (1/2, 1/4) | fifths, thirds | totals to 200, sevenths, eighths.
- **Build:** source `oven findWhole`; whole 6-200 step 1. Answer the total. id = fraction+part.

### 109. Fewest Bricks · `lowest-terms-fraction-wall`
- **Scene:** wall rows cut into 2 to 18 bricks, a fraction edge. **Friend:** Miettou slides a level.
- **Play:** move the level to the row with the fewest bricks whose edge matches (edges not marked before Check), dial that fraction.
- **Right / Wrong:** right, plumb line drops. Wrong, your row's edge is compared; a smaller matching row is shown.
- **Harder / 10:** to 8 bricks | to 12 | to 24, non-unit.
- **Build:** source `oven simplify`; k 2-4. Answer exact lowest terms. id = fraction.

### 110. Shrink Machine · `simplify-with-common-factors`
- **Scene:** `18/24` in a machine with keys `÷2` to `÷12`, one press only. **Friend:** Miettou guards the fuse.
- **Play:** pick the one biggest key that finishes the job, then type the result.
- **Right / Wrong:** right, it shrinks completely. Wrong, the machine shows what is still shared (or sparks if the key does not divide both).
- **Harder / 10:** factor 2-4 | 4-8 | 6-12, tops over bottoms allowed.
- **Build:** source `oven simplify`; base list, k 2-12. Answer `k;n/d` with k the greatest common factor. id = fraction.

---

## G6: Night Bakery

Signed values: a minus is shown with a helium balloon or frost icon as well as colour.

### 111. Level the Scale · `fraction-balance-signs`
- **Scene:** a scale with weights (positive) and balloons (negative), pointer off zero. **Friend:** Miettou reads it.
- **Play:** tap one card from a tray (T3 two).
- **Right / Wrong:** right, pointer at zero. Wrong, the total is walked on a line.
- **Harder / 10:** same bottom | unlike | two cards, three already on.
- **Build:** source `concept signedSub` replaced by the plan; bottoms 2-6, 8, 12. 4-5 cards with sign traps. Answer chosen cards; total 0. id = scale+tray.

### 112. Zero Crosser Walk · `signed-fraction-walk`
- **Scene:** a line from −3 to 3, a start, move cards. **Friend:** Miettou the hiker.
- **Play:** play each card by moving the marker, then Check the final place.
- **Right / Wrong:** right, camp. Wrong, each card is replayed.
- **Harder / 10:** 2 cards halves, quarters | 3 cards thirds | mixed values and "subtract a negative".
- **Build:** source `concept signedWalk`; d 2,3,4 (T3 pairs like 2 and 4, 3 and 6). Answer position by value. id = start+cards.

### 113. Sign and Size Dials · `how-many-quarters`
- **Scene:** a division with a coin picture (debts as frost coins), a sign dial and a size dial. **Friend:** Miettou the banker.
- **Play:** set sign and size; "share the coins" runs after Check.
- **Right / Wrong:** right, ledger stamped. Wrong, size checked by multiplying back.
- **Harder / 10:** `−1/2 ÷ 1/4` whole results | fraction results | both negative, and products.
- **Build:** source `oven multFrac` replaced by the plan (signed ÷ and ×); bottoms 2-8. Answer signed value `-2`. id = expression.

### 114. Stamp the Slips · `sign-fraction-slip-hunt`
- **Scene:** a shelf of 4 solved slips. **Friend:** Miettou has the red stamp.
- **Play:** stamp the wrong ones (1 or 2), then dial sign and value for each.
- **Right / Wrong:** right, filed. Wrong, sign rule shown with icons, size by multiplying.
- **Harder / 10:** sign slips | size slips | divisions with flipped divisor slips.
- **Build:** source `concept signedMul`, plus division; tops 1-5, bottoms 2-6. Answer `slip:value,...`. id = slips.

### 115. Decimal Mixer · `signed-decimal-mixer`
- **Scene:** `−0.4 × 1.5` and two shift knobs. **Friend:** Miettou the mixer.
- **Play:** shift each decimal ×10 until whole, type the whole product, set the point shift back and the sign.
- **Right / Wrong:** right, dough turns. Wrong, the shifts are undone step by step.
- **Harder / 10:** one decimal | two tenths | hundredths, and division.
- **Build:** source `concept fracToDec` replaced by the plan; a 0.1-9.9 (T3 0.01-0.99), signs random. French shows `0,4`. Answer the signed decimal `-0.6` (shifts are not judged). id = expression.

### 116. Fold the Shaded Part · `fraction-of-fraction-folds`
- **Scene:** a strip with `2/5` shaded. **Friend:** Miettou folds.
- **Play:** fold only the shaded part into equal pieces, tap pieces to keep, unfold, dial the fraction of the whole.
- **Right / Wrong:** right, gift wrapped. Wrong, the whole strip is cut in the small size and counted.
- **Harder / 10:** unit of unit | non-unit | answer in lowest terms from 2/3 of 3/4.
- **Build:** source `oven multFrac`; bottoms 2-6. Answer by value, plus folds and kept must match the factor: `f;k;n/d`. id = factors.

### 117. Zoom Slice Line · `overlap-grid-fractions`
- **Scene:** a 0 to 1 line with the first fraction marked. **Friend:** Miettou with a magnifier.
- **Play:** "zoom" the marked stretch, set equal hops, step along, "zoom out", dial where you landed.
- **Right / Wrong:** right, flag. Wrong, the line is cut entirely in that tick size.
- **Harder / 10:** unit × unit | non-unit | first factor over 1.
- **Build:** source `oven multFrac`; bottoms 2-6. Answer `hops;steps;n/d` by value. id = factors.

### 118. Stack Link-Up · `complex-match`
- **Scene:** 3 stacked fractions, their division sentences and values. **Friend:** Miettou ties strings.
- **Play:** tap a stack, its sentence, its value.
- **Right / Wrong:** right, bows. Wrong, one chain is computed.
- **Harder / 10:** 3 triples | traps with flipped order | negative ones and whole over fraction.
- **Build:** source `oven complex`; a, b from tops 1-4, bottoms 2-6. Sentences include one reversed decoy. Answer links `s0:d1:v2,...` by value. id = stacks.

### 119. Clear the Stack · `stacked-fraction-solver`
- **Scene:** a fraction over a fraction and a multiplier tray. **Friend:** Miettou tidies.
- **Play:** tap a multiplier to apply to top and bottom (undo allowed), then type the simple fraction.
- **Right / Wrong:** right, the stack flattens. Wrong, shows what that multiplier left.
- **Harder / 10:** one inner fraction | two | the smallest multiplier asked.
- **Build:** source `oven complex`; multipliers 2-30. Answer `m;n/d`, m any common multiple (T3 the least). id = stack.

### 120. Scale to One · `rate-per-one-cards`
- **Scene:** "`1/2` km in `1/4` hour", a scale button row. **Friend:** Miettou runs the route.
- **Play:** tap ×2, ×3, ×4 (undo) until time is 1 hour, type the distance per hour.
- **Right / Wrong:** right, finish. Wrong, a double line scales both together.
- **Harder / 10:** unit fraction of an hour | non-unit (needs ×4 then ÷3) | "per 1 kg" and "per 1 cup" contexts.
- **Build:** source `oven rate`; distances n/d and times as in `arith.ts`; units km, h, kg. Include `÷2 ÷3` buttons. Answer value by value. id = distance+time+context.

### 121. Snail Derby · `slow-snail-rates`
- **Scene:** 2 or 3 snails with distance and time cards. **Friend:** Miettou at the finish.
- **Play:** type each rate, then tap snails fastest to slowest.
- **Right / Wrong:** right, race plays. Wrong, each snail crawls one unit of time.
- **Harder / 10:** same time | 2 unlike snails | 3 snails with a tie.
- **Build:** source `oven rate`. Answer `r1;r2;r3;order` (ties any order). id = snails.

### 122. Cross Duel · `cross-multiply-duel`
- **Scene:** `5/7` against `8/11`, two diagonals. **Friend:** Miettou holds the crown.
- **Play:** type each cross product on its side of the scale, crown the bigger or "same".
- **Right / Wrong:** right, crown. Wrong, both bars drawn over 77.
- **Harder / 10:** small numbers | bottoms to 12 | close pairs, equals, negatives excluded.
- **Build:** source `compare diffDen equal`; bottoms 3-15. Answer `p1;p2;winner` (`a|b|eq`). id = pair.

### 123. Why Cross Works · `cross-why-explorer`
- **Scene:** two fractions, a shared-bottom slider. **Friend:** Miettou the explainer.
- **Play:** set the shared bottom, type both new tops, then tap which two numbers were multiplied for each.
- **Right / Wrong:** right, the diagonals light and match the tops. Wrong, the rename is drawn.
- **Harder / 10:** small bottoms | to 11 × 7 | given the cross products, find the fractions among cards.
- **Build:** source `oven equivTop` replaced by the plan; bottoms 3-11 coprime pairs. Answer `b;t1;t2` with b = product. id = pair.

### 124. Remainder Detective · `recurring-detective`
- **Scene:** long division `1 ÷ 7`, a remainder log. **Friend:** Miettou the detective.
- **Play:** choose each next digit (plus, minus) and "write", see the remainder; tap "caught it" when a remainder repeats; then tap the repeating block.
- **Right / Wrong:** right, case closed. Wrong, repeated remainders are ringed.
- **Harder / 10:** bottoms 3, 9 | 6, 11, 12 | 7, 13 and tops over 1, with a delayed cycle.
- **Build:** source `concept recurring` replaced by the plan; n/d with d in 3,6,7,9,11,12,13 (gcd 1). A wrong digit cannot be written (shake). Answer `steps;block` (e.g. `6;142857`). French shows `0,1428…`. id = n/d.

### 125. Stop or Loop Sort · `terminate-or-repeat-sort`
- **Scene:** fraction buns, prime tiles, bins "stops" (■) and "loops for ever" (↻). **Friend:** Miettou at the shelf.
- **Play:** tap a fraction, tap prime tiles to break its bottom, tap a bin; 4 per round.
- **Right / Wrong:** right, baked. Wrong, the first digits of the division are shown.
- **Harder / 10:** bottoms 2,3,4,5 | to 20 | traps needing simplifying (3/6, 7/14, 9/12) and to 80.
- **Build:** source `catch ends` widened. Judge only the bins (tiles are a tool). id = card set.

### 126. Three Thirds Prove It · `is-point-nine-nine-one`
- **Scene:** stacked strips of `0.333…` and fraction thirds. **Friend:** Miettou the judge.
- **Play:** add column by column (dial each digit), type the fraction sum, then tap what the two totals are: "equal", "a tiny gap".
- **Right / Wrong:** right, gavel. Wrong, a zoom line shows no room between them.
- **Harder / 10:** `1/3+1/3+1/3` | ninths (`4/9+5/9`, `0.222…` sums) | other proofs: ×10 subtraction, "name a number between 0.999… and 1" (none).
- **Build:** source `concept repeatingEquals` widened: all a/9 + b/9 = 1 and three-part splits, k × 1/9, k × 1/3. Answer `digits;fraction;equal`. id = terms+mode.

### 127. Five Faces · `five-faces-of-a-fraction`
- **Scene:** a five-face bread die showing one face (`2/3`). **Friend:** Miettou rolls it.
- **Play:** fill the other faces from a tray: shaded whole, number-line point, division `2 ÷ 3`, "2 out of every 3", "2/3 of 12".
- **Right / Wrong:** right, the die spins. Wrong, that face is drawn on a bar against `2/3`.
- **Harder / 10:** halves, quarters | thirds, fifths | eighths, values over 1 (skips "out of"), near-miss tiles (`3/2`, `2 : 3` part to part).
- **Build:** source `concept oddFace` replaced by the plan; fractions from the DECIMALS table and thirds. Tray of 8, one right per face. Answer sorter string. id = fraction+given face+tray.

---

## Retired activities (3, not built)

`count-the-halves-hop`, `fraction-of-a-quantity-check` and `syllabus-g1-half-and-quarter` are old bank quizzes with no grade, listed in `catalogue/unlisted.json`: children no longer get them, their ids are kept so saved answers can still be read. **Leave them untouched.** Their skills are already covered by games 12 and 18, 88, and 8, 17 and 19. If the owner wants them as games after all, each would be a copy of one of those, so none is designed separately.

---

## Check

### Maths and design problems (fixed in the designs above, to confirm)

| Game | Problem in the plan or engine | Fix |
|---|---|---|
| 102 Shrink or Grow | "Smaller than both" or "bigger than one number" misfiles: 5 × 2/3 is bigger than 2/3 yet smaller than 5, and proper × proper is never "bigger than one". | Three bins: smaller than both, between, bigger than both. |
| 127 Five Faces | The plan shows 2/3 as the ratio 2 : 3, which is part to part (2 of 5). | "2 out of every 3"; 2 : 3 is kept only as a trap. |
| 120 Scale to One | Miles on a metric island; × buttons alone cannot reach 1 hour from 3/4 h. | km and kg; ÷ buttons added. |
| 108 Tune the Total | A live meter solves the task by sliding until it matches. | Meter shown only after Check. |
| 89 Beat Together | Tapping at the right moment is reaction speed. | The child steps the beats. |
| 98 Quickest Route | "Pick the easiest road" has no right answer. | Either road is right. |
| 110 Shrink Machine | Same game as 70 Peel It Down. | One press: the greatest common factor. |
| 29, 42, 46, 48, 60 | Counters and labels that read the answer out. | Removed. |
| 33, 61 | Running counts on wagons or laps. | Removed. |
| 75 Slot It In | A free rename tool sorts the ladder for the child. | One card at a time, typed bottom. |
| 5, 6, 7, 9, 23 | Ported pools are narrow (3 to 10 maths cases per tier). | Widened tables or skin variety, as listed. |
| 17 Ring the Groups | T1 has two totals. | 4, 8, 12. |
| 126 Three Thirds | One proof cannot give 10 different questions. | Ninths and thirds splits, ×10 proof. |
| 53, 57, 72 | Old engine compares any denominators, beyond the G2/G3 skill. | Same top or same bottom; benchmarks. |
| 24, 51 | Old engine kind `any` under same-denominator or same-numerator skills. | Narrowed to the skill. |
| 112, 113 | Unicode minus in old answer strings. | ASCII `-` in answers, `−` on screen. |

### Can be won by guessing

- **Two or three choices:** 1, 24, 36, 51, 122, 126. Fix: show work (24 both fractions, 36 reason, 122 products, 126 digits); Fair Cake (1) and Guess Then Stack (51) stay at 1 in 2 at tier 1, as the live games do, and never pass a round without 10 to judge.
- **Sorting:** 3, 14, 52, 73, 94, 102, 125 hold 4 to 6 cards with two or more bins used.
- **Pick one of a few:** 26, 28. Fix: reason icon (26), two bars at T3 (28).
- **Press until it works:** 57, 70, 90, 106. Nothing is confirmed before Check (57, 106), or the finished state is required (70).

### Too alike (same engine family/kind)

| Games | How they differ |
|---|---|
| 1, 3, 14, 26, 28 fair parts | Overlay / sort half or not / sort by name / find the impostor / pick the true bar. |
| 2, 4, 9, 27 folding | Fold a half / fold twice / cover with strips / rename by creasing. |
| 8, 17, 19, 29, 39, 44, 64 sets | Pair off / ring / build the whole / crates / deal / clear trays / stickers. |
| 12, 18, 35, 38, 48 hopping | Name stones / fill signs / program moves / fix a hop / land on tenths. |
| 31, 45, 50, 56 lines | Move marker / peg cards / read flag / rebuild the start. |
| 32, 47, 58, 63 strips | Join / lift off / compare two bars / choose two plates. |
| 59, 34, 90, 109 walls | Cover / match length / grid cut / fewest bricks. |
| 70, 71, 109, 110 simplify | Repeated factors / box bundles / wall row / one greatest factor. |
| 80, 81, 92, 91 add | Cut then join / missing weight / estimate then bars / order the stages. |
| 86, 87, 99 times | Pour / find the multiplier / estimate then stack. |
| 100, 101, 116, 117 products | Grid / missing side / fold / zoom line. |
| 103, 104, 105, 106 division | Unit ÷ whole / machine / how many fit / choose the length. |
| 111, 112 signed add | Balance / walk. |
| 120, 121 rates | Scale one / race several. |

Closest pairs: 70/110 and 89/90. If fewer games are ever wanted, merge those first.

### Age fit

- **K:** all ports, no reading; 5 to 7 keep the reading to numbers 1 to 10.
- **G1:** 19 (Find the Whole) and 23 (Coin Swap) are the upper edge; T1 stays at halves and quarters.
- **G2:** 43 uses hundredths (usually G3 or G4): tenths-only at T1. 36 is reading heavy: picture cards and speaker. Ids named `g3` here are G2 by `activity.json`.
- **G3:** 61 (past one) is a G4 reference row (`G4.FR.4`): sums stay just past 1 at T1.
- **G5:** 105 T3 (fraction ÷ fraction) is an introduction only: results with leftovers in tier 3 only.
- **G6:** 111 to 115 signed operations and 123 to 127 are reading heavy: one short line per card.

### Catalogue and competency points (report only, nothing changed)

- All 127 designed games already have a catalogue row. No additions. The 3 retired ids stay in `unlisted.json`.
- The K skills have no `competencyId` in the catalogue; K activities use `math.mathematical-reasoning.preschool-fair-shares`.
- Many activities carry a competency unrelated to their skill: G3 games under `counts-in-tenths` (54, 55, 56, 57, 60, 62, 67, 68); most G5 under `adds-subtracts-fractions-different-denominators` (89, 90, 91, 93, 105, 106, 108, 109, 110); G6 decimals under `compares-orders-decimals-three-places` (124 to 127); 118 to 121 under `interprets-fraction-as-division`.
- 53 `bigger-slice-duel` uses `counts-in-tenths` under skill G3-FR-9 (compare).
- 116, 117 and 113 are G6 skills with G5 competencies.
- Plan titles replace the old `strings` labels.
