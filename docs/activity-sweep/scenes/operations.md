# Operon Isles: scene designs for the 168 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a plan or engine had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed. Island folder `operations`, world `operon-isles`.

## The island in one page

Green islands joined by little ferries. Mossu, a leaf-backed snail, is always crossing to the next island with cargo, and needs the child to load it, share it out or build the way across.

| Grade | Place | Where Mossu is | How the island grows |
|---|---|---|---|
| K | Duckling Beach | on the sand beside the first raft | one beach, one raft, shells |
| G1 | Lighthouse Cove | under the lighthouse | stepping stones, towers, two docks |
| G2 | Market Harbour | at the stall boats | cranes, scales, swap machine |
| G3 | Crate Docks | on the quay with a clipboard | stacked crates, a long jetty |
| G4 | Trader's Quay | at the counting house | ledgers, warehouses, a fleet |
| G5 | Shipwright Yard | beside the slipway | gates, gauges, planks |
| G6 | Beacon Reef | on the beacon tower | power machines, tile workshop |

## Shared by all games

- **Screen (390x700):** goal card with Mossu's cargo job and a speaker button, one harbour deck (the counter) in the middle where the maths happens, controls under it, large "Check". No scrolling.
- **Controls:** real `<button>` elements: tap a thing then its place, plus and minus for dials, sliders, cut lines and pointers. Dragging and drawing are optional extras. `answer()` is non-null as soon as anything is placed, chosen or typed.
- **Right:** a leaf sprouts on the dock and the ferry sets off. **Wrong:** the boat waits, the deck shows the clue (recount, lay side by side, redo the column) and Mossu looks at it. Mossu never hints before a try.
- **No live readout of the judged quantity.** No running totals, products or comparisons until Check.
- **Rounds:** 10 per game, all different. **No timers** anywhere (several plan titles mention a tide, a wave or boats leaving: these are decoration that moves only after Check). Chance never decides right or wrong.
- **Two-way choices** never make a round alone: a round holds 3 or more cards that must all be right.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **K games:** no reading needed. The goal is read aloud, choices are pictures and big numerals.
- **Notation (stated once):** `+ − × ÷` in both languages. English `4,375`, `3.45`, `$3.45`; French `4 375`, `3,45`, `3,45 $`. Judged strings are language-neutral: dot decimal, ASCII `-`, no separators or signs; `judge()` also turns a comma into a dot and `−` into `-`.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3; one value = all tiers). Rounds 1 to 3 of a session use the simplest sub-case, later rounds add the twists.
- **id** = game key plus every number and variant of the question (given as "id =" below). Every tier needs well over 10 possible ids.
- **Answer strings:** one number `15`; several fields `a;b`; a list in place order `a,b,c`; a set sorted ascending `2,5,10`; card sorting uses `F.sorter` format `card:bin,...` with cards numbered by position (`c1`...).
- **Engine** = the old `op` family/kind in `shared/world-games/operon.ts` (and the per-family files beside it): a source of ranges and, for K, of the interaction. `index.ts` is deleted.
- Each Build line gives: engine; catalogue skill; ranges; answer; id.

## Keepsakes: one shell or leaf per skill

- **K-OP-1..10:** cowrie, scallop, limpet, clam, cockle, whelk, periwinkle, mussel, starfish, sand dollar.
- **G1-OP-1..14:** palm, fern, clover, ivy, oak, maple, birch, willow, olive, mint, laurel, holly, bamboo, lily pad.
- **G2-OP-1..16:** conch, oyster, abalone, nautilus, auger, cone, turban, murex, triton, volute, olive shell, top shell, ark, razor shell, tusk shell, sea urchin (OP-16 takes the sea urchin).
- **G3-OP-1..15:** banana, fig, ginkgo, aspen, beech, alder, rowan, hazel, lime, plane, poplar, chestnut, walnut, magnolia, monstera leaves.
- **G4-OP-1..14:** pearl shell, moon snail, sun shell, wentletrap, harp shell, fan shell, tellin, slipper shell, mitre, helmet shell, cerith, nerite, babylon, spindle shell.
- **G5-OP-1..10:** eucalyptus, acacia, tea, cedar, juniper, cypress, yew, pine, larch, fir.
- **G6-OP-1..6:** golden leaf, golden conch, golden fern, golden scallop, golden palm, golden nautilus.

---

## K: Duckling Beach

### 1. Ducks Come Ashore · `preschool-act-out-add-take`
- **Scene:** sand, sea full of swimmers, an umbrella. **Friend:** Mossu waits under the umbrella.
- **Play:** tap swimmers to bring them up the beach (tap one on the sand to send it back), then tap the total.
- **Right / Wrong:** right, they waddle under the umbrella. Wrong, each animal on the sand is counted aloud.
- **Harder / 10:** T1 4-5 altogether | T2 6-8, extra kinds of swimmer to leave alone | T3 7-10, the sand is covered after bringing. Alternate "some ducks, more swim in" and "ducks and turtles together".
- **Build:** ashore; K-OP-1; see `ashore.ts`. Answer: `brought;total`, correct only with the asked animals and the right total. id = a+b+kinds.

### 2. Two Islands, One Pile · `preschool-all-together`
- **Scene:** two islets with coconuts, a raft. **Friend:** Mossu holds the raft rope.
- **Play:** tap "push" under each islet, then tap how many are on the raft.
- **Right / Wrong:** right, the raft sails. Wrong, the coconuts hop one by one into a counted row.
- **Harder / 10:** T1 total 2-5, loose bunches | T2 6-8, a heap | T3 7-10, coconuts go into a closed box; two flags show the numbers.
- **Build:** coconutraft; K-OP-1. Both parts ≥ 1. Answer: the total. id = a+b.

### 3. Flash and Fill · `preschool-how-many-altogether`
- **Scene:** two buckets of shells and an empty ten-frame. **Friend:** Mossu lifts the lids.
- **Play:** tap "look" (replay any time), then tap frame cells to put counters.
- **Right / Wrong:** right, the frame glows. Wrong, the shells reappear and slide into the frame.
- **Harder / 10:** T1 total 2-5, dice patterns, 1800 ms | T2 6-10, both parts ≤ 5 where possible | T3 6-10, one bucket has a lid with a numeral.
- **Build:** shellflash; K-OP-1. Answer: number of filled cells. id = a+b+story.

### 4. One Fewer Barrel · `one-more-one-less`
- **Scene:** a crane over a row of barrels on a jetty. **Friend:** Mossu works the crane.
- **Play:** tap one barrel to roll it off, then tap the number left.
- **Right / Wrong:** right, splash and the boat takes it. Wrong, the barrels left are counted.
- **Harder / 10:** T1 1-5 barrels | T2 6-10 | T3 2-10, the row is hidden in a ship; after one rolls out, say the number, then one more rolls out: say it again.
- **Build:** barrel; K-OP-2. Answer: `rolled;left` (T3 `first;second`). Correct T1-T2 `1;n-1`, T3 `n-1;n-2`. id = n+mode. T1 has only 5 values: add "one more arrives" rounds (answer `1;n+1`, n 1-4) so ten differ.

### 5. Tide Takes Crabs · `preschool-how-many-left`
- **Scene:** crabs on sand, a wave. **Friend:** Mossu hides from the splash.
- **Play:** T1 the child taps crabs into the sea; T2-T3 taps "wave" to watch; then taps how many are left.
- **Right / Wrong:** right, the crabs clap. Wrong, the wave replays slowly and the remaining crabs are counted.
- **Harder / 10:** T1 3-5, left 1-4 | T2 4-8, left 0-7 | T3 6-10, left 0-8, the crabs dig in and hide.
- **Build:** tidecrabs; K-OP-2; total ≠ 2 × left. Answer: number left. id = total+left.

### 6. Guess the Nibbles · `snack-nibbles`
- **Scene:** a monkey, a plate of snacks, a guess box. **Friend:** Mossu keeps the box.
- **Play:** the monkey says (and shows with fingers) how many it will eat; put that many-left into the box with plus and minus; Check; then it eats.
- **Right / Wrong:** right, the eaten ones vanish and the box matches. Wrong, it eats slowly and the rest are matched with the box.
- **Harder / 10:** T1 3-5 snacks, plate visible | T2 6-8, the child taps to count first | T3 7-10, lid on the plate.
- **Build:** nibbles; K-OP-2. Left fewest 1/0/0 to most 4/6/8, eaten ≥ 1/2/2. Answer: number in box. id = total+eaten+snack.

### 7. Plus or Minus Bridge · `preschool-story-plus-or-minus`
- **Scene:** a broken bridge between two islets; animals arrive or leave in a short replayable animation. **Friend:** Mossu waits to cross.
- **Play:** watch, then tap the + or − plank into each gap.
- **Right / Wrong:** right, Mossu crosses. Wrong, the story replays with an arrow in or out.
- **Harder / 10:** T1 two stories in a row, one plank each | T2 the group is hidden between events, two stories | T3 two events in one story, two planks. Each round needs 2 or 3 planks (no single coin toss).
- **Build:** signbridge (widened); K-OP-3. Start 3-8, moved 2-3, always 1-10. Answer: planks `+,-`. id = theme+start+moves.

### 8. Which Picture Fits? · `preschool-which-picture`
- **Scene:** a gate with a big + or − and picture cards of birds (before and after). **Friend:** Mossu keeps the gate.
- **Play:** tap every card that matches the sign, then Check.
- **Right / Wrong:** right, the gate opens. Wrong, each card flies its birds in or out.
- **Harder / 10:** T1 birds seen flying, 3 cards | T2 before and after frames, 4 cards | T3 two signs, cards with two changes.
- **Build:** skygate; K-OP-3; birds 1-8. 3-4 cards, 1 to 3 correct. Answer: set of card letters `a,c`. id = sign+card values.

### 9. Sketch the Story · `draw-the-story`
- **Scene:** a sandy slate with 12 spots; a story told in pictures with replay. **Friend:** Mossu tells it.
- **Play:** tap a spot to put a dot (tap again to cross it out, again to clear), then tap the number. Finger drawing is an optional skin over the spots.
- **Right / Wrong:** right, the dots become shells. Wrong, the story replays beside the slate, dot by dot.
- **Harder / 10:** T1 join or leave within 5 | T2 6-10 | T3 two steps (join then leave, or leave then join).
- **Build:** sketch; K-OP-4; see `sketchStories`. Answer: `dots;crossed;total`; judge accepts any spot positions and also the direct drawing (only the final dots) with the right total. id = shape+a+b+c.

### 10. Finger Hands · `preschool-solve-it`
- **Scene:** two big cartoon hands on a driftwood sign. **Friend:** Mossu tells the story.
- **Play:** tap fingers up or down to follow each beat, then tap the answer.
- **Right / Wrong:** right, the hands clap. Wrong, the beats replay and the fingers move one by one.
- **Harder / 10:** T1 within 5 | T2 6-10 | T3 two changes. Numbers as `handsStories`.
- **Build:** hands; K-OP-4. Answer: the final number (finger pattern is free). id = shape+a+b+c.

### 11. Story Match Lines · `preschool-number-sentences`
- **Scene:** three picture stories on one shore, sentences on the other. **Friend:** Mossu rows the line across.
- **Play:** tap a story, tap its sentence (a rope appears); tap again to remove.
- **Right / Wrong:** right, the ropes hold. Wrong, the loose rope drops and its story replays next to the sentence.
- **Harder / 10:** T1 numbers up to 5 | T2 6-10 with one spare sentence | T3 look-alikes (3+2 / 3−2, turnaround never both).
- **Build:** storylines; K-OP-5. Answer: sorter string story:sentence. id = the three story ids.

### 12. Build the Sentence · `sentence-builder`
- **Scene:** a picture story above a signboard with five slots. **Friend:** Mossu hangs the board.
- **Play:** tap a number or sign tile, it fills the next slot; tap a slot to empty it.
- **Right / Wrong:** right, the sign swings. Wrong, the picture replays and each tile is pointed at its picture.
- **Harder / 10:** T1 numbers to 5, `=` pre-placed | T2-T3 to 10, all five slots; T3 numbers moving off screen first.
- **Build:** signboard; K-OP-5; see `signboard.ts`. Answer: `3+2=5`; for joins also accept `2+3=5`, and the result-first form `5=3+2`. id = story.

### 13. Fill the Ferry · `make-ten-friends`
- **Scene:** a ten-seat ferry, friends waiting on the pier. **Friend:** Mossu is the captain.
- **Play:** tap friends aboard until full, then tap how many joined.
- **Right / Wrong:** right, the horn and off. Wrong, seats are counted: already aboard in one mark, new in another.
- **Harder / 10:** T1 5-9 aboard | T2 2-8, mixed seats | T3 1-9, only a flag number: say the missing number without loading.
- **Build:** ferry; K-OP-6. Answer: number added. id = aboard+mode+rider. Riders vary (4) so T1's 5 values give ten rounds.

### 14. Fill the Ten Tray · `preschool-make-ten`
- **Scene:** a tray with ten coin slots, a heap of spare coins. **Friend:** Mossu counts his fare.
- **Play:** tap spare coins into slots, tap a placed coin back, then tap how many you added.
- **Right / Wrong:** right, clink, tray shuts. Wrong, the two colours of coins are counted apart.
- **Harder / 10:** T1 4-8 in tray | T2 2-8 scattered | T3 1-9 under a lid with only the numeral.
- **Build:** tentray; K-OP-6. Answer: number added. id = start+mode+coin picture (shell, coin, button).

### 15. Shell Pair Pop · `ten-pairs-match`
- **Scene:** numbered shells on the beach. **Friend:** Mossu collects pairs.
- **Play:** tap two shells to pair them (tap a pair to split it), then Check; T3 also name the partner a lonely shell needs.
- **Right / Wrong:** right, pairs pop. Wrong, each pair stacks on a ten-frame.
- **Harder / 10:** T1 3 pairs | T2 4 pairs and 1 lonely shell | T3 lonely shells plus their missing partners.
- **Build:** shellpop; K-OP-6. Answer: sorted pairs `1+9 4+6`, plus `n>m` when asked. 5+5 needs two 5 shells. id = shell list.

### 16. Fact Fishing · `five-fact-fishing`
- **Scene:** a hook with a fact card, numbered fish below. **Friend:** Mossu holds the rod.
- **Play:** tap the fish wearing the answer for each of 3 facts, then Check.
- **Right / Wrong:** right, the fish jump in the bucket. Wrong, the fact is acted with shells on the deck.
- **Harder / 10:** T1 bubbles show dots | T2 numerals only, some zero facts | T3 a hidden part or start.
- **Build:** factfish; K-OP-7; within 5. Answer: list `4,1,2` in fact order. id = the three facts.

### 17. Fact Sorting Bins · `preschool-facts-within-five`
- **Scene:** fact cards on a belt, numbered crates. **Friend:** Mossu loads the boat.
- **Play:** tap a card, tap its crate.
- **Right / Wrong:** right, crates sail. Wrong, the misplaced card is acted out with shells.
- **Harder / 10:** T1 cards carry dot pictures, 4 cards | T2 5 cards, crates 0-5 | T3 3 crates labelled with a fact, 6 cards with the same value.
- **Build:** factcrates; K-OP-7. Answer: sorter string. id = card set.

### 18. Bridge Hops · `bridge-to-twenty`
- **Scene:** stones 0-20 in two piers of ten, a crab. **Friend:** Mossu waits past ten.
- **Play:** tap the stone where the first hop lands, then the second; "back" undoes.
- **Right / Wrong:** right, the crab arrives. Wrong, the stones to ten are counted, then the rest.
- **Harder / 10:** T1 a 8-9, b up to 5, ten stone gold | T2 a 6-9, b to 9 | T3 stones without numbers except 0, 10, 20.
- **Build:** bridgehop; K-OP-8; b from 11−a. Answer: `10;a+b`. id = a+b.

### 19. Teen Train · `teen-train`
- **Scene:** two ten-seat carriages of shells or coconuts. **Friend:** Mossu drives.
- **Play:** tap "move one" (or a seat) from the back carriage to the front, then tap the teen number plate.
- **Right / Wrong:** right, the whistle. Wrong, ten is boxed and the rest counted on.
- **Harder / 10:** T1 a 8-9, b ≤ 5 | T2 a 6-9, b ≤ 7, back shown as a pile | T3 a 5-9, b ≤ 9, back closed with a numeral.
- **Build:** teentrain; K-OP-8. Answer: `moved;teen` (moved = 10−a required in T1-T2). id = a+b+cargo.

### 20. Deal the Cookies · `fair-or-not-plates`
- **Scene:** plates for 2 or 3 friends, a pile of food. **Friend:** a crab, turtle, parrot; Mossu carries the tray.
- **Play:** tap a plate to give one, tap the minus under a plate to take one back; when the pile is empty tap how many each got.
- **Right / Wrong:** right, everyone munches. Wrong, plates line up in rows so the longer one shows.
- **Harder / 10:** T1 2 friends, 2-5 each | T2 2-3 friends, some plates already unfair to mend | T3 food in a sack, up to 8 each.
- **Build:** dealout; K-OP-9. Answer: `p1,p2(,p3);each`. id = friends+each+start plates+food.

### 21. Fair or Not Fair? · `preschool-fair-shares`
- **Scene:** cakes and plate sets on a picnic cloth. **Friend:** Mossu has a stamp.
- **Play:** tap a stamp (equal scales or unequal scales picture), tap a card; 3 or 4 cards per round.
- **Right / Wrong:** right, cards go to the boat. Wrong, the parts are lifted and laid over each other.
- **Harder / 10:** T1 plates | T2 cut cakes and bars | T3 same-size parts of different shapes, slanted cuts.
- **Build:** fairstamp; K-OP-9. Keep at least one fair and one unfair per round. Answer: sorter string card:fair|unfair. id = card types+counts.

### 22. Party Bags · `equal-groups-bags`
- **Scene:** a toy box and bags with picture orders. **Friend:** Mossu packs for the party.
- **Play:** tap a bag to drop a toy in, tap a toy to take it out.
- **Right / Wrong:** right, ribbons tie. Wrong, the bags are unpacked into rows to compare.
- **Harder / 10:** T1 make g bags of s (g, s 2-3), spare toys left | T2 g, s 2-4 (≤12), choose which of 5 bags to use | T3 2-5 × 2-5 (6-20), use all the toys in 6 bags.
- **Build:** partybags; K-OP-10. Answer: non-empty bag counts `3,3`, any bags used. id = g+s+toy.

### 23. Groups Snap! · `groups-of-snap`
- **Scene:** pairs of cards showing bags of shells turn over one pair at a time (no timer). **Friend:** Mossu rings a ship's bell.
- **Play:** for each of 3 pairs tap "snap" (two matching shells picture) or "no", then Check.
- **Right / Wrong:** right, the bell rings. Wrong, bags of both cards line up: bag count first, then shells in a bag.
- **Harder / 10:** T1 1-3 bags of 1-3, differ in bag count only | T2 2-4 bags of 2-4, differ in either | T3 traps: 2 bags of 3 against 3 bags of 2 (no snap).
- **Build:** new (old bank is replaced); K-OP-10. At least one snap and one not. Answer: sorter string pair:snap|no. id = the three pairs.

### 24. Tap Away · `how-many-left` (uncatalogued)
- **Scene:** a row of fruit on a stall; Mossu's order "take away 3" as a numeral with fingers. **Friend:** Mossu is the customer.
- **Play:** tap items into the basket (tap back), then tap how many are left.
- **Right / Wrong:** right, the basket goes. Wrong, the taken and left are counted apart.
- **Harder / 10:** T1 2-5, take 1-4 | T2 6-8 | T3 9-10, the stall closes after taking.
- **Build:** bank (`bank.json` entries: start 2-10, take 1 to start−1); no catalogue skill. Answer: `taken;left`. id = start+take+fruit.

### 25. Two Shores · `baseline-concrete-addition-subtraction` (uncatalogued)
- **Scene:** two small groups of real-looking things (starfish, boats, fish) and an empty deck. **Friend:** Mossu asks with a gesture: together, or some go home.
- **Play:** tap things onto the deck (or off it), then tap the number.
- **Right / Wrong:** right, a leaf. Wrong, each thing on the deck is counted aloud.
- **Harder / 10:** T1 join, parts 1-5 | T2 take away from 2-10 | T3 mixed, objects covered after moving.
- **Build:** local index.ts ranges; no catalogue skill; baseline, so the first try is what the report should read. Answer: the number. id = op+a+b+thing.

---

## G1: Lighthouse Cove

### 26. Bond Ladder Climb · `bond-pairs-memory`
- **Scene:** a lighthouse ladder, one number per rung, jumbled. **Friend:** Mossu climbs.
- **Play:** tap a rung, type or tap its partner to 10; do all rungs, then Check. The tide is scenery and rises only on a wrong try.
- **Right / Wrong:** right, rungs light and the lamp turns on. Wrong, the rung shows a ten-frame.
- **Harder / 10:** T1 3 rungs with ten-frames | T2 4 rungs | T3 5 rungs including 0 and 10.
- **Build:** bond/catch 10; G1-OP-1. Rungs distinct 1-9 (T3 0-10). Answer: partners in rung order `7,4,9`. id = rung list.

### 27. Split to Make Ten · `syllabus-g1-number-bonds-within-10`
- **Scene:** a ten-crate with a shells already in it, b loose shells. **Friend:** Mossu packs.
- **Play:** move shells into the crate with plus and minus (or drag), the rest stay in a second pile; type the total.
- **Right / Wrong:** right, the full crate loads. Wrong, fill to ten is replayed, then the leftover counted on.
- **Harder / 10:** T1 a = 9 | T2 a 7-9 | T3 a 5-9, no dots until Check, only numerals.
- **Build:** bond/type 10 (widened to bridging); G1-OP-1. b from 11−a to 9. Answer: `first;rest;total`, first = 10−a. id = a+b.

### 28. Swap and Check Towers · `swap-and-check-towers`
- **Scene:** two block spots on a dock. **Friend:** Mossu measures with a reed.
- **Play:** build tower one (a block then b block), then the flipped tower; tap "same height" or "different".
- **Right / Wrong:** right, a plank rests level on both. Wrong, blocks are counted in both.
- **Harder / 10:** T1 addition a, b 1-6 | T2 to 10 | T3 some rounds are "a−b and b−a" (cannot be built: different), and predict the height of the second tower before building.
- **Build:** swap/same +−; G1-OP-2. a ≠ b. Answer: `h1;h2;same|diff` (subtraction rounds `diff`). id = a+b+op.

### 29. Easier Way Round · `syllabus-g1-swap-and-group-addends`
- **Scene:** stepping stones 0-20 and two signs: "2 + 9" and "9 + 2". **Friend:** Mossu would rather hop little.
- **Play:** tap the sign to start from, then tap the stone you land on.
- **Right / Wrong:** right, few hops and across. Wrong, both ways are hopped and counted.
- **Harder / 10:** T1 small 1-3, big 5-9 | T2 small 1-4, big 8-15 | T3 three hoppers: pick start for three sums.
- **Build:** swap/add; G1-OP-2. a ≠ b, sum ≤ 20. Answer: `bigger;sum`. id = a+b.

### 30. Friendly Pairs Trio · `friendly-pairs-trio`
- **Scene:** three numbered boats in a bay. **Friend:** Mossu throws the rope.
- **Play:** tap two boats to tie them, then type the total of all three.
- **Right / Wrong:** right, the tied pair shows 10 and all dock. Wrong, the pair is shown on a ten-frame.
- **Harder / 10:** T1 pair 9+1, 8+2 | T2 any pair, third 2-9 | T3 four boats, two pairs.
- **Build:** bond/trio; G1-OP-3. Exactly one pair makes 10 (T3 two). Answer: `pair;total` e.g. `3+7;14`. id = sorted numbers+order.

### 31. Hidden Third Die · `three-dice-ten-hunt`
- **Scene:** two dice that make ten, a cup over a third, the total on a flag. **Friend:** Mossu rattles the cup.
- **Play:** tap pips onto a blank die face (plus and minus).
- **Right / Wrong:** right, the cup lifts. Wrong, ten is boxed and counted on to the flag.
- **Harder / 10:** T1 six-sided dice (4+6, 5+5, 6+4) | T2 ten-sided dice, pair any | T3 the hidden die is one of the pair.
- **Build:** bond/trioPair; G1-OP-3. Third 1-6 | 1-9 | 1-9. Answer: hidden value. id = d1+d2+d3+which.

### 32. Difference Towers · `difference-towers`
- **Scene:** a tall red tower and a short blue one. **Friend:** Mossu wants them level.
- **Play:** tap "add block" on the blue tower (remove too), then type how many were added.
- **Right / Wrong:** right, the plank is level. Wrong, towers are paired block to block.
- **Harder / 10:** T1 to 6 | T2 to 10 | T3 towers as numbered sticks without unit lines.
- **Build:** fact/pick sub 10; G1-OP-4. tall 3-10, short 1 to tall−1. Answer: difference. id = tall+short.

### 33. Missing Part Bag · `missing-part-bag`
- **Scene:** a sealed bag labelled with its total, some things tipped out. **Friend:** Mossu holds the bag.
- **Play:** place counters on the bag to say how many are inside, then Check.
- **Right / Wrong:** right, the bag opens to match. Wrong, tipped plus guessed are counted against the label.
- **Harder / 10:** T1 total ≤ 6 | T2 ≤ 10 | T3 ≤ 10, tipped things covered after a look (replay).
- **Build:** fact/missing 10; G1-OP-4. Answer: inside count. id = total+out.

### 34. Three Kinds of Minus · `three-kinds-of-minus`
- **Scene:** story cards on the dock, three picture baskets (leaving arrow, two towers, closed bag). **Friend:** Mossu sorts the post.
- **Play:** tap a card (speaker reads it), tap a basket; 3 cards a round.
- **Right / Wrong:** right, baskets ship. Wrong, the card acts out its story.
- **Harder / 10:** T1 one of each kind | T2 any mix | T3 also type each answer.
- **Build:** fact/type sub 10; G1-OP-4. 10+ story templates per kind, numbers 2-10. Answer: sorter string (T3 `;x,y,z`). id = card set.

### 35. Fact Family Houses · `fact-family-houses`
- **Scene:** a beach hut with three roof numbers and four windows. **Friend:** Mossu moves in.
- **Play:** tap number and sign tiles into a window; fill all four.
- **Right / Wrong:** right, windows light. Wrong, the bad window is shown with shells.
- **Harder / 10:** T1 two windows given | T2 all four | T3 one roof number hidden.
- **Build:** fact/family 10; G1-OP-5. a 1-8, b 1 to 10−a, a ≠ b. Answer: four sentences in any order, sorted `3+5=8,5+3=8,8-3=5,8-5=3`; each distinct and true from the family. id = a+b.

### 36. Odd One Out Fact · `syllabus-g1-related-addition-subtraction-facts`
- **Scene:** a signpost with four boards. **Friend:** Mossu reads the way.
- **Play:** tap the board that does not belong, then tap the total it should have or the sign it should use (fix).
- **Right / Wrong:** right, the stray board drops. Wrong, the family's ten-frame tests each board.
- **Harder / 10:** T1 odd board is false | T2 odd board is true but from another family | T3 near family (same total, other parts).
- **Build:** fact/related 10; G1-OP-5. Answer: `boardIndex` (T1 `i;fix`). id = a+b+odd.

### 37. Hundred Chart Hops · `syllabus-g1-adds-to-two-digit-number`
- **Scene:** a 10-wide tile floor of numbers (3 rows shown around the start) with a pawn. **Friend:** Mossu is the pawn's passenger.
- **Play:** tap +1, −1 or +10 buttons to move (no number highlight), then Check.
- **Right / Wrong:** right, the tile sprouts. Wrong, the moves replay as tens then ones.
- **Harder / 10:** T1 add ones, no ten crossing | T2 add tens | T3 ones crossing a ten.
- **Build:** mental/addTo add; G1-OP-6. a 11-89, b 1-9 or 10-40, sum ≤ 99. Answer: tile. id = a+b.

### 38. Tens and Ones Blocks · `tens-ones-blocks-add`
- **Scene:** rods and cubes on a barge. **Friend:** Mossu loads.
- **Play:** tap the rod or cube crate to add one (tap a block to remove), then type the new number.
- **Right / Wrong:** right, the barge sails. Wrong, rods counted by tens, cubes on.
- **Harder / 10:** T1 add rods | T2 add cubes, no new ten | T3 both.
- **Build:** mental/tens add; G1-OP-6. a 10-69, b tens 10-30 or ones 1-9, no carry. Answer: `rodsAdded;cubesAdded;total`. id = a+b.

### 39. Remove the Rods · `syllabus-g1-subtracts-multiples-of-ten`
- **Scene:** ten-rods stacked on a dock. **Friend:** Mossu's cart.
- **Play:** tap rods onto the cart, then type what is left.
- **Right / Wrong:** right, the cart rolls. Wrong, remaining rods counted in tens.
- **Harder / 10:** T1 20-50 | T2 to 90 | T3 with loose cubes staying (64 − 30).
- **Build:** mental/tens sub; G1-OP-7. a 20-90 (T3 21-99), b tens < a. Answer: result. id = a+b.

### 40. Steer to the Island · `syllabus-g2-adds-subtracts-within-100-fluently`
- **Scene:** a chart of numbered islets and a boat. **Friend:** Mossu aboard.
- **Play:** tap an islet (arrows steer as well), Check.
- **Right / Wrong:** right, palms wave. Wrong, the sum is done as tens then ones on a number line.
- **Harder / 10:** T1 no crossing | T2 crossing a ten | T3 islets differ only by 1 or 10.
- **Build:** mental/jump; G1-OP-8. a 21-69, b 11-39, result 1-99. Answer: number. id = a+op+b.

### 41. Build the Jumps · `tens-then-ones-jump-line`
- **Scene:** an empty rope line with start and end buoys. **Friend:** Mossu hops the floats.
- **Play:** tap +10 / +1 (−10 / −1) jump buttons until on the end buoy, then type the total jumped.
- **Right / Wrong:** right, the line holds. Wrong, the jumps are added up one by one.
- **Harder / 10:** T1 forwards, gap ≤ 30 | T2 ≤ 45 crossing tens | T3 backwards.
- **Build:** mental/jumpMid; G1-OP-8. start 11-69, gap 12-45. Answer: `tens;ones;gap`; any jump order; ones may exceed 9 only if the sum is right (`10t+o = gap` accepted). id = start+end.

### 42. Bundle the Blocks · `regroup-the-blocks`
- **Scene:** two block loads pushed onto one raft. **Friend:** Mossu ties bundles.
- **Play:** tap "bundle 10" to swap ten cubes for a rod, then type the total.
- **Right / Wrong:** right, the raft floats. Wrong, rods and cubes recounted.
- **Harder / 10:** T1 one bundle, sum ≤ 40 | T2 ≤ 80 | T3 also rounds with no bundle needed.
- **Build:** column/sub (rebuilt as add); G1-OP-9. a, b 11-49, sum ≤ 99. Answer: `bundles;total`, bundles = floor((ones a + ones b)/10). id = a+b.

### 43. Trade Ten for Ones · `trade-ten-for-ones`
- **Scene:** rods and too few cubes. **Friend:** Mossu has a little saw.
- **Play:** tap a rod to break it, tap cubes and rods away, type what remains.
- **Right / Wrong:** right, the delivery leaves. Wrong, the board resets and removes ones first.
- **Harder / 10:** T1 2-digit − 1-digit | T2 2-digit − 2-digit | T3 includes no-trade rounds.
- **Build:** column/trade; G1-OP-9. a 21-95, b < a, ones of b > ones of a (except T3 mix). Answer: `removed;left`, removed = b. id = a+b.

### 44. Sticker Sheet Groups · `sticker-sheet-groups`
- **Scene:** a sticker sheet with equal groups. **Friend:** Mossu decorates his crate.
- **Play:** tap tiles to write the repeated addition, then the × sentence.
- **Right / Wrong:** right, stickers go on the crate. Wrong, groups are ringed and counted against the tiles.
- **Harder / 10:** T1 2-3 groups of 2-5 | T2 to 5 × 5 | T3 5 groups of 6, picture hidden after a look.
- **Build:** group/total; G1-OP-10. Answer: `s+s+s;gxs`; accept `g×s` only (groups first, per plan and G2-OP-16). id = g+s.

### 45. Tip into Rows · `syllabus-g2-writes-equal-groups-and-arrays-as-multiplication`
- **Scene:** baskets of fruit above a tray grid. **Friend:** Mossu steadies the tray.
- **Play:** tap a basket to tip it into the next row, then pick the sentence from four.
- **Right / Wrong:** right, the tray loads. Wrong, rows are counted: how many rows, how many in each.
- **Harder / 10:** T1 2-3 × 2-4 | T2 to 5 × 5 | T3 one basket holds a different number: fix it first.
- **Build:** group/sentence; G1-OP-10. Distractors g+s, s×s, g×g. Answer: `rows;gxs`. id = g+s.

### 46. Array Turner · `array-turner`
- **Scene:** an array of shells on a crate with a turn handle. **Friend:** Mossu turns it.
- **Play:** tap "turn", set rows and columns dials for the new sentence, then type the total.
- **Right / Wrong:** right, it fits the other hold. Wrong, the rows light one at a time.
- **Harder / 10:** T1 to 3 × 4 | T2 to 5 × 5 | T3 predict before the turn is animated.
- **Build:** group/array; G1-OP-11. r ≠ c, 2-5. Answer: `newRows;newCols;total` (order matters). id = r+c.

### 47. Matching Turned Arrays · `syllabus-g2-arrays-show-multiplication-commutative`
- **Scene:** array cards face up on a mat. **Friend:** Mossu pairs sails.
- **Play:** tap two cards to pair them; leave strays; Check.
- **Right / Wrong:** right, pairs become sails. Wrong, one card turns over the other: they do not cover.
- **Harder / 10:** T1 3 pairs | T2 3 pairs + 1 stray | T3 strays with the same total (2×6 and 3×4 are not a turned pair).
- **Build:** swap/mul; G1-OP-11. sides 2-6. Answer: sorted pairs of card positions `1-4,2-5,3-6`. id = card list.

### 48. Picnic Sentence · `fair-share-picnic`
- **Scene:** a picnic shared onto mats. **Friend:** Mossu's friends.
- **Play:** deal food onto mats, then tap tiles for `12 ÷ 3 = 4` and `3 × 4 = 12`.
- **Right / Wrong:** right, everyone eats. Wrong, the mats are stacked to show groups.
- **Harder / 10:** T1 2 friends | T2 2-4 friends, each to 5 | T3 food hidden after dealing.
- **Build:** group/fair; G1-OP-12. people 2-4, each 2-5. Answer: `12/3=4;3x4=12` (also `4x3=12`). id = people+each+food.

### 49. Share or Group? · `share-or-group-sort`
- **Scene:** story cards on waves, a sharing basket (plates) and a grouping basket (crates). **Friend:** Mossu fishes them out.
- **Play:** tap a card, tap a basket; 4 cards.
- **Right / Wrong:** right, baskets load. Wrong, the card's picture deals or packs itself.
- **Harder / 10:** T1 picture stories | T2 short sentences | T3 same numbers, different meaning.
- **Build:** group/shareGroup; G1-OP-12. At least one of each; 12+ templates. Answer: sorter string. id = cards.

### 50. Tap the Rows · `array-rows-skip-count`
- **Scene:** rows of coconuts on sand. **Friend:** Mossu calls the beat.
- **Play:** tap rows one by one (each calls the next multiple only when heard after the tap; T3 silent), type the total.
- **Right / Wrong:** right, the coconuts roll to the boat. Wrong, rows count again with numbers.
- **Harder / 10:** T1 numbers shown per tap, type the total after the last hidden row | T2 spoken only for the first two | T3 silent.
- **Build:** group/skip; G1-OP-13. step 2/5/10, rows 3-10; last number never shown. Answer: total. id = step+rows.

### 51. Hop Size Dial · `table-track-runner`
- **Scene:** a shore track with flags. **Friend:** Mossu rides a frog.
- **Play:** dial the hop (2, 5, 10), then "hop" after Check.
- **Right / Wrong:** right, every flag is hit. Wrong, the hops run and the missed flag waves.
- **Harder / 10:** ask for the biggest hop that lands on every flag. T1 2 flags | T2 3 flags | T3 flags out of order, numbers to 100.
- **Build:** table/hop; G1-OP-13. Flags are multiples of the hop, with no bigger hop of the three fitting all. Answer: hop. id = flag list.

### 52. Frame Jigsaw · `ten-frame-facts-puzzle`
- **Scene:** ten-frame pieces with added or crossed dots, equation slots. **Friend:** Mossu mends a sail.
- **Play:** tap a piece, tap its equation; 4 pieces.
- **Right / Wrong:** right, the picture completes. Wrong, the piece's dots are counted against the sentence.
- **Harder / 10:** T1 all adds | T2 add and cross out | T3 missing-number sentences and one spare tile.
- **Build:** fact/missing 10; G1-OP-14. distinct sentences. Answer: sorter string. id = facts.

### 53. Bigger Answer Boats · `within-ten-flash-race`
- **Scene:** two boats with fact sails (they wait). **Friend:** Mossu chooses his ride.
- **Play:** for 3 pairs tap the bigger boat or "same", Check.
- **Right / Wrong:** right, the fleet sails. Wrong, both facts are shown as shell rows.
- **Harder / 10:** T1 both adds | T2 add against take away | T3 close answers and equals.
- **Build:** fact/type 10; G1-OP-14. results 0-10. Answer: `a,b,eq`. id = the three pairs.

---

## G2: Market Harbour

### 54. Pop in Order · `bond-bubble-pop`
- **Scene:** bubbles of sums rising over the harbour. **Friend:** Mossu has a net.
- **Play:** tap bubbles smallest total first (they queue; tap to return), Check.
- **Right / Wrong:** right, they pop into leaves. Wrong, totals appear and the first out-of-order one wobbles.
- **Harder / 10:** T1 3 bubbles | T2 4 | T3 5, biggest first too.
- **Build:** bond/pick 20; G2-OP-1. addends 2-9; all totals different. Answer: sums in order `3+4,8+7,9+8`. id = bubble set.

### 55. Wrong Wave · `fact-flash-race`
- **Scene:** fact cards on waves. **Friend:** Mossu on the beach.
- **Play:** tap the wrong card, then type its right answer.
- **Right / Wrong:** right, the wave washes it clean. Wrong, the tapped card is checked on a two-row frame.
- **Harder / 10:** T1 4 cards, to 10 | T2 to 20 | T3 6 cards, two wrong, off by one.
- **Build:** fact/type add 20; G2-OP-1. Answer: `index=value` (set for two). id = cards.

### 56. Seesaw Pairs · `syllabus-g2-number-bonds-within-20`
- **Scene:** a plank scale with a total on one pan and numbered weights. **Friend:** Mossu sits to steady it.
- **Play:** tap two weights onto the empty pan.
- **Right / Wrong:** right, it levels. Wrong, it tips the right way and the two add up.
- **Harder / 10:** T1 to 10 | T2 to 20 | T3 three weights.
- **Build:** bond/type 20; G2-OP-1. total 6-20; 6 weights with 1-2 solutions. Answer: sorted weights `7,8`; any set with the right sum and count. id = total+weights.

### 57. Lighthouse Voyage · `subtraction-lighthouse`
- **Scene:** harbour chart line 0-20, ship and flag. **Friend:** Mossu keeps the light.
- **Play:** set the beam length with plus and minus, Check.
- **Right / Wrong:** right, the ship docks. Wrong, the ship sails the set distance and misses; steps counted.
- **Harder / 10:** T1 within 10 | T2 across 10 | T3 the flag or the ship hidden, given the distance (fact family).
- **Build:** fact/family 20; G2-OP-2. start 6-20, flag < start. Answer: the number asked. id = start+flag+mode.

### 58. Add It Back Scales · `g2-check-subtraction-with-addition`
- **Scene:** a balance, a claim card `52 − 17 = 35`. **Friend:** Mossu is unsure.
- **Play:** tap answer and taken number onto one pan (a third number card is a trap), type their sum, tap keep or fix (fix: type the right answer).
- **Right / Wrong:** right, level. Wrong, the column sum is shown.
- **Harder / 10:** T1 no exchange | T2 with exchange | T3 wrong claims off by 10.
- **Build:** swap/inverse; G2-OP-3. a 21-99, b 11 to a−2; about half claims wrong. Answer: `sum;keep` or `sum;fix:35`. id = claim.

### 59. Swap Machine · `syllabus-g2-addition-commutative-subtraction-not`
- **Scene:** a machine that swaps two crates; trays "same" and "changed". **Friend:** Mossu pulls the lever.
- **Play:** for 3 cards file each under same or changed; the machine runs after Check.
- **Right / Wrong:** right, gears spin. Wrong, both orders are shown with blocks ("not enough to take" for 4 − 9).
- **Harder / 10:** T1 numbers to 10 | T2 to 20 | T3 2-digit and a card a − a (same after swap: it is the same sum).
- **Build:** swap/same +−; G2-OP-3. Mix both signs. Answer: sorter string. id = cards.

### 60. Closest to the Target · `column-carry-machine`
- **Scene:** four digit crates, two 2-digit slots, a target flag. **Friend:** Mossu works the crane.
- **Play:** tap digit then slot.
- **Right / Wrong:** right, the crane lands on the target mark. Wrong, the total is shown with the gap, and a better arrangement's gap.
- **Harder / 10:** T1 digits 1-5 | T2 1-9 | T3 "just over" or "just under".
- **Build:** column/carry; G2-OP-4. 4 distinct digits, target 40-150. Answer: `ab+cd`; accept every arrangement with the minimum distance (brute force). id = digits+target.

### 61. Sum Bridge · `sum-bridge-puzzle`
- **Scene:** a pyramid of planks over a creek. **Friend:** Mossu wants across.
- **Play:** tap a plank, type it.
- **Right / Wrong:** right, the bridge holds. Wrong, the faulty plank sags and its two supports light.
- **Harder / 10:** T1 3 bottom planks, ≤ 40 | T2 ≤ 100 with carries | T3 one upper given, find a lower (subtract).
- **Build:** column/add; G2-OP-4. top ≤ 99 (T3 ≤ 150). Answer: blanks left to right, bottom up. id = bottom+blanks.

### 62. Column Carry Cove · `syllabus-g2-add-subtract-two-digit-with-regrouping`
- **Scene:** a tide board with tens and ones columns. **Friend:** Mossu chalks.
- **Play:** tap a box, type a digit; a carry box, and "cross out and open a ten".
- **Right / Wrong:** right, leaf. Wrong, blocks beside the failing column show the trade.
- **Harder / 10:** T1 add with carry | T2 take with exchange | T3 mixed with no-trade traps.
- **Build:** column/add; G2-OP-4 (and OP-5 reuse). 2-digit, sum ≤ 198. Answer: the result (carry marks are free). id = a+op+b.

### 63. Open or Not? · `trade-a-ten-subtraction`
- **Scene:** subtraction cards on a conveyor, two crates (open lid, shut lid). **Friend:** Mossu sorts.
- **Play:** sort 4 cards, then solve those in the open crate.
- **Right / Wrong:** right, crates leave. Wrong, ones are compared with blocks.
- **Harder / 10:** T1 1-digit taken | T2 2-digit | T3 traps with equal ones and zero ones.
- **Build:** column/sub; G2-OP-5. 21-99, at least one of each. Answer: sorter string`;`results. id = cards.

### 64. Tens Tray, Ones Tray · `g2-add-four-2digit`
- **Scene:** four crates split into rods and cubes, two trays. **Friend:** Mossu weighs cargo.
- **Play:** tap each part into a tray, type tens total, ones total, grand total.
- **Right / Wrong:** right, loaded. Wrong, the trays are bundled and recounted.
- **Harder / 10:** T1 3 numbers | T2 4 numbers to 50 | T3 4 numbers to 79.
- **Build:** column/several; G2-OP-6. Answer: `tens;ones;total` with tens as value (e.g. `120;18;138`). id = numbers.

### 65. Fill the Purse · `shopping-list-total`
- **Scene:** market shelves with price tags, a purse with an amount. **Friend:** Mossu shops.
- **Play:** tap items into the basket (max 4).
- **Right / Wrong:** right, paid exactly. Wrong, prices add in a column against the purse.
- **Harder / 10:** T1 2 items ≤ 60 | T2 3 | T3 exactly 4.
- **Build:** column/several; G2-OP-6. whole prices 11-79, 6 items, at least one solution. Answer: sorted prices; any set with the exact total. id = prices+amount.

### 66. Find the Fourth · `syllabus-g2-adds-up-to-four-two-digit-numbers`
- **Scene:** a chest with a total, three tags, one empty hook. **Friend:** Mossu lost a tag.
- **Play:** type the number on the pad.
- **Right / Wrong:** right, the chest opens. Wrong, the four add in a column.
- **Harder / 10:** T1 2 given | T2 3 given ≤ 40 | T3 3 given ≤ 79, friendly pairs hidden.
- **Build:** column/several; G2-OP-6. numbers 11-79. Answer: the number. id = list.

### 67. Cross Out the Blocks · `draw-the-blocks-subtract`
- **Scene:** a block mat with stamps. **Friend:** Mossu sends part away.
- **Play:** stamp the big number (plus per block), break blocks, tap blocks to cross out, type the rest.
- **Right / Wrong:** right, cargo leaves. Wrong, stamped and crossed counts are shown per column.
- **Harder / 10:** T1 no break | T2 one break | T3 across a zero.
- **Build:** column/sub (widened to 3 digits); G2-OP-7. a 120-599, b 12-399 < a. Answer: `crossed;left`. id = a+b.

### 68. Top Up the Pile · `g2-add-within-1000-models`
- **Scene:** a block pile and a target flag, block bins. **Friend:** Mossu fills the barge.
- **Play:** tap bins to add blocks (tap to remove), Check.
- **Right / Wrong:** right, barge full. Wrong, the pile is traded and compared with the target by column.
- **Harder / 10:** T1 no trade | T2 trades | T3 type the amount added too.
- **Build:** column/blocks; G2-OP-7. start 120-600, target ≤ 999, gap 12-350. Answer: added value; any block mix. id = start+target.

### 69. Missed Trade · `syllabus-g2-adds-subtracts-within-1000-base-ten`
- **Scene:** a block picture with 10 or more in a column. **Friend:** Mossu's tally is off.
- **Play:** tap the column to trade, then type the true number.
- **Right / Wrong:** right, tidy stacks. Wrong, ten blocks glow and fuse.
- **Harder / 10:** T1 cubes | T2 rods | T3 both, chained.
- **Build:** column/blocks; G2-OP-7. h 1-7, t 0-17, o 0-18, value ≤ 999. Answer: the value. id = h+t+o.

### 70. Column Meets Blocks · `column-and-blocks-link`
- **Scene:** column sum beside a block mat, three move cards per step. **Friend:** Mossu copies.
- **Play:** for each lit column tap the matching block move.
- **Right / Wrong:** right, sum and mat agree. Wrong, the chosen move is performed and the mat disagrees.
- **Harder / 10:** T1 add, one trade | T2 subtract | T3 across zero.
- **Build:** column/trade; G2-OP-8. 3-digit. Answer: move codes `ok,trade10,open100`. id = a+op+b.

### 71. Line Up the Ledger · `syllabus-g3-add-subtract-three-digit-columns`
- **Scene:** story strip and a column grid. **Friend:** Mossu's ledger.
- **Play:** tap a number's digit then a cell (or "place at column" buttons), then fill the answer digits.
- **Right / Wrong:** right, signed. Wrong, misplaced digits slide to their place names.
- **Harder / 10:** T1 3 + 3 digits | T2 3 and 2 digits | T3 3 and 1 or 2 digits, subtract with zeros.
- **Build:** column/add (3 digits); G2-OP-8. results 0-999. Answer: `rowA;rowB;result`, rows padded `047`. id = a+op+b.

### 72. Zero Dominoes · `zero-trouble-columns`
- **Scene:** domino cards of exchange steps for `403 − 168`. **Friend:** Mossu topples them.
- **Play:** tap cards in order; type the answer.
- **Right / Wrong:** right, they fall in sequence. Wrong, the run stops at the first impossible step.
- **Harder / 10:** T1 one zero in tens | T2 ones or tens | T3 `500 − 168` (two zeros).
- **Build:** column/zeros; G2-OP-8. a 300-908 with a zero, forced exchange. Answer: `order;result`. id = a+b.

### 73. Stretch the Grid · `array-to-sentence`
- **Scene:** a net on the deck with a corner handle. **Friend:** Mossu nets fish.
- **Play:** rows and columns plus and minus, Check.
- **Right / Wrong:** right, fish fill it. Wrong, rows are read as repeated addition.
- **Harder / 10:** T1 to 4 × 4 | T2 to 5 × 8 | T3 sentence given as 3+3+3+3.
- **Build:** group/array; G2-OP-16. 2-5 × 2-8. Answer: `rows;cols` = factors in order. id = r+c+form.

### 74. Groups or Size? · `equal-groups-to-times`
- **Scene:** three crate pictures, a sentence flag. **Friend:** Mossu's order.
- **Play:** tap a picture, then set "groups" and "in each" dials to describe one other picture.
- **Right / Wrong:** right, shipped. Wrong, groups ringed, then size counted.
- **Harder / 10:** T1 sentence to picture | T2 includes the swapped pair | T3 also `g + s` pictures.
- **Build:** group/sentence; G2-OP-16. g ≠ s, 2-6; convention g × s = g groups of s, stated on the card. Answer: `pic;g;s`. id = g+s+order.

### 75. Turn Times into Divide · `division-from-the-table`
- **Scene:** tiles `6 × 5 = 30` on the dock, two empty lines. **Friend:** Mossu rearranges.
- **Play:** tap tiles into both division sentences.
- **Right / Wrong:** right, leaf each. Wrong, the array splits by the divisor.
- **Harder / 10:** T1 first number given | T2 both free | T3 from an array only.
- **Build:** table/divide 2,5,10; G2-OP-9. factors differ. Answer: both sentences sorted `30/5=6,30/6=5`. id = a+b.

### 76. Return the Serve · `table-tennis-2-5-10`
- **Scene:** a deck table, ball with a times fact, three paddles. **Friend:** Mossu serves.
- **Play:** tap the paddle with the undoing division, type its quotient.
- **Right / Wrong:** right, rally. Wrong, the array shows which division undoes it.
- **Harder / 10:** T1 2s and 10s | T2 with 5s | T3 near-miss paddles.
- **Build:** table/divide 2,5,10; G2-OP-9. b 2-10. Answer: `paddle;quotient`. id = a+b.

### 77. Which Gear? · `syllabus-g2-times-tables-2-5-10`
- **Scene:** a crate machine showing in and out pairs, three gears. **Friend:** Mossu fixes it.
- **Play:** tap a gear, then type the output for a new input.
- **Right / Wrong:** right, it hums. Wrong, the gear runs on the known inputs.
- **Harder / 10:** T1 2 pairs | T2 1 pair | T3 a missing input.
- **Build:** table/type 2,5,10; G1-OP-13/G2-OP-9. inputs 2-10. Answer: `gear;value`. id = gear+inputs.

### 78. Double the Twos · `double-for-four`
- **Scene:** a 2 × n shell array and a copy button. **Friend:** Mossu's twin boat.
- **Play:** tap "double", type the 2 fact then the 4 fact.
- **Right / Wrong:** right, both boats load. Wrong, the halves are counted and added.
- **Harder / 10:** T1 n ≤ 5 | T2 ≤ 10 | T3 4 × n given, rows covered.
- **Build:** table/gap 4; G2-OP-10. n 2-12. Answer: `2n;4n`. id = n+mode (add "double again for 8" rounds).

### 79. Split the Array · `syllabus-g3-times-tables-3-4-8`
- **Scene:** a big array of 3, 4 or 8 rows, a movable rope. **Friend:** Mossu cuts the rope.
- **Play:** move the cut with plus and minus, type both parts and the total.
- **Right / Wrong:** right, two loads. Wrong, each part is counted by rows.
- **Harder / 10:** T1 3s | T2 4s | T3 8s as 4 + 4 or 5 + 3.
- **Build:** table/type 3,4,8; G2-OP-10. n 3-10. Answer: `p1;p2;total`; any cut (not zero) with correct parts. id = rows+n.

### 80. Fill the Deck · `three-and-four-array-builder`
- **Scene:** a deck outline of n squares, strips of 3 or 4. **Friend:** Mossu swabs.
- **Play:** tap "lay strip", lift strips, type how many strips.
- **Right / Wrong:** right, deck done. Wrong, gaps or overhang show.
- **Harder / 10:** T1 to 20 | T2 to 40 | T3 choose strip length 3 or 4 that fits.
- **Build:** group/array; G2-OP-10. squares = 3n or 4n, n 2-10. Answer: `strip;count`; when both fit (12, 24) accept either. id = squares+strip.

### 81. Fold a Finger · `syllabus-g3-times-tables-6-7-9`
- **Scene:** two big hands, or a hand of fives plus extra fingers. **Friend:** Mossu has no fingers and asks you.
- **Play:** 9s: tap the finger to fold, type the product. 6s and 7s: set "5 × n" and "1 or 2 × n" cards, type the sum (the fold trick works only for 9).
- **Right / Wrong:** right, hands clap. Wrong, tens left and ones right are counted (or the two parts stacked).
- **Harder / 10:** T1 9s | T2 6s | T3 7s and mixed.
- **Build:** table/type 6,7,9; G2-OP-11. n 2-10. Answer: `helper;product` (helper = finger number, or `5n+kn` value pair). id = table+n.

### 82. Mirror Grid · `syllabus-g3-multiplication-commutative-division-not`
- **Scene:** a half-known times grid. **Friend:** Mossu looks in the water.
- **Play:** tap a blank, tap the cell that gives its answer (or "no mirror" for a division card), type the value.
- **Right / Wrong:** right, the reflection ripples. Wrong, the two arrays are shown turned.
- **Harder / 10:** T1 3 times cells | T2 with one division card | T3 swapped division has no whole answer: "no mirror".
- **Build:** swap/same ×÷; G2-OP-12. 2-10. Answer: `mirrorCell;value` per blank, or `none`. id = cells.

### 83. Twin Sentence Dock · `turn-the-array`
- **Scene:** a ferry with a sentence, a mirror dock. **Friend:** Mossu rows the twin.
- **Play:** build `a × b` or `a ÷ b` from tiles, the twin appears swapped; set "stays equal" or "breaks"; 2 sentences per round (one of each sign, given numbers).
- **Right / Wrong:** right, twins dock. Wrong, both arrays are drawn.
- **Harder / 10:** T1 with 1 | T2 with 0 (never divide by 0) | T3 a = b, where ÷ also stays equal.
- **Build:** swap/mul; G2-OP-12. 0-10. Answer: `eq|break,eq|break`; T3 equal numbers give `eq,eq`. id = numbers.

### 84. Magic Doors · `zero-and-one-magic-doors`
- **Scene:** piles before and after two doors marked ×0 and ×1. **Friend:** Mossu walks through.
- **Play:** pick the door for 3 piles; on one, type the result for a big number.
- **Right / Wrong:** right, doors shine. Wrong, the pile is shown as groups (0 groups, 1 group).
- **Harder / 10:** T1 pictures | T2 numbers to 20 | T3 adds +0 and ÷1 doors.
- **Build:** table/zeroOne; G2-OP-12. n 2-99. Answer: `door,door,door;value`. id = numbers+doors.

### 85. Area Tiles · `grid-method-tiles`
- **Scene:** a deck split into tens and ones boxes, product tiles. **Friend:** Mossu tiles.
- **Play:** tap a tile into each box, type the total.
- **Right / Wrong:** right, tiled. Wrong, the box sides are counted in rods.
- **Harder / 10:** T1 teen × 2-3 | T2 2-digit × 4-5 | T3 × 6-9.
- **Build:** mult/partials 2×1; G2-OP-13. a 12-49 no zero, b 2-9. Answer: `tensPart;onesPart;total`. id = a+b.

### 86. Slide to Tens · `syllabus-g3-multiplies-by-multiple-of-10`
- **Scene:** a place-value rack with digit crates. **Friend:** Mossu pushes.
- **Play:** type the small fact, move digits left one column with a button, type the big product.
- **Right / Wrong:** right, the zero crate drops in. Wrong, groups of rods are shown.
- **Harder / 10:** T1 × 10-30 | T2 × 40-90 | T3 missing factor (4 × ? = 240).
- **Build:** mult/tens; G2-OP-13. a 2-9, m 10-90. Answer: `fact;product`. id = a+m+mode.

### 87. Stack the Partials · `syllabus-g3-multiplies-two-digit-by-one-digit-written`
- **Scene:** `47 × 6` with a stack of crates. **Friend:** Mossu stacks.
- **Play:** type each partial product, set it in its column, type the sum.
- **Right / Wrong:** right, stable stack. Wrong, the crate with the wrong place topples gently.
- **Harder / 10:** T1 no carry in the sum | T2 any | T3 ×7-9.
- **Build:** mult/calc 2×1; G2-OP-13. Answer: `ones;tens;total` (e.g. `42;240;282`), partial order free. id = a+b.

### 88. Dial the Missing · `syllabus-g3-divides-by-thinking-multiplication`
- **Scene:** a machine `8 × ? = 32` with a dial. **Friend:** Mossu cranks.
- **Play:** dial the number, then type the matching division answer.
- **Right / Wrong:** right, crate out. Wrong, the machine builds that many groups.
- **Harder / 10:** T1 3, 4 | T2 6, 7 | T3 8, 9, written only as ÷.
- **Build:** table/divide; G2-OP-14. a 3,4,6,7,8,9; q 2-10. Answer: `q`. id = a+q+form.

### 89. Pack the Crates · `syllabus-g2-division-sharing-grouping-remainders`
- **Scene:** a heap of pears, crates of fixed size. **Friend:** Mossu packs.
- **Play:** tap "fill a crate" (or unpack), type full crates and left over.
- **Right / Wrong:** right, loaded. Wrong, pears line up in rows of the crate size.
- **Harder / 10:** T1 no remainder | T2 remainders | T3 also sharing wording (s plates).
- **Build:** group/shareGroup; G2-OP-14. size 2-6, crates 2-8, remainder 0 to size−1. Answer: `crates;left`. id = n+size.

### 90. Deal the Rods · `share-the-leftovers`
- **Scene:** rods and cubes, 2-4 trays. **Friend:** Mossu deals.
- **Play:** tap a tray to deal a rod or cube, break leftover rods, type each share.
- **Right / Wrong:** right, trays go. Wrong, trays are compared side by side.
- **Harder / 10:** T1 no break | T2 break one | T3 with a final remainder.
- **Build:** divide/withRem; G2-OP-15. n 24-96, d 2-4. Answer: `share;left`. id = n+d.

### 91. Nothing Left Over? · `syllabus-g2-meets-remainders-in-sharing`
- **Scene:** shells and a group-size slider. **Friend:** Mossu hates leftovers.
- **Play:** try sizes (groups form), tap "mark" on those leaving none.
- **Right / Wrong:** right, all neat. Wrong, a marked size shows its leftover, or a missed one forms.
- **Harder / 10:** sizes offered 2-6 | T1 n ≤ 12 | T2 ≤ 24 | T3 ≤ 40, predict before trying.
- **Build:** divide/rem; G2-OP-15. n 8-40 with at least one divisor. Answer: set `2,7` (all working sizes offered). id = n+sizes.

### 92. Big Bites · `syllabus-g3-divides-with-remainder`
- **Scene:** a heap of 87 and bite cards (20, 10, 5, 2, 1 groups). **Friend:** Mossu's whale friend bites.
- **Play:** tap bites (undo), then type quotient and remainder.
- **Right / Wrong:** right, whale dives happy. Wrong, the bites are added and compared.
- **Harder / 10:** T1 n ≤ 50 | T2 ≤ 99 | T3 d 6-9.
- **Build:** divide/quot; G2-OP-15. d 2-9, n 17-99. Answer: `q;r`; bite path free. id = n+d.

---

## G3: Crate Docks

### 93. Carry the Crate · `carry-the-crate`
- **Scene:** two numbered crate stacks in columns. **Friend:** Mossu drives the forklift.
- **Play:** type each column digit, tap above a column to place or lift a carry crate.
- **Right / Wrong:** right, forklift out. Wrong, the first bad column is redone with blocks.
- **Harder / 10:** T1 3-digit, one carry | T2 4-digit, two | T3 carries in a chain (sum may reach 5 digits).
- **Build:** column/add (4 digits); G3-OP-1. Answer: the sum. id = a+b.

### 94. New Digits · `exchange-station`
- **Scene:** a subtraction with small empty boxes above. **Friend:** Mossu at the exchange booth.
- **Play:** write reduced and grown digits, then the answer.
- **Right / Wrong:** right, coins exchanged. Wrong, the value before and after the exchange is compared.
- **Harder / 10:** T1 one exchange | T2 two | T3 three.
- **Build:** column/sub (4 digits); G3-OP-2. a 1000-9999, b < a, no zeros in a. Answer: the difference (boxes are guidance, not judged, since valid marking styles differ). id = a+b.

### 95. Hop Up the Bridge · `zero-bridge-subtract`
- **Scene:** a bridge with landmark posts between two numbers. **Friend:** Mossu hops.
- **Play:** tap the next post, type the hop size, until the end; type the total.
- **Right / Wrong:** right, across. Wrong, the hops are laid end to end.
- **Harder / 10:** T1 2 hops | T2 3 | T3 4 hops over two zeros.
- **Build:** column/zeros; G3-OP-3. b 1,100-6,900, a with zeros > b. Answer: `difference`; any landmark path, hop sizes checked on screen only after Check. id = a+b.

### 96. Fix the Faulty Column · `broken-column-hunt`
- **Scene:** a finished subtraction on a crate label. **Friend:** Mossu smells a mistake.
- **Play:** tap the broken column, fix its digits.
- **Right / Wrong:** right, label sealed. Wrong, adding back shows where it disagrees.
- **Harder / 10:** T1 3-digit | T2 4-digit | T3 slip inside an exchange.
- **Build:** column/error; G3-OP-4. exactly one wrong digit from a named slip, others consistent. Answer: `column;digit`. id = a+b+slip.

### 97. Ten Plus Extra · `syllabus-g4-knows-tables-to-12x12`
- **Scene:** a 10 × n crate block and extra rows. **Friend:** Mossu adds rows.
- **Play:** tap to lay the 10 block and extra rows, type both parts and total.
- **Right / Wrong:** right, loaded. Wrong, rows counted.
- **Harder / 10:** T1 × 11 | T2 × 12 | T3 nine as 10 minus one row, and ÷ back.
- **Build:** table/type; G3-OP-7. n 3-12. Answer: `tenPart;extra;total`. id = m+n.

### 98. Stepping Stone Gaps · `table-gap-puzzle`
- **Scene:** a river of stones with multiples of 11 or 12, gaps. **Friend:** Mossu crosses.
- **Play:** tap a gap, type.
- **Right / Wrong:** right, across. Wrong, the +11 or +12 hop is drawn.
- **Harder / 10:** T1 1 gap | T2 2 | T3 3 gaps, backwards river.
- **Build:** table/gap 11,12; G3-OP-7. run of 6 from k 1-7. Answer: values in gap order. id = step+start+gaps.

### 99. Dock Sorter · `twelve-pack-division`
- **Scene:** cargo totals, an 11-dock, a 12-dock, a reef. **Friend:** Mossu is the sorter.
- **Play:** send 3 cargoes, type pack counts.
- **Right / Wrong:** right, ships. Wrong, packs of 11 or 12 are laid until over.
- **Harder / 10:** T1 2 docks only | T2 reef numbers | T3 near misses (±1).
- **Build:** table/divide 11,12; G3-OP-7. totals 22-144. 132 fits both docks: accept either with its pack count (11 packs at 12, 12 at 11). Answer: `dock:packs,...`. id = totals.

### 100. Peek-a-Box Grid · `grid-method-builder`
- **Scene:** a tiled grid for `47 × 6`, total shown, one box covered. **Friend:** Mossu peeks.
- **Play:** type the hidden number.
- **Right / Wrong:** right, lid off. Wrong, parts add up against the total.
- **Harder / 10:** T1 2×1 product hidden | T2 3×1 | T3 a side length hidden.
- **Build:** mult/partials 3×1; G3-OP-8. a 23-499 no zeros, b 3-9. Answer: the number. id = a+b+box.

### 101. Leftover Flag · `share-out-leftovers`
- **Scene:** a jetty marked with multiples of d, a flag. **Friend:** Mossu moors.
- **Play:** move the flag with ±1 step and ±10 steps, type leftover.
- **Right / Wrong:** right, tied up. Wrong, the gap is counted; overshoot shows the boat past the pile.
- **Harder / 10:** T1 n ≤ 60 | T2 ≤ 200 | T3 ≤ 900.
- **Build:** divide/rem; G3-OP-9. d 3-9, r 1 to d−1 (T3 also 0). Answer: `flag;left` (flag = multiple). id = n+d.

### 102. Multiply It Back · `short-division-stack`
- **Scene:** three islanders with answers to `4,375 ÷ 5`. **Friend:** Mossu as judge.
- **Play:** for any islander type the multiply-back digits; tap the one that rebuilds.
- **Right / Wrong:** right, cheers. Wrong, the chosen answer times d is shown beside the total.
- **Harder / 10:** T1 3-digit | T2 4-digit | T3 wrong answers drop a zero.
- **Build:** divide/exact; G3-OP-10. quotient 102-1,999, d 3-9. Pick requires at least one multiply-back typed for the chosen one. Answer: `quotient;rebuilt`. id = n+d.

### 103. Cut the Island · `area-model-multiplier`
- **Scene:** a rectangular island 23 by 14. **Friend:** Mossu draws with a stick.
- **Play:** move two cut lines, tap each piece and type its area, type the total.
- **Right / Wrong:** right, four fields sprout. Wrong, a piece counts in rows.
- **Harder / 10:** T1 teens × teens | T2 to 39 × 19 | T3 to 49 × 39.
- **Build:** mult/partials 2×2; G3-OP-11. no zero digits. Answer: `a1,a2,a3,a4;total`; cuts must be at tens. id = a+b.

### 104. Boat Race Totals · `partial-products-sum-race`
- **Scene:** four boats with products, four part pairs, a finish line (no timer). **Friend:** Mossu waves a flag.
- **Play:** tap a boat then its pair; type the total.
- **Right / Wrong:** right, all cross. Wrong, a mismatched boat shows its own array.
- **Harder / 10:** T1 boats shown, pairs easy | T2 look-alikes (80 and 8) | T3 one boat blank: type it.
- **Build:** mult/calc 2×2; G3-OP-11. Answer: `match...;total`; equal products interchangeable. id = a+b.

### 105. Bubble First · `bracket-first`
- **Scene:** `3 × (4 + 2)` with a bubble, and the same without. **Friend:** Mossu blows bubbles.
- **Play:** tap the part to do first, type its value, the final value, then the no-bubble value.
- **Right / Wrong:** right, bubble pops. Wrong, both are drawn as crate groups.
- **Harder / 10:** T1 `a × (b + c)` | T2 `(a + b) × c` | T3 subtraction inside.
- **Build:** order/which brackets; G3-OP-12. 2-9, results ≥ 0. Answer: `inner;final;plain`. id = expression.

### 106. Same or Different? · `bracket-or-not-pairs`
- **Scene:** 3 pairs of cards face down on the value side. **Friend:** Mossu guesses too.
- **Play:** mark each pair same or different, then Check flips them.
- **Right / Wrong:** right, cards float off. Wrong, both values are worked step by step.
- **Harder / 10:** T1 brackets that change | T2 brackets that do not `(2 × 3) + 4` | T3 three operations.
- **Build:** order/bracket; G3-OP-12. at least one of each. Answer: sorter string. id = pairs.

### 107. Turn the Crate · `three-factor-shortcut`
- **Scene:** a 2 × 7 × 5 crate of coconuts that rotates. **Friend:** Mossu rolls it.
- **Play:** turn (3 faces), for each set the face's two numbers and the depth, then type the total once.
- **Right / Wrong:** right, same count every way. Wrong, a layer is counted and repeated.
- **Harder / 10:** T1 with 2 and 5 | T2 with 4 and 5 | T3 predict the easiest pair first.
- **Build:** law/three; G3-OP-13. pairs (2,5) (4,5) (2,50) with third 3-9. Answer: `total`; face order free. id = dims.

### 108. Balance the Split · `split-and-multiply`
- **Scene:** a seesaw `7 × 14` and `7 × 10 + 7 × ?`. **Friend:** Mossu balances.
- **Play:** drop unit rows with plus and minus, Check.
- **Right / Wrong:** right, level. Wrong, it tips and both arrays show.
- **Harder / 10:** T1 teens | T2 to 49 | T3 the tens part hidden.
- **Build:** law/split; G3-OP-14 (G6-OP-4). a 3-9, b 12-49 with ones ≥ 2. Answer: the number. id = a+b+blank.

### 109. Gate Chain · `vanishing-multiplier`
- **Scene:** coconuts and 3 gates ×1, ×0, ÷5. **Friend:** Mossu watches the gates.
- **Play:** type the pile after the last gate (and T1 after each).
- **Right / Wrong:** right, the pile matches. Wrong, it travels gate by gate.
- **Harder / 10:** T1 2 gates | T2 3 | T3 missing gate: tap it.
- **Build:** table/zeroOne; G3-OP-15. n 5-99; ÷d only when exact; never ÷0; missing-gate rounds only where one gate fits. Answer: value or gate. id = n+gates.

### 110. Hidden Factor Hut · `zero-and-one-facts`
- **Scene:** a hut with fact doors, a number covered. **Friend:** Mossu knocks.
- **Play:** type the hidden number for 3 doors.
- **Right / Wrong:** right, doors open. Wrong, groups are drawn.
- **Harder / 10:** T1 × 1 | T2 × 0 and ÷ 1 | T3 big numbers (907 × ? = 907).
- **Build:** table/zeroOne; G3-OP-15. never `0 × ? = 0` (every number fits). Answer: `v,v,v`. id = facts.

### 111. Round and Judge · `syllabus-g3-checks-subtraction-with-inverse-addition`
- **Scene:** number line with hundreds buoys, three claim flags. **Friend:** Mossu has three rumours.
- **Play:** move each number's marker to its nearest hundred, type the quick difference, tap the close claim.
- **Right / Wrong:** right, the true flag flies. Wrong, the rounding is shown on the line.
- **Harder / 10:** T1 numbers to 500 | T2 to 999 | T3 claims closer together (but over 150 apart).
- **Build:** swap/check; G3-OP-4 (G2-OP-3 reuse). a 310-989, b 110 to a−150, ones never make halves ambiguous (tens not 50). Answer: `ra;rb;est;claim`. id = a+b.

### 112. Fill the Gaps Grid · `syllabus-g3-all-facts-to-10-x-10`
- **Scene:** a times grid of cargo slots, 3 covered. **Friend:** Mossu's manifest.
- **Play:** tap a slot, type; tap a neighbour to show the step (+ a row).
- **Right / Wrong:** right, filled. Wrong, the neighbour fact plus one row is drawn.
- **Harder / 10:** T1 factors 2-5 | T2 3-8 | T3 6-9.
- **Build:** table/pick 3,4,6,7,8,9; G3-OP-5 (G2-OP-11). other factor 2-10. Answer: three values in cell order. id = cells.

---

## G4: Trader's Quay

### 113. Trade Count Challenge · `column-regroup-blocks`
- **Scene:** `5,003 − ????` with digit dials and a "trades wanted" flag. **Friend:** Mossu pays per trade.
- **Play:** dial the bottom number, type the difference.
- **Right / Wrong:** right, deal. Wrong, the trades are played and counted.
- **Harder / 10:** T1 want 0 or 1 | T2 want 2 | T3 want 3; vary top (4,002, 6,005).
- **Build:** column/add; G4-OP-1. A trade = breaking one bigger unit once (a chain across zeros counts each break). Answer: `bottom;difference`; any bottom < top with the wanted count. id = top+want.

### 114. Bead Rail Trader · `subtraction-error-hunt`
- **Scene:** thousands to ones bead rails. **Friend:** Mossu trades beads.
- **Play:** slide beads off (−), "unpack" a bead into ten on the next rail; type what is left.
- **Right / Wrong:** right, sold. Wrong, rails replay column by column.
- **Harder / 10:** T1 one unpack | T2 across one zero | T3 across two zeros.
- **Build:** column/error (rebuilt as subtraction); G4-OP-1. a 1,000-9,999. Answer: `removed;left`, removed = b. id = a+b.

### 115. Two Suspects · `inverse-check-detective`
- **Scene:** two sailors with different answers. **Friend:** Mossu, detective.
- **Play:** round both numbers (dials), tap who is ruled out, then type the add-back for the other.
- **Right / Wrong:** right, case closed. Wrong, the estimate and add-back are written.
- **Harder / 10:** T1 3-digit subtraction | T2 4-digit | T3 addition with inverse subtraction.
- **Build:** column/estimate; G4-OP-2. liar off by ≥ 1,000 (T1 ≥ 100). Answer: `suspect;addBack`. id = a+b+claims.

### 116. Zero Padding · `line-up-the-point`
- **Scene:** numbers like 7 and 2.35 over a comma/point bridge, zero tiles. **Friend:** Mossu aligns.
- **Play:** shift numbers left or right, tap to add zero tiles, type the result.
- **Right / Wrong:** right, clicks. Wrong, place names light over misaligned digits.
- **Harder / 10:** T1 tenths add | T2 hundredths subtract | T3 whole minus hundredths.
- **Build:** column/decimal; G4-OP-3. 0.01-99.99, result ≥ 0. Answer: `result` (rows must be aligned, else wrong). id = a+op+b.

### 117. Missing Decimal · `syllabus-g5-adds-subtracts-whole-decimals-columns`
- **Scene:** `12.4 + ? = 16.25` in columns. **Friend:** Mossu's smudged ledger.
- **Play:** type the number with the pad.
- **Right / Wrong:** right, ledger clean. Wrong, your number is added in the columns.
- **Harder / 10:** T1 tenths | T2 mixed places | T3 missing minuend.
- **Build:** column/decimal; G4-OP-3. values ≤ 99.99. Answer: value; trailing zeros accepted. id = equation.

### 118. Read the Map · `area-model-builder`
- **Scene:** a finished area map with piece areas. **Friend:** Mossu lost the side lengths.
- **Play:** type both factors and the product.
- **Right / Wrong:** right, map rolled. Wrong, your factors draw their own map over it.
- **Harder / 10:** T1 2×1 | T2 3×1 | T3 4×1.
- **Build:** mult/partials 3×1; G4-OP-4. Give one outer digit so factors are unique (the short side is written on the map). Answer: `a;b;product`, either order. id = a+b.

### 119. Carry Up the Column · `syllabus-g4-multiplies-three-digit-by-one-digit`
- **Scene:** `4,237 × 6` on a crane board. **Friend:** Mossu catches carries.
- **Play:** type digit, then tap the carry number into the next column.
- **Right / Wrong:** right, lifted. Wrong, the column is worked aloud.
- **Harder / 10:** T1 3-digit | T2 4-digit | T3 with zeros (4,007).
- **Build:** mult/calc 3×1; G4-OP-4. b 2-9. Answer: product. id = a+b.

### 120. Shift the Lane · `partial-product-lanes`
- **Scene:** two cargo lanes of partial products for `1,246 × 23`. **Friend:** Mossu works the points.
- **Play:** type the two partials, slide the tens lane with arrows (zero placeholder), type the sum.
- **Right / Wrong:** right, the train docks. Wrong, the tens lane shows × 20, not × 2.
- **Harder / 10:** T1 2×2 | T2 3×2 | T3 4×2.
- **Build:** mult/partials 3×2; G4-OP-5. Answer: `p1;p2;total` with p2 shifted value. id = a+b.

### 121. Land in the Zone · `syllabus-g5-multiplies-four-digit-by-two-digit`
- **Scene:** a number line zone and `3,482 × 26`. **Friend:** Mossu on a parachute.
- **Play:** round each factor (dials), set the zone, work two partials, type the product.
- **Right / Wrong:** right, lands. Wrong, partial by partial.
- **Harder / 10:** T1 2×2 | T2 3×2 | T3 4×2.
- **Build:** mult/calc 4×2; G4-OP-5. Answer: `ra;rb;p1;p2;total`, rounding to one leading figure. id = a+b.

### 122. Shade the Grids · `decimal-times-whole-grid`
- **Scene:** hundred-grids like floor tiles. **Friend:** Mossu paints.
- **Play:** "+ grid", "+ row", "+ square" to shade n copies, or deal into n piles; type the result.
- **Right / Wrong:** right, floor done. Wrong, each copy is outlined.
- **Harder / 10:** T1 tenths × 2-4 | T2 hundredths | T3 division of 4.8 into 4.
- **Build:** mult/decimal; G4-OP-6. results ≤ 12, exact. Answer: `result` (shading not judged). id = a+op+n.

### 123. Perfect Share Maker · `share-out-long-division`
- **Scene:** 4 digit wheels (some locked), 6 islets (vary 3-9). **Friend:** Mossu shares.
- **Play:** turn free wheels, then type each islet's share.
- **Right / Wrong:** right, nothing left. Wrong, place-by-place sharing shows the leftover.
- **Harder / 10:** T1 1 free wheel | T2 2 | T3 3.
- **Build:** divide/exact; G4-OP-7. locks chosen so a solution exists. Answer: `number;quotient`; any number that divides exactly and keeps locks. id = locks+d.

### 124. Share or Join · `short-division-stairs`
- **Scene:** digit staircase. **Friend:** Mossu steps down.
- **Play:** at each step tap "share now" (type the digit) or "join next".
- **Right / Wrong:** right, down the stairs. Wrong, the step shows it cannot (or can) be shared.
- **Harder / 10:** T1 3-digit | T2 4-digit | T3 zero in the quotient.
- **Build:** divide/exact; G4-OP-7. d 3-9. Answer: quotient; when the leading digit is too small both "join" and writing 0 are accepted. id = n+d.

### 125. Bus-Stop Writer · `syllabus-g4-divides-three-digit-by-one-digit-with-remainder`
- **Scene:** a bus shelter roof as the division bracket. **Friend:** Mossu's bus.
- **Play:** write answer digits and carried leftovers, then remainder.
- **Right / Wrong:** right, bus leaves. Wrong, each place is dealt with blocks.
- **Harder / 10:** T1 3-digit | T2 zeros in quotient | T3 4-digit.
- **Build:** divide/withRem; G4-OP-7. Answer: `q;r`. id = n+d.

### 126. Add One or Leave It · `remainder-sort-stories`
- **Scene:** story cards, boats "one more" and "leave out". **Friend:** Mossu boards.
- **Play:** sort 3 cards, type each final answer.
- **Right / Wrong:** right, both boats go. Wrong, the story runs with the number chosen.
- **Harder / 10:** T1 seats and boxes | T2 full-boxes-only traps | T3 same numbers, different questions.
- **Build:** divide/action; G4-OP-8. n 14-99, d 3-9, never exact; 12+ templates. Answer: sorter string`;`answers. id = cards.

### 127. Stranded on the Pier · `syllabus-g4-decides-what-to-do-with-remainder`
- **Scene:** a pier of children or a pile of items, boats or boxes. **Friend:** Mossu is crew chief.
- **Play:** add or remove containers, Check runs the load.
- **Right / Wrong:** right, nobody left. Wrong, stranded children wave or a box sits half empty.
- **Harder / 10:** T1 everyone must go | T2 only full boxes count | T3 how many in the last boat: type it too.
- **Build:** divide/action; G4-OP-8. d 3-9, q 3-12. Answer: count (`;last` in T3). No loading preview before Check. id = n+d+question.

### 128. Fill the Plot · `chunking-by-tens`
- **Scene:** a garden of area 156, height 12. **Friend:** Mossu plants.
- **Play:** add width strips 10, 2, 1 (remove), type the width.
- **Right / Wrong:** right, blooms. Wrong, planted area against 156.
- **Harder / 10:** T1 height 11-15 | T2 to 25 | T3 to 35 with a strip of 5.
- **Build:** divide/chunk; G4-OP-9. width 11-39. Answer: width; area used is shown only after Check. id = area+h.

### 129. Bar Builder · `syllabus-g4-tells-times-as-many-from-more-than`
- **Scene:** two block bars for two named friends and a total. **Friend:** Mossu measures.
- **Play:** add blocks to each bar, Check.
- **Right / Wrong:** right, bars match the story. Wrong, the short bar is copied along the long one.
- **Harder / 10:** T1 3 times as many, total given | T2 "more than", total given | T3 mixed, one value given.
- **Build:** law/times; G4-OP-10. short 2-9, k 2-5. Answer: `a;b`. id = story numbers.

### 130. Stretch or Stack · `times-or-more-sort`
- **Scene:** a short and a tall tower, two levers, a speech flag. **Friend:** Mossu pulls levers.
- **Play:** the flag says "times as many" or "more than" (3 cases), set each lever and its number.
- **Right / Wrong:** right, towers match. Wrong, the chosen rule is applied and misses.
- **Harder / 10:** T1 flag words | T2 a sentence with names | T3 two tower pairs growing by one shared rule: only one lever explains both.
- **Build:** law/more; G4-OP-10. n 2-9, k 2-6; never rely on towers alone (3→12 is both ×4 and +9). Answer: `times:4,more:9,...`. id = cases.

### 131. Break and Regroup · `regroup-factors-race`
- **Scene:** factor tiles on a workbench. **Friend:** Mossu loves round numbers.
- **Play:** tap a tile to break it into two factors, tap two to fuse, type the product.
- **Right / Wrong:** right, leaf. Wrong, the value of your tiles is compared with the start.
- **Harder / 10:** T1 `4 × 7 × 25` | T2 `16 × 25` | T3 `36 × 25`, `48 × 5`.
- **Build:** law/three; G4-OP-11. Answer: `product` (path free). id = expression.

### 132. Nearly Round Shortcut · `split-and-multiply-builder`
- **Scene:** tile strips for `6 × 98`. **Friend:** Mossu trims.
- **Play:** choose the round number, set how many to take away (or add), type both parts and result.
- **Right / Wrong:** right, neat floor. Wrong, extra tiles hang over.
- **Harder / 10:** T1 `× 19, × 29` | T2 `× 98, × 99` | T3 `× 101, × 199`.
- **Build:** law/distrib; G4-OP-11. a 3-9. Answer: `round;adjust;result`. id = a+b.

### 133. Sign Slots · `operation-order-race`
- **Scene:** `3 _ 4 _ 2 = target` on a gate. **Friend:** Mossu has the sign tiles.
- **Play:** tap a slot to cycle + × − ÷.
- **Right / Wrong:** right, gate opens. Wrong, × and ÷ light first and the value is worked.
- **Harder / 10:** T1 + and × | T2 add − | T3 four numbers.
- **Build:** order/eval plain; G4-OP-12. numbers 2-9, whole non-negative steps. Answer: signs; any set reaching the target. id = numbers+target.

### 134. Fix the Order · `order-of-operations-error-hunt`
- **Scene:** shuffled step tiles of a worked line. **Friend:** Mossu's crewmate.
- **Play:** tap tiles into order, type the answer.
- **Right / Wrong:** right, filed. Wrong, the first illegal step shakes.
- **Harder / 10:** T1 2 steps | T2 3 | T3 includes a tile from the wrong method.
- **Build:** order/mia plain; G4-OP-12 (G5-OP-7). Independent steps may come in either order. Answer: `order;value`. id = expression.

### 135. Bracket Placer · `bracket-bonanza`
- **Scene:** an expression and two bracket shells. **Friend:** Mossu carries them.
- **Play:** tap a gap for "(" and one for ")".
- **Right / Wrong:** right, target met. Wrong, the value of your placement is worked.
- **Harder / 10:** T1 3 numbers | T2 4 | T3 with ÷.
- **Build:** order/eval brackets; G4-OP-13. 2-9, targets whole. Answer: `i-j`; any placement giving the target. id = expression+target.

### 136. Every Bracket Home · `bracket-or-not-match`
- **Scene:** expression and a log board. **Friend:** Mossu keeps the log.
- **Play:** place brackets, "work it" (type the value) to log it, until all found; tap biggest and smallest.
- **Right / Wrong:** right, log full. Wrong, a missing placement glows.
- **Harder / 10:** T1 2 values | T2 3 | T3 4 or more.
- **Build:** order/bracket; G4-OP-13. Compute all values by brute force. Answer: sorted distinct values `14,20`; duplicates count once; no-bracket value counts. id = expression.

### 137. Two Strips · `two-by-two-box-method`
- **Scene:** a wide island 34 × 27. **Friend:** Mossu surveys.
- **Play:** move the cut to the tens, type both strips and the total.
- **Right / Wrong:** right, two fields. Wrong, a strip shows its own two boxes.
- **Harder / 10:** T1 teens | T2 to 59 | T3 to 99.
- **Build:** mult/calc 2×2; G4-OP-14. Answer: `s1;s2;total`, s1 = tens strip. id = a+b.

### 138. Shift Both · `syllabus-g4-add-subtract-four-digit-across-zeros`
- **Scene:** number line with two buoys tied by a rope. **Friend:** Mossu tows both.
- **Play:** −1 and +1 buttons shift both together, then type the difference.
- **Right / Wrong:** right, easy crossing. Wrong, the gap between the buoys is measured again.
- **Harder / 10:** T1 3-digit `403 − 168` | T2 4-digit `5,000` | T3 `5,003` (shift −4).
- **Build:** column/zeros; G3-OP-3 (G4-OP-1). Answer: `k;difference`; any shift k whose top number has no zero digit, with the right difference. id = a+b.

### 139. Catch the Slip · `syllabus-g4-checks-results-rounding-inverse`
- **Scene:** a logbook page of 2 finished sums, two lenses. **Friend:** Mossu is the harbour master.
- **Play:** run each lens (the child types the rounded estimate or the reverse sum), then tap, per sum, which lenses expose it.
- **Right / Wrong:** right, page stamped. Wrong, both checks are written out.
- **Harder / 10:** T1 big slip and small slip | T2 one sum is right (neither) | T3 4-digit.
- **Build:** column/estimate; G4-OP-2 (G3-OP-4). "Rounding catches" = claim differs from the estimate by more than half the rounding unit; choose slips far from that edge. Reverse-add catches every slip. Answer: per sum `both|add|none`. id = sums.

### 140. Name the Trick · `syllabus-g4-uses-distributive-associative-properties`
- **Scene:** a shortcut played out in 3 frames, three trick cards (swap, split, regroup) with pictures. **Friend:** Mossu shows off.
- **Play:** tap the trick name for 2 demonstrations, then type the result of one.
- **Right / Wrong:** right, applause. Wrong, frames replay with the moving part ringed.
- **Harder / 10:** T1 obvious | T2 split with subtraction | T3 two tricks in one: tap both.
- **Build:** law/bestPair; G4-OP-11 (G3-OP-13/14). numbers to 12 × 99. Answer: `trick,trick;value`. id = expressions.

---

## G5: Shipwright Yard

### 141. Fill the Worked Grid · `partial-products-grid`
- **Scene:** a hull plan grid for `3,482 × 26` with blanks. **Friend:** Mossu's blueprint.
- **Play:** tap a blank, type; type the total.
- **Right / Wrong:** right, hull planked. Wrong, the cell's row and column light.
- **Harder / 10:** T1 3×2, 2 blanks | T2 4×2, 3 blanks | T3 a factor part blank.
- **Build:** mult/partials 3×2; G5-OP-1. Answer: blanks in order`;total`. id = a+b+blanks.

### 142. Coin Machine · `money-times-whole-machine`
- **Scene:** a machine with whole and small coins. **Friend:** Mossu pays the yard.
- **Play:** type each part × n, trade 100 small for 1 whole (button), type the amount.
- **Right / Wrong:** right, receipt prints. Wrong, parts are stacked.
- **Harder / 10:** T1 × 2-4 | T2 × 5-9 | T3 sharing 7.20 by 4.
- **Build:** mult/money; G5-OP-2. price 1.50-9.95, step 0.05. Answer: amount `20.70`. French `20,70 $`. id = price+op+n.

### 143. Stretch the Pool · `area-of-a-decimal-rectangle`
- **Scene:** a hundred-square pool with two edges. **Friend:** Mossu swims.
- **Play:** edges with ±0.1, type the area.
- **Right / Wrong:** right, filled. Wrong, shaded squares counted as hundredths.
- **Harder / 10:** T1 both < 1 | T2 one over 1 (two pools) | T3 area given, find an edge.
- **Build:** mult/area; G5-OP-3. 0.1-1.9. Answer: `a;b;area`; factor order free. id = a+b+mode.

### 144. Scale Gates · `decimal-scaling-machine`
- **Scene:** two decimals, ×10 gates, a return path. **Friend:** Mossu pushes them through.
- **Play:** tap gates until whole, type the product, tap shrink gates, type the result.
- **Right / Wrong:** right, out the other side. Wrong, gate count in and out are compared.
- **Harder / 10:** T1 tenths × tenths | T2 tenths × hundredths | T3 hundredths × hundredths.
- **Build:** mult/decScale; G5-OP-3. whole parts 2-49. Answer: `gates;whole;result`, gates = total shifts. id = a+b.

### 145. Division Detective · `long-division-error-hunt`
- **Scene:** a worked long division on a chart. **Friend:** Mossu with a lens.
- **Play:** tap the wrong line, retype it.
- **Right / Wrong:** right, stamped. Wrong, the line is checked against divisor × digit.
- **Harder / 10:** T1 wrong product | T2 wrong difference | T3 digit too small (remainder ≥ divisor).
- **Build:** divide/chunk; G5-OP-4. d 11-35, q 21-299; plant one primary slip and leave earlier lines right (later lines may follow from it: only the first wrong line counts). Answer: `line;value`. id = n+d+slip.

### 146. Test the Digit · `syllabus-g5-divides-by-two-digit-expresses-remainder`
- **Scene:** `925 ÷ 25` with a multiples ladder and digit tiles. **Friend:** Mossu tests tiles.
- **Play:** make the ladder rows with plus, try a digit, write it above, repeat; type remainder.
- **Right / Wrong:** right, leaf. Wrong, too big or a second group fits is shown.
- **Harder / 10:** T1 d 11, 12, 25 | T2 to 35 | T3 4-digit with remainder.
- **Build:** divide/chunk; G5-OP-4. Answer: `q;r`. id = n+d.

### 147. Pick the Answer Form · `remainder-in-the-story`
- **Scene:** signs about rope, cars, money; answer tags `6 r 2`, `6¼`, `6.25`, `7`, `6`. **Friend:** Mossu paints signs.
- **Play:** pick a form and a reason tile for 2 signs.
- **Right / Wrong:** right, signs hung. Wrong, the form is tried in the story (6¼ cars drives nowhere).
- **Harder / 10:** T1 whole things | T2 measures | T3 all five forms.
- **Build:** divide/action; G5-OP-5. divisors 4, 5, 8. For measures accept fraction and decimal; money decimal only. Answer: `form:reason,...`. id = stories.

### 148. Slice the Leftover · `share-the-leftover`
- **Scene:** loaves and 8 sailors. **Friend:** Mossu cooks.
- **Play:** deal whole loaves, choose slice count (plus, minus), deal slices, type the share as fraction and decimal.
- **Right / Wrong:** right, all fed. Wrong, shares are laid side by side.
- **Harder / 10:** T1 sailors 2, 4 | T2 5, 8 | T3 more than one slice each.
- **Build:** divide/action; G5-OP-5. terminating only (2, 4, 5, 8). Answer: `whole;frac;dec` with any equivalent fraction. id = loaves+sailors.

### 149. Twin Divisions · `equal-quotient-pairs`
- **Scene:** floating division cards. **Friend:** Mossu ties twins.
- **Play:** tap two to pair; 3 pairs.
- **Right / Wrong:** right, rafts. Wrong, both are scaled to whole numbers side by side.
- **Harder / 10:** T1 whole ×10 | T2 decimals | T3 look-alikes (1.2 ÷ 3).
- **Build:** divide/equalQuot; G5-OP-6. quotients 2-12, distinct per pair. Answer: any pairing with equal values. id = cards.

### 150. How Many Planks Fit? · `how-many-quarters-fit`
- **Scene:** a jetty and short planks. **Friend:** Mossu lays planks.
- **Play:** add or lift planks, then ×10 (or ×100) both numbers and type the count.
- **Right / Wrong:** right, jetty walkable. Wrong, gap or overhang.
- **Harder / 10:** T1 0.5, 0.2 | T2 0.3, 0.25 | T3 count given, find the jetty.
- **Build:** divide/fit; G5-OP-6. unit 0.1-0.8, count 3-20. Answer: `planks;scaledJetty;scaledPlank` (scaled pair by any power of ten making both whole). id = unit+count.

### 151. Merge the Rope · `syllabus-g5-applies-order-of-operations`
- **Scene:** tiles on a rope. **Friend:** Mossu knots.
- **Play:** tap a sign to fuse its neighbours; type the result of each fuse.
- **Right / Wrong:** right, one tile left. Wrong, rope snaps back with the sign that binds tighter lit.
- **Harder / 10:** T1 3 numbers | T2 4 | T3 5 with brackets.
- **Build:** order/eval; G5-OP-7. Any mathematically legal order is accepted (`2 + 3 + 4` either way). Answer: final value. id = expression.

### 152. Story Brackets · `expression-tower-puzzle`
- **Scene:** crates with shells, tiles. **Friend:** Mossu counts cargo.
- **Play:** tap tiles into an expression; a picture of it builds after Check.
- **Right / Wrong:** right, pictures match. Wrong, both pictures side by side.
- **Harder / 10:** T1 `c × (r + b)` | T2 with subtraction | T3 with a square (square crates).
- **Build:** order/eval pow; G5-OP-8. numbers 2-9. Answer: the expression tokens; accept every expression with the same structure value under commutation (`3×(4+5)`, `(5+4)×3`, `3×4+3×5`). id = story numbers.

### 153. Power Reach · `power-first-spotter`
- **Scene:** a power pennant over an expression. **Friend:** Mossu stretches a net.
- **Play:** tap start and end of what the power covers, type the value.
- **Right / Wrong:** right, netted. Wrong, the covered part is multiplied by itself in blocks.
- **Harder / 10:** T1 squares | T2 cubes | T3 two pennants.
- **Build:** order/which pow; G5-OP-8. values ≤ 400. Answer: `i-j;value` (the covered part is fixed by the written brackets). id = expression.

### 154. Tool Dock · `method-matchmaker`
- **Scene:** calculation cards, three docks (head, pencil, calculator pictures). **Friend:** Mossu is dockmaster.
- **Play:** dock 3 cards; solve the head one.
- **Right / Wrong:** right, boats leave. Wrong, a mental trick or the long working is shown.
- **Harder / 10:** T1 clear cases | T2 near-round traps (`4,000 − 1,998` is head) | T3 estimate-only cards.
- **Build:** law/method; G5-OP-9. Head: round or near-round. Pencil or calculator are both accepted for messy exact work (`6,284 ÷ 17`, `347 × 28`); calculator only for 4+ digit decimals. Answer: sorter string`;value`. id = cards.

### 155. Estimate Gate · `syllabus-g5-picks-method-mental-written-calculator`
- **Scene:** a calculator read-out at a lock gate. **Friend:** Mossu keeps the lock.
- **Play:** round (dials), type the estimate, open or shut for 3 read-outs.
- **Right / Wrong:** right, water flows. Wrong, the estimate bar beside each read-out.
- **Harder / 10:** T1 sums | T2 products | T3 decimals with a slipped point.
- **Build:** law/method; G5-OP-9. wrong read-outs off by ×10 or a mis-key over 25 percent. Answer: `est;open,shut,open`. id = calculations.

### 156. Fill the Gauge · `column-slip-hunt`
- **Scene:** a tide gauge column sum with holes. **Friend:** Mossu reads the tide.
- **Play:** type missing digits and carries.
- **Right / Wrong:** right, gauge full. Wrong, the column total is shown.
- **Harder / 10:** T1 2 holes | T2 3 | T3 holes in an addend, subtraction.
- **Build:** column/error; G5-OP-10. decimals to thousandths; holes leave one solution. Answer: hole digits in order. id = sum+holes.

### 157. Bridge the Point · `line-up-the-point-columns`
- **Scene:** columns over a bridge at the point. **Friend:** Mossu crosses.
- **Play:** right to left pick each digit; tap carry or traded ten across; add ghost zeros.
- **Right / Wrong:** right, across. Wrong, the column is redone with tenths blocks.
- **Harder / 10:** T1 same places | T2 ghost zero needed | T3 whole minus thousandths.
- **Build:** column/decimal; G5-OP-10. ≤ 999.999. Answer: result. id = a+op+b.

### 158. Point Placer · `syllabus-g5-multiplies-divides-decimals-by-whole-numbers`
- **Scene:** a whole result `2070` on tiles with gaps. **Friend:** Mossu holds the point pebble.
- **Play:** tap a gap to drop the point; T3 type a zero tile too.
- **Right / Wrong:** right, pebble sticks. Wrong, an estimate bar shows the size.
- **Harder / 10:** T1 1 decimal × | T2 2 decimals | T3 ÷ with 0.x answers.
- **Build:** mult/decimal; G5-OP-2 (G4-OP-6). a 0.12-45.6, n 2-9. Answer: value; `20.7` = `20.70`. id = a+op+n.

---

## G6: Beacon Reef

### 159. Bandit Bags · `bracket-bandit`
- **Scene:** a bandit crab's loot bag `−3 × (4 + 5)`. **Friend:** Mossu wants it back.
- **Play:** type the bag's value, set the sign (+/−), type the product.
- **Right / Wrong:** right, loot returned. Wrong, jumps on a number line.
- **Harder / 10:** T1 negative outside | T2 negative inside | T3 two bags.
- **Build:** order/eval neg; G6-OP-1. 2-12. Answer: `inner;result`. id = expression.

### 160. Missing Link · `order-chain-builder`
- **Scene:** an anchor chain `2 − 3 × ? = 14`. **Friend:** Mossu mends it.
- **Play:** pad with a minus key.
- **Right / Wrong:** right, anchor holds. Wrong, the chain is computed with your link.
- **Harder / 10:** T1 positive | T2 negative | T3 link inside brackets.
- **Build:** order/mia neg; G6-OP-1. missing -12 to 12; multiplier never 0. Answer: `-4`. id = chain.

### 161. Power Duel · `power-order-puzzle`
- **Scene:** two expression flags and a number line. **Friend:** Mossu referees.
- **Play:** type both values, step markers to place them, tap the bigger (or equal).
- **Right / Wrong:** right, winner's flag. Wrong, the first step of each is shown.
- **Harder / 10:** T1 squares | T2 roots and cubes | T3 negatives and equals.
- **Build:** order/eval pow; G6-OP-2. results -30 to 60, roots exact. Answer: `va;vb;a|b|eq`. id = both.

### 162. First Step Bins · `which-first-sort`
- **Scene:** expression cards, four bins with pictures and words. **Friend:** Mossu drifts them in.
- **Play:** sort 4 cards.
- **Right / Wrong:** right, bins ship. Wrong, the card does its first step.
- **Harder / 10:** T1 three bins used | T2 all four | T3 nested brackets and powers of brackets.
- **Build:** order/which pow; G6-OP-2. In `(2+3)²` the first step is the bracket. Answer: sorter string. id = cards.

### 163. Why the Zero · `column-why`
- **Scene:** `23 × 14` written, beside its area model. **Friend:** Mossu asks why.
- **Play:** slide the ten strip onto the second row, type that row, pick the reason tile.
- **Right / Wrong:** right, beacon on. Wrong, the strip's squares are counted as tens.
- **Harder / 10:** T1 × teens | T2 × 2-digit | T3 × 3-digit (two zeros).
- **Build:** mult/partialWhy; G6-OP-3. Answer: `row;reason`. id = a+b.

### 164. Trick Inspector · `distribute-detective`
- **Scene:** a trick in steps `7 × 98 = 7 × 100 − 2`. **Friend:** Mossu inspects.
- **Play:** tap the wrong step, type the missing multiplication and result.
- **Right / Wrong:** right, approved. Wrong, tiles show what was not multiplied.
- **Harder / 10:** T1 minus tricks | T2 split tens | T3 some tricks are correct ("all good").
- **Build:** law/expand; G6-OP-4. Answer: `step;correction;result` or `good`. id = expression+flaw.

### 165. Tile Rectangle Lab · `binomial-area-lab`
- **Scene:** a rectangle frame x + 3 by x + 2; x², x and unit tiles. **Friend:** Mossu tiles the beacon floor.
- **Play:** tap a tile kind then a region (tap to remove), then enter the three counts.
- **Right / Wrong:** right, floor done. Wrong, gaps or overhang show.
- **Harder / 10:** T1 (x+1..3) | T2 to 5 | T3 given the trinomial, find the sides.
- **Build:** law/binomial; G6-OP-5. a, b 1-6, unordered. Answer: `1;a+b;ab` (T3 `a,b` sorted). id = a+b+mode.

### 166. Tile Pile Match · `match-area-to-product`
- **Scene:** four labelled pieces and three products. **Friend:** Mossu's puzzle.
- **Play:** set each rectangle side with dials (from the pieces), then tap the product.
- **Right / Wrong:** right, matched. Wrong, the chosen product is drawn.
- **Harder / 10:** T1 distinct numbers | T2 swapped look-alikes | T3 (x + 4)(x + 4).
- **Build:** law/matchArea; G6-OP-5. Answer: `a,b` sorted. id = a+b.

### 167. Power Merge Machine · `index-law-machine`
- **Scene:** a machine that unpacks power cards into factor beads. **Friend:** Mossu loads.
- **Play:** feed cards, count, set base and exponent of the output.
- **Right / Wrong:** right, one card out. Wrong, beads are counted in rows.
- **Harder / 10:** T1 two cards | T2 three | T3 missing input card.
- **Build:** law/index; G6-OP-6. base 2-5 (also x), exponents 2-5. Answer: `base^exp`. id = base+exps.

### 168. Split the Power · `index-law-slip-hunt`
- **Scene:** a rock stamped 2⁹ with split slots. **Friend:** Mossu cracks it.
- **Play:** set two exponents and "add split", until all found.
- **Right / Wrong:** right, gems. Wrong, a split is unpacked and counted, or a missing one is shown by an empty slot.
- **Harder / 10:** T1 exponent 4-5 | T2 6-7 | T3 8-9 with one false split in the list to remove.
- **Build:** law/indexSlip; G6-OP-6. exponents ≥ 1, unordered splits (2⁹ has 4). Answer: smaller exponents sorted `1,2,3,4`. id = base+exp.

---

## Check

### Maths errors in plan or engine (fixed above)

| Game | Problem | Fix applied |
|---|---|---|
| 131 Break and Regroup | Plan's `25 × 4 × 7` is not 16 × 25. | Only equal regroupings. |
| 54 Pop in Order | Plan example 8 + 7 and 9 + 6 are both 15. | All totals differ. |
| 81 Fold a Finger | Folding works only for the 9 table; activity covers 6, 7, 9. | 6s and 7s use 5 × n plus. |
| 130 Stretch or Stack | 3 → 12 is both ×4 and +9. | The words or a shared rule decide. |
| 99 Dock Sorter | 132 packs into both 11 and 12. | Either accepted. |
| 110 Hidden Factor Hut | `0 × ? = 0` has every answer. | Never asked. |
| 154 Tool Dock | Pencil or calculator for `6,284 ÷ 17` is a matter of choice. | Both accepted. |
| 51 Hop Size Dial | Several hop sizes can hit all flags. | Ask for the biggest. |
| 67, 71, 93 and other column games | Engine gives G2 only 2-digit and G3 only 3-digit numbers, under 3- and 4-digit skills. | Ranges widened. |
| 42 Bundle the Blocks, 114 Bead Rail | Engine kind (sub, error) does not match the plan's play. | Built to the plan. |
| 31 Hidden Third Die | Six-sided dice give only three ten pairs. | Ten-sided dice from T2. |

### Can be won by guessing

- **Two choices:** 7, 8, 21, 23, 49, 53, 59, 63, 84, 106. Fix: 2 to 4 items per round, all must be right.
- **Pick one of few:** 36, 55, 74, 102, 115, 133, 166. Fix: a typed or built second step.
- **Accept-many answers** (60, 138, 113, 123, 135): check by computing, never by matching `example`.

### Too alike

| Games | How they differ |
|---|---|
| 2, 3 | Physical merge / memory and ten-frame. |
| 5, 6, 24, 25 | Wave / predict first / hand them over / mixed baseline. 24 nearly duplicates 5: drop or merge it first. |
| 13, 14, 15 | Seats / coin slots / pairs on a grid. |
| 16, 17 | One fact to a number / many facts to bins. |
| 27, 30, 31 | Split an addend / tie a pair / hidden die. |
| 68, 69 | Build up to a target / repair an untraded picture. |
| 100, 118, 141 | Hidden box / recover factors / fill a grid. |
| 120, 121 | Place-shift lanes / estimate then compute. |
| 124, 125 | Choose share or join / write the whole layout. |
| 126, 127 | Sort cards / fix a plan. |
| 145, 146 | Find a wrong line / build digits. |
| 165, 166 | Tile it / read it. |
| 167, 168 | Merge powers / split a power. |

126/127 and 141/100 are the closest; if fewer games are ever wanted, merge there.

### Age fit

- **K:** 8 (two changes) and 23 T3 are the upper edge; 25 has tier "P". No reading anywhere; numerals to 20.
- **G1:** 27 bridges past 10 under a "within 10" competency. 40, 45 and 47 carry `g2` ids; the `activity.json` grade counts.
- **G2:** 81 and 82 carry `g3` ids.
- **G3:** 97 carries a `g4` id.
- **G4:** 121 (4 × 2 digits) is heavy for a phone: two partial boxes only. 117 and 121 carry `g5` ids.
- **G6:** 165 and 166 are algebra: one short line, pictures first.

### Catalogue and competency points (report only, nothing changed)

- `how-many-left` and `baseline-concrete-addition-subtraction` have no `grade` and sit in `catalogue/unlisted.json`, not in a skill. Designed here as K.
- Plan has "Tens Machine Rule" (`syllabus-g2-adds-subtracts-multiples-of-10`, G1-OP-7 reuse) but the folder is on island `mental-fluency`: it is Zoomia's, not counted here.
- Many competency ids look like placeholders: most G5 games use `multiplies-four-digit-by-two-digit` (including 145, 146, 147, 148, 149, 150, 152, 153); G3 games 105, 106, 109, 110 use `add-subtract-three-digit-columns`; G1/G2 array and group games use `doubles-and-halves` or `number-bonds-within-20`.
- 85 (`grid-method-tiles`, G2) uses `multiplies-by-multiple-of-10`; 140 (G4 grade) also serves G3 rows.
