# Wayfinder Reach: scene designs for the 84 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md), with a **Build** line per game. Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Wayfinder Reach is an open sea of small islands, charts and robot routes. Bousso the compass dragon knows the way, but needs you to say it or draw it.

| Grade | Place | Where Bousso is | How the island grows |
|---|---|---|---|
| K | Teddy Cove | on the beach beside the toy hut | toys, a shelf, stepping stones, a little robot |
| G1 | Harbour Walk | on the jetty | a straight boardwalk, a turning beacon, a room plan |
| G2 | Grid Isles | at the chart table | lettered grid islands, ship wheels, mazes |
| G3 | Compass Point | at the foot of the lighthouse | compass rose, ship's routes, first coordinates |
| G4 | Mirror Lagoon | in a rowing boat | polygons, slides, mirror water, eight winds |
| G5 | Four-Quarter Reef | in the chart room | four quadrants, scales, plans, spins |
| G6 | The Chartmaker's Tower | at the great drawing desk | enlargements from a centre, k and k times k |

All grades K to G6 have activities. Bousso is the only friend on the island. Teddy, the duck and the robots are objects in the games, not friends.

## Shared by all games

- **Screen (390x700):** goal card with Bousso's request and a speaker button at the top, one chart board in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; arrows nudge a marker; dials have minus and plus. Dragging is optional. `answer()` is non-null as soon as anything is chosen or moved.
- **Bousso:** asks, stays off the board, never hints by pointing.
- **Right:** the route lights up dot by dot and Bousso arrives. **Wrong:** the child's own answer is replayed so the wrong turn, square or point is visible, then they try again.
- **No live readout of the judged quantity.** No "distance to go", no end-point preview of a program, no ghost image of the mirrored shape before Check.
- **Rounds:** 10 per game, all different, 3 tries, no time limit. Chance never decides right or wrong. A thing that flies or spins is decoration only.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **K rule:** playable without reading: every instruction has a speaker button, every card carries a picture; tier 1 shows the action once.
- **Asymmetric shapes only** wherever a slide, flip, turn or enlargement is judged, so that only one move fits.
- **Frame:** `worlds/wayfinder-reach/` does not exist yet; see the implementation notes of spec 113.

### Grid and coordinate conventions

- Grid references: letter = column from the left, number = row **counted from the bottom** (the old engine counted from the top). Written `B3` in both languages.
- Coordinates: across first, then up. Shown `(3, 5)` in English and `(3 ; 5)` in French; negatives use `−`. Answer strings are language-neutral: `3,5` and `-2,4`; point lists `1,2;4,2;4,5`.
- Planes with more than 6 lines: tap a point, then fine-tune with four nudge arrows, then "Place" (targets would otherwise be too small).
- Compass: judged codes `N NE E SE S SW W NW`; French letters are N, NE, E, SE, S, SO, O, NO.
- Turns: clockwise is "sens des aiguilles d'une montre". Robot "left/right" is always the robot's own, seen from its nose, which is drawn.
- Numbers: French decimal comma (`2,5 m`, `× 0,5`), `%` not used here. Answer strings use a point.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3 (T1 | T2 | T3). Rounds 1 to 3 use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number, position and variant of the question. The shell re-rolls a repeated id, so each game needs far more than 10 possible ids per tier.
- **Programs and routes are judged by running them**, never by string equality: every program that reaches the goal without leaving the board or hitting a rock is accepted, unless the game says "fewest".
- "Engine" is the old generator family/kind in `shared/world-games/wayfinder.ts` (and its per-game files for the K games): a source of ranges and rules only. `index.ts` is deleted.

## Keepsakes: one map pin per skill

| Skill | Pin | Skill | Pin |
|---|---|---|---|
| K-POS-1 in, on, under, next to | Shell | G3-POS-1 four compass points | Lighthouse |
| K-POS-2 position words | Starfish | G3-POS-2 turns | Capstan |
| K-POS-3 copy an arrangement | Bucket | G3-POS-3 grid references | Palm |
| K-POS-4 movement words | Seal | G3-POS-4 describe a route | Rope |
| K-POS-5 follow a route | Footprint | G3-POS-5 read coordinates | Frog |
| K-POS-6 give a route | Flag | G3-POS-6 plot points | Chest |
| G1-POS-1 left and right | Mitten | G4-POS-1 first quadrant | Tent |
| G1-POS-2 forward and back | Plank | G4-POS-2 polygons | Kite |
| G1-POS-3 turns | Beacon | G4-POS-3 eight points | Wind rose |
| G1-POS-4 floor robot | Cog | G4-POS-4 degrees | Ship's wheel |
| G1-POS-5 room plan | Key | G4-POS-5 translation | Sledge |
| G2-POS-1 quarter, half | Sundial | G4-POS-6 reflect a point | Mirror |
| G2-POS-2 clockwise | Spinner | G4-POS-7 reflect a shape | Butterfly |
| G2-POS-3 read a reference | Magnifier | G5-POS-1 coordinates in use | Signpost |
| G2-POS-4 place on a grid | Anchor | G5-POS-2 four quadrants | Submarine |
| G2-POS-5 moves to a target | Arrow | G5-POS-3 complete shapes | Sail |
| G2-POS-6 turns and fixing | Spanner | G5-POS-4 map scale | Ruler |
| G5-POS-5 plans | Blueprint | G5-POS-6 translation | Toboggan |
| G5-POS-7 reflection | Lagoon | G5-POS-8 rotation | Whirlpool |
| G6-POS-1 whole factor | Telescope | G6-POS-2 fraction factor | Seahorse |
| G6-POS-3 k and k squared | Tile | | |

`baseline-positional-language` has no catalogue skill: Shell pin.

---

## K: Teddy Cove

### 1. Toy Spotter · `find-the-toy`
- **Scene:** a beach-hut room with 2 or 3 pieces of furniture and look-alike toys in, on, under and next to them.
- **Friend:** Bousso says where the toy is.
- **Play:** hear the clue, tap the toy. T3 gives two clues for two kinds of toy.
- **Right / Wrong:** right, the toy waves. Wrong, the tapped toy's own place is spoken and the clue repeats.
- **Harder / 10:** T1 2 pieces, 3 place words | T2 3 pieces, 4 words | T3 two clues.
- **Build:** toyroom (keep its rules: the clue's word and furniture each appear at least twice); K-POS-1. Furniture box, basket, wagon (in, next; wagon also under), table, chair, bed (on, under, next). Answer: toy position keys `thing-rel`, sorted, comma-joined. id = furniture+places+clue.

### 2. Ball Drop · `preschool-where-is-the-ball`
- **Scene:** crate, basket, table and shelf, each with three empty spots.
- **Friend:** "Put the ball under the table."
- **Play:** tap the ball, tap a spot.
- **Right / Wrong:** right, the ball settles and bounces once. Wrong, the spot is named, the ball rolls back, the sentence repeats.
- **Harder / 10:** T1 2 pieces | T2 3 | T3 4 with a red (dot) and a blue (square) ball and two sentences.
- **Build:** balldrop; K-POS-1. Table and shelf: on, under, next; crate and basket: in, under, next. Answer: `thing-rel` or `redSpot+blueSpot`. id = furniture+goals.

### 3. Word Baskets · `teddy-room-tidy`
- **Scene:** Teddy's room with toys in places, four picture baskets (in, on, under, next to, each a small diagram).
- **Friend:** Bousso sorts the tags with you.
- **Play:** tap a toy tag (it says the toy), tap a basket.
- **Right / Wrong:** right, baskets close. Wrong, the misplaced toy glows where it really is.
- **Harder / 10:** T1 3 toys | T2 4, one word twice | T3 5, all words, wagon with one toy in and one under.
- **Build:** wordbaskets; K-POS-1. Toys duck, ball, robot, car, teddy, drum. Answer: sorter string `toy:rel,...`. id = toys+places.

### 4. Stage Swap · `behind-or-in-front`
- **Scene:** a small stage seen from the front, scenery (tree, house, box), a little photo above.
- **Friend:** Bousso holds the photo and reads the clue.
- **Play:** "nearer" and "farther back" buttons move the chosen toy through the layers.
- **Right / Wrong:** right, the curtain falls and rises. Wrong, a side view shows the order you made beside the order asked.
- **Harder / 10:** T1 one toy, one scenery | T2 one toy, two (between) | T3 two toys that must also be ordered.
- **Build:** stageswap; K-POS-2. Toys teddy, cat, duck, car, ball. Answer: front-to-back list `teddy,tree,cat,house`. id = scenery order+toys+target.

### 5. Whisper the Clue · `hide-the-teddy`
- **Scene:** Teddy visibly hidden near one of 3 landmarks; two rows of picture tiles.
- **Friend:** a seeker puppet (Bousso holds it) waits for your clue.
- **Play:** tap a position tile (in front, behind, between, next to, above, below), tap one landmark (two for between).
- **Right / Wrong:** right, the puppet walks there and finds Teddy. Wrong, the puppet walks where your clue says and finds nothing.
- **Harder / 10:** T1 above, below, next to | T2 adds in front, behind | T3 adds between, two same-looking landmarks told apart by a mark.
- **Build:** new scene (old place/where only picks a word); K-POS-2. Landmarks tree, rock, box, hut, boat. Answer: `rel:a` or `between:a+b` (order free). Accept every true clue (for example "between" and "next to" both true when drawn so: draw scenes so only one is true, and accept "next to" for either neighbour when true). id = landmarks+Teddy place.

### 6. Copy the Shelf · `copy-my-layout`
- **Scene:** a model shelf with coloured, shaped blocks and an empty shelf.
- **Friend:** Bousso keeps the model steady.
- **Play:** tap a block in the tray, tap a slot; tap a filled slot to empty it.
- **Right / Wrong:** right, both shelves shine. Wrong, the slots that differ flash on both.
- **Harder / 10:** T1 2x3, 3 blocks | T2 3x3, 4 | T3 3x4, 6.
- **Build:** copyshelf; K-POS-3. Block ids r,b,y,g,p (each a shape); at least one stacked and one side-by-side pair. Answer: rows joined by `/` (`r.b/y..`). id = model.

### 7. Tower Twin · `preschool-copy-build`
- **Scene:** a block tower on the left, an empty base on the right.
- **Friend:** Bousso guards the block bin.
- **Play:** tap a block to stack it, "take off" removes the top one.
- **Right / Wrong:** right, the twins bow. Wrong, both towers are counted level by level up to the first difference.
- **Harder / 10:** T1 3 blocks, matching bin | T2 4, one repeated, spare kind | T3 two towers, 6 blocks.
- **Build:** towercopy; K-POS-3. No palindrome tower, no equal neighbours. Answer: bottom-up, towers joined by `/` (`rby/gr`). id = model.

### 8. Move Match · `move-like-me`
- **Scene:** a seal beside a rock in the water.
- **Friend:** Bousso watches from the shore.
- **Play:** "swim again" replays; tap one "which way" card (up, down, forwards, backwards) and one "rock" card (towards, away), each with an arrow picture that follows the seal's nose.
- **Right / Wrong:** right, the seal claps. Wrong, the seal shows the swim the chosen words describe, then the real one.
- **Harder / 10:** T1 two shelves, dotted trail | T2 all six on one shelf, short swim | T3 two swims, name the first or the second.
- **Build:** sealswim; K-POS-4. Answer: `way,rock` in that order. id = rock side+legs+asked leg.

### 9. Beacon Walk · `preschool-robot-says`
- **Scene:** a shore strip with a lighthouse at one end, a boat at the other and a little explorer between.
- **Friend:** Bousso calls "walk two steps towards the lighthouse" (or "away from").
- **Play:** tap the left or right step buttons to walk the explorer; then Check.
- **Right / Wrong:** right, the lamp turns. Wrong, the steps replay with their direction and count.
- **Harder / 10:** T1 1-3 steps, "towards" mostly | T2 towards and away, boat as second target | T3 two calls in a row.
- **Build:** replaces place/move (wrong action for "towards/away"); K-POS-4. 7 places; steps 1-3; start chosen so the walk stays on. Answer: final place 0-6. id = start+targets+calls.

### 10. Dance Maker · `robot-dance-moves`
- **Scene:** a ghost robot dances on a stage; your robot waits with empty word slots.
- **Friend:** Bousso is the music.
- **Play:** "watch" replays; tap a word card into each slot; "play" runs your dance; then Check.
- **Right / Wrong:** right, both robots dance together. Wrong, both run step by step and stop at the first difference.
- **Harder / 10:** T1 2 steps, footprint | T2 3 steps | T3 4 steps mixing nose words and Teddy words.
- **Build:** dancemaker; K-POS-4. Words up, down, forwards, backwards, towards, away; each slot takes one pair so each step has one true word. Answer: comma list. id = path+facing+Teddy side.

### 11. Stepping Stones · `preschool-routes`
- **Scene:** 5x5 stones over water, a character with a clear nose.
- **Friend:** Bousso calls one step at a time.
- **Play:** tap the next stone to hop, or "turn left" / "turn right"; "next call" reveals the following one (nothing confirms yet).
- **Right / Wrong:** right, the stones light in order. Wrong, the calls are replayed correctly and the walk parts company visibly.
- **Harder / 10:** T1 forward 1-2, one turn, looks up, dots | T2 1-3, any facing | T3 two turns.
- **Build:** teddystones; K-POS-5. Judge the whole call-by-call move list. Answer: `1:F,F;2:L;3:F`. id = start+heading+calls.

### 12. Where Will It Stop? · `robot-grid-moves`
- **Scene:** a 5x5 honey floor, a robot with a nose, a strip of arrow cards shown in full.
- **Friend:** Bousso holds the honey pot.
- **Play:** tap the square where the robot will end; then Check and the robot runs.
- **Right / Wrong:** right, it gets the honey. Wrong, it runs card by card to its real square.
- **Harder / 10:** T1 looks up, one turn, dots per step | T2 looks left, right or down | T3 two turns.
- **Build:** roborun; K-POS-5. Forward 1-3. Answer: square `B3`. id = start+heading+cards.

### 13. Drive the Robot · `tell-the-robot`
- **Scene:** 5x5 garden, robot, Teddy, rocks (T3), a paper note filling with arrows.
- **Friend:** Bousso will hand your note to a second robot.
- **Play:** "forward", "turn left", "turn right", "erase last", "clear"; Check sends the note.
- **Right / Wrong:** right, the second robot hugs Teddy. Wrong, the second robot follows the note and stops where it really ends.
- **Harder / 10:** T1 robot moves at each press | T2 robot waits for the note | T3 rocks force two turns.
- **Build:** notedrive; K-POS-6. Max 16 presses; accept any note that ends on Teddy without bumping (passing over and leaving is wrong). Answer: `F,F,R,F`. id = start+heading+goal+rocks.

### 14. Missing Map Step · `treasure-map-route`
- **Scene:** a treasure map, a row of step cards with one blank, a chest.
- **Friend:** Bousso's friend lost one card.
- **Play:** tap one of five cards (forward 1, 2, 3, turn left, turn right); it slots in; "try walk" is only Check.
- **Right / Wrong:** right, the chest opens. Wrong, the walk runs with your card and misses.
- **Harder / 10:** T1 3 steps, footprints | T2 any facing | T3 5 steps, two turns.
- **Build:** mapgap; K-POS-6. Accept every card that reaches the chest without leaving the map. Answer: card id `f2|left|right`. id = start+heading+route+gap.

### 15. Where Is It? · `baseline-positional-language`
- **Scene:** a tide pool picture: a creature on, under, behind, next to or between drawn things.
- **Friend:** Bousso asks "Where is the star?"
- **Play:** tap one of the position picture cards (spoken on tap, speaker on each).
- **Right / Wrong:** right, the creature wiggles. Wrong, the chosen word is acted out with a ghost creature beside the real one.
- **Harder / 10:** T1 on, under, next to | T2 adds behind | T3 adds between.
- **Build:** own `index.ts` generator; no catalogue skill, no grade (give it variant k). 4 creatures x 4 objects x 5 positions, drawn in SVG (the old text "scene" cannot show "behind"). Answer: `on|under|behind|next-to|between`. id = creature+objects+position.

---

## G1: Harbour Walk

### 16. Simon Says Hands · `left-right-simon`
- **Scene:** an explorer on the jetty seen from behind (same left and right as the child), two big hand buttons.
- **Friend:** Bousso is Simon: a shell badge appears when "Simon says".
- **Play:** tap the named hand when Simon says; tap "stay still" when he does not.
- **Right / Wrong:** right, the hand waves. Wrong, the correct hand is labelled L or R and the badge (or its absence) is circled.
- **Harder / 10:** T1 hands only | T2 hands, feet, ears, knees | T3 the explorer turns to face you (mirrored).
- **Build:** turn/lr; G1-POS-1. A round is 3 commands (at least one without Simon). Body parts 4, sides 2, Simon yes/no. Answer: `L,still,R`. id = command triple+view.

### 17. Left Side, Right Side · `syllabus-g1-left-and-right`
- **Scene:** an explorer facing up the screen on a deck, objects scattered around, a pile each side.
- **Friend:** Bousso packs the two chests.
- **Play:** tap an object, tap the left or right chest.
- **Right / Wrong:** right, lids close. Wrong, a line down the explorer's back splits the deck and the wrong object crosses back.
- **Harder / 10:** T1 4 objects, faces up | T2 6 objects | T3 explorer faces down or sideways.
- **Build:** turn/lr; G1-POS-1. Objects from 10 drawings, never on the centre line. Answer: sorter string `o1:left,o2:right`. id = facing+object positions.

### 18. Tell the Walk · `syllabus-g1-describes-route`
- **Scene:** a numbered-free boardwalk; a sailor walks a few planks forward and back, "watch again" replays.
- **Friend:** Bousso was not looking: tell him the walk.
- **Play:** set the count in each blank: "__ steps forward, then __ steps back" (− and + buttons).
- **Right / Wrong:** right, Bousso repeats the walk. Wrong, Bousso walks your sentence and ends somewhere else.
- **Harder / 10:** T1 two legs, counts 1-4 | T2 1-6, back may come first | T3 three legs.
- **Build:** turn/steps (changed from "where does it end" to the plan's step counts); G1-POS-2. 13 planks, start placed so the walk fits. Answer: `F4,B2`. id = start+legs.

### 19. Walk Home Again · `follow-my-steps`
- **Scene:** a straight trail on the beach; the explorer's walk is replayed with cards F3, B1...; an empty row below.
- **Friend:** Bousso waits at the home flag.
- **Play:** for each return slot, pick forward or back and a count; then Check.
- **Right / Wrong:** right, footprints vanish one by one to the flag. Wrong, the return walk runs and stops short or past.
- **Harder / 10:** T1 one card | T2 two cards | T3 three cards, order reversed matters in the replay.
- **Build:** turn/steps; G1-POS-2. Counts 1-5. Ask: undo card by card, last first (each slot labelled "undo card 2"). Answer: `B2,F1`. id = walk cards.

### 20. Turn the Puppet · `turn-the-puppet`
- **Scene:** a sailor puppet on a round mat with N-free marks at the four quarters (shell, anchor, fish, star).
- **Friend:** Bousso calls "quarter turn right".
- **Play:** "turn left" and "turn right" buttons move one quarter each; then Check.
- **Right / Wrong:** right, the puppet salutes. Wrong, the puppet shows the asked turn sweeping from the start.
- **Harder / 10:** T1 quarter, half | T2 three-quarter, whole | T3 two calls in a row.
- **Build:** turn/face; G1-POS-3 (grade G1, competency G2 turns). Starts 4, turns 1-4 quarters, L/R. Half and whole turns accept either side. Answer: final facing 0-3. id = start+calls.

### 21. Which Program? · `g1-route-robot-grid`
- **Scene:** 4x4 floor, robot with a nose, flag, three block programs.
- **Friend:** Bousso wants the robot at the flag.
- **Play:** first tap the program that reaches the flag, then tap the square where one marked wrong program would end.
- **Right / Wrong:** right, the robot rolls to the flag. Wrong, the chosen program runs.
- **Harder / 10:** T1 forward and turns, 3 blocks | T2 4 blocks | T3 6 blocks with rocks.
- **Build:** route/follow; G1-POS-4. Exactly one of three reaches the flag. Answer: `p2;C3`. id = start+heading+flag+programs.

### 22. Block Course · `floor-robot-obstacle-course`
- **Scene:** robot, rocks, flag, a tray of loose step and turn blocks, a program rail.
- **Friend:** Bousso tips out the tray.
- **Play:** tap tray blocks onto the rail (tap a rail block to return it), then "run" is Check.
- **Right / Wrong:** right, flag waves. Wrong, the robot runs until the first bump or the end and stays there.
- **Harder / 10:** T1 3 blocks, 1 turn | T2 4-5 | T3 6, two turns.
- **Build:** route/write; G1-POS-4. Tray = a solution's blocks shuffled (no extras); accept any order of them that ends on the flag without bumping. Answer: `F,F,R,F`. id = layout+tray.

### 23. Plan Detective · `classroom-plan-hunt`
- **Scene:** a top-down classroom plan with door, window, board, desks, shelf; a few marked empty spots.
- **Friend:** Bousso lost the bin: "it is by the door".
- **Play:** tap the spot, Check.
- **Right / Wrong:** right, the object appears. Wrong, the clue's landmark is ringed and your spot's neighbours are named.
- **Harder / 10:** T1 one clue "by X" | T2 "between X and Y" | T3 two clues ("by the window, next to the shelf").
- **Build:** route/planFind (no grid letters in G1); G1-POS-5. Landmarks 6 on 4x4 plan, 4 candidate spots, exactly one fits. Answer: spot id. id = plan layout+clue+spots.

### 24. Plan Judge · `syllabus-g1-locates-objects-on-a-plan`
- **Scene:** a top-down room plan beside three speech bubbles.
- **Friend:** three friends of Bousso's say where things are; some are wrong.
- **Play:** tap a bubble, tap True (tick) or False (cross).
- **Right / Wrong:** right, baskets shake happily. Wrong, the mis-sorted bubble's thing and landmark are ringed with a line between them.
- **Harder / 10:** T1 "by" | T2 "between", "behind the desk" drawn from above as far side | T3 "left of / right of" from the door.
- **Build:** route/planFind; G1-POS-5. At least one true and one false. Answer: sorter string `b1:true,b2:false,b3:true`. id = plan+bubbles.

---

## G2: Grid Isles

### 25. Turn Match · `syllabus-g2-describes-turns-quarter-half-three-quarter`
- **Scene:** three picture cards of a lighthouse beam: start, sweep arrow (clockwise drawn), end.
- **Friend:** Bousso has lost the labels.
- **Play:** tap a label (quarter, half, three-quarter, whole, with a pie picture), tap a picture.
- **Right / Wrong:** right, beams flash. Wrong, the beam replays counting quarters one by one.
- **Harder / 10:** T1 clockwise, starts up | T2 any start | T3 anticlockwise sweeps too.
- **Build:** turn/face; G2-POS-1 (reused G1-POS-3, G2-POS-2). 3 pictures with different amounts from 1-4 quarters, start 0-3. Answer: sorter string `p1:q1,p2:q3,p3:q2`. id = three (start,amount,way).

### 26. Face the Treasure · `robot-turn-trainer`
- **Scene:** robot on a round island, treasure on one of four sides.
- **Friend:** Bousso asks which turn faces the treasure.
- **Play:** tap a turn button: quarter left, quarter right, half turn. Then Check.
- **Right / Wrong:** right, the robot digs. Wrong, it makes your turn and looks at empty sea.
- **Harder / 10:** T1 robot faces up | T2 any facing | T3 two turns in a row to two treasures.
- **Build:** turn/face; G2-POS-1. facing 4 x target 3 (never ahead); T3 two targets (answer `R,H`). Answer: `L|R|H`. id = facing+targets.

### 27. Clock Hand Flip · `clock-hand-turns`
- **Scene:** a big clock face on the chart table with one hand.
- **Friend:** Bousso calls "quarter turn clockwise from 3".
- **Play:** tap the number where the hand lands (or nudge the hand), Check.
- **Right / Wrong:** right, a chime. Wrong, the hand sweeps the asked turn, ticking three hours per quarter.
- **Harder / 10:** T1 quarter and half from 12, 3, 6, 9 | T2 from any number | T3 anticlockwise too.
- **Build:** turn/clock; G2-POS-1. from 1-12, amounts quarter (3 h), half (6 h). Answer: hour 1-12. id = from+turn+way.

### 28. Spin Sorter · `clockwise-or-not-sort`
- **Scene:** ship wheels drifting slowly, each with a marked handle that turns as shown.
- **Friend:** Bousso's two barrels: clockwise (arrow) and anticlockwise (arrow).
- **Play:** tap a wheel, tap a barrel.
- **Right / Wrong:** right, wheels drop in. Wrong, the wheel replays slowly beside a small clock turning its way.
- **Harder / 10:** T1 4 wheels, full circle arrows | T2 4 wheels as "from 12 to 3" short moves | T3 5 wheels with three-quarter sweeps (12 to 9 clockwise).
- **Build:** turn/cwSort; G2-POS-2. Start 4, amount 1-3 quarters, way 2; reduced motion shows a curved arrow. Both barrels used. Answer: sorter string. id = wheel set.

### 29. Spinner Code · `spinner-turn-code`
- **Scene:** a spinner that turns when "watch" is tapped, with a fixed ghost at the start.
- **Friend:** Bousso writes a code to send to the next island.
- **Play:** pick an amount (quarter, half, three-quarter, whole) and a way, Check.
- **Right / Wrong:** right, the code flies off as a bottle. Wrong, your code spins a second spinner beside the first.
- **Harder / 10:** T1 quarter, half clockwise | T2 adds three-quarter and anticlockwise | T3 two spins, write both.
- **Build:** turn/name; G2-POS-2. Judge the movement watched: three-quarter clockwise is not accepted as quarter anticlockwise. Answer: `q3:acw` (T3 `q1:cw;q2:cw`). id = start+spins.

### 30. Grid Tap · `name-the-cell`
- **Scene:** treasure island under a lettered grid.
- **Friend:** Bousso reads "B4".
- **Play:** tap the cell, Check.
- **Right / Wrong:** right, a chest pops up. Wrong, the column lights, then the row, and your cell's own reference is shown.
- **Harder / 10:** T1 4x4 | T2 5x5 | T3 6x6, two references to dig.
- **Build:** route/gridRef; G2-POS-3. Answer: `B4` (T3 `B4,D1` sorted). id = size+cells.

### 31. Name That Square · `syllabus-g2-describes-grid-position`
- **Scene:** an object glowing on a grid; a row of letter tiles and a row of number tiles.
- **Friend:** Bousso needs the reference for his notebook.
- **Play:** tap a letter and a number; they slot into the card. Check.
- **Right / Wrong:** right, Bousso stamps it. Wrong, a marker is drawn at the reference you built.
- **Harder / 10:** T1 4x4 | T2 5x5, avoid diagonal cells | T3 6x6 with decoy objects, "where is the crab".
- **Build:** route/gridRef; G2-POS-3 (reused G2-POS-4). Answer: `C2`. id = size+object+cell.

### 32. Missing Labels · `treasure-grid-find`
- **Scene:** a sea map with 2-3 chests, notes such as "chest at C2", some edge labels blank.
- **Friend:** a wave washed off the labels.
- **Play:** tap a label tile, tap an edge gap.
- **Right / Wrong:** right, every note turns to a tick. Wrong, the note whose chest does not match is highlighted with what the labels now read.
- **Harder / 10:** T1 2 gaps | T2 4 gaps, one axis each | T3 6 gaps on 6x6, two spare tiles.
- **Build:** route/gridRef; G2-POS-3. Labels keep alphabetical and number order, so judge: every gap filled with the right label. Answer: sorter string `gapC:C,gapR2:2`. id = size+gaps+chests.

### 33. Fleet Placement · `grid-battle-places`
- **Scene:** a calm bay grid; boats, a flag buoy and a whale with order slips.
- **Friend:** Bousso is the harbour master: "flag on D2".
- **Play:** tap a piece, tap a cell.
- **Right / Wrong:** right, anchors drop. Wrong, each misplaced piece shows its current reference beside the asked one.
- **Harder / 10:** T1 2 pieces, 4x4 | T2 3, 5x5 | T3 4 pieces on 6x6 with swapped-pair traps (B3 and C2).
- **Build:** route/gridRef; G2-POS-4. Answer: `flag:D2,boat:A1`. id = orders.

### 34. Map Mix-up · `map-landmark-refs`
- **Scene:** an island map with 4 landmarks and a list of their references, one with letter and number swapped into another square.
- **Friend:** Bousso's list has one mistake.
- **Play:** tap the wrong line, then tap the letter and number that fix it.
- **Right / Wrong:** right, the line rewrites itself. Wrong, a pin drops where your line says, next to the landmark.
- **Harder / 10:** T1 4x4, 3 landmarks | T2 5x5 | T3 6x6, the wrong one is a neighbour column.
- **Build:** route/planFind; G2-POS-4. Answer: `tree;C2`. id = map+wrong line.

### 35. Two Dials Route · `grid-token-route`
- **Scene:** a token and a target on a grid, two dials "right" and "up" with no preview.
- **Friend:** Bousso waits at the target.
- **Play:** set both dials, press "go" (Check).
- **Right / Wrong:** right, the token slides across then up. Wrong, it slides your counts and stops elsewhere.
- **Harder / 10:** T1 4x4, right and up | T2 5x5, "left" dial too | T3 6x6, left or right and up or down.
- **Build:** route/follow; G2-POS-5. Counts 0-5, not both 0. Answer: `R3;U2`. id = start+target.

### 36. Shortest Way · `shortest-route-challenge`
- **Scene:** two move lists from the same start to the same flag, round some rocks.
- **Friend:** Bousso is in a hurry.
- **Play:** dial the number of steps of list A and of list B, then tap the shorter one.
- **Right / Wrong:** right, the shorter route glows. Wrong, both are walked and counted aloud.
- **Harder / 10:** T1 totals to 6 | T2 to 10 | T3 to 14, one list misses the flag and must be rejected even if shorter.
- **Build:** route/shortest; G2-POS-5. Totals differ by 1 or more. Answer: `8;6;B`. id = lists.

### 37. One Big Hop · `syllabus-g2-writes-moves-to-reach-grid-target`
- **Scene:** a token trail of small hops ("right 1, up 2, right 2") on lily-pad islands.
- **Friend:** Bousso can only send one short message.
- **Play:** set "right _" and "up _" (with left/down switches in T3), "send".
- **Right / Wrong:** right, the token flies to the same square. Wrong, it flies your message and lands apart from the trail's end.
- **Harder / 10:** T1 3 hops, right and up only | T2 4 hops | T3 5 hops with left or down that cancel.
- **Build:** route/write; G2-POS-5 (reused G2-POS-6). Hops 1-3, net within a 6x6 board. Answer: `R3;U2` (`R0` allowed). id = hops.

### 38. Route Debug · `route-debug-robot`
- **Scene:** robot, route cards, target; "run" shows the robot missing.
- **Friend:** Bousso wrote one card wrong.
- **Play:** tap the faulty card, choose its replacement, Check.
- **Right / Wrong:** right, the robot arrives. Wrong, the edited route runs and stops where it ends.
- **Harder / 10:** T1 3 cards, wrong count | T2 4 cards, wrong turn side | T3 5-6 cards with rocks.
- **Build:** route/write; G2-POS-6. Cards F1-F3, L, R. Accept any single-card change that reaches the target (several may). Answer: `2:R`. id = layout+cards.

### 39. Junction Turner · `turn-and-move-maze`
- **Scene:** a corridor maze seen from above, a written route "forward 3, turn right, forward 2".
- **Friend:** Bousso drives; you only steer at junctions.
- **Play:** the robot walks to each junction and waits; tap left, right or straight. It never corrects you; Check at the end.
- **Right / Wrong:** right, out into daylight. Wrong, the walked path is drawn over the written one.
- **Harder / 10:** T1 1 turn | T2 2 | T3 3 turns, robot often heading down the screen.
- **Build:** route/follow; G2-POS-6. 7x7 maze built from the route, plus side corridors. Answer: `R,S,L`. id = route+maze seed.

---

## G3: Compass Point

### 40. Compass Cards · `compass-rose-run`
- **Scene:** a map with a compass rose; a character hops, "watch again" replays.
- **Friend:** Bousso files the move.
- **Play:** pick the direction card and the number of squares, Check.
- **Right / Wrong:** right, the card is filed. Wrong, a ghost makes your move.
- **Harder / 10:** T1 N at top, one hop 1-4 | T2 two hops | T3 rose turned so N is not up.
- **Build:** turn/compass; G3-POS-1. 7x7, distance 1-4. Answer: `E3` (T2 `E3,N1`). id = start+moves+rose.

### 41. Face the Compass · `syllabus-g3-uses-compass-directions-quarter-half-turns`
- **Scene:** an explorer on a rock, unlabelled compass spokes around (only N marked).
- **Friend:** Bousso calls "you face east: quarter turn clockwise".
- **Play:** nudge the gaze left or right a quarter at a time (or tap a spoke), Check.
- **Right / Wrong:** right, the explorer sees a ship. Wrong, the asked turn sweeps from the start.
- **Harder / 10:** T1 quarter, clockwise | T2 half, three-quarter, anticlockwise | T3 two turns.
- **Build:** turn/compass; G3-POS-1. 4 starts x 3 amounts x 2 ways. Answer: `N|E|S|W`. id = start+turns.

### 42. Same Way Round? · `syllabus-g3-relates-turns-to-right-angles`
- **Scene:** two robots side by side with two turn lists (two quarter turns / one half turn).
- **Friend:** Bousso asks if they end facing the same way.
- **Play:** turn each robot to where its list leaves it, then tap "same" or "different".
- **Right / Wrong:** right, they wave together. Wrong, both lists run, counting right angles.
- **Harder / 10:** T1 one turn against two | T2 opposite ways | T3 three turns, totals over a full turn.
- **Build:** turn/name; G3-POS-2. Turns 1-4 right angles, cw/acw; about half equal. Answer: `E;W;diff`. id = lists+start.

### 43. Right Angle Stack · `robot-turn-commands`
- **Scene:** a capstan seen from above and quarter wedges with right-angle squares.
- **Friend:** Bousso names a turn to winch the anchor.
- **Play:** plus and minus wedges (each shows a right angle), Check.
- **Right / Wrong:** right, the anchor rises. Wrong, your wedges turn the capstan and it stops short or past.
- **Harder / 10:** T1 quarter, half, full | T2 three-quarter, two halves ("two half turns") | T3 "from north clockwise to west", and sums ("a half and a quarter").
- **Build:** turn/face; G3-POS-2. 1-8 right angles. Answer: the count. id = wording+start.

### 44. Ruler Crossing · `map-square-finder`
- **Scene:** an island map with landmarks, a column band and a row band.
- **Friend:** Bousso gives a reference.
- **Play:** move each band with arrows until they cross at it, then tap the name of the landmark there.
- **Right / Wrong:** right, the landmark lights. Wrong, the bands' own reference is shown beside the asked one.
- **Harder / 10:** T1 5x5 | T2 6x6 | T3 7x7 (A to G), landmarks on swapped cells.
- **Build:** route/gridRef; G3-POS-3. Answer: `C4;well`. id = map+reference.

### 45. Follow the Route · `syllabus-g3-uses-grid-references-and-routes`
- **Scene:** a lettered map with a start square and a written route "north 2, turn right, 3 squares".
- **Friend:** Bousso needs to know where you finish.
- **Play:** walk a marker if you like (arrows), then pick the letter and number of the finishing square.
- **Right / Wrong:** right, a flag is planted. Wrong, the route is walked leg by leg.
- **Harder / 10:** T1 two legs, compass words | T2 "turn right / left" between legs | T3 four legs, landmarks as start.
- **Build:** route/gridRef; G3-POS-3 (reused G3-POS-4). 6x6, legs 1-3, stays on. The walk marker is not judged. Answer: `E5`. id = start+route.

### 46. Plan Your Passage · `route-describer`
- **Scene:** two harbour towns with rocks between.
- **Friend:** a traveller waits for directions.
- **Play:** add tiles to the route: direction N E S W and number of squares; remove last; "send".
- **Right / Wrong:** right, the traveller arrives. Wrong, she walks your route up to the rock or the wrong stop.
- **Harder / 10:** T1 5x5, 2 legs needed | T2 6x6, 3 legs | T3 one island that must be visited on the way.
- **Build:** route/write; G3-POS-4. Judge by walking; max 8 legs. Answer: `N2,E3`. id = towns+rocks.

### 47. Frog Hop Pairs · `across-then-up-hop`
- **Scene:** a pond grid from (0, 0) with an across bank and an up bank.
- **Friend:** Bousso's frog needs the lily pad at a pair.
- **Play:** "hop across" and "hop up" buttons (and back), then "land".
- **Right / Wrong:** right, ribbit. Wrong, the pair you reached is shown beside the asked one, with across counted first.
- **Harder / 10:** T1 0-5 | T2 0-7, zeros | T3 0-9, pairs with swapped twins and two pads in one round.
- **Build:** coord/across; G3-POS-5. No running count on screen. Answer: `3,5`. id = pair.

### 48. Fourth Corner · `treasure-point-plot`
- **Scene:** a treasure field grid with three corner flags.
- **Friend:** Bousso has three corners of a rectangle.
- **Play:** tap the fourth corner (nudge), "join" is Check.
- **Right / Wrong:** right, the rectangle is drawn and a chest rises. Wrong, the four points are joined and the crooked shape shows.
- **Harder / 10:** T1 0-5, any missing corner | T2 0-7 | T3 0-9, squares and thin rectangles, corners listed as pairs.
- **Build:** coord/read+complete; G3-POS-6. Sides 2-4, sides parallel to the axes. Answer: `x,y`. id = rectangle+missing corner.

---

## G4: Mirror Lagoon

### 49. Join the Dots · `syllabus-g4-plots-reads-coordinates-first-quadrant`
- **Scene:** a star chart grid and a list of 3-6 corner pairs.
- **Friend:** Bousso wants the constellation.
- **Play:** place each point in order (segments draw as you go), then name the shape.
- **Right / Wrong:** right, the stars join. Wrong, the first misplaced point shows its own pair against the listed one.
- **Harder / 10:** T1 triangle, rectangle | T2 square, trapezium, parallelogram | T3 pentagon, hexagon, L-shape, grid to 9.
- **Build:** coord/read+polygon; G4-POS-1 (G3-POS-5, G3-POS-6, G4-POS-2 reuse; G3 ranges do not apply). Simple polygons only, no three collinear corners. Answer: `1,1;4,1;4,3;rectangle`. A square is also accepted as "rectangle" only when the card list has no "square". id = corners.

### 50. Ranger Radio · `treasure-map-coordinates`
- **Scene:** a park map grid with a hiker dot.
- **Friend:** Bousso is at the radio.
- **Play:** tap a number tile into "across" and one into "up", "call".
- **Right / Wrong:** right, help arrives. Wrong, a second marker appears where your call points.
- **Harder / 10:** T1 0-5 | T2 0-7, hiker on an axis | T3 0-10 with numbered lines only every 2.
- **Build:** coord/read; G4-POS-1 (reused G5-POS-1). Answer: `x,y`. id = max+point.

### 51. Shape Forecast · `connect-the-vertices`
- **Scene:** a list of corner pairs beside a blank card, then the grid.
- **Friend:** Bousso guesses the shape before looking.
- **Play:** tap your guess (no penalty), then plot the points, then confirm or change the name.
- **Right / Wrong:** right, the shape fills and your first guess is shown as a note. Wrong, the misplotted point or the sides are counted.
- **Harder / 10:** T1 3-4 corners | T2 quadrilateral types | T3 5-6 corners.
- **Build:** coord/polygon; G4-POS-2. Judge the plotted points and the final name, never the first guess. Answer: points `;` name. id = corners.

### 52. Untangle the Trail · `mystery-polygon-points`
- **Scene:** corners joined in list order make a bow-tie; coordinate cards beside.
- **Friend:** Bousso's rope is knotted.
- **Play:** tap two cards to swap them; the outline redraws. "Tie off" is Check.
- **Right / Wrong:** right, the rope pulls tight. Wrong, the crossing is ringed.
- **Harder / 10:** T1 4 corners | T2 5 | T3 6, concave allowed.
- **Build:** coord/complete; G4-POS-2. Accept any order whose closed outline does not cross or touch itself (the redraw is the visible check, the maths is reading each card's point: draw points unlabelled so cards must be read). Answer: card order. id = points+start order.

### 53. Finish the Rose · `compass-rose-navigator`
- **Scene:** a compass rose with N, E, S, W only and four empty spokes.
- **Friend:** Bousso's rose lost its in-between names.
- **Play:** tap a name tag (NE, SE, SW, NW), tap a spoke; then one question: a boat heads to an island, tap its direction.
- **Right / Wrong:** right, the needle spins round once. Wrong, the tag's two parent directions light up.
- **Harder / 10:** T1 rose upright | T2 rose rotated | T3 only N marked, two boats.
- **Build:** turn/eight; G4-POS-3. 8 islands x rotations 0-7. Answer: sorter string for tags `;` direction. id = rotation+island+boat.

### 54. Steer the Ship · `syllabus-g4-uses-compass-points-and-turns`
- **Scene:** a ship's helm and buoys round the ship, only N marked.
- **Friend:** Bousso calls "sail north-east".
- **Play:** turn the helm left or right 45° per press, "sail".
- **Right / Wrong:** right, the ship rounds the buoy. Wrong, it sails your heading into open water.
- **Harder / 10:** T1 name of point | T2 "from SW turn 90° clockwise" | T3 buoy seen on the map: give its direction from the ship.
- **Build:** turn/face; G4-POS-3 (reused G4-POS-4, G3-POS-1). 8 headings, turns 45-270° by 45. Answer: `NE`. id = heading+call.

### 55. Where Did I Start? · `robot-turn-routes`
- **Scene:** a lantern robot facing a direction; a note "I turned 90° clockwise".
- **Friend:** Bousso missed the start.
- **Play:** tap the compass direction it must have started facing.
- **Right / Wrong:** right, the robot rewinds to it. Wrong, your start is turned as told and ends elsewhere.
- **Harder / 10:** T1 90°, 180°, four points | T2 270°, anticlockwise | T3 eight points and two turns.
- **Build:** turn/name; G4-POS-4. Answer: direction code. id = end+turns.

### 56. Hand Twist Pairs · `clock-turn-match`
- **Scene:** turn cards ("270° clockwise from 12") and clock faces.
- **Friend:** Bousso mixed the postcards.
- **Play:** tap a card, tap a clock.
- **Right / Wrong:** right, pairs ding. Wrong, the hand sweeps 90° at a time.
- **Harder / 10:** T1 3 pairs from 12 | T2 from 3, 6, 9, anticlockwise | T3 from any hour, 4 pairs.
- **Build:** turn/clock; G4-POS-4. 90, 180, 270; finishing hours in one round all differ. Answer: sorter string. id = card set.

### 57. Name the Slide · `slide-the-shape`
- **Scene:** an asymmetric triangle and its ghost elsewhere, arrows showing which is the start.
- **Friend:** Bousso's sledge slid: say how.
- **Play:** set left/right and count, up/down and count, "send".
- **Right / Wrong:** right, the triangle glides onto the ghost. Wrong, it glides by your card and misses, with one corner traced.
- **Harder / 10:** T1 one direction | T2 both | T3 counts to 7, shapes overlapping.
- **Build:** transform/describe; G4-POS-5. Built from dials (not three cards) so it cannot be guessed. Answer: `R3;D2`. id = shape+vector.

### 58. Slide Then Flip · `syllabus-g4-translates-reflects-shape-on-grid`
- **Scene:** grid with a mirror line, an L-flag shape, a two-step order.
- **Friend:** Bousso gives "slide 3 right, then flip over the mirror".
- **Play:** nudge the shape and press "flip over mirror" as needed, "done". Steps are not animated as judged; only the final place counts.
- **Right / Wrong:** right, the shape locks in. Wrong, the two steps replay one at a time.
- **Harder / 10:** T1 vertical mirror | T2 horizontal | T3 flip first, then slide (order matters).
- **Build:** transform/translate+reflect; G4-POS-5 (reused G4-POS-7). 10x8 grid. Answer: final vertex list in shape order. id = shape+steps+mirror.

### 59. Hop Over the Mirror · `mirror-point-hop`
- **Scene:** a lagoon grid, a vertical mirror line at x = m, a frog on a point.
- **Friend:** Bousso waits for the frog's twin.
- **Play:** nudge the twin frog to its square, "splash".
- **Right / Wrong:** right, both ripple. Wrong, squares to the mirror are counted on each side.
- **Harder / 10:** T1 distance 1-3, pairs hidden | T2 distance to 5, start on either side | T3 coordinates given, no frog drawn at the start.
- **Build:** transform/reflect; G4-POS-6. x, y 0-10. Answer: `x,y`. id = point+mirror.

### 60. Spot the Bad Twin · `syllabus-g4-reflects-point-in-mirror-line-on-grid`
- **Scene:** a map-maker's table of points and their mirror images, plotted on the grid.
- **Friend:** one image is wrong.
- **Play:** tap the wrong line, then dial its correct across and up.
- **Right / Wrong:** right, the pin moves and the mirror sparkles. Wrong, the chosen pair is folded over the line.
- **Harder / 10:** T1 3 points | T2 4, horizontal mirror too | T3 5, error of only one square or a swapped pair.
- **Build:** transform/reflect; G4-POS-6. Exactly one wrong. Answer: `row;x,y`. id = points+mirror+error.

### 61. Finish the Other Half · `mirror-grid-shapes`
- **Scene:** half an emblem against a mirror line.
- **Friend:** Bousso's flag is half sewn.
- **Play:** tap each missing corner point, "sew".
- **Right / Wrong:** right, the flag flutters. Wrong, the flag folds along the line and the loose corners stick out.
- **Harder / 10:** T1 2 corners, vertical | T2 3, horizontal | T3 5, corners crossing near the line.
- **Build:** transform/reflect; G4-POS-7. Answer: point set sorted. Order of placing free; edges drawn only after Check. id = half shape+axis.

### 62. Where Is the Mirror? · `mirror-line-mystery`
- **Scene:** an asymmetric shape and its reflection; a movable mirror line.
- **Friend:** Bousso asks where the water's edge is.
- **Play:** a switch for up-and-down or across, arrows move the line by one square, "set".
- **Right / Wrong:** right, the water shimmers. Wrong, the shape is reflected in your line and misses the image.
- **Harder / 10:** T1 vertical only | T2 horizontal too | T3 shape close to the line, image given far.
- **Build:** transform/mirrorLine; G4-POS-7. Mirror on a grid line (distances whole). Answer: `x=5` or `y=3`. id = shape+line.

---

## G5: Four-Quarter Reef

### 63. Design Your Own Reach · `syllabus-g5-uses-first-quadrant-coordinates-real-world`
- **Scene:** a blank park map and landmark stickers, with a short brief.
- **Friend:** Bousso is the client: "bench 3 east of the pond".
- **Play:** place each landmark on the grid, then dial the pair written on its sign.
- **Right / Wrong:** right, visitors walk in. Wrong, the sign that does not match its place, or the brief line not met, is flagged.
- **Harder / 10:** T1 2 free placements | T2 one rule | T3 three landmarks, two rules.
- **Build:** coord/blocks; G5-POS-1. 0-10 grid. Judge: signs equal positions and every brief rule holds. Answer: `pond@3,4=3,4;...`. example = one valid layout. id = landmarks+rules.

### 64. Fleet Finder · `four-quadrant-battleship`
- **Scene:** sonar grid from −5 to 5, hidden boats.
- **Friend:** the lookout calls each boat from the buoy at (0, 0): "3 west, 2 north".
- **Play:** dial x and y (with sign), "call".
- **Right / Wrong:** right, the boat surfaces. Wrong, a splash shows where your pair landed.
- **Harder / 10:** T1 one boat | T2 two, on axes too | T3 described from another boat ("4 east of the first").
- **Build:** coord/quadrant; G5-POS-2. No blind shots: every pair follows from a clue. Answer: `-3,2` (several `;`). id = clues.

### 65. Quadrant Docks · `syllabus-g5-plots-coordinates-all-four-quadrants`
- **Scene:** plotted buoys drifting onto an axis chart, four docks numbered I to IV with shapes.
- **Friend:** Bousso logs each buoy.
- **Play:** tap a buoy, tap its dock; then dial the coordinates of the circled one.
- **Right / Wrong:** right, docks close. Wrong, the signs of x and y are written beside the buoy.
- **Harder / 10:** T1 3 buoys, no axis points | T2 4, mirrored pairs | T3 pairs given as text only for two of them.
- **Build:** coord/quadrant; G5-POS-2. |x|,|y| 1-6. Answer: sorter string `;x,y`. id = points.

### 66. Corner Wheels · `complete-the-rectangle`
- **Scene:** three corners as number pairs only, two wheels, the map hidden in fog.
- **Friend:** Bousso asks for the fourth corner.
- **Play:** spin x and y, "draw"; the fog lifts after Check.
- **Right / Wrong:** right, a rectangle. Wrong, the open or slanted shape shows.
- **Harder / 10:** T1 positive | T2 negative coordinates | T3 square given by two opposite corners and one side fact.
- **Build:** coord/complete; G5-POS-3. −6 to 6, sides 2-6, axis-parallel. Answer: `x,y`. id = three corners.

### 67. Find the Original · `mirror-point-hunt`
- **Scene:** mirror line and a reflected point (the image), grid with axes.
- **Friend:** Bousso saw only the reflection.
- **Play:** place the marker where the original was, "reveal".
- **Right / Wrong:** right, both glow. Wrong, your point is reflected and lands off the image.
- **Harder / 10:** T1 vertical line | T2 x-axis, y-axis | T3 line y = k with negative values.
- **Build:** transform/reflect; G5-POS-3. Answer: `x,y`. id = image+line.

### 68. Trail Ruler · `map-distance-measurer`
- **Scene:** a trail between two towns on map squares 1 cm wide, a scale card "1 cm = 5 km".
- **Friend:** Bousso asks how far it is.
- **Play:** tap each segment to lay the ruler on it (its length in map cm appears on the segment only), then type the total real distance.
- **Right / Wrong:** right, the walker sets off. Wrong, each segment is converted and added.
- **Harder / 10:** T1 one segment | T2 2-3 segments | T3 scale 1 cm = 250 m, answer in km with a comma in French.
- **Build:** scale/map; G5-POS-4. Scales 2, 5, 10, 20, 50 km; segments 2-9 cm, axis or 3-4-5 sloped. Answer: number (km). Screen centimetres are the map's, not real ones. id = scale+segments.

### 69. Mark the Milestone · `syllabus-g5-uses-scale-on-plan-or-map`
- **Scene:** a road on a map with a scale bar ("200 m" long), no marks on the road.
- **Friend:** Bousso: "put the milestone at 650 m".
- **Play:** step the milestone along the road in half-bar steps, "plant".
- **Right / Wrong:** right, the stone stands. Wrong, the scale bar is laid end to end up to your stone and counted.
- **Harder / 10:** T1 whole bars | T2 half bars | T3 bends in the road and quarter bars.
- **Build:** scale/map; G5-POS-4. Bar 100, 200, 500 m, 1 km; 1-8 bars. Answer: metres. id = bar+distance+road.

### 70. Pull the Walls · `scale-a-room-plan`
- **Scene:** squared paper (1 square = 1 cm on the plan), a room's real size and scale "1 : 100".
- **Friend:** Bousso draws the cabin.
- **Play:** − and + for width and length (half squares in T3), "build". No cm label while pulling.
- **Right / Wrong:** right, furniture pops in. Wrong, one plan cm is stretched into real metres along your wall.
- **Harder / 10:** T1 1 : 100 | T2 1 : 50, 1 : 200 | T3 half-centimetre results.
- **Build:** scale/room; G5-POS-5. Real 2-8 m, plan sides up to 14 squares. Answer: `4;2.5` (cm). id = sizes+scale.

### 71. Which Scale Links Them? · `scale-ratio-match`
- **Scene:** plan drawings with a length and the real length beside, scale cards.
- **Friend:** Bousso's labels fell off.
- **Play:** tap a scale card, tap a plan.
- **Right / Wrong:** right, plans roll up. Wrong, real is converted to cm and divided by the plan length.
- **Harder / 10:** T1 1 : 100 and 1 : 1000 | T2 adds 1 : 50, 1 : 200 | T3 1 : 10 000, 1 : 50 000 (km).
- **Build:** scale/ratio; G5-POS-5. 3 plans, plan 2-9 cm, 3 different scales, 4 cards. Answer: sorter string. id = plans.

### 72. Rewind the Slide · `slide-to-target-grid`
- **Scene:** a shape already on a glowing target, a signpost "4 right, 2 up".
- **Friend:** Bousso wants to know where it began.
- **Play:** nudge a ghost shape to the start, then set the undoing move, "rewind".
- **Right / Wrong:** right, the film runs backwards. Wrong, your start is slid by the signpost and misses.
- **Harder / 10:** T1 right and up | T2 any directions | T3 across the axes (negative coordinates), two slides to undo.
- **Build:** transform/translate; G5-POS-6. Vectors −5 to 5. Answer: `x,y;L4;D2` (first corner). id = shape+vector.

### 73. New Corner Table · `describe-the-move-coordinates`
- **Scene:** a triangle on a grid and a table of corners with blank new coordinates.
- **Friend:** Bousso's slide order: "3 right, 2 up".
- **Play:** tap a cell, dial it; "slide" is Check.
- **Right / Wrong:** right, the shape slides onto your points. Wrong, both shapes are drawn and the odd corner shows.
- **Harder / 10:** T1 positive | T2 left and down | T3 quadrants, and one row asks the old pair from the new.
- **Build:** transform/describe; G5-POS-6. 3-4 corners, moves 1-6. Answer: `4,5;7,5;5,8`. id = shape+move.

### 74. Slide, Flip or Neither? · `syllabus-g5-translates-reflects-shapes-on-grid`
- **Scene:** pairs of shapes on small grids, three trays.
- **Friend:** Bousso sorts the washed-up tiles.
- **Play:** tap a pair, tap slide, flip or neither.
- **Right / Wrong:** right, trays fill. Wrong, the shape slides, then flips, over its partner to show the fit or misfit.
- **Harder / 10:** T1 clear pairs | T2 flips across both axes | T3 "neither" is a turn or a near-copy with one corner moved.
- **Build:** transform/translate; G5-POS-6. 3 pairs per round, asymmetric shapes only. Answer: sorter string. id = pairs.

### 75. Fold and Check · `mirror-line-grid-reflector`
- **Scene:** a triangle and a mirror line "x = 3" on folding paper.
- **Friend:** Bousso holds the fold.
- **Play:** dial the image of each corner, "fold".
- **Right / Wrong:** right, the halves meet. Wrong, the paper folds and your points miss their corners.
- **Harder / 10:** T1 x = k, positive | T2 y = k | T3 lines through negative values, shape crossing the line.
- **Build:** transform/reflect; G5-POS-7. k −2 to 5; images within the grid. No preview points before Check. Answer: `x,y;x,y;x,y` in corner order. id = shape+line.

### 76. Which Rule Flipped It? · `reflect-in-axes-coordinates`
- **Scene:** a point jumps across an axis on the chart.
- **Friend:** Bousso asks which rule did it.
- **Play:** tap the rule card ((−x, y), (x, −y), (−x, −y), (y, x); French with `;`), then apply it to a second point by dialling.
- **Right / Wrong:** right, both points hop. Wrong, your rule moves the first point somewhere else.
- **Harder / 10:** T1 one axis | T2 negative starts | T3 jumps through the origin (both axes).
- **Build:** transform/reflectAxis; G5-POS-7. |x|,|y| 1-6, x ≠ y. Answer: `negx;-2,5`. id = points+rule.

### 77. Describe the Spin · `syllabus-g5-rotates-shape-about-point`
- **Scene:** an asymmetric flag shape, its turned copy, three marked centres.
- **Friend:** Bousso's weather vane moved.
- **Play:** choose centre (A, B, C), angle (90°, 180°), way; "spin" is Check.
- **Right / Wrong:** right, the shape turns onto the copy. Wrong, your turn is performed and misses.
- **Harder / 10:** T1 centre on a corner | T2 centre off the shape | T3 all three centres near.
- **Build:** transform/rotate; G5-POS-8. At 180° either way is accepted. Answer: `B;90;cw`. id = shape+centre+turn.

### 78. Where Will the Flag Point? · `turn-it-90-explorer`
- **Scene:** a flag on a shape beside a pivot pin, grid.
- **Friend:** Bousso asks where the tip will land.
- **Play:** tap the point, "spin".
- **Right / Wrong:** right, the tip meets the marker. Wrong, the shape turns and the tip's path is drawn.
- **Harder / 10:** T1 quarter, tip level with the pivot | T2 half turn | T3 anticlockwise, tip diagonal from the pivot.
- **Build:** transform/rotate; G5-POS-8. Tip offset dx,dy in −4..4, not both 0. Answer: `x,y` (half turn: either way). id = pivot+tip+turn.

---

## G6: The Chartmaker's Tower

### 79. Stretch the Beacon · `enlarge-from-centre`
- **Scene:** squared desk, centre dot, a small shape, factor card.
- **Friend:** Bousso wants a bigger beacon.
- **Play:** for each corner, nudge its image point (rays not drawn), "light".
- **Right / Wrong:** right, the beam fills the shape. Wrong, rays from the centre appear and steps are counted.
- **Harder / 10:** T1 ×2, centre on a corner | T2 ×3, centre outside | T3 centre inside the shape.
- **Build:** scale/enlarge; G6-POS-1. k 2-3, corner offsets so images stay on a 12x12 grid. Answer: points in corner order. id = shape+centre+k.

### 80. Catch the Slipped Corner · `ray-and-measure`
- **Scene:** an enlargement with rays from the centre, one corner wrong.
- **Friend:** Bousso's copy does not look right.
- **Play:** tap the wrong corner, then nudge it to its true place.
- **Right / Wrong:** right, it snaps. Wrong, distances from the centre are counted for your corner and a good one.
- **Harder / 10:** T1 ×2, wrong by 2 squares | T2 ×3 | T3 wrong by 1 along the ray (ray looks right, distance does not).
- **Build:** scale/enlarge; G6-POS-1. 4 corners. Answer: `C;x,y`. id = shape+k+error.

### 81. Dial the Shrinker · `shrink-ray`
- **Scene:** a shape, a centre, a dashed target frame.
- **Friend:** Bousso aims the shrink ray.
- **Play:** dial a factor (1/4, 1/3, 1/2, 1.5, 2, 2.5, 3), "fire" (no live preview).
- **Right / Wrong:** right, the shape lands in the frame. Wrong, it lands at your size and one side is compared.
- **Harder / 10:** T1 1/2, 2 | T2 1/3, 3, 1.5 | T3 1/4, 2.5 and "what undoes ×3".
- **Build:** scale/shrink; G6-POS-2. Sides chosen so images are whole squares. Accept `0.5` = `1/2`. Answer: decimal or fraction string. id = shape+factor.

### 82. Twin Check Harbour · `similar-or-not`
- **Scene:** pairs of rectangles and triangles with side lengths, two docks.
- **Friend:** Bousso lets only true twins moor.
- **Play:** tap a pair, tap "similar" or "not"; T2 up also dial k for one similar pair.
- **Right / Wrong:** right, gates open. Wrong, the three ratios are written side by side.
- **Harder / 10:** T1 rectangles, k 2-3 | T2 triangles, k 2-4 | T3 half factors and "added 2 to each side" traps.
- **Build:** scale/similar; G6-POS-2. 3 pairs per round, at least one of each. Triangles must satisfy a + b > c. Answer: sorter string `;k`. id = pairs.

### 83. Times k Bins · `photocopier-puzzle`
- **Scene:** a small map on the copier, its enlargement ×k, two bins "× k" and "× k × k".
- **Friend:** Bousso copies the chart.
- **Play:** tap a measurement card (a path length, a border, the number of 1 cm squares that cover the lake, an area), tap a bin, then type the new value of one card.
- **Right / Wrong:** right, the copier hums. Wrong, the measure is drawn on both maps and counted.
- **Harder / 10:** T1 k = 2, 3 cards | T2 k = 3, 4 cards | T3 k up to 6, and "what was k" from two areas.
- **Build:** scale/factor; G6-POS-3. k 2-6, lengths 2-7 cm. Answer: sorter string `;value`. id = k+measures.

### 84. Tile the Big Version · `square-count-grow`
- **Scene:** a small shape of unit squares and a large board.
- **Friend:** Bousso builds the big deck.
- **Play:** enlarge by factor k: tap squares to lay tiles (a row button lays a whole side), then type how many times more tiles it takes.
- **Right / Wrong:** right, deck planks click. Wrong, one original tile grows into its k by k block.
- **Harder / 10:** T1 k = 2, rectangle | T2 k = 3 | T3 L-shapes, k up to 4.
- **Build:** scale/area; G6-POS-3. Shapes 1-4 tiles, board at most 12x12 (k·size ≤ 12). Accept the shape anywhere on the board (translation only). Answer: normalised cell list `;k²`. id = shape+k.

---

## Check

### Maths and engine problems (fixed in the designs above, to confirm)

| Game | Problem in the plan or engine | Fix |
|---|---|---|
| 82 Twin Check | Engine triangles can break the triangle inequality (2, 3, 7). | a + b > c enforced. |
| 49, 51 polygons | Engine picks points in random order: outlines can cross or be collinear, yet are named "quadrilateral". | Simple polygons only. |
| 30-34, 44, 45 | Engine counts grid rows from the top. | Rows counted from the bottom, as for coordinates. |
| 74, 62, 77 | A symmetric shape makes slide and flip (or two lines, two turns) both correct. | Asymmetric shapes only. |
| 77, 78, 20 | A half turn has no direction. | Either way accepted. |
| 25, 29 | A before/after picture cannot tell a quarter from three-quarter. | The sweep is shown; 29 judges the movement watched. |
| 62 | A line between grid lines gives half units. | Whole distances only. |
| 68 | "Read cm on screen" is not real centimetres. | Map centimetres, drawn and labelled. |
| 83 | "Tile count" does not scale if the tiles are enlarged with the map. | "1 cm squares that cover it". |
| 13, 14, 38, 46 | Old engine compares with one stored route. | Judged by running the route. |
| 64 | Battleship is guessing: chance decides. | Every call follows from a clue. |
| 9 | Old place/move asks the child to name hops and claps, not towards and away. | New walking game. |
| 18 | Engine asks the end position, the plan asks the step counts. | Plan followed. |
| 5, 15 | Old text "pictures" cannot show behind or in front. | Drawn scenes. |
| 42-43 and most turn games | Engine pools are tiny (4 to 24 questions). | Widened. |

### Can be won by guessing

- **Two or three choices:** 21, 24, 28, 36, 42, 65, 74, 82. Fix: several items per round, or a showing step (21 end square, 36 count both, 42 turn both robots).
- **One of four or five:** 14, 26, 55. 3 tries make tier 1 generous: keep it, the wrong-try replay teaches. 55 T3 uses eight points.
- **Keep nudging until it works:** none shows success before Check.

### Too alike (same engine family/kind)

| Games | How they differ |
|---|---|
| 6, 7 copy | Shelf in two dimensions / stacking in order. |
| 12, 14, 39 | Predict the end / fill a gap / steer at junctions. |
| 16, 17 left-right | Obey commands / sort objects. |
| 18, 19 steps | Describe a walk / undo it. |
| 20, 26, 41, 54 turns | Make a named turn / choose the turn / compass quarters / eight points. |
| 27, 56 clock | Land one hand / match cards in degrees. |
| 30-34, 44, 45 references | Tap / name / restore labels / place / find an error / cross bands / walk then name. |
| 35, 37 | Set the counts to a target / compress a trail. |
| 47, 50 | Move to a pair / read a pair. |
| 59, 60, 67, 75 reflect point | Place the twin / catch a wrong one / work backwards / a whole shape with a line equation. |
| 68, 69 map | Path to distance / distance to place. |
| 79, 80 | Build / repair. |

20 and 41 are the closest; if fewer games are ever wanted, merge them.

### Age fit

- **K:** 8 (two words at once) and 13 (planning two turns) are the upper edge; tier 1 is one turn or one axis. 5 "between" only in tier 3.
- **G1:** 16 mirrored view and 24 "left of the door" only in tier 3. 23 uses no grid letters.
- **G2:** 39 heading down the screen only in tiers 2 and 3.
- **G5:** 63 reading load: one short rule per line with a speaker. 64 and 65 use negative coordinates, the skill's own range.
- **G6:** 81 fractions as factors are the upper edge; kept to unit fractions and halves.

### Catalogue and competency points (report only, nothing changed)

- `baseline-positional-language` is in no catalogue skill, has no grade and version 1.0.0; it overlaps `find-the-toy` and `hide-the-teddy`. Decide: build it, or retire it.
- All other 83 folders are in a catalogue skill.
- `map-landmark-refs` and `turn-the-puppet` sit in grades whose competency id belongs to a neighbour; several ids named `g4` / `g5` / `g2` serve another grade (`syllabus-g2-describes-turns...` is also G1-POS-3, `syllabus-g4-uses-compass...` also G3-POS-1).
- G1-POS-4 (floor robot) uses the competency `position.left-and-right`.
- G5-POS-3 and G5-POS-7 use `uses-first-quadrant-coordinates-real-world`, though 7 uses all four quadrants; G5-POS-5 (plans) uses it too.
- G6-POS-1 and 2 (enlargement, similarity) use `translates-reflects-shape-on-grid`; G6-POS-3 uses a measurement area competency.
- Plan titles replace the old engine titles in `strings`.
