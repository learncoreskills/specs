# Metrovia: scene designs for the 137 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Metrovia is a busy harbour workshop of rulers, scales, jugs, ropes and crates. Mètro the ruler-bug has jobs that need the right size.

| Grade | Place | Where Mètro is | How the island grows |
|---|---|---|---|
| K | Little Dock | on the slipway, beside the first boat | parcels, poles, buckets, a seesaw |
| G1 | Rope Pier | on the pier, counting cubes and clips | balances, ladders, bottles |
| G2 | Market Quay | at the market stalls with a tape measure | scales, jugs, thermometers, shop signs |
| G3 | Builders' Yard | marking out gardens and floors | fences, tiles, labelled scales |
| G4 | Shipwright's Shed | at the drawing bench | lab instruments, floor plans, conversion tables |
| G5 | Cargo Warehouse | on top of a stack of crates | converters, tanks, tilted plots |
| G6 | Lighthouse Works | on the lighthouse gallery | wheels, prisms, round ponds, speed signs |

Mètro is the only friend on the island.

## Shared by all games

- **Screen (390x700):** job card with Mètro's order and a speaker button at the top, one workbench in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; handles, markers, taps and dials have minus and plus buttons. Dragging is optional. `answer()` is non-null as soon as anything is chosen or typed.
- **Right:** the part fits, Mètro stretches and measures a smile. **Wrong:** the part is visibly short or long against Mètro's body (or the check named in the game), and the child tries again.
- **No live readout of the judged quantity.** No running total, count or level number while the child builds, pours, stacks or slides. It appears after Check.
- **Rounds:** 10 per game, all different, 3 tries, no time limit, nothing falls off. Chance never decides right or wrong.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **K games:** no reading needed: the job is a picture plus a spoken line, choices are pictures.
- **Notation:** English `3.5 m`, `1,000 g`. French `3,5 m`, `1 000 g`, no-break space before every unit, `°C`, litre written `l` and `ml` as in the current strings, `km/h`. Judged strings are language-neutral: dot decimal, no unit, no thousands separator; `judge()` also turns a comma into a dot.
- **Frame:** `worlds/metrovia/` does not exist yet. Copy the Chartlands frame, one variant per grade.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Ranges are written T1 | T2 | T3.
- **id** = game key plus every number and variant of the question (`kitchen:250:7`). The shell re-rolls a repeated id.
- **Answer strings:** one value `350`; several in order `a,b,c`; several fields `a;b`; card sorting uses `F.sorter` format `card:bin,...`.
- **Numbers:** compute in integers (mm, g, ml, hundredths of π) and compare with `Math.abs(x - y) < 1e-9`, so `2.50` and `2,5` count.
- **"Port `x`"** means: take the round rules, ranges and traps from `shared/world-games/x.ts` and the play from its React scene in `shared/scenes/world/XGame.tsx`, rewritten as plain HTML (no imports). These are already good games: keep the play.
- "Engine" otherwise is a `mea` family/kind in `shared/world-games/metrovia.ts`: a source of ranges only. `index.ts` is deleted.

## Keepsakes: one measuring tool per skill

| Grade | Tools, in skill order (1, 2, 3, ...) |
|---|---|
| K (1-6) | size tags, ribbon, seesaw, beaker, tool belt, stacking blocks |
| G1 (1-8) | rope ladder, string reel, unit cube, paper clip, hand balance, brass cubes, jug, water flask |
| G2 (1-9) | tape measure, ruler, hand-span glove, gap caliper, number-line rope, kitchen scale, measuring jug, shop sign, thermometer |
| G3 (1-12) | link chain, podium flag, joining clamp, converter crank, dial scale, tick stamp, litre bottle, fence post, rope knot, square tile, array frame, rug roll |
| G4 (1-10) | metre wheel, weight set, lab goggles, spring balance, recipe spoon, set square, L-ruler, trundle wheel, clue lens, tile tray |
| G5 (1-9) | decimal odometer, unit ladder, mile post, stride marker, slant square, triangle square, site plan, cube stacker, dunk tank |
| G6 (1-9) | string tin, roller wheel, sector fan, pizza paddle, layer gauge, tent peg, coin tube, stopwatch, speed sign |

---

## K: Little Dock

### 1. Measure Which? · `preschool-what-to-measure`
- **Scene:** a job card with a harbour thing (rope, barrel, bucket, teapot); three tool badges: ruler, scale, water cup.
- **Friend:** Mètro holds up the job card and acts it (stretches, lifts, pours).
- **Play:** tap the badge the job needs, for each card.
- **Right / Wrong:** right, the tool hops to the thing. Wrong, the tool is tried and visibly tells nothing.
- **Harder / 10:** same thing with different questions, so the picture never decides.
- **Build:** port `jobdocks`; K-MEA-1. T1 2 jobs with size words | T2 3 jobs on one thing | T3 4 harbour jobs naming no measure. Answer `length,weight,capacity` in card order. id = the job keys.

### 2. Word Wagons · `size-word-match`
- **Scene:** wagons on a track, two things on each, word tags as pictures plus a speaker.
- **Friend:** Mètro pushes the wagons in and reads each tag aloud.
- **Play:** tap a tag, tap the thing it describes.
- **Right / Wrong:** right, wagons roll off. Wrong, the two things on that wagon act out the word (lift, stretch).
- **Harder / 10:** two differences crosswise (big but light), then two tags per wagon.
- **Build:** port `wordwagons`; K-MEA-1. T1 3 wagons, one difference | T2 two differences, one tag | T3 two tags. Answer `0-1-...` side per tag. id = wagon pairs and words.

### 3. Gate Sorter · `size-word-sort`
- **Scene:** a harbour gate (hole, low bridge or wagon bed) and a queue of parcels; two chutes.
- **Friend:** Mètro works the gate.
- **Play:** try a parcel at the gate (button), then send it to a chute; T3 has a turn button.
- **Right / Wrong:** right, the chutes empty into the boat. Wrong, the parcel is pushed at the gate and bumps.
- **Harder / 10:** only height or only length counts; parcels standing up.
- **Build:** port `gatesorter`; K-MEA-1. Board units as in the file (hole 76-88, bridge 72-84, wagon 92-108). Answer `p1=small,p2=big,...`. id = gate and sizes.

### 4. Longer Bridge · `build-a-longer`
- **Scene:** a plank over a gap of water; rods of different lengths in a crate.
- **Friend:** Mètro waits to cross.
- **Play:** tap rods to lay them end to end under the plank, tap a laid rod to remove it.
- **Right / Wrong:** right, Mètro walks over. Wrong, the built plank slides beside the old one, left ends lined up: it is not longer.
- **Harder / 10:** T2 "longer, but shorter than the post"; T3 "shorter than" jobs too.
- **Build:** words/compare widened; K-MEA-2. Lengths in steps: plank 3-6 | 5-9 | 6-10, rods 1-3 | 1-4 | 2-5 (4 rods, at least one solution). Accept every total strictly longer (or inside the bounds). Answer = rod indices `0,2`; `judge()` sums them. id = job+plank+rods.

### 5. Start Line · `line-up-the-ends`
- **Scene:** two ribbons, ropes or pipes lying crooked on the deck; a painted start line.
- **Friend:** Mètro lies down on the start line to show where it is.
- **Play:** slide each thing with arrow buttons (or "to the line"), pull curled ones straight, tap the longer or shorter.
- **Right / Wrong:** right, it is hoisted. Wrong, both snap to the line and the longer end flashes.
- **Harder / 10:** "same length" possible, thin against thick, a curled rope.
- **Build:** port `startline`; K-MEA-2. Short 4-7 | 5-9 | 5-9 steps, difference 3-4 | 2 | 1, same 1 in 4 from T2. Answer `top`/`bottom`/`same`. id = lengths+starts+things+ask.

### 6. Tram Platform · `preschool-longer-or-shorter`
- **Scene:** trams parked nose to nose at a platform, buffers on one post.
- **Friend:** Mètro is the station master and points at the need (long queue, short shed).
- **Play:** tap the longer or the shorter tram.
- **Right / Wrong:** right, passengers board. Wrong, a measuring Mètro lies along both.
- **Harder / 10:** 3 trams from T2 (longest, shortest); differences shrink; some trams are taller but shorter.
- **Build:** words/compare widened; K-MEA-2. 2 | 3 | 3 trams, lengths 3-12 steps, difference ≥4 | ≥2 | 1. Answer = tram colour. id = lengths+ask. Three colours with shapes.

### 7. Windy Rooftop · `preschool-heavy-or-light`
- **Scene:** rooftops with two closed things on a start line; a windsock.
- **Friend:** Mètro holds the fan lever and his hat.
- **Play:** start the wind, then on each roof tap the lighter or heavier thing (spoken per roof).
- **Right / Wrong:** right, the things are collected. Wrong, the wind blows again with trails drawn.
- **Harder / 10:** sizes mislead; slides get close; separate start lines.
- **Build:** port `windy`; K-MEA-3. 2 | 3 | 3 roofs; slide light 210-250 | 180-240 | 180-210, heavy 0-12 | 40-70 | 110-130. Answer = kinds `box,drum`. id = roofs.

### 8. Seesaw Scales · `balance-play`
- **Scene:** a plank seesaw and closed parcels on the quay.
- **Friend:** Mètro sits on the pivot and tilts with it.
- **Play:** put two parcels on, watch the tilt, tap the answer; T3 finishes a spoken sentence with picture cards.
- **Right / Wrong:** right, the crane loads the parcel. Wrong, the pair is weighed again slowly.
- **Harder / 10:** big but lighter; "as heavy as"; three parcels.
- **Build:** port `seesaw`; K-MEA-3. Weights 2-5 low, +3-4 | +1-4 | +1-4 high. Answer = parcel id, `same`, or `heavier/lighter/same`. id = kinds+weights+ask.

### 9. Spring Pad Sort · `heavy-light-bins`
- **Scene:** a brick on one spring pad, an empty pad, loads and two or three crates.
- **Friend:** Mètro stamps the pads and marks heights with his tail.
- **Play:** drop a load on the pad, then tap its crate.
- **Right / Wrong:** right, crates sail. Wrong, load and brick bounce side by side with a height line.
- **Harder / 10:** no painted line, size misleads, a "same" crate.
- **Build:** port `springpads`; K-MEA-3. Brick 3 | 2-4 | 2-4, gap 2 | 1-2 | 1; 3 | 4 | 4 loads. Answer `box=lighter,...`. id = brick+loads.

### 10. Who Needs the Bigger Cup? · `preschool-holds-more`
- **Scene:** thirsty animals on the deck (mouse to hippo) and cups of different shapes; a tap.
- **Friend:** Mètro is the waiter.
- **Play:** fill a cup to see its splash drops, then tap animal and cup.
- **Right / Wrong:** right, the animals drink and grin. Wrong, a small drinker is flooded or a big one stays thirsty.
- **Harder / 10:** tall against wide; three animals where neither height nor width works.
- **Build:** port `cupmatch`; K-MEA-4. 2-10 splashes, shapes as in the file. Answer = cup colours in animal order. id = animals+cups.

### 11. Tip the Jug · `pour-and-see`
- **Scene:** benches with one full and one empty container.
- **Friend:** Mètro mops the spills.
- **Play:** pour, watch spill / room left / exactly full, tap the one that holds more or less.
- **Right / Wrong:** right, the bench is cleared. Wrong, the pour replays with both levels marked.
- **Harder / 10:** taller does not hold more; "the same"; work out the reverse pour without seeing it.
- **Build:** port `tipjug`; K-MEA-4. Capacity 2200-3600 small, ×1.65-1.9 | ×1.35-1.6 big. Answer `a,b,same` or `spill/room/full` per bench. id = shapes+sizes.

### 12. Zoom Detective · `preschool-measuring-tools`
- **Scene:** magnifiers over tool markings (ticks, needle dial, lines on a jug, red column, clock face).
- **Friend:** Mètro is the detective with the big glass.
- **Play:** for each job (thing plus picture cue) tap the close-up of the right tool.
- **Right / Wrong:** right, the lens zooms out to the whole tool. Wrong, the tool zooms out beside the job and does not fit.
- **Harder / 10:** thermometer joins, then clock; same thing asked two ways.
- **Build:** port `zoomtool`; K-MEA-5. 2 | 3 | 4 jobs, 3 | 4 | 4 lenses; zoom-out button T1 only. Answer = tool ids in job order. id = jobs.

### 13. Tool Pairs · `tool-match`
- **Scene:** question cards (thing plus sign) and tool cards on a net.
- **Friend:** Mètro flips cards with his tail.
- **Play:** turn a question, turn a tool, say yes or no from T2.
- **Right / Wrong:** right, the pair stays face up with a knot. Wrong, the tool is tried on the thing and fails.
- **Harder / 10:** all face down; two things asked twice; a spare clock.
- **Build:** port `toolpairs`; K-MEA-5. 3 | 3 | 4 pairs. Answer `right` once all pairs are judged correctly, else the slip code (`mix_...`, `miss_...`). id = jobs+tool order.

### 14. Parcel Parade · `preschool-order-objects`
- **Scene:** closed parcels on a balance, rolled ribbons, or lidded jugs with one test glass.
- **Friend:** Mètro leads the parade.
- **Play:** test two at a time, then tap them into the line.
- **Right / Wrong:** right, the parade marches. Wrong, the first badly placed pair is tested again.
- **Harder / 10:** 5 things one step apart; reverse order; only the middle one.
- **Build:** port `parcelparade`; K-MEA-6. 3 | 4 | 5 things, step 3 | 2 | 1. Answer = colours in order, or one colour. id = attr+values+task.

### 15. Fit in the Middle · `preschool-goes-in-the-middle`
- **Scene:** a row of poles, buckets or sacks with a gap.
- **Friend:** Mètro squeezes into the gap to show it is empty.
- **Play:** tap a loose thing, tap the gap.
- **Right / Wrong:** right, the row lights up. Wrong, the thing sticks out above or below its neighbours.
- **Harder / 10:** closer neighbours; three gaps with two extra things.
- **Build:** port `fitmiddle`; K-MEA-6. Values 1-10 | 1-16 | 1-16, at least 2 apart. Weight things show a small balance when tapped. Answer = piece ids in gap order. id = line+loose+attr.

### 16. Wrong Carriage · `size-train`
- **Scene:** an engine and carriages ordered by length, animal weight or container size, one out of place.
- **Friend:** Mètro drives the engine.
- **Play:** tap the wrong wagon, tap where it belongs; T3 also flags the middle one.
- **Right / Wrong:** right, the train leaves. Wrong, a slope line over the loads shows the bump.
- **Harder / 10:** 5 wagons, closer values, reverse order.
- **Build:** port `sizetrain`; K-MEA-6. 3 | 4 | 5 wagons. Answer = ids from the engine, T3 `|id` flag. id = cars+attr+direction.

### 17. Which Is More? · `baseline-direct-comparison`
- **Scene:** a slipway with two drawn things side by side on the same base line (worm and snake, feather and book, cup and bathtub).
- **Friend:** Mètro holds the base line flat.
- **Play:** three pairs per question, one of each kind: tap the longer, the heavier, the one that holds more.
- **Right / Wrong:** right, the winners go aboard. Wrong, that pair is compared: stretched from one start, put on a seesaw, or poured.
- **Harder / 10:** drawn things (own SVG, not emoji) with traps: the small drawing is heavier (brick against pillow).
- **Build:** replaces the 4-object lists; K-MEA-2 (catalogue row to add). Each list needs a fixed true order (the old code picked the winner at random: a maths error). Length: worm<pencil<oar<rope<ship mast. Weight: feather<apple<book<brick<anchor. Capacity: spoon<cup<bottle<bucket<bathtub. T1 ends of lists | T2 two apart | T3 neighbours with clear drawings. Answer `a;b;c` (object ids). id = three pairs and their sides.

---

## G1: Rope Pier

### 18. Ladder of Lengths · `g1-compare-order-length`
- **Scene:** three things lying loose on the pier; a ladder against a wall.
- **Friend:** Mètro climbs the rungs.
- **Play:** tap a thing, tap a rung; push it to the wall (arrows).
- **Right / Wrong:** right, Mètro climbs to the top. Wrong, all ends are drawn down from the wall.
- **Harder / 10:** shortest on top, one-step differences, thickness misleads.
- **Build:** port `lengthladder`; G1-MEA-1. Lengths 3-13 | 5-14 | 8-15 steps. Answer = thing keys top to bottom. id = lengths+things+direction.

### 19. Clue Lineup · `syllabus-g1-orders-and-compares-lengths`
- **Scene:** covered ribbon, rope and stick; two clue cards.
- **Friend:** Mètro reads the clues aloud.
- **Play:** tap the three into line.
- **Right / Wrong:** right, covers come off in a staircase. Wrong, the broken clue lights and shows its two items.
- **Harder / 10:** words only; one "longer" and one "shorter" clue.
- **Build:** port `cluelineup`; G1-MEA-1. 3 items, 5 colours. Answer = item ids. id = items+clues+direction.

### 20. Will It Fit? · `fit-through-the-door`
- **Scene:** furniture and doors that are never side by side.
- **Friend:** Mètro holds the other end of the string.
- **Play:** stretch the string to the width, carry it to each door, tap "fits" or "too big".
- **Right / Wrong:** right, the movers walk in. Wrong, the furniture bumps the frame.
- **Harder / 10:** three doors, closer widths, then one door and three things.
- **Build:** port `willitfit`; G1-MEA-2. Size 40-60, gap 16-22 | 6-10 | 6-10 (percent). Answer `yn`/`ynn`. id = sizes+pattern.

### 21. Pick a Helper · `string-stick-compare`
- **Scene:** two things at opposite ends of the harbour; a rack of coloured sticks.
- **Friend:** Mètro carries the chosen stick back and forth.
- **Play:** carry a stick to each thing, say which is longer and which stick proved it.
- **Right / Wrong:** right, the two things are wheeled together and agree. Wrong, both are wheeled together.
- **Harder / 10:** helper matches one exactly; "the same length".
- **Build:** port `helperstick`; G1-MEA-2. Small 32-44, difference 16-20 | 8-12 | 0 or more. Answer `bench:red`. id = sizes+sticks.

### 22. Count the Cubes · `g1-nonstandard-units`
- **Scene:** a row of cubes with a pencil, oar or eel lying along it.
- **Friend:** Mètro walks beside the row without counting aloud.
- **Play:** tap cubes beside the thing (optional marking), tap a number tag.
- **Right / Wrong:** right, the thing is tagged and shelved. Wrong, Mètro hops once per cube beside it.
- **Harder / 10:** starts further along; two things share the row.
- **Build:** port `cubecount`; G1-MEA-3. Length 2-6 | 4-8 | 4-10, tags 1-12. Answer = number. id = layout+thing.

### 23. Cube Path · `lay-it-end-to-end`
- **Scene:** a thing on a board, a box of cubes.
- **Friend:** Mètro hands over cubes.
- **Play:** take a cube, slide it with arrows until it touches, then tag the count.
- **Right / Wrong:** right, the path glows. Wrong, the gap, overlap or overhang flashes.
- **Harder / 10:** longer, start further along, no guide lines.
- **Build:** port `cubepath`; G1-MEA-3. Length 3-5 | 5-7 | 7-9 cubes. Answer = tag, or the fault name (`gap`, `overlap`, `start`, `short`, `past`) via `judgePath`. id = thing+len+start.

### 24. Big Unit, Small Unit · `syllabus-g1-length-in-cm`
- **Scene:** one ribbon, two kinds of block.
- **Friend:** Mètro measures with his own segments first.
- **Play:** guess which needs more blocks (or same), lay both rows, tag both counts.
- **Right / Wrong:** right, both rows are stamped; a 1 cm block names the length in cm. Wrong, rows are recounted side by side.
- **Harder / 10:** blocks apart, one taller, equal blocks sometimes. Widen: lengths 4-12 with all three block pairs.
- **Build:** port `bigunit`; G1-MEA-4. Answer `12/6` once rows, counts and guess are right, else the slip code. id = len+units.

### 25. Clip Guess · `guess-the-clips`
- **Scene:** a thing, one sample clip, a flag and a clip box.
- **Friend:** Mètro holds the flag.
- **Play:** plant a guess, lay clips, tag the true count.
- **Right / Wrong:** right, the flag waves as near as it was. Wrong, the row or count fault is shown.
- **Harder / 10:** sample apart, then only a known object's length.
- **Build:** port `clipguess`; G1-MEA-4. Length 2-8 | 4-11 | 5-12; a guess within 1 is good but never judged: only row and count. Answer = length or `short`/`past`. id = thing+len+size. (Judging the guess as in the engine would punish an estimate: fixed.)

### 26. Mind the Gap · `gaps-and-overlaps-error-hunt`
- **Scene:** a worker's clip row with gaps or overlaps.
- **Friend:** Mètro points at the worker's chalk number.
- **Play:** slide clips until they touch, add or remove one, tag the true length.
- **Right / Wrong:** right, the worker thanks Mètro. Wrong, the bad join flashes.
- **Harder / 10:** two mistakes, then mixed with no guide lines.
- **Build:** port `mindgap`; G1-MEA-4. Length 4-6 | 5-7 | 6-8. Answer = tag or fault name via `judgeRow`. id = thing+clips.

### 27. Mystery Parcel · `syllabus-g1-compares-masses-on-a-balance`
- **Scene:** a covered parcel on a balance against a known box; candidate boxes each on its own small balance.
- **Friend:** Mètro shakes the parcel.
- **Play:** tap the box (T3: every box) that could be inside.
- **Right / Wrong:** right, the cover lifts. Wrong, the chosen box takes the parcel's place and tilts differently.
- **Harder / 10:** the parcel clue is a sentence; several boxes fit.
- **Build:** port `mysteryparcel`; G1-MEA-5. 3 | 3 | 4 boxes, relations heavier/lighter/level. Answer `star` or `star+moon`. id = things+sides.

### 28. Finish the Sentence · `g1-mass-balance`
- **Scene:** a two-pan balance with two things and word cards (with arrow pictures).
- **Friend:** Mètro reads the sentence back.
- **Play:** tap cards into "The ___ is ___ than the ___" or "balances".
- **Right / Wrong:** right, the sentence flag is raised. Wrong, the balance acts out what the sentence says beside the real one.
- **Harder / 10:** size misleads; say it both ways.
- **Build:** port `balancesay`; G1-MEA-5. 12 things, 3 tilts. Answer `apple.h.pear` (T3 two joined by `+`, either order). id = things+tilt+pinned.

### 29. Add Cubes · `cubes-to-balance`
- **Scene:** an apple on one pan, a cube box.
- **Friend:** Mètro passes cubes.
- **Play:** add or remove cubes until level (the beam moves, no number), then tap the weight.
- **Right / Wrong:** right, the object is crated. Wrong, the beam tips the way the error goes.
- **Harder / 10:** cubes already there; cubes also beside the object.
- **Build:** port `cubebalance`; G1-MEA-6. Weight 2-5 | 3-8 | 2-6 with 1-3 beside. Answer `p5s5` (cubes on pan, number said). id = thing+weight+beside+start.

### 30. Cubes Say Heavier · `how-many-cubes-weigh`
- **Scene:** things each balanced with a cube stack; then one big scale.
- **Friend:** Mètro writes the tags.
- **Play:** count each stack onto a tag, then show which side goes down (T3 order three).
- **Right / Wrong:** right, the big scale moves as said. Wrong, stacks are recounted in rows of five.
- **Harder / 10:** loose stacks, one apart or equal, three things.
- **Build:** port `weighoff`; G1-MEA-6. 2-6 | 2-8 | 2-9 cubes. Answer `ok-L`, `ok-E`, `ok-201`; wrong tags give `off-...`. id = things+weights.

### 31. Tall or Wide? · `syllabus-g1-compares-capacities`
- **Scene:** water poured from a tall glass into a wide dish (and other shapes) on a workbench.
- **Friend:** Mètro does the pouring and sometimes spills or tops up.
- **Play:** watch, then tap "more", "less" or "the same amount" in the new container.
- **Right / Wrong:** right, the label is stuck on. Wrong, the water is poured back to the start mark.
- **Harder / 10:** T1 nothing or a big spill | T2 small spill or added cup | T3 two pours in a chain. Shapes: glass, dish, jug, bowl, vase, tray.
- **Build:** new conservation game (engine words/fullness replaced); G1-MEA-7. Amount 4-12 units, change -4..+4, same in about 1 of 3. Answer `more`/`less`/`same`. id = shapes+amount+change.

### 32. Pour Showdown · `g1-capacity-pouring`
- **Scene:** three containers of different shapes over a trough.
- **Friend:** Mètro holds the funnel.
- **Play:** pour one into another, read spill or room, tap the winner (T3 order).
- **Right / Wrong:** right, the winner is filled with a flag. Wrong, the deciding pour replays.
- **Harder / 10:** "least", no written result, full order.
- **Build:** port `pourshow`; G1-MEA-7. Amounts 3 of {4,6,8,10,12}. Answer `a` or `b,a,c`. id = shapes+amounts+mode.

### 33. Fib or Fact · `syllabus-g1-measurement-vocabulary`
- **Scene:** harbour pictures; a parrot says one sentence under each.
- **Friend:** Mètro holds the two stamps.
- **Play:** stamp each sentence FACT (tick) or FIB (cross).
- **Right / Wrong:** right, the parrot bows. Wrong, the word is acted on the picture.
- **Harder / 10:** "almost full", "most", "least", "the same".
- **Build:** port `fibfact`; G1-MEA-8. 3 | 4 | 4 pictures. Answer `yn...` one letter per card. id = cards.

### 34. Empty the Bottle · `full-half-empty-fill`
- **Scene:** jumbled bottle pictures and word cards; a sailor drinking or a pump filling.
- **Friend:** Mètro sits in the sailor's boat.
- **Play:** tap cards into the story strip.
- **Right / Wrong:** right, the story plays. Wrong, the levels draw as a staircase with the bad step marked.
- **Harder / 10:** almost full, more than half, no half mark.
- **Build:** port `bottlestory`; G1-MEA-8. 3 | 4 | 5 cards, levels in eighths. Answer = card ids in order. id = cards+story.

---

## G2: Market Quay

### 35. Foreman's Fix · `syllabus-g2-measures-lengths-chooses-tool-and-unit`
- **Scene:** a builder measuring something with a tool and unit on his board.
- **Friend:** Mètro is the foreman with a clipboard.
- **Play:** tap the wrong part (tool or unit), pick the better one from 3 tools / 3 units.
- **Right / Wrong:** right, the measurement is made. Wrong, the attempt is shown (30 cm ruler hopping 20 times along a road).
- **Harder / 10:** T1 one part wrong | T2 both may be wrong | T3 one card may be already right ("All good" button).
- **Build:** convert/unit widened; G2-MEA-1. 24 jobs: pencil, book, nail, leaf (ruler, cm); door, table, car, boat (metre stick or tape, m or cm as printed); hall, pool, rope, road of the quay (tape, m). Accept every sensible tool and unit per job. Answer `tool;unit`. id = job+shown pair.

### 36. Tool Bins · `which-tool-sort`
- **Scene:** a belt of drawn objects; bins ruler, metre stick, tape measure (round thing: bendy tape).
- **Friend:** Mètro runs the belt.
- **Play:** sort 4 | 5 | 6 objects.
- **Right / Wrong:** right, bins close. Wrong, the tool is laid on the object: it does not reach or cannot bend.
- **Harder / 10:** T3 includes "round a barrel".
- **Build:** words/tool widened; G2-MEA-1. Only clear cases: ruler ≤30 cm, metre stick 50 cm-2 m straight, tape > 3 m or around. Answer sorter string. id = object set.

### 37. Missing Unit · `cm-or-m-pick`
- **Scene:** harbour signs "The lamp post is 4 __ tall" with a picture to scale beside Mètro.
- **Friend:** Mètro holds up the two tiles.
- **Play:** tap cm or m on each of 3 signs.
- **Right / Wrong:** right, signs are painted. Wrong, the object is redrawn at the wrong size (a 4 cm lamp post under Mètro's foot).
- **Harder / 10:** T3 adds mm and km tiles only as distractors.
- **Build:** convert/unit; G2-MEA-1. 30 sentences, value 2-250. Answer `m,cm,m`. id = sentence set.

### 38. Ruler Snap · `ruler-snap-measure`
- **Scene:** a pencil, shell or key a little off a ruler.
- **Friend:** Mètro is the ruler's end stop.
- **Play:** nudge the object to 0 (buttons), tap a number tag.
- **Right / Wrong:** right, it is boxed. Wrong, the tag's length is drawn over the object, too short or long.
- **Harder / 10:** T2 end between marks (nearest cm) | T3 object cannot move: subtract the start.
- **Build:** scale/ruler; G2-MEA-2. Length 3-10 | 4-14 | 5-15 cm, offset 1-4; fraction offset .2-.3 or .7-.8, never .5. Answer = cm. id = object+len+offset.

### 39. Tape Pull · `measure-the-trail`
- **Scene:** a shed room or doorway seen from above, a tape measure with marks in metres.
- **Friend:** Mètro holds the tape's hook.
- **Play:** pull the tape (−/+ and +5) to the far wall, then tap the length tag.
- **Right / Wrong:** right, a plank of that size fits. Wrong, a plank of the answered length falls short or pokes through.
- **Harder / 10:** T2 two walls, add them | T3 tape starts at another number.
- **Build:** scale/ruler; G2-MEA-2. 2-9 | 3-15 | 4-20 m. No pulled-length readout: only tape marks. Answer = metres. id = room+length+start.

### 40. Whose Guess Is Closer? · `syllabus-g2-estimates-lengths-in-cm-and-m`
- **Scene:** three deckhands each hold a guess sign for an object; a covered ruler.
- **Friend:** Mètro pulls the cover off after the choice.
- **Play:** tap whose guess will be nearest (the true length is shown as a picture with a 1 m or 10 cm mark to judge by).
- **Right / Wrong:** right, that deckhand cheers. Wrong, the three gaps are drawn on the ruler.
- **Harder / 10:** T1 guesses far apart | T2 closer | T3 two guesses on both sides of the truth.
- **Build:** convert/estimate widened; G2-MEA-3. cm objects 5-40, m objects 1-15; guesses never equally near. Three guesses, not two (a coin flip before). Answer = deckhand. id = object+length+guesses.

### 41. Guess by Neighbour · `guess-then-measure`
- **Scene:** parked street things; the first has its ruler shown.
- **Friend:** Mètro stretches beside the second one.
- **Play:** stretch a guess bar (−/+) using the neighbour, Check drops the ruler.
- **Right / Wrong:** right if within the window. Wrong, both bars are compared to the neighbour.
- **Harder / 10:** T1 neighbour 1-3 times | T2 up to 5 times, half steps | T3 neighbour longer than the target.
- **Build:** convert/estimate; G2-MEA-3. Unit 1-3 m or 10-30 cm; window ±20% | ±15% | ±10%. Answer = the guess. id = pair+lengths.

### 42. Body Rulers · `benchmark-body-lengths`
- **Scene:** hand span (about 15 cm), arm (50 cm), stride (50 cm) cards and an object.
- **Friend:** Mètro stamps beside the child's stamps.
- **Play:** choose a body ruler, stamp copies along the object, tap the length tag.
- **Right / Wrong:** right, the object is labelled. Wrong, the real ruler shows the gap.
- **Harder / 10:** T2 larger counts | T3 pick the best body ruler first (3-10 stamps).
- **Build:** convert/estimate; G2-MEA-3. Span 10, 15, 20 cm (stated on the card), stride 50 cm; copies 2-5 | 4-8 | 5-10. Three tags far apart (×1, ×2, ×0.5). Answer = cm. id = ruler+object+count.

### 43. Stretch the Gap · `longer-by-how-much`
- **Scene:** two ribbon bars from one start over a cm ruler.
- **Friend:** Mètro is the gap bar.
- **Play:** stretch Mètro (−/+) over the extra part, tap the difference.
- **Right / Wrong:** right, the ribbons are wound. Wrong, the gap bar is added to the short one and misses.
- **Harder / 10:** T2 no unit marks on the gap | T3 ends not lined up, only end numbers.
- **Build:** convert/mixed; G2-MEA-4. Short 5-12 | 10-40 | 20-70 cm, difference 2-8 | 6-25 | 11-30. Answer = cm. id = both+starts.

### 44. Ribbon Cut · `ribbon-cut-puzzle`
- **Scene:** a ribbon on a cutting mat, scissors on a slider, two empty labels "cut" and "left".
- **Friend:** Mètro holds the ribbon end.
- **Play:** move the scissors so one piece is so many cm longer than the other, snip.
- **Right / Wrong:** right, both pieces are gifted. Wrong, pieces are laid side by side with the extra part shaded.
- **Harder / 10:** T3 asks for the shorter piece.
- **Build:** convert/mixed; G2-MEA-4. Total L 10-20 | 20-50 | 40-90, difference d with **L and d both even or both odd**, 2 ≤ d ≤ L−4; longer piece = (L+d)/2. (The plan's 45 and 18 gave 31.5.) Answer = longer piece cm. id = L+d+asked.

### 45. Make It Longer By · `syllabus-g2-finds-how-much-longer-in-standard-units`
- **Scene:** a fixed bar and a second bar to build from pieces 1, 2, 5, 10 cm.
- **Friend:** Mètro hands the pieces.
- **Play:** snap pieces (tap a laid one to remove) until the second is the asked amount longer.
- **Right / Wrong:** right, the pair is crated. Wrong, the real difference is bracketed.
- **Harder / 10:** T3 "shorter by" mixed in.
- **Build:** convert/mixed; G2-MEA-4. Base 5-12 | 8-25 | 15-40, difference 2-5 | 4-12 | 7-20. Pieces show their own size, no total. Accept any pieces with the right sum. Answer = pieces list `10,5,2`. id = base+diff+direction.

### 46. Gap Hopper · `difference-jump-line`
- **Scene:** a rope number line across the water, a frog at the short length, a post at the long one.
- **Friend:** Mètro holds the rope.
- **Play:** choose hops (+10, +5, +1, and back) to the post, then tap the total gap.
- **Right / Wrong:** right, the frog dances. Wrong, the hops are replayed and counted.
- **Harder / 10:** T3 labels only every 10.
- **Build:** scale/steps; G2-MEA-5. From 2-15 | 8-45 | 15-70, gap 3-9 | 7-25 | 12-29. No hop total shown. Answer = gap. id = from+to.

### 47. Flag the Ruler · `ruler-as-number-line`
- **Scene:** a long ruler on the quay wall and two flags.
- **Friend:** Mètro walks the ruler.
- **Play:** plant each flag (−/+, +10), then tap how far apart.
- **Right / Wrong:** right, bunting hangs between. Wrong, the space is counted off under the flags.
- **Harder / 10:** T3 one flag plus a gap: place the other.
- **Build:** scale/ruler; G2-MEA-5. 0-30 | 0-60 | 0-100 cm. Answer `12,20,8` (flags any order; T3 `position`). id = values+kind.

### 48. Bridge Not at Zero · `syllabus-g2-lengths-and-differences-on-number-line`
- **Scene:** a bridge or plank over a number line that starts above zero.
- **Friend:** Mètro crosses it.
- **Play:** tap the length on a number pad (arches can be tapped to count jumps).
- **Right / Wrong:** right, carts roll over. Wrong, Mètro walks one unit at a time.
- **Harder / 10:** T3 two bridges: total or difference.
- **Build:** scale/ruler; G2-MEA-5. Start 2-9 | 6-35 | 20-80, length 3-9 | 5-18 | 6-25. Answer = length. id = start+end+task.

### 49. Weigh It Up · `balance-the-bag`
- **Scene:** a labelled sack on one pan; brass weights 1 kg, 500 g, 200 g, 100 g.
- **Friend:** Mètro polishes the weights.
- **Play:** add and remove weights until it matches (beam moves only after Check).
- **Right / Wrong:** right, the sack ships. Wrong, the beam tips.
- **Harder / 10:** T1 100-600 g | T2 up to 1,500 g | T3 "1 kg 300 g" up to 3 kg.
- **Build:** scale/kitchen; G2-MEA-6. Multiples of 100 g. Accept any weights with the right sum. Answer = total grams from the weights `1300`. id = mass+label form.

### 50. Kitchen Scale · `kitchen-scale-reader`
- **Scene:** a market dial scale with a bag; labelled marks only.
- **Friend:** Mètro taps the dial glass.
- **Play:** tap the nearest labelled mass among 3.
- **Right / Wrong:** right, the price ticket prints. Wrong, the needle is compared with that mark.
- **Harder / 10:** step 100 g, 250 g, 500 g; needle closer to the middle (never exactly).
- **Build:** scale/kitchen; G2-MEA-6. Dial to 1 | 2 | 2 kg; offset from mark ≤0.2 | ≤0.3 | ≤0.4 of a step. Answer = grams. id = step+needle.

### 51. Fill the Jug · `syllabus-g2-mass-and-capacity`
- **Scene:** a recipe card, a tap and a lined jug.
- **Friend:** Mètro holds the recipe.
- **Play:** open the tap in big or small pours, drain button, stop at the mark, Check.
- **Right / Wrong:** right, the recipe bubbles. Wrong, the asked line is lit against the water.
- **Harder / 10:** T3 kg scale with flour instead of ml (same skill, both units).
- **Build:** scale/kitchen + jug; G2-MEA-6/7. 100-500 step 100 | to 1,000 step 50 | to 2,000 step 100, labels every second or fifth line. No amount readout. Answer = amount. id = unit+amount+labels.

### 52. Potion Orders · `jug-fill-reader`
- **Scene:** a potion shop shelf with 3 jugs; a customer's order.
- **Friend:** Mètro serves.
- **Play:** tap the jug showing the ordered ml.
- **Right / Wrong:** right, the potion fizzes. Wrong, the chosen jug's reading is written on it.
- **Harder / 10:** T2 jugs with different scales | T3 level on an unlabelled line.
- **Build:** scale/jug; G2-MEA-7. Step 100, 250, 500 to 2,000 ml. Decoys one mark off and same height on another scale. Answer = jug id. id = order+jugs.

### 53. Nearest Mark · `pour-to-the-mark`
- **Scene:** a juice jug with the level between two labelled lines and a pointer.
- **Friend:** Mètro squints at the level.
- **Play:** move the pointer (up/down) to the nearest labelled mark.
- **Right / Wrong:** right, juice is bottled. Wrong, both distances are drawn.
- **Harder / 10:** bigger steps, level nearer the middle.
- **Build:** scale/jug; G2-MEA-7. Labels every 100 | 250 | 500 ml; never closer to halfway than 10% of a step. Answer = ml. id = step+level.

### 54. Fix the Market Signs · `syllabus-g2-metric-units-relationships`
- **Scene:** stall signs, some wrong ("1 kg = 100 g").
- **Friend:** Mètro carries the paint pot.
- **Play:** tap each wrong sign, tap the right number or unit.
- **Right / Wrong:** right, stalls open. Wrong, the link is built from blocks and does not match.
- **Harder / 10:** 3 | 4 | 5 signs, 0 to 3 wrong.
- **Build:** convert/link widened; G2-MEA-8. Links 100 cm=1 m, 10 mm=1 cm, 1,000 g=1 kg, 1,000 ml=1 l, 1,000 m=1 km, also 2 to 5 of each and half (500 g). Answer per sign `ok` or the new value. id = sign set.

### 55. Catch the Crate · `thousand-link-match`
- **Scene:** a crate marked "2 kg" on the dock; bags hanging from crane hooks (they wait, nothing falls away).
- **Friend:** Mètro drives the crane.
- **Play:** tap the bag with the same amount.
- **Right / Wrong:** right, bag into crate. Wrong, the bag is unpacked into 100 g blocks.
- **Harder / 10:** T2 l/ml, m/cm | T3 "2 kg 300 g" and two crates.
- **Build:** convert/link; G2-MEA-8. 1-9 units; decoys ×10, ÷10, digit slip. Answer = grams/ml/cm value(s). id = amount+unit+decoys.

### 56. Kitchen Shelves · `unit-sort-kitchen`
- **Scene:** pantry shelves g, kg, ml, l; drawn things.
- **Friend:** Mètro holds the ladder.
- **Play:** sort 4 | 5 | 6 things.
- **Right / Wrong:** right, doors close. Wrong, "3 kg of medicine" is drawn absurdly big.
- **Harder / 10:** T3 same stuff in two sizes (spoon of soup ml, pot of soup l).
- **Build:** convert/unit widened; G2-MEA-8. 28 items with fixed unit (flour sack kg, pinch of salt g, spoon of syrup ml, bath l...). Answer sorter string. id = item set.

### 57. Heat the Thermometer · `syllabus-g2-reads-temperature-in-celsius`
- **Scene:** a weather sign and a big thermometer.
- **Friend:** Mètro wears a scarf or sunhat.
- **Play:** raise or lower the liquid (±1, ±5) to the sign's number.
- **Right / Wrong:** right, the sky changes. Wrong, the asked line lights.
- **Harder / 10:** labels every 5 | every 10 | T3 "7 degrees warmer than the mark".
- **Build:** scale/thermo; G2-MEA-9. 0-40 °C; T3 change 2-12. No number beside the liquid. Answer = degrees. id = value+task.

### 58. Week Weather Order · `thermometer-weather-report`
- **Scene:** day cards, each with a thermometer, on a weather board.
- **Friend:** Mètro pins the days.
- **Play:** tap cards from coldest to hottest.
- **Right / Wrong:** right, the week's sky plays. Wrong, the first bad pair is shown side by side.
- **Harder / 10:** 3 | 4 | 5 days, gaps ≥8 | ≥3 | 1, T3 sometimes hottest first.
- **Build:** scale/weather; G2-MEA-9. 0-38 °C, all different. Answer = day ids. id = temperatures+direction.

### 59. Hot and Cold Baskets · `hot-or-cold-sort`
- **Scene:** thermometers and two baskets, snowflake and sun.
- **Friend:** Mètro shivers or fans himself.
- **Play:** sort 4 | 5 | 6 readings.
- **Right / Wrong:** right, baskets to the ferry. Wrong, the reading is written and the 20 °C line shown.
- **Harder / 10:** T3 baskets named by a number: "colder than 18 °C" / "18 °C or warmer".
- **Build:** scale/weather; G2-MEA-9. Cold 0-10, hot 25-38 (T1, T2); T3 line 12-24, values ≠ line near it. Answer sorter string. id = values+line.

---

## G3: Builders' Yard

### 60. True or False Stamp · `unit-match-memory`
- **Scene:** unit-link signs stopped on a belt (the belt moves only when the child stamps).
- **Friend:** Mètro holds the stamps.
- **Play:** stamp 4 signs true (tick) or false (cross).
- **Right / Wrong:** right, signs are nailed up. Wrong, the false link is built as blocks.
- **Harder / 10:** multiples ("3 m = 300 cm"), then mixed forms ("2 l 50 ml = 2,050 ml").
- **Build:** convert/link; G3-MEA-1. m-cm, cm-mm, kg-g, l-ml, km-m; 1-9. 1 to 3 false per question. Answer `ynyn`. id = signs.

### 61. Ribbon Podium · `measure-order-lineup`
- **Scene:** ribbons on rolls with labels in mixed m and cm; a podium.
- **Friend:** Mètro is the judge.
- **Play:** tap ribbons shortest to longest.
- **Right / Wrong:** right, medals. Wrong, the first bad pair unrolls.
- **Harder / 10:** 3 | 4 | 5 ribbons; traps (1 m 5 cm, 150 cm, 1 m 40 cm); T3 also longest first.
- **Build:** words/order; G3-MEA-2. 60-400 cm, all different, gaps ≥20 | ≥5 | ≥1. Ribbons stay rolled until Check. Answer = ids. id = lengths+forms.

### 62. Jug Showdown · `which-holds-more`
- **Scene:** pairs of closed jugs labelled in l and ml; a crocodile.
- **Friend:** Mètro feeds the crocodile.
- **Play:** put <, > or = between each of 3 pairs.
- **Right / Wrong:** right, the croc munches. Wrong, both jugs pour into equal tubes.
- **Harder / 10:** "1 l 50 ml" against "1,500 ml"; equal pairs.
- **Build:** words/compare; G3-MEA-2. 100-5,000 ml step 50. Answer `<,=,>`. id = pairs.

### 63. Lift Load Limit · `syllabus-g3-compares-adds-subtracts-metric-measures`
- **Scene:** a lift with a limit plate and a load; three crates.
- **Friend:** Mètro works the lift.
- **Play:** tap the heaviest crate that still fits.
- **Right / Wrong:** right, the lift rises. Wrong, it groans and shows load plus crate.
- **Harder / 10:** g and kg mixed; T3 two crates together.
- **Build:** convert/mixed; G3-MEA-3. Limit 2-5 kg, load 500 g steps | 250 | 50; exactly one best (one crate exactly or just under, one just over). Answer = crate id(s). id = limit+load+crates.

### 64. Join the Ribbons · `ribbon-cut-lengths`
- **Scene:** two ribbon pieces and a joining clamp.
- **Friend:** Mètro holds the clamp.
- **Play:** slide them together, type m and cm on the pad.
- **Right / Wrong:** right, a long streamer flies. Wrong, the joined ribbon unrolls beside the answer.
- **Harder / 10:** T1 no carry | T2 carry over 100 cm | T3 subtract (cut off).
- **Build:** convert/mixed; G3-MEA-3. m 1-4 and 1-3, cm 5-95. Answer `m;cm` with cm<100; `judge()` also accepts the same total written otherwise. id = lengths+operation.

### 65. Bundle the Centimetres · `syllabus-g3-converts-between-adjacent-metric-units`
- **Scene:** a heap of rods of 10 cm and cubes (or 100 g bags) and metre crates.
- **Friend:** Mètro ties the bundles.
- **Play:** pack bundles (button per crate, unpack button), then type big units and remainder.
- **Right / Wrong:** right, the crates ship. Wrong, the typed bundles are unpacked and counted.
- **Harder / 10:** T2 g to kg, ml to l | T3 remainder with zero in the tens (305 cm), mm and cm.
- **Build:** convert/convert; G3-MEA-4. 105-995 cm; 1,050-4,900 g/ml step 50. No remaining-amount readout. Answer `3;5`. id = amount+unit.

### 66. Convert-o-Matic · `unit-converter-machine`
- **Scene:** a machine with an in chute, an out chute and rule levers ×10 ×100 ×1000 ÷10 ÷100 ÷1000.
- **Friend:** Mètro pulls the start cord.
- **Play:** set the lever, type the output in T3.
- **Right / Wrong:** right, the machine spits confetti. Wrong, it spits the wrong size crate.
- **Harder / 10:** T1 big to small | T2 small to big | T3 lever and number.
- **Build:** convert/convert; G3-MEA-4. Whole results only. Answer `x100` or `x100;200`. id = amount+units.

### 67. Snail Skip-Count · `syllabus-g3-reads-scales-with-intervals`
- **Scene:** a snail climbing a mooring post with ticks; an arrow.
- **Friend:** Mètro is the post.
- **Play:** hop the snail tick by tick (buttons), pick the step, type the reading.
- **Right / Wrong:** right, the snail reaches its leaf. Wrong, ticks light with their values.
- **Harder / 10:** steps 2, 5, 10 | 20, 25, 50 | T3 labels every fifth tick only.
- **Build:** scale/steps; G3-MEA-5. Arrow at tick 1-10. Snail shows no number. Answer = reading. id = step+tick+start.

### 68. Which Scale Shows It? · `ruler-and-jug-reader`
- **Scene:** a thermometer in 2s, a ruler in 5 mm, a jug in 10s, each with an arrow; a reading card.
- **Friend:** Mètro holds the card.
- **Play:** tap the scale that shows the reading.
- **Right / Wrong:** right, it rings. Wrong, the chosen scale's value is counted up.
- **Harder / 10:** all three share the same tick number so the step matters.
- **Build:** scale/jug; G3-MEA-5. Thermometer 0-30 step 2, ruler 0-60 mm step 5 (labels each cm), jug 0-100 ml step 10 (labels 50, 100). Answer `thermo`/`ruler`/`jug`. id = three arrows+card.

### 69. Label the Ticks · `missing-labels-scale`
- **Scene:** a harbour depth post with only two labelled marks, blank plates and number tiles.
- **Friend:** Mètro carries the tiles.
- **Play:** tap tile then blank.
- **Right / Wrong:** right, the tide reads true. Wrong, equal jumps are drawn and the broken one marked.
- **Harder / 10:** T1 ends 0 and 100 | T2 end 200, 1,000 | T3 starts above 0.
- **Build:** scale/unlabelled; G3-MEA-6. parts 4, 5, 10; 2 | 3 | 4 blanks, decoy tiles. Answer = values left to right. id = start+end+parts+blanks.

### 70. Bottle Benchmark · `syllabus-g3-estimates-measures-with-benchmarks`
- **Scene:** a 1 l bottle beside a bucket, tank or barrel drawn to scale.
- **Friend:** Mètro pours.
- **Play:** pick how many bottles fill it (3 tags), Check pours them.
- **Right / Wrong:** right, brim full. Wrong, overflow or half empty.
- **Harder / 10:** T3 other benchmarks (1 m stick, 1 kg bag, 100 g apple) for length and mass.
- **Build:** convert/estimate widened; G3-MEA-7. Count 3-8 | 5-20 | 2-50; tags ×1, ×3, ×10. Answer = count. id = benchmark+object+count.

### 71. Just Enough Labels · `syllabus-g3-measures-perimeter-rectangle-compound`
- **Scene:** a plot with every side labelled.
- **Friend:** Mètro carries off spare labels.
- **Play:** tap labels away, keeping the fewest needed for the way round, then type the perimeter.
- **Right / Wrong:** right, Mètro walks the fence. Wrong, the missing length is shown with a ?, or the spare label wobbles.
- **Harder / 10:** T1 rectangle | T2 L shape | T3 two steps.
- **Build:** shape/polygon; G3-MEA-8. Sides 2-12 cm. Fewest = two: rectangle any one of each parallel pair; L and staircase the outer width and outer height. Answer `keep;P`. id = shape+sides.

### 72. Fence Builder · `fence-the-garden`
- **Scene:** a garden and a stack of panels with lengths.
- **Friend:** Mètro hammers.
- **Play:** tap a side, tap panels to fill it, then type the total.
- **Right / Wrong:** right, sheep come in. Wrong, a gap or poking panel shows.
- **Harder / 10:** T3 compound garden with two sides unlabelled.
- **Build:** shape/perim; G3-MEA-8. Panels 1, 2, 5 m; sides 2-9 | 3-14 | 4-20. Any panel mix. Answer `P` after all sides close (`judge` also checks sides). id = garden.

### 73. Rope Rectangle · `mystery-side`
- **Scene:** a rope of known length pegged round a rectangle with one side fixed.
- **Friend:** Mètro pulls the other side.
- **Play:** stretch the unknown side (−/+), type its length.
- **Right / Wrong:** right, the rope closes. Wrong, rope is left over or too short.
- **Harder / 10:** T3 square-grid hidden, only numbers; also square from rope.
- **Build:** shape/perimMissing; G3-MEA-9. Sides 2-9 | 3-14 | 4-20; no perimeter readout while stretching. Answer = side. id = rope+side.

### 74. Cover the Mat · `cover-the-floor`
- **Scene:** a mat shape on a grid, square tiles.
- **Friend:** Mètro lays tiles with his feet.
- **Play:** tap cells to tile (or "lay a row"), then type the area with unit button cm² or m².
- **Right / Wrong:** right, the mat is rolled out. Wrong, tiles count one by one.
- **Harder / 10:** T1 rectangle | T2 L or T shape | T3 half squares.
- **Build:** shape/areaCount; G3-MEA-10. 4-12 | 10-24 | 12-30 squares. Answer = number (unit fixed by the card). id = cells.

### 75. Which Covers More? · `syllabus-g3-finds-area-by-counting-squares`
- **Scene:** two coloured net shapes on grid paper.
- **Friend:** Mètro stretches along one to mislead.
- **Play:** tap squares to mark them counted, choose the bigger (or "same").
- **Right / Wrong:** right, the bigger is hung up. Wrong, both rearrange into rows of five.
- **Harder / 10:** longer shape has less area; half squares in T3.
- **Build:** shape/areaCount; G3-MEA-10. 4-12 | 8-18 | 10-22; difference ≥4 | 1-3 | 0-2. Answer `a`/`b`/`same`. id = both shapes.

### 76. Row and Column Pull · `array-to-area`
- **Scene:** a tray with a row handle and a column handle; an order for tiles.
- **Friend:** Mètro pulls with the child.
- **Play:** set rows and columns (−/+) to the order's sides, type "rows × columns = area".
- **Right / Wrong:** right, the tray is baked. Wrong, rows are counted in jumps.
- **Harder / 10:** T3 only the area and one side are given.
- **Build:** shape/areaRect; G3-MEA-11. 2-6 | 2-9 | 3-12. Answer `r;c;A` (r and c any order). id = sides+form.

### 77. Cutting Line · `l-shape-split`
- **Scene:** an L garden on a grid.
- **Friend:** Mètro holds the string line.
- **Play:** choose one of the possible cut lines (buttons), type each rectangle's area and the total.
- **Right / Wrong:** right, two crops grow. Wrong, the squares of the faulty part light.
- **Harder / 10:** T3 sides labelled only on the outside: work out the inner ones.
- **Build:** shape/areaL; G3-MEA-12. a 4-9, b 2-4, c 2-4, d 2-5. Both cuts valid. Answer `A1;A2;T`; `judge` accepts either cut's pair in either order. id = sides.

### 78. Rug Puzzle · `tile-the-floor`
- **Scene:** an L room and a pile of rectangular rugs.
- **Friend:** Mètro unrolls.
- **Play:** pick a rug, tap a grid corner to place it (turn button), then type the floor area.
- **Right / Wrong:** right, cat naps. Wrong, the overlap or bare patch flashes, or rug areas are added one by one.
- **Harder / 10:** 2 | 3 rugs plus one that does not fit | 3-4 rugs.
- **Build:** shape/areaL; G3-MEA-12. Room sides 3-9. Any exact tiling. Answer = total area (judge also checks cover). id = room+rugs.

---

## G4: Shipwright's Shed

### 79. Link Builder · `syllabus-g4-knows-metric-unit-relationships`
- **Scene:** a measuring stick and "1 m = ☐ cm".
- **Friend:** Mètro cuts the stick.
- **Play:** tap a number tile, the stick splits into that many pieces, Check.
- **Right / Wrong:** right, the link is carved. Wrong, the pieces are compared with real units.
- **Harder / 10:** T2 "3 km = ☐ m", "☐ g = ½ kg" | T3 two boxes, "2.5 m = ☐ cm".
- **Build:** convert/link; G4-MEA-1 (also reused G3-MEA-1, G4-MEA-2). Factors 10, 100, 1,000; multiples 1-9, halves, quarters. Answer = number(s). id = sentence.

### 80. Slide the Digits · `length-ladder-converter`
- **Scene:** a place-value mat on the bench with digit blocks and a fixed decimal point.
- **Friend:** Mètro pushes the digits.
- **Play:** slide digits left or right, set the point's zeros, Check.
- **Right / Wrong:** right, the plank is stamped. Wrong, the value is drawn on a ruler.
- **Harder / 10:** cm to m | m to km and mm to cm | zeros inside (405 cm, 50 m).
- **Build:** convert/convert; G4-MEA-1. 2-990 small units. Answer `4.5`; `4.50` accepted. id = amount+units.

### 81. Same Amount Families · `kg-g-l-ml-matchup`
- **Scene:** crates for 2 or 3 families; cards in kg, g, kg+g (or l, ml).
- **Friend:** Mètro stacks.
- **Play:** sort 6 cards into piles.
- **Right / Wrong:** right, piles are lashed. Wrong, the odd card is poured or weighed against the pile.
- **Harder / 10:** near twins (2.4 kg, 2.04 kg, 2,400 g); 2 | 2 | 3 families.
- **Build:** convert/convert; G4-MEA-2. 0.25-9.5 kg or l. Answer sorter string (families unnamed until sorted: piles hold one shown seed card). id = amounts.

### 82. Fill the Table · `conversion-table-builder`
- **Scene:** a chalk table kg | g (l | ml, m | cm) with blanks and number tiles.
- **Friend:** Mètro holds the chalk.
- **Play:** tap tile then blank; choose the rule card at the end.
- **Right / Wrong:** right, the table is framed. Wrong, the broken row is circled with its blocks.
- **Harder / 10:** 2 | 3 | 4 blanks, both columns, decimals in T3.
- **Build:** convert/convert; G4-MEA-2. Rows 1-12, halves. Answer = values then rule `2000,3,x1000`. id = table.

### 83. Pop the Silly Guesses · `syllabus-g4-estimates-length-mass-volume`
- **Scene:** a pictured object with estimate bubbles that bob in place.
- **Friend:** Mètro has a pin.
- **Play:** pop every unreasonable bubble (tap again to restore), Check.
- **Right / Wrong:** right, the good ones become labels. Wrong, the guess is drawn to size beside the object.
- **Harder / 10:** 3 | 4 | 5 bubbles, mixed units (120 cm, 1.2 m both good).
- **Build:** convert/estimate widened; G4-MEA-3. 24 objects with a range; silly ones ×10, ×100, ÷10. 1-2 good. Answer = kept ids. id = object+bubbles.

### 84. Lab Guess and Check · `estimate-then-measure-lab`
- **Scene:** a bench with tape, scale, measuring cylinder; an object.
- **Friend:** Mètro wears goggles.
- **Play:** choose the instrument, slide the guess marker, Check measures.
- **Right / Wrong:** right if instrument right and guess inside the window. Wrong, the real reading lands beside the marker.
- **Harder / 10:** window ±30% | ±20% | ±15%; instrument must also suit size.
- **Build:** convert/unit; G4-MEA-3. Objects with fixed true values, scales 0-200 cm, 0-5 kg, 0-1,000 ml. Answer `tool;value`. id = object+variant size.

### 85. Wonky Label Check · `syllabus-g4-reads-scale-with-unlabelled-divisions`
- **Scene:** a shop scale with one mislabelled mark.
- **Friend:** Mètro peers.
- **Play:** tap the wrong label, type the right number.
- **Right / Wrong:** right, the shop opens. Wrong, equal jumps are drawn.
- **Harder / 10:** ticks between labels 4, 5, 10; T3 scale starts above 0.
- **Build:** scale/unlabelled; G4-MEA-4. Ends 100-5,000; at least 4 labels, so only one can be wrong. Answer `index;value`. id = scale+wrong.

### 86. Dial Duel · `scale-reader-dials`
- **Scene:** two kitchen dials with different tick steps.
- **Friend:** Mètro referees.
- **Play:** read both, tap the heavier (or "same"), type the difference in T3.
- **Right / Wrong:** right, the heavier wins a ribbon. Wrong, ticks count up on each.
- **Harder / 10:** same angle, different values.
- **Build:** scale/unlabelled; G4-MEA-4. Dials to 500, 1,000, 2,000 g with 5, 10, 20 parts. Answer `a`/`b`/`same`, T3 `a;150`. id = dials+needles.

### 87. Bakery Scale-Up · `recipe-and-ribbon-problems`
- **Scene:** a recipe for 4, an order for more, ingredient scoops.
- **Friend:** Mètro reads the order.
- **Play:** for 3 ingredients, add scoops to the bowl (no total shown).
- **Right / Wrong:** right, loaves rise. Wrong, the loaf sags or bursts and the multiplication is drawn.
- **Harder / 10:** for 8 | 12, 20 | 6 or 10 (×1.5, ×2.5).
- **Build:** convert/mixed; G4-MEA-5. Base 50-500 g/ml step 50; scoops 500, 100, 50, 25. Any scoop mix. Answer `600;300;150`. id = recipe+serves.

### 88. Ribbon Snips · `syllabus-g4-solves-measurement-problems-four-operations`
- **Scene:** a long ribbon on a reel and scissors.
- **Friend:** Mètro catches pieces.
- **Play:** snip pieces (undo button), then type number of pieces and left over.
- **Right / Wrong:** right, bows are tied. Wrong, pieces are laid along the reel again.
- **Harder / 10:** cm | m and cm | T3 two-step ("then join 3 pieces").
- **Build:** convert/mixed; G4-MEA-5. Length 60-500 cm, piece 8-75 cm, remainder > 0 mostly. Piece counter hidden. Answer `n;r`. id = length+piece.

### 89. Why Multiply? · `area-formula-tiles`
- **Scene:** rows of tiles sliding into a frame; rule cards and reason cards with pictures.
- **Friend:** Mètro slides the rows.
- **Play:** choose the rule, the reason, and type the area.
- **Right / Wrong:** right, the floor shines. Wrong, the chosen rule is tried on the tiles and counts differently.
- **Harder / 10:** T3 sides 10-20 with only two edges of tiles shown.
- **Build:** shape/areaRect; G4-MEA-6. 3-6 | 4-12 | 8-20. Rules a×b, a+b, 2×(a+b). Answer `rule;reason;A`. id = sides.

### 90. Carpet Shop · `square-metres-floor-plan`
- **Scene:** a floor plan in metres and carpets labelled only in m².
- **Friend:** Mètro carries the roll.
- **Play:** tap the carpet that covers exactly.
- **Right / Wrong:** right, unrolled. Wrong, it falls short or folds up the wall.
- **Harder / 10:** T3 one side given in cm, or two rooms.
- **Build:** shape/areaRect; G4-MEA-6. Sides 2-12 m. Decoys a+b, 2(a+b), A±a. Answer = m². id = room.

### 91. Hidden Tiles · `syllabus-g4-calculates-area-rectangle-compound`
- **Scene:** a curtain over a tiled floor, one row and one column showing.
- **Friend:** Mètro holds the curtain.
- **Play:** type the whole area.
- **Right / Wrong:** right, curtain opens. Wrong, rows reveal one by one.
- **Harder / 10:** T1 rectangle | T2 bigger | T3 L shape with two curtains.
- **Build:** shape/areaRect; G4-MEA-7. 3-9 | 6-15 | compound of 2-9. Answer = area. id = sides.

### 92. Fill the Notch · `split-the-l-shape`
- **Scene:** an L plank shape and a ghost corner piece.
- **Friend:** Mètro is the carpenter.
- **Play:** size the ghost piece (−/+ width, height), type big, corner and L areas.
- **Right / Wrong:** right, the deck is nailed. Wrong, the ghost overlaps or leaves a gap.
- **Harder / 10:** bigger sides, inner sides unlabelled.
- **Build:** shape/areaL; G4-MEA-7. W 5-9 | 8-14 | 10-20, notch 2 to W−2. Answer `big;corner;L`. id = sides.

### 93. Hidden Sides Hike · `rectilinear-perimeter-trace`
- **Scene:** an L or stepped park path; some sides show ?.
- **Friend:** Mètro hikes the edges.
- **Play:** fill each ?, then type the walk.
- **Right / Wrong:** right, the picnic. Wrong, the matching sides slide together to compare.
- **Harder / 10:** L | U (notch in one edge) | stairs.
- **Build:** shape/rectilinear; G4-MEA-8. W 6-12, H 5-10. Note U shape perimeter = 2(W+H) + 2×depth. Answer `s1,s2;P`. id = shape+sides.

### 94. Method Cards · `syllabus-g4-uses-perimeter-and-missing-sides`
- **Scene:** a rectangle with one side ? and shuffled step cards.
- **Friend:** Mètro pegs cards on a line.
- **Play:** order 2 or 3 cards, then type the side.
- **Right / Wrong:** right, the plank drops in. Wrong, the steps run with their numbers and the result misses.
- **Harder / 10:** T2 two methods (halve then subtract; double, subtract, halve), a wrong card | T3 area as well.
- **Build:** shape/perimMissing; G4-MEA-9 (also G3-MEA-9). Sides 2-9 | 4-14 | 6-20. Accept every correct method order. Answer `c1,c2;side`. id = sides+cards.

### 95. Rectangle Suspects · `missing-side-detective`
- **Scene:** a line-up of drawn rectangles, only one side labelled on each; clue cards.
- **Friend:** Mètro has a magnifier.
- **Play:** tap the suspect that fits area and/or perimeter.
- **Right / Wrong:** right, caught. Wrong, its area and perimeter are shown against the clues.
- **Harder / 10:** one clue | the other | both, with suspects sharing one.
- **Build:** shape/areaMissing; G4-MEA-9. Sides 2-12, drawings not to scale; 4 suspects, exactly one fits. Answer = suspect id. id = clues+suspects.

### 96. Squares Shuffle · `same-area-different-fence`
- **Scene:** a fixed pile of square tiles and a fence order.
- **Friend:** Mètro lays fence round each try.
- **Play:** set the row length (−/+) to rearrange; choose the rectangle whose fence matches the order.
- **Right / Wrong:** right, animals move in. Wrong, its fence is counted.
- **Harder / 10:** "fence of 20" | "longest fence" | "shortest fence".
- **Build:** shape/areaPerim; G4-MEA-10. A in 12, 16, 18, 20, 24, 30, 36, 40, 48. Fence hidden until Check. Answer = `w×h` smaller side first. id = A+order.

### 97. Cheapest Fence · `fence-budget-puzzle`
- **Scene:** three same-area gardens and a price per metre.
- **Friend:** Mètro counts coins.
- **Play:** type each fence length, tap the cheapest; T3 type its cost.
- **Right / Wrong:** right, fence is bought. Wrong, fences unroll side by side.
- **Harder / 10:** gardens drawn not to scale; price 2-9 (dollars / euros as F formats).
- **Build:** shape/fenceBudget; G4-MEA-10. A 24, 36, 48, 60. Answer `p1,p2,p3;id;cost`. id = A+gardens+price.

---

## G5: Cargo Warehouse

### 98. Rewind the Converter · `syllabus-g5-converts-metric-units-two-steps`
- **Scene:** a converter showing only its output (2,350 m) and the machines inside as labels.
- **Friend:** Mètro turns it backwards.
- **Play:** type the original amount.
- **Right / Wrong:** right, the belt runs forwards to match. Wrong, forwards run gives another output.
- **Harder / 10:** one step | two steps (mm to m) | decimals with zeros.
- **Build:** convert/ladder; G5-MEA-1. Outputs 5-12,000, up to 3 decimals. Answer = number. id = output+units.

### 99. Decimal Odometer · `decimal-unit-converter`
- **Scene:** a taxi odometer (whole wheel and three decimal wheels) and a road sign "2 km 350 m".
- **Friend:** Mètro drives.
- **Play:** spin each wheel with −/+.
- **Right / Wrong:** right, taxi leaves. Wrong, the shown km is split back into km and m.
- **Harder / 10:** 350 m | 50 m, 5 m | kg+g and l+ml on the same wheels.
- **Build:** convert/convert; G5-MEA-1. Whole 0-9 | 0-99, part 1-999. Answer `2.350`; `2.35` accepted. id = parts+unit.

### 100. Two Rung Hop · `unit-ladder-climb`
- **Scene:** a warehouse ladder of units; a climber with an amount.
- **Friend:** Mètro holds the ladder.
- **Play:** set ×/÷ factor at each of two rungs, type the result.
- **Right / Wrong:** right, climber reaches the loft. Wrong, the climber's crate changes size wrongly at that rung.
- **Harder / 10:** down only | up and down | km-m-cm, kg-g-mg.
- **Build:** convert/ladder; G5-MEA-2. Results ≤3 decimals. Answer `/10;/100;2.5`. id = amount+units.

### 101. Announcer's Unit · `which-unit-matchmaker`
- **Scene:** a stadium-style harbour loudspeaker and a measure "2,350 m".
- **Friend:** Mètro has the microphone.
- **Play:** choose the handiest unit, type the converted number.
- **Right / Wrong:** right, crowd cheers. Wrong unit, the number comes out silly (235,000 cm) and Mètro runs out of breath.
- **Harder / 10:** length | mass and capacity | decimals.
- **Build:** convert/unit; G5-MEA-2. The handiest unit gives a value from 1 to under 1,000: exactly one among the three offered. Answer `km;2.35`. id = amount+unit.

### 102. Dial the Rule · `syllabus-g5-knows-imperial-metric-rough-equivalence`
- **Scene:** pairs of measures on two rails and a "times about" dial.
- **Friend:** Mètro turns it with the child.
- **Play:** step the dial (5-6 values) until all pairs line up; T3 apply it to a new one.
- **Right / Wrong:** right, rails click. Wrong, the rails stay crooked for the far pairs.
- **Harder / 10:** inch-cm, foot-cm | mile-km, pound-g | pint-ml, yard-cm and apply.
- **Build:** convert/customary; G5-MEA-3. Rough factors: inch 2.5 cm, foot 30 cm, yard 90 cm, mile 1.6 km, pound 450 g, ounce 30 g, pint 500 ml; shown with "about" (≈). Alignment appears only after Check. Answer `2.5` or `2.5;25`. id = unit+pairs.

### 103. Heavier Parcel · `pound-or-kilo-guess`
- **Scene:** parcels on a delivery cart, one in pounds, one in kilograms.
- **Friend:** Mètro lifts them.
- **Play:** tap the heavier in each of 3 pairs, then Check puts them on balances.
- **Right / Wrong:** right, delivered. Wrong, pounds are turned into "about half a kilo" blocks.
- **Harder / 10:** T3 also miles/km and pints/litres.
- **Build:** convert/customary; G5-MEA-3. 1-20; true ratio at least 1.25 apart (never near a tie). Answer `a,b,a`. id = pairs.

### 104. Milestone Slide · `foot-mile-pint-guess`
- **Scene:** a traveller's sign in feet, miles or pints; a metric line.
- **Friend:** Mètro walks the line.
- **Play:** slide the marker roughly to the value.
- **Right / Wrong:** right if within the window. Wrong, the unit is stacked in metric blocks up to the spot.
- **Harder / 10:** 1 unit multiples | larger | coarser labels.
- **Build:** convert/customary; G5-MEA-3. 2-10 feet (30 cm), 2-30 miles (1.6 km), 2-12 pints (0.5 l); window ±12%, step small enough to hit it. Answer = marker value. id = unit+n.

### 105. Steady Steps · `syllabus-g5-has-reliable-body-ruler`
- **Scene:** a hallway, three walkers' records: spans, strides, hops.
- **Friend:** Mètro counts aloud.
- **Play:** replay three trials each, choose the steadiest body ruler, type the door or hall length from it.
- **Right / Wrong:** right, a plank of that size fits. Wrong, the unsteady counts give three different planks.
- **Harder / 10:** spreads closer; lengths in m with decimals.
- **Build:** convert/pace; G5-MEA-4. Sizes 20 cm, 70 cm, 100 cm; exactly one ruler has spread 0-1, others ≥3; answer = typical count × size. Counts are given, not random at judge time. Answer `stride;4.2`. id = trials.

### 106. Pace It Out · `pace-it-out-estimator`
- **Scene:** a pace ruler, then a hidden dark room the character crosses.
- **Friend:** Mètro holds the lantern.
- **Play:** set the pace length from the ruler, count paces as they walk (replay button), type metres.
- **Right / Wrong:** right, lights on: exact. Wrong, the paces are laid as tiles.
- **Harder / 10:** 50, 60 | 75, 80 | find the pace from 10 paces.
- **Build:** convert/pace; G5-MEA-4. Paces 4-20. No pace counter. Answer `75;9` (cm; metres), judged `paces × cm / 100`. id = cm+paces.

### 107. Shear the Rectangle · `shear-the-rectangle`
- **Scene:** a frame on a grid whose top slides sideways, or is pulled up, or widened.
- **Friend:** Mètro pushes.
- **Play:** predict bigger, smaller or same area, then type the new area.
- **Right / Wrong:** right, the grid confirms. Wrong, the cut triangle moves across to rebuild a rectangle.
- **Harder / 10:** pure shear | shear plus height or base change | no grid.
- **Build:** shape/parallelogram; G5-MEA-5. b 3-12, h 2-9. About half are pure shears (other moves included so "same" is not a habit). Answer `same;24`. id = sides+move.

### 108. Base and Height Hunt · `base-and-height-hunt`
- **Scene:** a tilted plot with base, slant side and dashed lines labelled.
- **Friend:** Mètro stands upright as the height.
- **Play:** tap the two numbers that give the area, type it.
- **Right / Wrong:** right, plot planted. Wrong, a b × s rectangle overlays and spills.
- **Harder / 10:** base on the bottom | rotated | two heights, two bases.
- **Build:** shape/parallelogram; G5-MEA-5. b 3-12, h 2-9, slant h+1 to h+3 (slant always longer). Answer `b,h;A` (order free). id = b+h+s+rotation.

### 109. Triangle Meets Parallelogram · `syllabus-g5-area-triangles-parallelograms`
- **Scene:** two plots, one of each, with base and height.
- **Friend:** Mètro holds the deeds.
- **Play:** type both areas, tap the larger or "same".
- **Right / Wrong:** right, deeds stamped. Wrong, the triangle is doubled into a parallelogram.
- **Harder / 10:** equal areas (triangle base doubled); slant sides labelled too.
- **Build:** shape/triangle; G5-MEA-6. b 2-16 (even for triangle or even height), h 2-9. Answer `T;P;which`. id = sides.

### 110. Half a Rectangle · `half-a-rectangle-triangle`
- **Scene:** a triangular sail and an adjustable frame.
- **Friend:** Mètro holds a corner.
- **Play:** size the frame to the sail (−/+), press cut, type the area.
- **Right / Wrong:** right, sail hoisted. Wrong, frame gaps or the two halves do not match the answer.
- **Harder / 10:** right triangle | apex inside | apex outside-free height given by a dashed line.
- **Build:** shape/triangle; G5-MEA-6. b 4-16 even, h 2-9. Answer `w;h;A`. id = b+h+apex.

### 111. Builder's Blunder · `syllabus-g5-area-perimeter-compound-rectilinear`
- **Scene:** a compound shape and a builder's 4 worked lines.
- **Friend:** Mètro has a red pencil.
- **Play:** tap the wrong line, type its correct number.
- **Right / Wrong:** right, plan approved. Wrong, that line is measured on the shape.
- **Harder / 10:** area | perimeter | both, error carried forward (first wrong line only).
- **Build:** shape/rectilinear; G5-MEA-7. W 6-12, H 5-10. Errors: missed side, added inner line, wrong subtraction. Answer `line;value`. id = shape+error.

### 112. Garden Shopping List · `l-shape-garden-planner`
- **Scene:** an L garden with two sides missing; fence and turf sliders.
- **Friend:** Mètro pushes the barrow.
- **Play:** fill the sides, set metres of fence and m² of turf (−/+, ±10).
- **Right / Wrong:** right, garden blooms. Wrong, fence falls short or turf leaves mud.
- **Harder / 10:** bigger sides; T3 a gate to leave out.
- **Build:** shape/areaL; G5-MEA-7. W 5-12, H 4-10, notch 2 to side−2; gate 1-2 m. Answer `s1,s2;fence;turf`. id = sides+gate.

### 113. Notch the Plot · `same-area-different-perimeter`
- **Scene:** a rectangular plot and a cut to be made.
- **Friend:** Mètro holds the saw.
- **Play:** say for area and for fence: up, down, same.
- **Right / Wrong:** right, saw cuts and confirms. Wrong, the fence pieces are slid out and compared.
- **Harder / 10:** four kinds of change: corner notch (area down, fence same), bite in the middle of a side (down, up), strip off an end (down, down), bump added (up, up).
- **Build:** shape/areaPerim; G5-MEA-7. W 6-12, H 5-10, cut 1-4. Answer `down;same`. id = shape+change.

### 114. Missing Edge Box · `syllabus-g5-calculates-volume-cuboid`
- **Scene:** a crate with two edges known and a volume plate.
- **Friend:** Mètro stretches the third edge.
- **Play:** stretch (−/+), type the edge.
- **Right / Wrong:** right, crate filled. Wrong, layers leave space or overflow.
- **Harder / 10:** small | edges to 12 | base area given instead of two edges.
- **Build:** shape/volume; G5-MEA-8. 2-8, 2-6, 2-12. No volume readout while stretching. Answer = edge. id = V+edges.

### 115. Stack the Cubes · `stack-the-unit-cubes`
- **Scene:** a see-through box and cubes.
- **Friend:** Mètro passes rows.
- **Play:** add rows then layers (buttons), type cubes per layer and volume.
- **Right / Wrong:** right, lid on. Wrong, layers lift apart and count.
- **Harder / 10:** fill all | only the first layer may be filled | only three edge rows shown.
- **Build:** shape/volume; G5-MEA-8. a 2-8, b 2-6, c 2-5. No cube counter. Answer `layer;V`. id = edges.

### 116. Compound Box Builder · `compound-box-builder`
- **Scene:** two adjustable boxes joining side by side; an order plate.
- **Friend:** Mètro welds.
- **Play:** set the edges of both, weld, Check.
- **Right / Wrong:** right, order ships. Wrong, unit cubes spill or gaps show.
- **Harder / 10:** one box fixed | both free with shared depth and height | L-shaped stack to read (type volume).
- **Build:** shape/compound; G5-MEA-8. a, d 2-6, b 2-5, c 2-4. Any pair with the target volume. Answer `a,b,c;d,e,f`. id = target+fixed.

### 117. Fill the Tank · `fill-the-tank-capacity`
- **Scene:** a glass tank with sides in cm and a tap set in ml.
- **Friend:** Mètro is the tap keeper.
- **Play:** set the millilitres (pad), open the tap.
- **Right / Wrong:** right, a fish swims in. Wrong, overflow or low water.
- **Harder / 10:** cm edges | answer asked in litres | partly filled to a height.
- **Build:** shape/mlcm3; G5-MEA-9. Edges 5-40 cm (volume ≤20,000). Answer = ml (or l `2.4`). id = edges+task.

### 118. Dunk the Block · `syllabus-g5-relates-millilitres-cubic-centimetres`
- **Scene:** a marked jug with water and a block with a cm³ label.
- **Friend:** Mètro holds the block on a string.
- **Play:** move the level line to the prediction, then dunk.
- **Right / Wrong:** right, level kisses the line. Wrong, the gap is shown in ml.
- **Harder / 10:** block in cm³ | block given by edges | find the block from two levels.
- **Build:** shape/mlcm3; G5-MEA-9. Water 100-800 ml step 50, block 20-300 cm³ on a 10 ml scale. Answer = ml (T3 cm³). id = water+block.

---

## G6: Lighthouse Works

### 119. String Around It · `string-around-it`
- **Scene:** a round tin, part labels and a string.
- **Friend:** Mètro wraps himself round it.
- **Play:** tag radius, diameter, circumference; wrap, lay the string along the diameter, tap "about how many".
- **Right / Wrong:** right, tin shelved. Wrong, the part is traced or the diameters are laid end to end.
- **Harder / 10:** 3 tags | chord decoy | several circles of other sizes, "how many diameters" and name from a definition.
- **Build:** circle/parts; G6-MEA-1. Answer `r,d,c;3` ("about 3 and a bit" button). id = tag layout+size+task.

### 120. Wheel Roll · `wheel-roll-pi`
- **Scene:** a painted wheel on a measuring track with a flag.
- **Friend:** Mètro pushes the wheel.
- **Play:** place the flag where the mark lands after one turn, then roll.
- **Right / Wrong:** right, paint dot lands on the flag. Wrong, three diameters and a bit are laid along the track.
- **Harder / 10:** whole diameters | radius given | two turns.
- **Build:** circle/pi; G6-MEA-1. d 2, 3, 4, 5, 10, 20, 50; turns 1-3; window ±2%, track step fine enough. Judged 3.14 × d × turns. Answer = cm. id = d+turns+given.

### 121. Round and Check · `circumference-estimate-check`
- **Scene:** a life ring with its diameter marked.
- **Friend:** Mètro holds the measuring string.
- **Play:** tap the quick estimate (×3), then type with 3.14; string unrolls.
- **Right / Wrong:** right, string matches. Wrong, it is short or long on the ring.
- **Harder / 10:** diameter | radius | find diameter from the round.
- **Build:** circle/circumference; G6-MEA-2. r 1-12. Answer `est;value`, value within 0.01. id = r+given.

### 122. Fence the Pond · `fence-the-circle`
- **Scene:** a round pond, panels of a given length.
- **Friend:** Mètro is the fencer.
- **Play:** choose the number of panels (−/+), build.
- **Right / Wrong:** right, ducks safe. Wrong, a gap for ducks or a pile of spare panels.
- **Harder / 10:** radius or diameter | panel 0.5, 2, 3 m | cost of panels.
- **Build:** circle/circumference; G6-MEA-2. r 2-15 m; n = ceil(3.14 × 2r / p), values where the quotient is within 0.02 of a whole are skipped. Answer = n (T3 `n;cost`). id = r+p.

### 123. Cut and Unroll · `circle-cut-and-unroll`
- **Scene:** a round sail cut into sectors that interlock into a bumpy rectangle.
- **Friend:** Mètro slides the sectors.
- **Play:** cut (8, 16, 32), then pick width (r, half round, full round) and height (r, d), type the area.
- **Right / Wrong:** right, patch sewn. Wrong, the chosen rectangle overlays and misfits.
- **Harder / 10:** labelled picture | r given | d given.
- **Build:** circle/area; G6-MEA-3. r 1-10, d even. Answer `half;r;A`. id = r+given+sectors.

### 124. Radius or Diameter Hunt · `radius-or-diameter-hunt`
- **Scene:** a harbour map with circles marked by radius or diameter; area stamps.
- **Friend:** Mètro inks stamps.
- **Play:** tap a stamp, tap its circle (3 circles, 6 stamps).
- **Right / Wrong:** right, map sealed. Wrong, the used radius is drawn on the circle.
- **Harder / 10:** stamps as "3.14 × 5 × 5" | as values | with 2πr decoys.
- **Build:** circle/rVsD; G6-MEA-3. r 2-10. Answer = stamp per circle. id = circles+marks.

### 125. Pizza or Two · `pizza-or-two`
- **Scene:** one big pizza and two small ones on a two-pan scale held level by a peg.
- **Friend:** Mètro is the cook.
- **Play:** say which side has more, then type both areas in T2-T3, pull the peg.
- **Right / Wrong:** right, scale tips as said. Wrong, pizzas overlay on a grid.
- **Harder / 10:** clear | close (D 14 against two of 10) | areas needed.
- **Build:** circle/compare; G6-MEA-4. D 10-30, d 6-20; pairs with D² vs 2d² at least 4% apart, both winners equally often. No "same" button (never true with whole sizes). Answer `one` or `two;A1;A2`. id = D+d.

### 126. Grow the Rug · `which-circle-bigger`
- **Scene:** a round rug and a floor with faint rings.
- **Friend:** Mètro drags the fringe.
- **Play:** set the new radius (−/+) so the rug covers the asked number of times the area.
- **Right / Wrong:** right, rug laid. Wrong, copies of the old rug fill the new one and leave extra or gap.
- **Harder / 10:** 4 times | 9 times, a quarter | "about twice": pick the closest of 3 rugs.
- **Build:** circle/compare; G6-MEA-4. r 1-10; factors 4, 9, 16, 1/4; T3 options r×1.4, r×2, r×1.1. Exact doubling is impossible with whole or simple radii (factor √2). No area readout. Answer = radius. id = r+factor.

### 127. Layer Counter · `layer-counter`
- **Scene:** a layer card (base area) and a height ruler up a lighthouse shaft.
- **Friend:** Mètro carries layers.
- **Play:** add layers one tap each to the top, type the volume (no running total).
- **Right / Wrong:** right, lamp lit. Wrong, layers flash with their values adding.
- **Harder / 10:** base 4-12 | 12-36 | find the height from the volume.
- **Build:** shape/layers; G6-MEA-5. a, b 2-6, h 2-12. Answer = V (or h). id = base+h+task.

### 128. Pull-Out Prism · `prism-stack`
- **Scene:** a flat cross-section (rectangle, L, triangle, hexagon) with its area; a pull handle.
- **Friend:** Mètro pulls.
- **Play:** stretch to the ordered length, type the volume.
- **Right / Wrong:** right, beam installed. Wrong, slices count off.
- **Harder / 10:** area given | work out the face area | decimal length (2.5).
- **Build:** shape/layers; G6-MEA-5. Area 4-36 cm², length 2-12. Answer = V. id = face+length.

### 129. Prism or Not · `prism-or-not-sort`
- **Scene:** solids on a workbench with a slicing wire.
- **Friend:** Mètro slices.
- **Play:** slice each at two heights (button), sort, then name the slice shape for prisms.
- **Right / Wrong:** right, crates sealed. Wrong, the two slices are laid on each other.
- **Harder / 10:** 3 | 4 | 5 solids, tilted prisms, pentagonal and hexagonal.
- **Build:** shape/prismSort; G6-MEA-5. Rule on screen: "a prism has the same flat shape with straight sides all the way along". Cube, cuboid, triangular, pentagonal, hexagonal prisms yes; cone, pyramid, sphere, cylinder (round face), frustum no. Answer sorter string plus `;shape` per prism. id = solid set+orientations.

### 130. Slice the Prism · `slice-the-prism`
- **Scene:** a box of cheese with a wire.
- **Friend:** Mètro is the cheese seller.
- **Play:** choose a diagonal cut (of 3 faces), type one half's volume.
- **Right / Wrong:** right, half is wrapped. Wrong, the two halves stack back into the box against the answer doubled.
- **Harder / 10:** box first | prism only | find a missing edge.
- **Build:** shape/triPrism; G6-MEA-6. b 4-12 even, h 2-8, L 3-10. Any diagonal gives half. Answer = V. id = edges+task.

### 131. Tent Volume · `tent-volume`
- **Scene:** a camp tent with triangle front and length; campers needing m³ each.
- **Friend:** Mètro pitches it.
- **Play:** type the air volume, then set how many can sleep.
- **Right / Wrong:** right, campers snore. Wrong, a camper's feet stick out or the air blocks do not fit.
- **Harder / 10:** volume only | with campers | slant edge labelled as a trap.
- **Build:** shape/triPrism; G6-MEA-6. b 2-4 m, h 2-3 m, L 2-8 m; need 2 or 3 m³, campers = floor(V / need). Answer `V;n`. id = sizes+need.

### 132. Can or Box · `can-or-box`
- **Scene:** a can packed snugly in a square box, corners highlighted.
- **Friend:** Mètro is the packer.
- **Play:** type the box volume, the can volume, and the space in the corners.
- **Right / Wrong:** right, packed with straw. Wrong, straw overflows or corners stay bare.
- **Harder / 10:** box given | all three | a different can and box where the can may hold more.
- **Build:** shape/cylinder; G6-MEA-7. r 1, 2, 3, 5, 10; h 2-12; box = 4r²h, can = 3.14r²h (the snug box always holds more, so that is never the question in T1-T2). Answer `box;can;gap`. id = r+h+variant.

### 133. Fill the Coin Tube · `stack-of-coins`
- **Scene:** a big token with radius and thickness, a tube with a volume plate.
- **Friend:** Mètro drops tokens.
- **Play:** type one token's volume, set how many fit, drop.
- **Right / Wrong:** right, tube capped. Wrong, tokens spill or a space is left.
- **Harder / 10:** volume only | count | find the stack height.
- **Build:** shape/cylinder; G6-MEA-7. r 1, 2, 5; t 1, 2; n 3-20; tube = n × 3.14r²t exactly. Answer `v;n`. id = r+t+n.

### 134. Speed Triangle Sort · `dst-triangle-sort`
- **Scene:** ferry journey clue cards and a distance / speed / time triangle.
- **Friend:** Mètro is the harbour master.
- **Play:** place the two quantities in corners, mark the unknown "?", pick ÷ or ×.
- **Right / Wrong:** right, ferry sails. Wrong, the journey is run with that sum and misses the dock.
- **Harder / 10:** units help | mixed wording | distractor number (departure gate).
- **Build:** rate/dst; G6-MEA-8. s 3-60 km/h, t 2-6 h. Answer `d,s,t` slots with `?` and the operation. id = journey+unknown.

### 135. Sprinter vs Cyclist · `sprinter-vs-cyclist`
- **Scene:** a quay race with each racer's distance and time.
- **Friend:** Mètro holds the stopwatch.
- **Play:** type both speeds, tap the faster onto the podium (or tie).
- **Right / Wrong:** right, medal. Wrong, both run one unit of time and the distances show.
- **Harder / 10:** same time | different times | m/s with decimals, a tie.
- **Build:** rate/speed; G6-MEA-8. Sprinter 5-10 m/s, cyclist 6-15 m/s, times 4-20 s. Answer `v1;v2;who`. id = d+t pairs.

### 136. Speed Camera Dial · `speed-converter-race`
- **Scene:** a runner passing with m/s; a roadside dial in km/h.
- **Friend:** Mètro is the camera.
- **Play:** set the dial (±1, ±10).
- **Right / Wrong:** right, flash. Wrong, both travel for one hour side by side.
- **Harder / 10:** m/s to km/h | km/h to m/s | half values (7.5 m/s).
- **Build:** convert/speedConv; G6-MEA-9. 2.5-30 m/s ↔ 9-108 km/h (×3.6, one decimal). No converted readout. Answer = number. id = value+direction.

### 137. Unit Chain Puzzle · `unit-chain-puzzle`
- **Scene:** fraction tiles like links of an anchor chain; a metal block.
- **Friend:** Mètro forges the chain.
- **Play:** order tiles so units cancel (cancelled units are struck after Check), type the result.
- **Right / Wrong:** right, anchor drops. Wrong, the leftover unit hangs loose.
- **Harder / 10:** density × volume | mass ÷ density | three tiles (km/h to m/min).
- **Build:** convert/density; G6-MEA-9. d 2, 3, 5, 8, 9 g/cm³; V 4-20; T3 speed chain 6-60 km/h. Accept any order with units cancelling. Answer `t1,t2;value`. id = numbers+target.

---

## Check

### Maths errors fixed

| Game | Problem | Fix applied |
|---|---|---|
| baseline-direct-comparison | the code chose the "correct" object at random (`rng() < 0.5`): a feather could be heavier than an elephant | fixed true order per list |
| ribbon-cut-puzzle | plan example (45 cm, 18 cm longer) gives 31.5 cm | total and difference share parity |
| which-circle-bigger | "exactly double the area" needs radius × √2, unreachable | 4, 9, 16 times or a quarter; T3 closest to double; renamed Grow the Rug |
| pizza-or-two, circle compare | "same" offered but never true | button removed |
| can-or-box | snug box always holds more than the can | ask the volumes and the corner space |
| prism-or-not-sort | plan sorts by "constant cross-section", which would include the cylinder; engine says not a prism | prism rule stated on screen with straight sides |
| guess-the-clips | engine judged the estimate itself | only the laid row and count are judged |

### Guessable games fixed

| Game | Problem | Fix applied |
|---|---|---|
| syllabus-g1-compares-capacities | "same water poured" is always "the same" | Mètro sometimes spills or adds |
| shear-the-rectangle | area always unchanged | other moves mixed in, number also asked |
| same-area-different-perimeter | corner notch always "area down, fence same" | four kinds of change |
| syllabus-g2-estimates, which-holds-more, cm-or-m-pick, pound-or-kilo-guess, true/false stamps | one two-way choice | 3 guesses, or 3 or 4 items per question |
| layer-counter, stack-the-unit-cubes, fill and stretch games | running total solved the task | readouts removed |

### Narrow sources widened (to reach 10 different questions)
Benchmark estimates (8 objects in the engine), customary facts (5), sensible units (10), tools (5), bigunit lengths, linking facts (5): pools given in the Build lines.

### Too alike (kept, but made to differ)
- `syllabus-g2-*` against their pair games: each has its own action above.
- `ruler-snap-measure`, `measure-the-trail`, `ruler-as-number-line`, `syllabus-g2-lengths-...`: slide object, pull tape, plant flags, read off-zero.
- `array-to-area`, `square-metres-floor-plan`, `area-formula-tiles`, `syllabus-g4-calculates-area`: build, choose carpet, justify rule, infer from edges.
- `fill-the-tank-capacity` and `syllabus-g5-relates-...`: fill a tank from its edges; predict a rise.

### Age fit
- K: every game is spoken and pictured; `baseline-direct-comparison` overlaps `balance-play`, `line-up-the-ends` and `pour-and-see` and could be retired (owner point).
- K and G1 have the richest existing scenes: port them, do not redesign. Multi-part K rounds times 10 may be long: watch in playtest (keep 10 by owner rule).

### Catalogue / competency points (report only, nothing changed)
- `baseline-direct-comparison`: no `grade` in activity.json, tiers `["P",1]`, competency `math.measurement.baseline-comparison`, no catalogue row. Needs grade K and a row (proposed: K-MEA-2, role reuse).
- `l-shape-split`, `tile-the-floor`: competency is knows-metric-unit-relationships, they are compound-area games.
- `base-and-height-hunt`, `shear-the-rectangle`: competency converts-metric-units-two-steps, they are parallelogram area. `sprinter-vs-cyclist`, `dst-triangle-sort`, `speed-converter-race`, `unit-chain-puzzle` use it too (no speed competency).
- `measure-order-lineup`, `which-holds-more`: competency is the metric-links one, not compare measures.
- `circumference-estimate-check`, `fence-the-circle`, `string-around-it`, `wheel-roll-pi` carry a geometry competency; `circle-cut-and-unroll`, `radius-or-diameter-hunt`, `pizza-or-two`, `which-circle-bigger` use triangles-parallelograms.
- Five `syllabus-g4-*` activities are grade G4 with `land: "G3"` in index.ts; the grade in activity.json counts.
