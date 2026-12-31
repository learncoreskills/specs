# Primoria: scene designs for the 74 games (72 to build)

Draft for the owner (2026-12-31). Same shape as [chartlands.md](chartlands.md), plus a **Build** line per game. Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Primoria is a land of glowing crystal caves where numbers pair up, split into teams and hide inside crystals. Krista, the crystal friend, needs doors opened with the right crystals.

| Grade | Place | Where Krista is | How the island grows |
|---|---|---|---|
| K | Glow-worm Nook | on a mushroom by the dance floor | two-seat boxes, a washer, two little doors |
| G1 | Twin Pool Cavern | on a stepping stone between twin pools | mine trains, striped tapestry, door plates |
| G2 | Echo Tunnels | listening at the tunnel mouth | lily pads, caller's horn, lantern strings |
| G3 | Tile Hall | on a pile of floor tiles | tile grids, signposts, a sweeping lantern |
| G4 | Lantern Gate | holding the gate lantern | arches, locked doors, chutes, a night sky |
| G5 | Prime Vault | in front of the round vault door | factor roots, bell towers, seesaw, stairs |
| G6 | The Deep Geode | head keeper of the great geode | prime towers, gears, gardens, a week wheel |

## Shared by all games

- **Screen (390x700):** goal card with Krista's request and a speaker button at the top, one cave stage in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; dials have minus and plus (small and big step). Dragging is optional. `answer()` is non-null as soon as anything is chosen or set.
- **K without reading:** pictures, numerals to 10 and icons only; the goal is read aloud by the speaker button and shown as a picture card; choices are picture buttons (their `aria-label` carries the words).
- **Krista:** asks, stays off the objects, never hints.
- **Right:** crystals ring and light the cave. **Wrong:** the odd crystal stays dark, the stage shows why, the child tries again.
- **No live readout of the judged quantity** (no running count, product, "covers / does not cover" preview). It appears after Check.
- **Rounds:** 10 per game, all different, 3 tries, no timer. Chance never decides right or wrong. No two-choice question stands alone: a round with a yes/no kind of answer holds three or more of them, judged together.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **Notation (stated once):** powers `2³`, `×`, `÷`, `√`, `∛` in both languages. French: decimal comma (`4,5`), thousands with a space (`12 345`), "diviseur" for factor, "PGCD", "PPCM". Judged strings are language-neutral: digits, dot decimal, no spaces or units; `judge()` also turns a comma into a dot.
- **Art:** gems, floor tiles, lanterns, stone doors, mine carts, drawn in SVG with theme tokens.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (T1 | T2 | T3). Inside a session rounds 1 to 3 use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number and variant of the question (`sock:3.6.8`). The shell re-rolls a repeated id, so every tier needs far more than 10 possible ids.
- **Answer strings:** one number `12`; fields `a;b`; a set as an ascending list `2,3,6`; card sorting uses `F.sorter` format `card:bin,...`; pairs `2x6,3x4` (smaller first, list ascending); factorisation `2,2,3` (ascending primes).
- `judge()` tests the maths (`a % b === 0`, `gcd`, product), never equality with `example`, wherever several answers are right.
- "Engine" is the old `nt` family/kind in `shared/world-games/primoria.ts`: a source of ranges only. `index.ts` is deleted.

## Keepsakes: one gem per skill

| Skill | Gem | Skill | Gem |
|---|---|---|---|
| K-NT-1 pairs, none left | Rose quartz | G4-NT-7 cube numbers | Spinel |
| K-NT-2 even, odd by feel | Moonstone | G4-NT-8 common multiples | Tanzanite |
| G1-NT-1 pairing | Pearl | G5-NT-1 common factors | Ruby |
| G1-NT-2 last digit | Opal | G5-NT-2 primes | Diamond |
| G1-NT-3 doubles | Amber | G5-NT-3 prime factors | Emerald |
| G2-NT-1 multiples | Jade | G5-NT-4 HCF, co-prime | Sapphire |
| G2-NT-2 table patterns | Turquoise | G5-NT-5 LCM | Sunstone |
| G3-NT-1 multiples | Coral | G5-NT-6 divisibility tests | Iolite |
| G3-NT-2 rectangles | Agate | G5-NT-7 by 8 and 11 | Zircon |
| G3-NT-3 all factor pairs | Jasper | G5-NT-8 squares and cubes | Beryl |
| G3-NT-4 factor, multiple | Citrine | G5-NT-9 figure patterns | Kunzite |
| G4-NT-1 factor pairs | Amethyst | G6-NT-1 square roots | Onyx |
| G4-NT-2 multiples | Peridot | G6-NT-2 cube roots | Obsidian |
| G4-NT-3 common factors | Garnet | G6-NT-3 estimating roots | Fluorite |
| G4-NT-4 prime, composite | Aquamarine | G6-NT-4 index notation | Malachite |
| G4-NT-5 tests 2, 5, 10 | Lapis | G6-NT-5 HCF from primes | Azurite |
| G4-NT-6 square numbers | Topaz | G6-NT-6 LCM from primes | Amazonite |
| G6-NT-7 roots by factors | Carnelian | G6-NT-8 counting, Euclid | Hematite |
| G6-NT-9 remainders | Alexandrite | | |

---

## K: Glow-worm Nook

All four replace hand-made Primoria games (`fixpairs`, `dancepairs`, `lonelysock`, `gemdoors` in `shared/world-games/`). Keep their task rules; the builder reads those files.

### 1. Fix the Pairs · `preschool-pairs`
- **Scene:** two-seat stone boxes holding cave creatures (bat, mouse, lizard, frog, snail); one seat empty.
- **Friend:** Krista wants everyone to have a partner before the lantern goes out.
- **Play:** tap the picture "one alone" or "all paired"; then "+1" or "−1" creature (at most one change); Check.
- **Right / Wrong:** right, each box glows. Wrong, the pairs light one by one and the lone creature stays dark.
- **Harder / 10:** T1 3-6, either change works | T2 5-8, a picture card shows how many boxes to fill, so one change is right | T3 7-10, the half box anywhere, "one more box" or "same boxes".
- **Build:** fixpairs; K-NT-1. n T1 3-6, T2 5-8, T3 7-10. Answer: `said;total` (`odd;6`); total even, and equal to 2×boxes asked in T2/T3; `said` matches the start. Spoken goal only. id = n+want+creature+gap.

### 2. Dance Partners · `pair-up-partners`
- **Scene:** a mushroom dance floor with five two-place rings; dancers wait at the edge.
- **Friend:** Krista claps the beat.
- **Play:** tap a dancer then a ring place; then tap the picture "one alone" or "all dancing".
- **Right / Wrong:** right, the pairs spin. Wrong, the rings light in turn and the lone dancer blinks.
- **Harder / 10:** T1 2-5 in a line | T2 5-8 scattered, also tap the number of pairs (ring pictures) | T3 a card shows rings and lone dancer, build it, then tap how many dancers (numeral buttons).
- **Build:** dancepairs; K-NT-1. Answer: T1 `pairs;alone` (`2;1`), T2 `pairs;alone`, T3 `pairs;alone;total`. All waiting dancers must be placed in T1/T2; alone dancers may stay at the edge. id = mode+n+creature.

### 3. Pairs or Left Over? · `even-odd-sort`
- **Scene:** two little doors in the rock: a two-hands door and a one-hand door; number stones with loose gems arrive.
- **Friend:** Krista holds the doors.
- **Play:** tap a stone, tap a door; all stones are judged together.
- **Right / Wrong:** right, both doors sparkle. Wrong, the stone's gems march out in twos and the odd one stays dark.
- **Harder / 10:** T1 4 stones 1-6 with gems | T2 5 stones 5-10 with gems | T3 6 stones 1-10, numeral only.
- **Build:** gemdoors; K-NT-2. At least one stone per door. Answer: sorter string `s1:even,s2:odd,...`. id = stone order.

### 4. The Lonely Sock · `left-over-sock`
- **Scene:** a washer cut into the cave wall; socks tumble in a jumble.
- **Friend:** Krista folds the laundry.
- **Play:** for each of 3 loads tap "all paired" or "one lonely" (picture buttons), then Check; the washer pairs them.
- **Right / Wrong:** right, the socks hang in pairs on a line. Wrong, that load is paired again slowly, the lonely sock left in the drum.
- **Harder / 10:** T1 2-7 socks seen | T2 4-9 seen | T3 door shut, numeral only, 3-10.
- **Build:** lonelysock; K-NT-2. Three loads, different counts, each even or odd independently. Answer: `eoe` (e paired, o lonely). id = the three counts in order.

---

## G1: Twin Pool Cavern

### 5. Link the Two Trains · `odd-even-pairing-trains`
- **Scene:** pairs of short mine trains, cars coupled two by two, each with or without a single last car.
- **Friend:** Krista works the coupler.
- **Play:** for each of 3 train pairs tap "none left" or "one left" for the joined train; Check, and the couplers link them.
- **Right / Wrong:** right, the lone cars meet and the train leaves. Wrong, the cars pair off from the front and the leftover stays dark.
- **Harder / 10:** T1 trains of 1-8 drawn | T2 up to 12 drawn | T3 numerals on closed carts, 5-20.
- **Build:** parity/sort; G1-NT-1. Answer: `eoe` over the sums a+b. id = the three (a,b).

### 6. Spot the Party Mix-Up · `pair-up-party`
- **Scene:** guests joined by ribbons on the cavern floor; a host's card claims "all paired" or "one left over".
- **Friend:** Krista suspects the host.
- **Play:** tap the thing that is wrong (a ribbon holding 1 or 3 guests, or an unlinked second lonely guest), then tap guests to re-tie, or tap "host is right".
- **Right / Wrong:** right, streamers. Wrong, the ribbons light one by one showing how many each holds.
- **Harder / 10:** T1 4-9 guests | T2 8-14 | T3 12-20, ribbons crossing; a few rounds the host is right.
- **Build:** parity/pick; G1-NT-1. Answer: `pairs;alone` after the fix, or `right`; correct when pairs = floor(n/2), alone = n%2, every ribbon holds 2 (and `right` only if the picture and claim were already true). id = n+fault+claim.

### 7. Stripe Painter · `hundred-square-patterns`
- **Scene:** a tapestry strip of the 100-square, some cells already coloured "even" (square mark) or "odd" (triangle mark).
- **Friend:** Krista is weaving a door curtain.
- **Play:** pick a paint, tap blank cells (6 to 10 of them); Check.
- **Right / Wrong:** right, the curtain unrolls. Wrong, a wrong cell shows its number as dots in twos.
- **Harder / 10:** T1 rows within 1-30 | T2 within 1-60, fewer painted neighbours | T3 a window from 1-100 with only two cells pre-painted and some numbers blank.
- **Build:** parity/chart; G1-NT-2. Window 2 or 3 rows of 10 (show 5 columns per screen row). Answer: sorter string `n:even,...` for the blanks. id = first cell + blank cells.

### 8. Door Number Dials · `last-digit-sorter`
- **Scene:** a street of cave houses; the sign says "odd side" (triangle) or "even side" (square); the door plate has two dials.
- **Friend:** Krista delivers the plates.
- **Play:** turn tens and ones dials until the plate fits the sign (and the extra rule); Check.
- **Right / Wrong:** right, the door opens. Wrong, the ones are shown in twos; the tens rods split evenly by themselves.
- **Harder / 10:** T1 any number on that side | T2 also "bigger than 34" or "smaller than 60" | T3 also "tens digit 7" or "between the two neighbours' plates".
- **Build:** parity/last; G1-NT-2. 10-99. Answer: the number; any number meeting all rules. Dials start on a number that does not fit. id = side+rule numbers.

### 9. Double Machine · `syllabus-g2-odd-even-numbers-and-doubles`
- **Scene:** a crystal press with an input dial and an output window showing only the doubled number.
- **Friend:** Krista lost the input slip.
- **Play:** set the input dial (−1, +1, −5, +5), Check: the press runs.
- **Right / Wrong:** right, two equal crystals drop. Wrong, the press doubles the guess and shows it beside the target as two rows of dots.
- **Harder / 10:** T1 doubles to 20 | T2 to 40 | T3 to 100, and chained "double, then double again" outputs (answer the first input).
- **Build:** parity/double; G1-NT-3. Input T1 2-10, T2 5-20, T3 10-50. Answer: the input. No preview of the output before Check. id = output+chain.

### 10. Split in Two · `double-it-split`
- **Scene:** a heap of gems, two mine carts.
- **Friend:** Krista pushes one cart each way and they must weigh the same.
- **Play:** buttons move 1 or 10 gems to the left or right cart; Check.
- **Right / Wrong:** right, `14 = 7 + 7` carves itself on the wall. Wrong, the carts pair gems one to one and the extras stay dark.
- **Harder / 10:** T1 even 6-20 | T2 20-40 with bundles of ten | T3 40-100; some rounds the number is odd and the right move is to set one gem on the ledge.
- **Build:** parity/double; G1-NT-3. Answer: `left;right;ledge` (`7;7;0`); correct when left = right and ledge = n%2. Cart counts shown only after Check (gems visible, not numbered). id = n.

---

## G2: Echo Tunnels

### 11. Two Tables Overlap · `multiples-hundred-chart`
- **Scene:** a lit floor of numbered tiles, two lanterns: a round one (first table) and a square one (second).
- **Friend:** Krista wants to know which tiles get both lights.
- **Play:** pick a lantern and tap tiles; then set the "both" dial to the count; Check.
- **Right / Wrong:** right, the double-lit tiles ring. Wrong, the floor hops through each table aloud, marking misses.
- **Harder / 10:** T1 tables 2 and 5 to 20 | T2 pairs from 2, 3, 4, 5, 10 to 30 | T3 to 50, table 6 allowed.
- **Build:** multiple/catch; G2-NT-1. Answer: `a1,a2,...;b1,...;count`. Floor shows 5 per row. id = a+b+limit.

### 12. Multiple Bingo · `multiple-or-not-bingo`
- **Scene:** a 3×4 bingo slab of numbers; Krista calls a table through a horn.
- **Friend:** Krista is the caller.
- **Play:** tap to stamp every number in the table (tap again to lift); Check.
- **Right / Wrong:** right, "bingo" crystals ring. Wrong, the table is counted out and each number is met or skipped.
- **Harder / 10:** T1 tables 2, 5, 10, up to 30 | T2 3, 4, up to 50 | T3 up to 10× the table, near misses (k±1); some cards "stamp those NOT in the table".
- **Build:** multiple/pick; G2-NT-1. 3-6 true numbers per card. Answer: ascending list of stamped numbers. id = k+card numbers.

### 13. Frog Hops · `frog-lands-on-multiples`
- **Scene:** a tunnel stream with numbered lily pads; a crystal frog waits at a pad.
- **Friend:** Krista asks where the frog will land.
- **Play:** tap the pads of the next landings (T1 and T3 also choose the hop size); Check, the frog hops.
- **Right / Wrong:** right, each pad chimes. Wrong, the frog hops and the missed pads stay dark.
- **Harder / 10:** T1 from 0, hop 2, 5, 10, 3 landings | T2 hop 3 or 4, starting part way (at a multiple) | T3 a treasure pad is given: pick a hop size from the dial that lands on it, then mark every landing.
- **Build:** multiple/hop; G2-NT-1. Pads shown: a window of up to 20. T1/T2 answer: ascending list. T3 `hop;list`; any hop 2-5 dividing the treasure works, list must match that hop. id = start+hop or treasure.

### 14. Pattern Rule Pick · `table-pattern-hunt`
- **Scene:** a lantern string shows numbers from one table; rule stones lie below.
- **Friend:** Krista strings the lanterns and forgot the rule.
- **Play:** tap every rule stone that is true for all lanterns (at least 5 stones); Check.
- **Right / Wrong:** right, the string lights end to end. Wrong, a chosen rule is tested lantern by lantern and breaks on one.
- **Harder / 10:** stones: "ends in 0", "ends in 0 or 5", "always even", "goes up by 2 / 3 / 5 / 10", "digits add to a number in the 3 table" (T3). T1 tables 2, 5, 10 | T2 adds 4 | T3 adds 3, 9, strings not starting at the first multiple.
- **Build:** pattern/ends; G2-NT-2. Judge each stone against the numbers shown. Answer: ascending list of stone ids. Show 5 lanterns in order. id = table+start.

### 15. Product Prophecy · `even-or-odd-product-predict`
- **Scene:** three times sums, answers hidden under cloths, on stone plinths.
- **Friend:** Krista holds the cloths.
- **Play:** tap "even" (square) or "odd" (triangle) under each; Check lifts the cloths.
- **Right / Wrong:** right, the plinths glow. Wrong, the product shows as rows of gems paired off.
- **Harder / 10:** T1 factors 1-5 | T2 2-10 | T3 2-25, and one plinth "? × 7 is odd": pick the factor card that makes it so.
- **Build:** parity/product; G2-NT-2. At least one odd product among the three in 7 rounds of 10. Answer: `eoe`; T3 missing-factor plinth answers its card number, any card of the right parity accepted. id = the three sums.

### 16. Mystery Number · `last-digit-clues`
- **Scene:** a wall of number stones; three clue scrolls.
- **Friend:** Krista's key is hidden behind one stone.
- **Play:** tap the one stone fitting every clue; Check.
- **Right / Wrong:** right, the stone slides out. Wrong, each clue is tested on the chosen stone and the broken one stays dark.
- **Harder / 10:** T1 2 clues ("in the 5 table", "ends in 0"), 8 stones to 50 | T2 3 clues with "bigger than" | T3 two tables at once, 12 stones to 100.
- **Build:** pattern/which; G2-NT-2. Generate so exactly one stone fits all clues and each clue removes at least one stone. Answer: the number. id = clues+stones.

---

## G3: Tile Hall

### 17. Missing Rungs · `multiple-hunt`
- **Scene:** a crystal ladder of the first multiples of a table with rungs missing, gem loot above.
- **Friend:** Krista wants to climb to the treasure.
- **Play:** tap a gap, tap a number stone from the tray; then tap "treasure is on the ladder" or "not"; Check.
- **Right / Wrong:** right, Krista climbs. Wrong, the ladder counts up in equal steps and the wrong rung cracks.
- **Harder / 10:** T1 tables 2-5, 2 gaps | T2 2-9, 3 gaps | T3 6-12, 4 gaps, treasure above the top rung ("would a longer ladder reach it?").
- **Build:** multiple/nth; G3-NT-1. Tray holds the right numbers plus near misses. Answer: `rung values in order;yes|no`. id = table+gaps+treasure.

### 18. Tile Rectangles · `factor-pair-rectangles`
- **Scene:** a heap of N tiles and an empty floor.
- **Friend:** Krista lays the hall floor and wants to see every shape.
- **Play:** set rows and columns with dials, tap "lay"; rectangles that use exactly N tiles stay on the shelf (others show spare or missing tiles only after laying); tap "that's all".
- **Right / Wrong:** right, each rectangle chimes. Wrong (a shape missing), the hall tries 1, 2, 3 rows in turn and stops at the gap.
- **Harder / 10:** T1 6-18 tiles | T2 up to 30 | T3 up to 48, including squares (16, 25, 36) and primes (only 1 row).
- **Build:** factor/rect; G3-NT-2 (also G5-NT-1). N from composites and a few primes. Turned rectangles count once. Answer: `1x12,2x6,3x4`. id = N.

### 19. Factor Pair Sweep · `factor-pair-sweep`
- **Scene:** a lantern travels along 1, 2, 3 … over a number crystal.
- **Friend:** Krista carries the lantern.
- **Play:** at each step tap "splits" and then its partner on the number pad, or "no"; tap "stop" when the pairs begin to repeat.
- **Right / Wrong:** right, the pairs stack into a crystal. Wrong, the step is shown as rows of tiles with a remainder.
- **Harder / 10:** T1 n to 30 | T2 to 60 | T3 to 100, including squares (the middle pair once).
- **Build:** factor/missing; G3-NT-3. n composite. Answer: pair list `1x24,2x12,3x8,4x6`; judged as the full set (where the child stopped does not matter if the set is complete). id = n.

### 20. Factor or Multiple? · `factor-or-multiple-sorter`
- **Scene:** a big target gem, two ledges "factors" (small gem icon) and "multiples" (big gem icon), a "neither" crate.
- **Friend:** Krista sorts the gem delivery.
- **Play:** tap a number, tap a ledge; Check.
- **Right / Wrong:** right, ledges light. Wrong, the number and target form a times sentence, or fail to.
- **Harder / 10:** T1 target 8-12 | T2 12-24 | T3 24-48; the target itself appears once (both: it may go on either ledge).
- **Build:** factor/sort; G3-NT-4. 6-7 numbers, 2 per group at least. Answer: sorter `n:factor|multiple|neither`. id = target+numbers.

### 21. Fix the Sign · `which-word-fits`
- **Scene:** three signposts such as "6 is a multiple of 18".
- **Friend:** Krista got lost following them.
- **Play:** tap the word on a sign to swap "factor" / "multiple"; a third state "neither" for false pairs in T3; Check.
- **Right / Wrong:** right, arrows point to the exit. Wrong, the sign's numbers build the times sentence.
- **Harder / 10:** T1 numbers to 30 | T2 to 80 | T3 includes "4 is a ... of 4" (either word) and pairs that are neither.
- **Build:** factor/word; G3-NT-4. At least one sign starts wrong. French: "diviseur" / "multiple". Answer: `w1;w2;w3` with `f|m|n`; `f` or `m` both right when the numbers are equal. id = the three pairs.

---

## G4: Lantern Gate

### 22. Factor Spell Maker · `syllabus-g4-finds-factor-pairs-recognizes-multiples`
- **Scene:** a spell scroll with two clues and a cauldron of light.
- **Friend:** Krista needs a number that obeys the spell.
- **Play:** dial a number 1-100 (−1, +1, −10, +10), tap "cast".
- **Right / Wrong:** right, the factor pairs fan out as crystals. Wrong, the pairs appear anyway and the broken clue stays dark.
- **Harder / 10:** T1 "in the 6 table, above 20" | T2 adds "exactly 3 factor pairs" | T3 "a multiple of 7 and of 2" or "a square with 3 factors".
- **Build:** factor/pairsPick; G4 (used in G3-NT-1, 2, 3 and G4-NT-1, 2). Any number 1-100 meeting both clues; generate only solvable spells; factor pairs counted once each way (12 has 3). Answer: the number. id = clues.

### 23. Factor Rainbow · `factor-rainbow`
- **Scene:** a number line with rainbow arches joining partner factors; one end of each arch is blank.
- **Friend:** Krista walks under the arches.
- **Play:** tap a blank foot, tap a number from the tray; Check.
- **Right / Wrong:** right, colours sweep arch by arch. Wrong, the arch's product is shown against the target.
- **Harder / 10:** T1 targets to 30, one end of each arch given | T2 to 60, one whole arch missing | T3 to 100, two whole arches missing; squares get a single middle point.
- **Build:** factor/catch; G4-NT-1. Targets with at least 3 pairs, plus squares 16, 36, 64, 81, 100. Arches also marked by shape. Answer: all factors ascending `1,2,3,4,6,9,12,18,36`. id = target+blanks.

### 24. Whose Table Is It? · `multiple-hopper`
- **Scene:** 3 or 4 numbered lanterns over a row of table stones 2 to 10.
- **Friend:** Krista asks whose family the lanterns belong to.
- **Play:** tap every table that holds all the lanterns; Check.
- **Right / Wrong:** right, the table lights all lanterns. Wrong, a chosen table counts up and misses a lantern, or an unchosen one visibly reaches them all.
- **Harder / 10:** T1 numbers to 40, one table | T2 to 70, two or three tables | T3 to 100, four lanterns, near misses.
- **Build:** multiple/hop; G4-NT-2. Judge: exactly the k in 2..10 dividing every lantern; generator keeps at least one. Answer: `3,9`. id = lanterns.

### 25. Factor Venn · `common-factor-venn-sort`
- **Scene:** two overlapping pools of light (two numbers) and loose factor gems.
- **Friend:** Krista shares gems between two doors.
- **Play:** tap a gem, tap left only, both, or right only; Check.
- **Right / Wrong:** right, the overlap flares. Wrong, the gem's times sentence is tried on both numbers.
- **Harder / 10:** T1 both to 18 | T2 to 36 | T3 to 60, pairs where one is a factor of the other or only 1 is shared.
- **Build:** factor/common; G4-NT-3. At most 9 gems. Answer: sorter `f:left|both|right`. id = a+b.

### 26. Double Lock Keys · `shared-factor-match`
- **Scene:** two stone doors with numbers, a ring of numbered keys.
- **Friend:** Krista is locked out.
- **Play:** tap keys to hang them on the ring (only those opening both), then "open".
- **Right / Wrong:** right, both doors swing. Wrong, a bad key turns in one door only; a missing key glints.
- **Harder / 10:** T1 2 doors to 20 | T2 to 40 | T3 to 60, then also crown the biggest shared key.
- **Build:** factor/common; G4-NT-3. Keys 1-12 plus larger common factors. Answer: `1,2,4` (T3 `1,2,4;4`). id = doors+keys.

### 27. Sieve Sweep · `sieve-sweep`
- **Scene:** a tile floor of numbers; 1 sits greyed with a note "not prime, not composite".
- **Friend:** Krista sweeps the floor.
- **Play:** tap a number, tap "sweep its multiples" (the number stays); when only primes remain, tap "done".
- **Right / Wrong:** right, the primes rise as crystals. Wrong, a leftover composite shows its split, or a swept prime shows that it was swept by hand.
- **Harder / 10:** T1 1-30 | T2 1-60 | T3 61-100 and other windows (21-70), where the child must choose sweepers not on the floor from a stone tray 2-10.
- **Build:** prime/catch; G4-NT-4. Sweepers come from a tray 2-10, so windows work. Judge: the set left = the primes in the window. Answer: ascending list left. Sweeping a composite is harmless. id = window.

### 28. Prime Gate · `syllabus-g4-decides-prime-or-composite-to-100`
- **Scene:** a gate with three knockers in turn, a rack of divisor cards 2, 3, 5, 7.
- **Friend:** Krista guards the gate.
- **Play:** for each of 3 numbers tap a divisor card that splits it, or "prime"; Check.
- **Right / Wrong:** right, primes walk in alone, composites split into two teams. Wrong, the number is laid in rows by the chosen card with leftovers dark.
- **Harder / 10:** T1 to 30 | T2 to 60 | T3 to 100 with 49, 51, 57, 87, 91.
- **Build:** prime/sort; G4-NT-4. Include 1 never. Composite: any card that divides it (and is not the number itself). Answer: `7;p;3`. id = the three numbers.

### 29. Divisibility Chutes · `divisible-sort-chutes`
- **Scene:** number crystals above four chutes: ÷2, ÷5, ÷10, none.
- **Friend:** Krista loads the carts.
- **Play:** for each number toggle every chute that fits, or "none"; Check.
- **Right / Wrong:** right, they rattle down. Wrong, the last digit lights and the number is split into tens and ones.
- **Harder / 10:** T1 3 numbers to 100 | T2 4 numbers to 1000 | T3 4 numbers to 10 000 with traps (505, 1 002).
- **Build:** divis/catch; G4-NT-5. Answer: `240:2+5+10,37:none` in card order. id = numbers.

### 30. Stamp Checker · `syllabus-g4-uses-divisibility-rules-2-5-10`
- **Scene:** a crystal robot has stamped crates with ÷2, ÷5, ÷10; some stamps are wrong or missing.
- **Friend:** Krista inspects the crates.
- **Play:** tap stamp slots on each crate to add or remove; Check.
- **Right / Wrong:** right, crates roll out. Wrong, the faulty slot blinks and the last digit is compared with the rule card.
- **Harder / 10:** T1 3 crates to 100 | T2 3 to 1000 | T3 4 to 10 000, including "all three" numbers missing one stamp.
- **Build:** divis/sort; G4-NT-5. At least 2 faults per round. Answer: `c1:2+10,c2:none,...`. id = numbers+faults.

### 31. Square and Cube Builder · `square-and-cube-builder`
- **Scene:** a tile floor or a block plinth, and an order card (`3³`, `4²`, "49", "64").
- **Friend:** Krista orders a crystal of an exact shape.
- **Play:** choose square or cube, set the side, then set the total on a second dial; Check builds it.
- **Right / Wrong:** right, the shape lights layer by layer. Wrong, the built shape is counted beside the card.
- **Harder / 10:** T1 squares 2-6, cubes 2-3 | T2 squares to 10, cubes to 4 | T3 squares to 12, cubes to 5, order given as a total (find the side) or as "a square that is also a cube" (64).
- **Build:** power/calc both; G4-NT-6, 7. No running total. Answer: `shape;side;total` (`cube;3;27`); 64 accepts `square;8;64` or `cube;4;64` when the card asks only for 64. id = card.

### 32. Square Spotter · `square-number-spotter`
- **Scene:** a night sky through the cave roof with 9 numbered stars.
- **Friend:** Krista maps the square stars.
- **Play:** tap the square ones; Check.
- **Right / Wrong:** right, each draws its tile square. Wrong, the number's tiles make a rectangle with a gap or a strip left.
- **Harder / 10:** T1 to 36 | T2 to 100 | T3 to 144 with look-alikes (48, 80, 99, 121).
- **Build:** power/spot 2; G4-NT-6. 2-5 squares per sky. Answer: ascending list. id = stars.

### 33. Cube Stack · `cube-stack-counter`
- **Scene:** a big block cube in a niche, front layer visible, the rest in shadow with its edges marked.
- **Friend:** Krista wants to know how many blocks are in the dark.
- **Play:** dial blocks in one layer, then the total; Check.
- **Right / Wrong:** right, the layers slide out and ring. Wrong, the layers come out one at a time and are counted.
- **Harder / 10:** T1 side 2-4 | T2 3-6 | T3 4-10. Question turns: layer and total; "how many are hidden behind the front?"; "total 125: how long is the edge?"; "one layer is gone, how many are left?".
- **Build:** power/calc 3; G4-NT-7. Answer: `layer;total` or one number. id = side+question.

### 34. Power Notation Match · `power-notation-match`
- **Scene:** three rows of stone cards: powers, repeated products, values.
- **Friend:** Krista mends a torn spell book.
- **Play:** tap one card from each row to make a trio; make 3 trios; Check. Cards face up (no memory test).
- **Right / Wrong:** right, the trio fuses into a gem. Wrong, the power is unrolled into its factors, one stone per factor.
- **Harder / 10:** T1 squares and cubes of 2-4 | T2 bases to 6 | T3 bases to 10, with traps `3 × 2`, `2³` against `3²`.
- **Build:** power/notation; G4-NT-7. Exponents 2 and 3 only. Values distinct within a round. Answer: `p1-r2-v1,...` as card ids sorted by power. id = the three powers.

### 35. Two Hoppers · `common-multiple-hopper`
- **Scene:** a number line across a chasm, a round frog hopping by a and a square frog by b.
- **Friend:** Krista waits where both might land.
- **Play:** tap every number where both land up to the end of the line; Check, both hop.
- **Right / Wrong:** right, bridges rise at the shared spots. Wrong, the frogs hop and mark their own spots.
- **Harder / 10:** T1 (2,3), (2,5), (3,4) to 30 | T2 (4,6), (6,8), (3,9) to 48 | T3 to 100, including 9 and 12, and "just the first meeting".
- **Build:** gcdlcm/meet; G4-NT-8. Show the line as rows of 10, hop dots hidden. Answer: ascending list. id = a+b+end.

### 36. Balance the Scales · `shared-multiple-grid`
- **Scene:** a two-pan crystal scale; left takes stacks of a, right stacks of b.
- **Friend:** Krista needs the scale level to open the gate.
- **Play:** set the number of stacks on each side; Check; the scale tips or levels.
- **Right / Wrong:** right (level and the smallest), the gate opens. Wrong, each side's total is written; a level but larger balance says "there is a smaller one".
- **Harder / 10:** T1 a, b from 2-5 | T2 2-9 | T3 4-12 with shared factors.
- **Build:** gcdlcm/lcm; G4-NT-8. Scale tilts only on Check. Answer: `m;n`; correct when a·m = b·n = lcm. id = a+b.

---

## G5: Prime Vault

### 37. Partner Number · `syllabus-g5-finds-factors-common-multiples`
- **Scene:** a number crystal and a spell card listing shared factors, e.g. "with 12, share exactly 1, 2, 4".
- **Friend:** Krista needs the second half of the key.
- **Play:** dial a partner number; Check.
- **Right / Wrong:** right, the halves join. Wrong, both factor lists appear and the shared ones are lit against the card.
- **Harder / 10:** T1 given to 24, partner to 30 | T2 to 40, partner to 60 | T3 to 60, partner to 100, "partner bigger than 30", "share only 1".
- **Build:** factor/common; G5-NT-1. Partner must differ from the given number; any number whose common-factor set equals the card (and meets the bound). Dial starts wrong. Answer: the number. id = given+set+bound.

### 38. Prime Patrol · `prime-sieve-race`
- **Scene:** a stretch of numbered road stones, four checker lamps 2, 3, 5, 7.
- **Friend:** Krista patrols the road. No timer.
- **Play:** tap the primes; a lamp may be held on a stone to test it (one stone, one lamp, shows the rows); Check.
- **Right / Wrong:** right, the primes glow along the road. Wrong, a wrong stone shows its split.
- **Harder / 10:** T1 8 stones within 2-30 | T2 10 within 20-60 | T3 10 within 40-99.
- **Build:** prime/catch; G5-NT-2. Consecutive numbers, at least 2 primes. Answer: ascending list. id = start.

### 39. Prime Key Maker · `prime-or-composite-sorter`
- **Scene:** a vault with key slots; three digit cards on the bench.
- **Friend:** Krista cuts keys.
- **Play:** tap two cards to make a key, tap "try": prime keys stay in slots, composite keys jam and show a factor pair; tap "no more keys".
- **Right / Wrong:** right (all primes found), the vault turns. Wrong, the untried pairs are listed and tested.
- **Harder / 10:** T1 1 or 2 primes among the keys | T2 2 or 3 | T3 3 or more; some digit sets include 0 or an even-and-5 trap.
- **Build:** prime/sort; G5-NT-2. Two different cards, no leading zero, so at most 6 keys; every set has at least 1 prime. The number of slots is not shown. Answer: ascending primes found `13,31`. id = digit set.

### 40. Factor Tree · `factor-tree-builder`
- **Scene:** a crystal that grows branches downwards.
- **Friend:** Krista grows the root tree.
- **Play:** tap a leaf, pick a factor from the stones (the partner appears); primes turn into gems; when done tap "finished"; then dial the number a given set of gems makes (T3).
- **Right / Wrong:** right, the leaves ring in turn. Wrong, the composite leaf stays dark.
- **Harder / 10:** T1 n to 40 | T2 to 100 | T3 to 200 with three or more splits.
- **Build:** primeFactor/tree; G5-NT-3. Factor stones: 2-12, only true splits accepted. Answer: ascending leaves `2,2,3`; any split order. id = n.

### 41. Prime Fingerprint · `prime-factor-fingerprint`
- **Scene:** a locked box with a fingerprint of prime gems (`2 2 3 5`).
- **Friend:** Krista lost the box number.
- **Play:** dial the number (−1, +1, −10, +10, −100, +100); Check.
- **Right / Wrong:** right, the lid lifts. Wrong, the gems multiply two at a time, showing each partial product.
- **Harder / 10:** T1 3 gems, product to 30 | T2 4 gems to 100 | T3 4 or 5 gems to 300, or reverse: number given, pick its gems.
- **Build:** primeFactor/write; G5-NT-3. Answer: the number, or ascending primes in reverse rounds. id = multiset+direction.

### 42. Co-prime Matchmaker · `coprime-matchmaker`
- **Scene:** six number creatures waiting at the vault's twin doors.
- **Friend:** Krista pairs the door keepers.
- **Play:** tap two creatures to pair them; make 3 pairs; Check.
- **Right / Wrong:** right, each pair takes a door. Wrong, the stuck pair holds up the shared factor.
- **Harder / 10:** T1 numbers to 15 | T2 to 30 | T3 to 50, several traps (9 and 15, 14 and 21) with only one full matching in T1-T2.
- **Build:** gcdlcm/coprime; G5-NT-4. Generator checks a full co-prime matching exists. Judge: every pair gcd 1. Answer: `4-9,8-15,10-21`. id = the six numbers.

### 43. Tile the Floor · `tile-the-floor-hcf`
- **Scene:** a w by h floor plan and one sample tile.
- **Friend:** Krista tiles the vault and wants no cuts.
- **Play:** set the tile side; "lay" covers the floor only on Check.
- **Right / Wrong:** right (biggest), tiles click in. Wrong, the floor is laid: a cut strip shows, or a smaller tile works but a bigger one exists.
- **Harder / 10:** T1 sides to 18 | T2 to 36 | T3 to 72, including one side a multiple of the other.
- **Build:** gcdlcm/tiles; G5-NT-4. Answer: the side = gcd(w,h). id = w+h.

### 44. Double Chime Count · `hcf-lcm-word-puzzles`
- **Scene:** two bell towers on a one-hour strip marked in minutes; both rang at 0.
- **Friend:** Krista counts the double chimes.
- **Play:** tap the minute of the first shared chime, then tap markers for every other one up to 60; Check plays the bells.
- **Right / Wrong:** right, the towers ring together. Wrong, each bell's chimes light on its own row.
- **Harder / 10:** T1 gaps 2-6 | T2 4-12 | T3 6-20; some rounds ask only "how many double chimes in the hour?".
- **Build:** gcdlcm/meet; G5-NT-5. lcm at most 60. The start at 0 is shown and not counted; 60 counts. Answer: ascending minutes `12,24,36,48,60` or the count. id = a+b+question.

### 45. Lights Flash · `lcm-lights-flash`
- **Scene:** two lamps and a beat drum; lamp A flashes every a beats; the card names the first beat they flash together.
- **Friend:** Krista signals across the vault.
- **Play:** dial lamp B's gap; Check runs the beats.
- **Right / Wrong:** right, both flare on the card's beat. Wrong, the beat strip marks both lamps and shows the real first meeting.
- **Harder / 10:** T1 target to 20 | T2 to 40 | T3 to 72, "B is not the target itself".
- **Build:** gcdlcm/lcm; G5-NT-5. Judge lcm(a,b) = target (several b may work). Dial starts wrong. Answer: b. id = a+target.

### 46. Missing Digit · `syllabus-g5-knows-divisibility-tests`
- **Scene:** a vault code with one dark digit and a test plaque (÷3, ÷9, ÷4, ÷6 …).
- **Friend:** Krista needs the code to pass.
- **Play:** tap every digit 0-9 that makes the test pass; Check.
- **Right / Wrong:** right, the bolts slide. Wrong, the test runs on a chosen or missed digit (digit sum, last digit, last two digits).
- **Harder / 10:** T1 ÷2, 5, 10, 3, 3-digit | T2 ÷4, 9, 4-digit | T3 ÷6, 5-digit, two tests at once.
- **Build:** divis/sort; G5-NT-6. At least one digit works. Answer: ascending digits `1,4,7`. id = code+tests.

### 47. Shuffle the Digits · `divisible-or-not-sorter`
- **Scene:** four digit gems in a row of sockets; lamps for ÷3 and ÷9.
- **Friend:** Krista rearranges the lock.
- **Play:** tap two gems to swap; make a number that passes (or fails) the asked test; then tick "can swapping ever change ÷3 and ÷9?" yes / no; Check.
- **Right / Wrong:** right, the lock opens. Wrong, the last digits are tested, or the digit sum is shown not moving.
- **Harder / 10:** T1 ÷2, 5, 10 | T2 ÷4 | T3 ÷6, ÷4 and "not ÷5" together.
- **Build:** divis/catch; G5-NT-6. A solving order always exists and the start order fails. The two lamps light only after Check. Answer: `number;no`. id = digits+test.

### 48. Divisibility Detective · `divisibility-detective`
- **Scene:** case files on a desk, two tools: a "last three digits" glass and an "alternating sum" scale.
- **Friend:** Krista brings the cases: each asks about 8 or 11.
- **Play:** pick the tool, set its result (the three-digit tail then "÷8 yes/no", or the alternating sum on a dial), give the verdict; Check.
- **Right / Wrong:** right, "case closed" crystal. Wrong, the right tool works the number step by step.
- **Harder / 10:** T1 4-digit | T2 5-digit | T3 6-digit, and cases asking both 8 and 11.
- **Build:** divis/detect (engine rules list is wrong for this game, use 8 and 11); G5-NT-7. Answer: `tool;value;yes|no`, value = tail or alternating sum from the units (+ − +). id = number+d.

### 49. Seesaw Digits · `explore-divisible-by-8-and-11`
- **Scene:** a number's digits sit on a seesaw, alternately on the "+" and "−" seats, units on "+".
- **Friend:** Krista balances the plank.
- **Play:** tap each digit onto its side, dial the difference, tap "11 divides it" yes / no; Check.
- **Right / Wrong:** right, the seesaw levels or lifts by 11. Wrong, the digits take their seats from the units.
- **Harder / 10:** T1 3-digit, result 0 or not | T2 4-5 digit, results ±11 | T3 6-digit, or "fill the missing digit so the seesaw gives 0".
- **Build:** divis/pick; G5-NT-7 (11 only; 8 is game 48's). Negative results count. Answer: `plus;minus;diff;yes` or the digit. id = number.

### 50. Missing Power · `square-and-cube-flashmatch`
- **Scene:** carved sentences with a hole: `?² = 81`, `5^? = 125`, `4³ = ?`.
- **Friend:** Krista polishes the carvings.
- **Play:** turn the dial for each of 2 holes; Check.
- **Right / Wrong:** right, the carving glows. Wrong, the power unrolls into factors and multiplies out.
- **Harder / 10:** T1 missing value, squares to 6 | T2 missing base, to 12², 5³ | T3 missing exponent, 10³, "`?² = 4³`".
- **Build:** power/notation; G5-NT-8. Answer: `a;b`. A hole shows as an empty raised box. id = both sentences.

### 51. Power Staircase · `square-cube-staircase`
- **Scene:** a pile of power cards (`3³`, `6²`, `2³`) and empty steps.
- **Friend:** Krista climbs to the vault window.
- **Play:** tap a card, tap a step, smallest at the bottom; Check.
- **Right / Wrong:** right, Krista climbs. Wrong, every card shows its value and the wrong step wobbles.
- **Harder / 10:** T1 3 cards | T2 4 | T3 5, close values (`5²`, `3³`, `6²`).
- **Build:** power/calc both; G5-NT-8. Values all different (never both `8²` and `4³`). Answer: cards bottom up `2^3,3^3,6^2`. id = card set.

### 52. Flip the Stairs · `triangular-number-stairs`
- **Scene:** dot staircases for 1, 3, 6, 10 … side by side.
- **Friend:** Krista builds squares from two stairs.
- **Play:** tap a staircase to flip it, tap its neighbour to join; dial the dots in the square; then dial the next staircase; Check.
- **Right / Wrong:** right, the two snap into a square. Wrong, the dots are counted row by row.
- **Harder / 10:** T1 steps 2-4 | T2 4-7 | T3 7-12; some rounds give the square and ask which two stairs.
- **Build:** figurate/next; G5-NT-9. Neighbours T(n-1)+T(n)=n². Answer: `square;next` or `a;b`. id = n+question.

### 53. Handshake Party · `handshake-triangle-numbers`
- **Scene:** guests standing in a ring of crystals.
- **Friend:** Krista greets the guests.
- **Play:** tap two guests to draw a line (tap again to remove); then dial the total, and the new handshakes if one more guest comes; Check.
- **Right / Wrong:** right, the lines form a star. Wrong, the guests shake one by one: n-1, then n-2, ...
- **Harder / 10:** T1 3-5 guests, draw all | T2 5-7 | T3 8-12, no drawing required; or "15 handshakes: how many guests?".
- **Build:** figurate/handshake; G5-NT-9. The line count is not shown. Answer: `total;new` or the guest count. Drawn lines are not judged. id = n+question.

---

## G6: The Deep Geode

### 54. Stretch the Garden · `square-garden`
- **Scene:** a crystal garden bed and a sign with its area in slabs.
- **Friend:** Krista plants a square.
- **Play:** set the side with dials; then the fence length (T2, T3); Check lays the slabs.
- **Right / Wrong:** right, the garden blooms. Wrong, the laid square is too small or spills past the slab pile.
- **Harder / 10:** T1 side 2-10 | T2 to 15, fence too | T3 to 20; the sign gives the fence and asks the area.
- **Build:** root/sq; G6-NT-1. No slab count before Check. Answer: `side` , `side;fence` or `area`. id = number+question.

### 55. Smash the False Roots · `root-or-not-wall`
- **Scene:** a brick wall of claims `√81 = 8`.
- **Friend:** Krista mends the wall.
- **Play:** tap "square it" on a brick (shows `8 × 8 = 64`), tap "smash" on false ones, then pick the right root for each smashed brick; Check.
- **Right / Wrong:** right, the wall glows. Wrong, the brick's square is set beside its number.
- **Harder / 10:** T1 3 bricks to 100 | T2 4 to 225 | T3 4 to 400, traps (`√16 = 8`, `√100 = 50`).
- **Build:** power/spot 2; G6-NT-1. At least 1 true and 1 false. Answer: `b1:ok,b2:9,...` (the root kept or replaced). id = bricks.

### 56. Pack the Crate · `cube-stack-builder`
- **Scene:** a pile of blocks and a crate with three edge dials.
- **Friend:** Krista ships crystals in perfect cube crates.
- **Play:** dial length, width, height; Check packs.
- **Right / Wrong:** right, the lid closes. Wrong, the blocks fill the box: spare blocks or gaps show, or it is not a cube.
- **Harder / 10:** T1 8-125 | T2 to 512 | T3 to 1 728; also "1 000 + 3 blocks: biggest cube and the spares".
- **Build:** root/cube; G6-NT-2. No product shown before Check. Answer: `l;w;h` (all equal to the root), T3 spare rounds `side;spare`. id = blocks.

### 57. Backwards Cube Machine · `root-match-up`
- **Scene:** a machine with an "in" dial and an "out" window reading e.g. 343.
- **Friend:** Krista lost what went in.
- **Play:** for 2 machines set the inputs; Check runs them forward.
- **Right / Wrong:** right, crystals pop out. Wrong, the machine cubes the guess and shows `6 × 6 × 6 = 216`.
- **Harder / 10:** T1 inputs 1-5 | T2 1-10 | T3 to 12 and tens (20, 30), one machine run forwards.
- **Build:** power/spot 3; G6-NT-2. Answer: `a;b`. id = the two machines.

### 58. Squeeze the Root · `root-squeeze`
- **Scene:** a canyon number line with square-number posts and two stone walls.
- **Friend:** Krista is between the walls.
- **Play:** move the left wall and right wall to the squares around N, then drop the pointer between two whole numbers on the root line; Check.
- **Right / Wrong:** right, the walls close gently. Wrong, the squares are computed at each wall.
- **Harder / 10:** T1 N to 50 | T2 to 120 | T3 to 225, and "is the root nearer the left or right?".
- **Build:** root/est; G6-NT-3. N never a square. Answer: `lo2;hi2;lo` (`16;25;4`), T3 adds `;L|R`. Nearness judged on the true root. id = N+question.

### 59. Guess and Square · `guess-and-square`
- **Scene:** a crystal balance: a square of side x against a target N.
- **Friend:** Krista grinds the side to size.
- **Play:** set x to one decimal (±1, ±0.1), tap "square it" (shows x² and "too small / too big"); when closest, tap "this one"; Check.
- **Right / Wrong:** right, the crystal fits. Wrong, the two neighbouring tenths and their squares appear with their gaps from N.
- **Harder / 10:** T1 N to 30 | T2 to 70 | T3 to 150.
- **Build:** root/trial; G6-NT-3. N not a square; keep only N where the tenth nearest √N also has the square nearest N. French comma on screen. Answer: `4.5`. id = N.

### 60. Tower the Primes · `factor-tree-forest`
- **Scene:** loose prime gems on the floor, empty tower bases, small power tags.
- **Friend:** Krista tidies the geode.
- **Play:** tap a gem, tap a base; dial each tower's power tag; Check.
- **Right / Wrong:** right, the towers ring and the index form is carved. Wrong, a tower's tag is compared with its gems counted.
- **Harder / 10:** T1 2 primes, 5 gems | T2 3 primes | T3 4 primes, or "number given, no gems: build its towers".
- **Build:** primeFactor/write; G6-NT-4. Primes 2, 3, 5, 7; N to 2 000. Answer: `2^3,3^2,5^1`. id = N+mode.

### 61. Break the Fake Factorisation · `prime-or-break`
- **Scene:** a wall sign `180 = 2² × 3 × 5²`, exponent dials below.
- **Friend:** Krista suspects a forger.
- **Play:** tap each power to expand it (shows its value), then turn the dials until the product is the number; Check.
- **Right / Wrong:** right, the fake sign shatters and the true one lights. Wrong, the dialled product is multiplied out against the number.
- **Harder / 10:** T1 2 primes, N to 72 | T2 3 primes to 360 | T3 to 1 000; some signs are true ("leave it") and some hide a composite base to replace.
- **Build:** primeFactor/count; G6-NT-4. No total product shown before Check. Answer: exponents `2;2;1` for the bases shown. id = sign.

### 62. Trim the Towers · `biggest-tile`
- **Scene:** two numbers as side-by-side prime block towers.
- **Friend:** Krista needs the biggest block both numbers share.
- **Play:** for each prime, trim the taller tower (tap to remove the top block); then dial the product of what matches; Check.
- **Right / Wrong:** right, the matching blocks fuse into one tile. Wrong, the blocks are compared prime by prime.
- **Harder / 10:** T1 to 60, 2 primes | T2 to 200, 3 primes | T3 to 600, a prime present in one only (trim to nothing).
- **Build:** gcdlcm/tiles; G6-NT-5. Answer: the HCF; block heights are not judged. id = a+b.

### 63. HCF Number Forge · `overlap-circles-hcf`
- **Scene:** two forge moulds, a rack of prime gems, a target "HCF = 6".
- **Friend:** Krista forges twin keys.
- **Play:** tap gems into mould A and B; Check reveals A, B and what they share.
- **Right / Wrong:** right, the twin keys glow. Wrong, the shared gems move to the middle and show the real HCF.
- **Harder / 10:** T1 target 2-10 | T2 6-30, "A and B different" | T3 to 60 with a bound ("both above 50").
- **Build:** gcdlcm/hcf primes; G6-NT-5. Up to 6 gems per mould; A ≠ B; judge gcd(A,B) = target and bounds. Products not shown before Check. Answer: `A;B`. id = target+bound.

### 64. Gear Builder · `gear-meet`
- **Scene:** two gears with prime pegs, an empty third gear.
- **Friend:** Krista builds a gear that can hold both sets.
- **Play:** tap gems to set pegs on the new gear (smallest set that contains each gear's set), then dial its number; Check spins.
- **Right / Wrong:** right, all three line up. Wrong, one gear's pegs fail to fit, or spare pegs stay dark.
- **Harder / 10:** T1 to 30 | T2 to 90 | T3 to 200.
- **Build:** gcdlcm/meet; G6-NT-6. Result is the LCM. Answer: `2,2,3;12`. id = a+b.

### 65. Double-Count Doctor · `overlap-circles-lcm`
- **Scene:** a finished Venn of two numbers' primes with shared primes wrongly counted twice.
- **Friend:** Krista is the patient's nurse.
- **Play:** tap spare tokens to remove them, then dial the product of the rest; Check.
- **Right / Wrong:** right, the Venn glows healthy. Wrong, the number built is checked against both numbers ("12 is not in the 18 table").
- **Harder / 10:** T1 one shared prime | T2 two | T3 three, and some Venns already correct.
- **Build:** gcdlcm/lcm primes; G6-NT-6. Numbers to 120, LCM to 600. Answer: the LCM. id = a+b+doubled set.

### 66. Perfect Power Lab · `perfect-power-test`
- **Scene:** big numbers as prime towers roll in; crates "square", "cube", "both", "neither".
- **Friend:** Krista labels the crates.
- **Play:** tap a number, tap a crate (4 numbers); Check.
- **Right / Wrong:** right, crates seal. Wrong, the exponents try to pair off (twos) or group in threes.
- **Harder / 10:** T1 one prime | T2 two primes | T3 three primes, `2⁶`-type both, near misses.
- **Build:** power/spot both; G6-NT-7. Shown as `2⁶ × 3²`, no value. Answer: sorter `c1:square|cube|both|neither`. id = the four.

### 67. Share the Prime Piles · `root-by-factors`
- **Scene:** a number as stacks of prime blocks and two or three empty trays.
- **Friend:** Krista splits treasure into equal shares.
- **Play:** move blocks into trays equally, then dial the product of one tray; Check.
- **Right / Wrong:** right, the root symbol lights. Wrong, the trays are compared and one tray is squared or cubed.
- **Harder / 10:** T1 square roots to √144 | T2 square roots to √3 600 | T3 cube roots to ∛3 375, mixed with squares.
- **Build:** root/factors; G6-NT-7. Exponents all multiples of the tray count. Answer: the root (tray contents not judged). id = expression.

### 68. Cut the Squares · `euclid-rectangles`
- **Scene:** a crystal slab a × b.
- **Friend:** Krista cuts gems with no waste.
- **Play:** dial a square side, tap "cut" (the biggest that fits is the only one accepted; others bounce with the reason); repeat until nothing is left; dial the shared factor; Check.
- **Right / Wrong:** right, the squares glow by size. Wrong, the slab is tiled with the last square, or shows that a bigger tile fits.
- **Harder / 10:** T1 sides to 30, 2-3 cuts | T2 to 72 | T3 to 144, 4 or more cuts, also as `a = q × b + r` lines.
- **Build:** gcdlcm/euclid; G6-NT-8. Slab drawn to scale without grid. Answer: the gcd; cuts are free moves. id = a+b.

### 69. Locker Count Predictor · `factor-count-predictor`
- **Scene:** a wall of lockers and a sign `2³ × 3²`.
- **Friend:** Krista needs one locker per factor.
- **Play:** dial the choices for each prime (0 to e), then the total lockers; Check opens them in a grid.
- **Right / Wrong:** right, one factor lights per locker. Wrong, the grid builds row by row and shows the spare or missing lockers.
- **Harder / 10:** T1 one prime | T2 two | T3 three.
- **Build:** primeFactor/nFactors; G6-NT-8. (e1+1)(e2+1)…, includes 1 and N. Answer: the count. id = expression.

### 70. Week Wheel Spin · `clock-remainders`
- **Scene:** a seven-stone wheel, a start day, "in 100 days".
- **Friend:** Krista asks which day the geode opens.
- **Play:** dial full weeks, dial leftover days, tap the day stone; Check winds the wheel.
- **Right / Wrong:** right, the geode cracks open. Wrong, weeks are counted off and the leftover hops shown.
- **Harder / 10:** T1 10-40 days | T2 to 100 | T3 to 1 000, and "days ago" or "hours on a 24-hour wheel".
- **Build:** remainder/weekday; G6-NT-9. Day names from strings. Answer: `weeks;left;day` (day 0-6, Monday 0). id = start+number+mode.

### 71. Pattern Family Hunt · `sieve-and-pattern-hunt`
- **Scene:** a 1-100 floor where some tiles light in order.
- **Friend:** Krista reads the floor's secret.
- **Play:** tap the family stone (triangle dots, square, cube, Fibonacci spiral), then tap the next two tiles; Check.
- **Right / Wrong:** right, the pattern runs on. Wrong, the differences between lit tiles are written.
- **Harder / 10:** T1 first terms lit | T2 starting later | T3 only 3 terms lit, or one wrong tile to spot as well.
- **Build:** figurate/which; G6-NT-9. At least 3 distinct lit numbers, only one family matching them; next two at most 100 (cubes: lit 1, 8, 27 only, then one more tile 64: ask one). Answer: `family;n1,n2`. id = family+start+length.

### 72. Nines Check Clock · `nines-check-clock`
- **Scene:** three long multiplications and a nine-stone clock.
- **Friend:** Krista audits the gem ledger.
- **Play:** tap a number to drop its digits onto the clock (shows its digit root), then tap the line that must be wrong; Check.
- **Right / Wrong:** right, the ledger is fixed. Wrong, the three roots of that line are multiplied and compared.
- **Harder / 10:** T1 2-digit × 1-digit | T2 2×2 | T3 3×2, or "none is shown wrong" rounds.
- **Build:** remainder/nines; G6-NT-9. Wrong result differs from the true one by not a multiple of 9. At most one wrong line. Text says a matching root only means "could be right". Answer: `1`, `2`, `3` or `none`. id = the three sums.

---

## Retired, level-less activities (designed, not to be built unless the owner asks)

These two sit in `catalogue/unlisted.json`: no child gets them, saved answers with their ids are still read.

### 73. Crystal Knock · `number-sense-primes-factors`
- **Scene / Friend / Play:** a crystal of n dots and a hammer set 2, 3, 5, 7; Krista asks what splits it; tap every hammer that splits n cleanly, or "none".
- **Right / Wrong / Harder:** splits fall in equal teams; leftovers stay dark; T1 to 20, T2 to 50, T3 to 100.
- **Build:** G5 if revived. Answer: ascending list or `none`. id = n.

### 74. Tile Lantern · `number-sense-squares`
- **Scene / Friend / Play:** a pile of n tiles by Krista's lantern; dial a side and lay; say the square or "not a square" with its two neighbouring squares.
- **Right / Wrong / Harder:** a full square lights; gaps or strips show; T1 to 25, T2 to 64, T3 to 144.
- **Build:** G4 if revived. Answer: `side` or `lo;hi`. id = n.

---

## Check

### Maths fixes applied (plan or engine)

| Game | Problem | Fix |
|---|---|---|
| 12-21 and all yes/no rounds | one two-choice question is a coin flip | 3 or more judged together |
| 18, 43, 59 | a live preview solves it by trial | tiles / square shown only after an explicit action; 59 asks for the closest tenth |
| 24 `multiple-hopper` | "the number" is not unique (18, 36: 2, 3, 9) | tap every table 2-10 that holds all |
| 27 `sieve-sweep` | 1 is neither; windows above 30 need sweepers not on the floor | 1 greyed with a note; sweeper tray |
| 31, 51 | 64 is both 8² and 4³ | both accepted / never both in one round |
| 38 `prime-sieve-race` | plan has a timer | removed |
| 39 `prime-or-composite-sorter` | "as many as you can" has no end | find all primes from the 3 digits |
| 45 `lcm-lights-flash` | several second rates fit | judge lcm(a,b) |
| 48 | engine rules are 2-10, the skill is 8 and 11 | use 8 and 11 |
| 49 | alternating sum can be -11 | negatives count; units on "+" |
| 59 | √20 has no one-decimal value | closest tenth, ambiguous N excluded |
| 64 `gear-meet` | gears here do not mesh by teeth | stated as "new gear holding both peg sets" = LCM |
| 71 `sieve-and-pattern-hunt` | perfect numbers: only 6 and 28 below 100; 1, 3 fits several families | cubes instead of perfect; 3+ lit terms, one family only |
| 72 `nines-check-clock` | a matching digit root does not prove a line right | "must be wrong" only; errors never a multiple of 9 |

### Narrow sources widened
Cube and cube-root games (33, 56, 57) have under 10 values: extra question turns. K games vary creature, layout and order as well as the count.

### Guessable
Single yes/no questions are gone. 4 (three loads, 1 in 8), 5 and 15 (1 in 8) are the weakest; with 3 tries they could be cleared by guessing: the first-try score is what counts.

### Too alike
| Pair | Kept apart by |
|---|---|
| 25, 26, 37 common factors | sort / keep only shared keys / find a partner from a spec |
| 27, 38 sieving | sweep multiples / test stone by stone |
| 40, 60 factor trees | split downwards / stack into towers with powers |
| 1, 2 K pairing | change by one / pair dancers |
| 7, 11 hundred square | odd-even stripes / two tables overlap |
| 55, 57, 58 roots | judge claims / invert / bracket |
If fewer games are ever wanted: merge 26 into 25, 74 into 32.

### Age fit
- K: no reading; numerals to 10; spoken goal (`say`) every round.
- G2: numbers to 50 (catalogue); 11 and 16 go to 100 only in tier 3.
- G3: factors and multiples to 100 only in tier 3.
- G4: 35, 36 are a G5 lead-in (non-gating).
- G5: 42 co-prime and 49 are the hardest to read: one short line and a speaker button.
- G6: 61, 65, 70 are reading heavy: short card text.

### Catalogue and competency points (report only, nothing changed)
- `syllabus-g4-finds-factor-pairs-recognizes-multiples` (G4) is in G3-NT-1, 2, 3 and G4-NT-1, 2; `factor-pair-rectangles` (G3) is also in G5-NT-1.
- `syllabus-g2-odd-even-numbers-and-doubles` is grade G1 despite its id.
- G2 table games use `math.multiplication.*` / `math.algebra.*` competencies while filed under NT.
- G3 to G6 skills mostly share `finds-factors-common-multiples`, including squares, roots and powers.
- `sieve-and-pattern-hunt` (number patterns) uses `knows-divisibility-tests`; `cube-stack-counter` and power games use factor-pair competency.
- K-NT-2 "even, odd by feel" uses `preschool-pairs`.
- `number-sense-primes-factors` and `number-sense-squares` are in `catalogue/unlisted.json` (retired).
- The four K games already are hand-made mini-games (3.0.0, `format: choice`): this rebuild replaces good work; see spec.md.
