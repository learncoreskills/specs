# Zoomia: scene designs for the 112 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where the plan or the engine had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Zoomia is a bright space race. Zwip, the lightning beetle, races alongside and needs fuel: every right answer is a streak of light and a longer flight. Zoomia is a **speed island**, but **no game has a clock** (see [Speed](#speed-and-the-clock)).

| Grade | Place (names already in the engine) | Where Zwip is | How the island grows |
|---|---|---|---|
| K | Quick Start Track | on the launch pad beside the first rocket | fuel jars, toy rovers, twin rockets |
| G1 | Ten Turbo Bend | on the bend, counting hops | ten-frame tanks, lift towers, a space road |
| G2 | Bridge Speedway | riding the cargo bridge | crates, gates, a tens launcher |
| G3 | Table Flats | over the open flats, catching sparks | conveyor belts, tile rails, a bingo tower |
| G4 | Strategy Straight | at the control desk | lane switches, change tills, machines |
| G5 | Percent Pit Stop | pit chief | jugs, block stacks, sale signs |
| G6 | Power Peak Circuit | on the peak observatory | chessboard of grain, Fermi lab, robot checkers |

Zwip is the only friend on the island.

## Shared by all games

- **Screen (390x700):** goal card with Zwip's order and a speaker button at the top, one "flight deck" in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; sliders, dials and markers have minus and plus buttons. Dragging is optional. `answer()` is non-null as soon as anything is chosen or typed.
- **No clock:** no countdown, no time limit, nothing drifts off the screen, moves out of reach or vanishes by itself. Wherever the plan says "before time runs out", "drifts away", "as fast as they can" or "before the next one arrives", the card simply waits. The only timed flash is a child-started "Look" with a "Look again" button (jar, ten cards), as built today.
- **Right:** a lightning streak, the ship flies one star further. **Wrong:** the ship coasts gently, never crashes; the deck shows why and the child tries again. 3 tries.
- **Zwip:** brings the order, stays off the objects, never hints.
- **No live readout of the judged quantity** (no running total on loads, stacks, machines or scales). It appears after Check.
- **Rounds:** 10 per game, all different. Chance never decides right or wrong. Items never fall, scroll or "roll in" by time: they are placed and wait.
- **K games:** work without reading. The goal is spoken when the round opens and on the speaker button; answers are dots, pictures or numerals; no words needed on buttons.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **Notation:** English `2.5`, `25%`, `21,000`; French `2,5`, `25 %`, `21 000`. Judged strings are language-neutral: dot decimal, no thousands separator, no `%` or unit; `judge()` also turns a comma into a dot and drops spaces.
- **Frame:** `worlds/zoomia/` does not exist yet. Copy the Chartlands frame, one variant per grade. Helpers `F.num`, `F.pct`, `F.money`, `F.pad` (number pad; same names as the Proportia frame).

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3, written T1 | T2 | T3.
- **The app always starts a standalone game at tier 3** (`gameParts` in `subjects/mathematics/src/resolve.ts` takes the highest tier). So a tier 3 run climbs: rounds 1-3 use the T1 numbers, 4-7 T2, 8-10 T3 (frame helper `F.level(tier, n)`). A run at tier 1 or 2 stays at that tier. "T1", "T2", "T3" below mean the level `F.level` returns.
- **id** = game key plus every number and variant of the question. The shell re-rolls a repeated id, so each tier needs well over 10 possible ids.
- **Answer strings:** one number `42`; several fields `a;b`; a list `a,b,c`; sorting uses the `F.sorter` form `card:bin,...`.
- **K and G1 "keep" games:** most already exist as interactive scenes (`shared/scenes/world/<Name>Game.tsx` with rules in `shared/world-games/<name>.ts`). Port that mechanic, its ranges and its strings into `game.html`; the Build line says what to widen so that 10 rounds differ.

## Speed and the clock

- **Today:** every Zoomia activity is a bundle activity, so the app plays it with a 30 second countdown per question (`sea.json` `speed: true`, `PracticeSession`), and Zwip's boost adds 10 seconds.
- **As standalone games:** the app runs them through `GameSession`, which has no clock and no crew powers. So the countdown disappears, the parent timer setting does not apply, and boost has nothing to do on this island.
- **This design keeps every game untimed** (no clock inside the games either). The frame already records the time per answer, and the app's end screen already shows the total time, so speed stays visible without pressure.
- **Owner decides** (not blocking): see spec 106.

## Keepsakes: one mission badge per skill

| Grade | Skill: badge |
|---|---|
| K | FL-1 Jar, FL-2 Twin, FL-3 Fold, FL-4 Spark |
| G1 | FL-1 Hop, FL-2 Ten, FL-3 Mirror, FL-4 Neighbour, FL-5 Ladder, FL-6 Lift, FL-7 Bridge, FL-8 Back-bridge, FL-9 Rod, FL-10 Route |
| G2 | FL-1 Crate, FL-2 Trail, FL-3 Launcher, FL-11 Zoom-out, FL-4 Dial, FL-5 Double, FL-6 Half, FL-7 Hill, FL-8 Receipt, FL-9 Tank, FL-10 Lock |
| G3 | FL-1 Relay, FL-2 Belt, FL-3 Ten-lane, FL-4 Hundred, FL-5 Warp, FL-6 Rail, FL-7 Bingo, FL-8 Flag, FL-9 Path |
| G4 | FL-1 Zero, FL-2 Change, FL-3 Halver, FL-4 Bracket, FL-5 Friend, FL-6 Switch, FL-7 Grid |
| G5 | FL-1 Slice, FL-2 Orbit, FL-3 Jug, FL-4 Link, FL-5 Block, FL-6 Quarter, FL-7 Gauge, FL-8 Point |
| G6 | FL-1 Square, FL-2 Grain, FL-3 Telescope, FL-4 Scanner, FL-5 Reverse |

---

## K: Quick Start Track

### 1. Fuel Jar Guess · `jar-guess` (keep)
- **Scene:** a jar of fuel pellets under a shutter. **Friend:** Zwip holds the shutter cord.
- **Play:** "Look" opens the jar briefly (again as often as wanted), tap an "about" flag (5, 10, 20), then "Open and count" and tap each pellet.
- **Right / Wrong:** right, the pellets fuel the rocket. Wrong, the counted pile stands beside a pile of the chosen size.
- **Harder / 10:** T1 about 5 or 10 with a sample pile of 10; T3 four flags, no sample.
- **Build:** JarGuessGame / jarguess. Flags T1 5,10 | T2 5,10,20 | T3 5,10,15,20; count = flag − 1, flag, flag + 1. Widen: pellet layouts and 3 jar shapes so ids differ (T1 has only 6 counts). Answer: the flag `10`; counting is the showing step. id = count+layout+jar.

### 2. Grab About Ten · `preschool-estimate` (keep)
- **Scene:** a heap of toy rovers and a parking lane. **Friend:** Zwip waves them in.
- **Play:** "Pour" starts rovers rolling in one by one, "Stop" ends it (or +1 / −1 buttons); "Count" parks them in rows.
- **Right / Wrong:** right, the convoy drives off. Wrong, they line up beside a ten-strip: too few or too many.
- **Harder / 10:** T1 ten with a sample strip; T2 small sample; T3 ten or twenty, no sample.
- **Build:** ScoopGame / scoop. Target 10 (T3 10 | 20); right = target ± 2; never past 30. Widen: add target 5 in T1 and T2, vary toy, rover size and lane shape. Button-only play (no hold). Answer: the number parked `11`. id = target+toy+layout.

### 3. Twin Rockets · `mirror-doubles` (keep)
- **Scene:** two rockets; lights on one wing. **Friend:** Zwip rides the second rocket.
- **Play:** tap wing spots on the twin to copy the lights, then tap the total (1 to 10).
- **Right / Wrong:** right, both rockets lift off. Wrong, the wings fold onto each other and the unmatched light blinks.
- **Harder / 10:** T1 dice layout, 1 to 3; T2 scattered, 1 to 5, wings close before the total; T3 numeral only on the first wing.
- **Build:** TwinRocketsGame / twinrockets. Widen: only 3 doubles in T1, so T1 also uses scattered layouts (6-spot wing) and mirrored copy; 1 to 5 elsewhere. Answer: `copied;total` `3;6`. id = n+layout+rocket colour.

### 4. Double Lanes · `preschool-doubles` (keep)
- **Scene:** a space road with a "double" lane (two equal shapes) and an "other" lane; sum cards of dots. **Friend:** Zwip signals.
- **Play:** tap a card then a lane; for each double tap the total.
- **Right / Wrong:** right, the lanes glow. Wrong, the two sides of the card are paired dot to dot.
- **Harder / 10:** T1 3 cards, dots; T2 4 cards, dots against numerals; T3 numerals, with a near trap (3 + 4).
- **Build:** DoubleLanesGame / doublelanes. n 1-3 | 1-5 | 2-5; 1 to size−1 doubles per round. Answer: totals in card order, 0 = other lane `6,0,4`. id = cards.

### 5. Fold the Flag · `mirror-halves` (keep)
- **Scene:** a mission flag with columns of stars and a fold line. **Friend:** Zwip holds the pole.
- **Play:** minus and plus move the fold, "Fold", then tap how many stars are on one side.
- **Right / Wrong:** right, the flag folds flat, star on star. Wrong, the unmatched stars stick out.
- **Harder / 10:** T1 4 to 10 stars, sides tinted; T2 10 to 14; T3 14 to 20, stars hidden after the fold.
- **Build:** FoldFlagGame / foldflag. half 2-5 | 5-7 | 7-10; column heights 1-2 | 1-3 | 2-4; numbers 1-10. Widen: ids include the column pattern (halves alone give 3 or 4). Answer: `leftStars;said` `7;7`. id = columns.

### 6. Fair Trucks · `two-plates-halves` (keep)
- **Scene:** a depot with crates and pairs of loaded space trucks. **Friend:** Zwip is the dispatcher.
- **Play:** tap the pair with equal loads that uses every crate, then tap the number on one truck.
- **Right / Wrong:** right, both trucks leave together. Wrong, crates are dealt one each way, showing leftovers or unequal piles.
- **Harder / 10:** T1 3 pairs, same truck widths; T3 4 pairs, a tempting equal pair that leaves crates behind, numerals.
- **Build:** FairTrucksGame / fairtrucks. half 2-5 | 4-7 | 6-10. Answer: `a;b;one` `4;4;4`. id = total+pairs+widths.

### 7. Zoom Flash · `fact-flash-cards` (keep)
- **Scene:** fact cards and a race track with a little car. **Friend:** Zwip flies beside the car.
- **Play:** each card (3 or 4 a round) shows dots and numerals; tap the answer on a 0 to 10 pad. The car moves on; there is no clock.
- **Right / Wrong:** right, a lap of light. Wrong, the card's dots join or leave one at a time.
- **Harder / 10:** T1 within 5, dots shown; T2 within 10, dots on a "peek" button; T3 no dots, 4 cards.
- **Build:** ZoomFlashGame / zoomflash. Answers in a round all differ; both + and − appear. Answer: list `7,3,5`. id = cards.

### 8. Pit Stop Pairs · `quick-twenty` (keep)
- **Scene:** number tyres in the pit lane, a row of signs with targets. **Friend:** Zwip changes the sign.
- **Play:** tap two tyres that make the sign (sum, or difference for a minus sign); they roll away; next sign.
- **Right / Wrong:** right, the car leaves the pit. Wrong, the two tyres' dots are joined or compared beside the target.
- **Harder / 10:** T1 tyres 1-6, two "+" signs; T2 1-9, "+ + −"; T3 8 tyres, "−" mixed.
- **Build:** PitPairsGame / pitpairs (never-stuck deal). + targets 3-7 | 5-10 | 7-10; − 1-3 | 1-5 | 1-6. Answer: pairs in sign order `1+4,2+6`; any pair that fits counts. id = tyres+signs.

---

## G1: Ten Turbo Bend

### 9. Dice Jump · `count-on-dice-jump` (keep)
- **Scene:** a hop track along the bend, a die and a sum sign. **Friend:** Zwip is the hopper.
- **Play:** tap once per hop from the bigger number, then tap where it landed.
- **Right / Wrong:** right, a streak along the hops. Wrong, the hops replay, each counted aloud.
- **Harder / 10:** T1 no ten crossed, marks shown; T2 crosses ten; T3 hidden marks, the smaller number sometimes written first.
- **Build:** DiceJumpGame / dicejump. on a 5-17 | 6-9 | 7-16; back a 5-19 | 11-14 | 11-15; b 2-3 | 3-5 | 4-6; end ≤ 20; 1 round in 5 counts back. Answer: `dir;hops;land` `on;4;13`. id = a+b+dir.

### 10. Reverse Gear · `syllabus-g1-add-subtract-within-20`
- **Scene:** a rover on a 0 to 20 moon road, a big "R" gear lever. **Friend:** Zwip rides on the roof.
- **Play:** pull the gear, tap "back one" for each step (hidden counter), then tap the spot where you think it stopped.
- **Right / Wrong:** right, the rover parks in a flash. Wrong, the steps replay with arcs numbered 1, 2, 3.
- **Harder / 10:** T1 within 10; T2 within 20 without crossing 10; T3 crossing 10, road labelled only at 0, 10, 20.
- **Build:** facts/quick, subtraction only; G1-FL-1. a 4-10 | 12-19 | 11-18; b 1-4 | 1-6 (b < ones of a) | 2-9 (b > ones of a). Answer: the spot `8`. id = a+b.

### 11. Ten Card Rally · `make-ten-card-race` (keep)
- **Scene:** two cargo cards, a fan of partner cards, a finish flag. **Friend:** Zwip holds the flag.
- **Play:** tap the start card, the partner that makes ten, then the leftover and the finish number.
- **Right / Wrong:** right, the car crosses the line. Wrong, ten-frames fill to show where the route broke.
- **Harder / 10:** T1 starts 8 or 9 with frames; T3 choose which card to start from.
- **Build:** TenRallyGame / tenrally. Pairs T1 9+3..6, 8+4, 8+5 | T2 8+6, 8+7, 9+7, 9+8, 7+4..6, 6+5 | T3 15 pairs from 3+8 to 8+9. Widen: T1 has 6, T2 8: add swapped order (and 9+2, 9+7, 8+3 in T1; 9+2, 8+3 in T2). Answer: `start;partner;rest;total`; `judgeRally` accepts either start. id = ordered pair.

### 12. Tank Ten Frames · `make-ten-frames` (keep)
- **Scene:** two fuel tanks drawn as ten-frames. **Friend:** Zwip works the pump.
- **Play:** tap cans to move them from tank B to tank A until full, say how many stay, then the total.
- **Right / Wrong:** right, both tanks light up. Wrong, A shows its empty or overflow cans.
- **Harder / 10:** T1 move cans; T2 mark how many to send; T3 set the pump number.
- **Build:** TankFramesGame / tankframes. Pairs as built (T1 6, T2 7, T3 12). Widen T1 and T2 to 12: add 9+2, 9+7, 9+8, 8+3, 8+6, 8+7 in T1; 9+3, 9+4, 9+5, 8+4, 8+5 in T2; also vary empty places. Answer: `sent;stay;total`. id = a+b+holes.

### 13. Mirror Dominoes · `double-mirror-dominoes` (keep)
- **Scene:** a domino in space with a mirror line. **Friend:** Zwip polishes the mirror.
- **Play:** dial the hidden half with minus and plus, then dial the total (or, for halving, both halves).
- **Right / Wrong:** right, the domino clicks shut. Wrong, pips pair up across the mirror and the odd ones blink.
- **Harder / 10:** T1 2 to 5 with pips; T2 6 to 10, numerals; T3 chains (double twice, halve twice).
- **Build:** MirrorDominoGame / mirrordomino. h 2-5 | 6-10 | 2-5 chain; double and half. Widen T1 (8 cases): h 1-6. Answer: `x;y`. id = mode+kind+h.

### 14. Undo the Doubler · `syllabus-g1-doubles-and-halves` (keep)
- **Scene:** a machine with "double" and "halve" levers and only the output showing. **Friend:** Zwip feeds the belt.
- **Play:** pick the undoing lever, dial the number that went in.
- **Right / Wrong:** right, the machine runs forward and matches. Wrong, it runs your number and shows a different output.
- **Harder / 10:** T1 doubles of 1 to 6 with pips; T2 6 to 10; T3 two machines in a row.
- **Build:** UndoDoublerGame / undodoubler. h 2-5 | 6-10 | 2-5 (×4). Widen T1 (8 cases): h 1-6. Answer: `lever:n` per machine `halve:7`. id = machines+out.

### 15. Near Double Detective · `near-double-detective` (keep)
- **Scene:** detective notes pinned on the hull. **Friend:** Zwip has a torch.
- **Play:** tap the note whose total is wrong, type the right total (T3 also write the clue).
- **Right / Wrong:** right, the note gets a stamp. Wrong, the two addends line up cube by cube: the double plus one.
- **Harder / 10:** T1 3 notes with pictures; T2 bigger; T3 4 notes, no clue written.
- **Build:** NearDetectiveGame / neardetective. smalls 2-6 | 5-9 | 4-9; sum ≤ 20. Answer: `note;total` or `note;total;double;more`; T3 accepts both clues (double 6 + 1, double 7 − 1). id = notes.

### 16. Near Double Bays · `syllabus-g1-doubles-and-near-doubles` (keep)
- **Scene:** docking bays numbered by doubles; ships carrying sums. **Friend:** Zwip guides docking.
- **Play:** tap a ship, a bay, "one more" or "one less", then the total (or the hidden number).
- **Right / Wrong:** right, the ships dock. Wrong, the ship's two numbers are shown against the bay's double.
- **Harder / 10:** T1 total; T2 also the double; T3 `7 + ? = 15`.
- **Build:** DoubleBaysGame / doublebays. first bay 2-4 | 3-5 | 4-5; 5, 5, 6 bays; 3, 3, 4 ships. Either neighbouring bay is right. Answer: `bay:tag:value` per ship, comma separated. id = start+ships.

### 17. Climb the Gap · `subtract-through-ten` (keep)
- **Scene:** a ladder between two decks with a landing at 10. **Friend:** Zwip waits at the top.
- **Play:** choose the ladder up to 10, the ladder from 10 to the top, then type the whole climb.
- **Right / Wrong:** right, Zwip slides down the ladder. Wrong, the short or long ladder misses its deck.
- **Harder / 10:** T1 rungs drawn; T2 floors only; T3 neither.
- **Build:** TowerClimbGame / towerclimb. low 6-9 | 4-8 | 3-8; high 11-15 | 12-17 | 14-18. Answer: `first;second;total` `1;5;6`. id = low+high.

### 18. Fact Family Garage · `think-add-to-subtract` (keep)
- **Scene:** a triangle sign with three numbers and garage doors, one fact on each. **Friend:** Zwip is the mechanic.
- **Play:** tap the doors that belong to the family, fill the hidden number, then Check.
- **Right / Wrong:** right, the rovers drive out. Wrong, a part-whole bar tests the door's fact.
- **Harder / 10:** T1 4 doors; T2 6 doors with a `k + w` trap; T3 answers written first (`9 = 15 − 6`).
- **Build:** FactGarageGame / factgarage. whole 7-12 | 11-17 | 13-20. Answer: open door ids in order `d0,d2`; all true ones required. id = w+k+doors.

### 19. Hundred Grid Cruise · `syllabus-g1-adds-subtracts-ten-mentally` (keep)
- **Scene:** a star chart as a hundred grid with a shuttle on a square. **Friend:** Zwip navigates.
- **Play:** steer with up, down, left, right, then type the number of the square.
- **Right / Wrong:** right, a jet trail. Wrong, the two numbers are stacked with only the tens digit lit.
- **Harder / 10:** T1 row shown; T2 fog over numbers, edge starts; T3 "you arrived after 10 more: where did you start?".
- **Build:** GridCruiseGame / gridcruise. start 10-89 (10 more) or 12-99 (10 less). Answer: `rows;cols;number` `1;0;47`. id = start+rows+mode.

### 20. Which Lift Moved? · `ten-lift-tower` (keep)
- **Scene:** a red tower before and after the lift worked, a blue tower waiting. **Friend:** Zwip presses lift buttons.
- **Play:** tap the lift card that explains the red change, then type the blue floor.
- **Right / Wrong:** right, both lifts chime. Wrong, ten-blocks and unit-blocks show which digit moved.
- **Harder / 10:** T1 ±10 with blocks; T2 ±10 or ±1 traps; T3 ±10, ±20, find the blue start.
- **Build:** LiftMoveGame / liftmove. floors 10-99. Answer: `card;floor` `-10;34`. id = before+move+shown.

### 21. Bridge the Ten Hopscotch · `bridge-the-ten-hopscotch` (keep)
- **Scene:** a hopscotch of moon plates with one big plate at the next ten. **Friend:** Zwip hops.
- **Play:** type the first hop, the second hop and the landing (T3 also the big plate).
- **Right / Wrong:** right, two streaks. Wrong, the plates count out where the hops really end.
- **Harder / 10:** T1 squares drawn, tens 1-4; T3 name the big plate yourself.
- **Build:** HopSplitGame / hopsplit. a = tens 1-4 | 2-7 | 2-8 plus units 5-9 | 2-9 | 2-9; b crosses the ten. Answer: `ten;first;second;total`. id = a+b.

### 22. Back Over Ten Hop · `back-over-ten-hop` (keep)
- **Scene:** a hopper on 52, two hop sliders pointing back. **Friend:** Zwip is the hopper.
- **Play:** set the first hop (to the ten) and the second (the rest), type where it lands.
- **Right / Wrong:** right, two streaks back. Wrong, the line shows the hops as set.
- **Harder / 10:** T1 squares drawn, 20s to 50s; T3 type the ten on the flag.
- **Build:** BackHopGame / backhop. a = tens 2-5 | 3-9 | 4-9, units 1-4 | 2-7 | 2-8; b above units. Answer: `ten;first;second;end`. id = a+b.

### 23. Crack the Crate of Ten · `bridge-down-number-line` (keep)
- **Scene:** cargo crates of ten and loose space critters. **Friend:** Zwip drives the truck.
- **Play:** send loose ones to the truck, open one crate, send the rest, type how many remain.
- **Right / Wrong:** right, the truck lifts off. Wrong, the pen is recounted crate by crate.
- **Harder / 10:** T1 everything visible; T2 inside the crate hidden; T3 numbers only.
- **Build:** CrateCrackGame / cratecrack. a = tens 2-4 | 3-9 | 4-9, ones 1-4 | 2-7 | 2-8; b above ones. Answer: `first;second;left`. id = a+b.

### 24. Tens Twin Sort · `syllabus-g2-uses-number-facts-to-10-to-know-multiples-of-10`
- **Scene:** docking rings labelled `3 + 7`, `4 + 2`, `8 − 5`; tens cards (`40 + 20`) float in place. **Friend:** Zwip tows them.
- **Play:** tap a card, tap its twin ring, then type the card's total.
- **Right / Wrong:** right, the twins spin together. Wrong, unit cubes on the ring turn into ten-rods and do not match the card.
- **Harder / 10:** T1 3 rings, addition, totals shown on rings; T2 subtraction; T3 4 rings including turned facts (`70 + 30` for `3 + 7`) and no ring totals.
- **Build:** tens/derive; G1-FL-9. parts 1-9, whole ≤ 10; 3 or 4 cards per round, rings distinct in result. Answer: `c0:r2:60,...`. id = facts.

### 25. Tens Twin Swap · `tens-twin-facts` (keep)
- **Scene:** a fact built from unit cubes beside a rod dispenser. **Friend:** Zwip flips the swap switch.
- **Play:** swap or add ten-rods, type the new fact's numbers.
- **Right / Wrong:** right, rods click in a row. Wrong, cubes and rods stand side by side.
- **Harder / 10:** T1 swap all; T2 build the missing number; T3 name the little fact and the gap.
- **Build:** TensTwinGame / tenstwin. whole 5-10, parts differ; + and −. Answer: numbers joined by `;`. id = a+b+sign+gap.

### 26. Split and Jump · `partition-and-jump` (keep)
- **Scene:** a star track, a big hop and a small hop. **Friend:** Zwip jumps.
- **Play:** type the two hops and both landing spots, forwards or backwards.
- **Right / Wrong:** right, a double streak. Wrong, the track is drawn to where your hops lead.
- **Harder / 10:** T1 no crossing; T2 crossing a ten; T3 hop-too-far-and-back allowed.
- **Build:** LeapsGame / leaps. ranges as in `leaps.ts`; half add, half subtract. Answer: `big;small;mid;end` (signed hops); `judgeLeap` accepts any split in T3. id = a+b+sign.

### 27. Two Routes · `syllabus-g3-add-subtract-two-two-digit-mentally`
- **Scene:** two flight maps for one sum, for example `47 + 29`: one "tens then ones", one "jump 30, step back 1"; one map has a slip. **Friend:** Zwip studies the maps.
- **Play:** tap a map to step through it leg by leg, type where the good route ends, tap that map.
- **Right / Wrong:** right, the ship flies the route. Wrong, both routes are flown side by side and the wrong leg flashes.
- **Harder / 10:** T1 addition without regrouping; T2 with regrouping; T3 subtraction with "too far" routes.
- **Build:** mental/split (G1); G1-FL-10. a 21-49 | 21-69 | 41-89; b 12-39 | 12-29 | 13-69; sums ≤ 99. Slips: step back added, ones forgotten, ten lost. Answer: `map;result` `B;76`. id = sum+routes.

---

## G2: Bridge Speedway

### 28. Pit Crew Toolbox · `syllabus-g2-add-subtract-one-digit-to-two-digit`
- **Scene:** a broken panel showing `47 + 8` and a toolbox with a "bridge up" wrench and a "bridge down" wrench, each with its ten. **Friend:** Zwip hands over tools.
- **Play:** tap a wrench, set the stop on the ten with minus and plus, type the answer.
- **Right / Wrong:** right, the panel lights. Wrong, a number line draws the two hops of the chosen tool.
- **Harder / 10:** T1 adding, teens and twenties; T2 up to 70; T3 mixed + and −, up to 100.
- **Build:** bridge/add (G1 ranges); G1-FL-7, G2-FL-1. ten 20-50 | 20-80 | 20-90; first part 1-8, leftover 1-5; subtract from T2. Answer: `tool;ten;result` `up;50;55`. id = sum.

### 29. Top Up the Crate · `bridge-the-ten-hops`
- **Scene:** full crates, one part-packed crate, a new group arriving. **Friend:** Zwip holds the lid.
- **Play:** tap critters one at a time to top up the part-packed crate, "new crate" for the rest, type the total.
- **Right / Wrong:** right, lids snap. Wrong, the crates are counted by tens then ones.
- **Harder / 10:** T1 `28 + 5`; T2 up to `67 + 8`; T3 inside of crates hidden.
- **Build:** bridge/hop; G2-FL-1. ten 20-50 | 20-80 | 30-90; a = ten − (1-8), added = gap + (1-5). Answer: `topUp;rest;total`. id = a+b.

### 30. Plus Nine Shortcut · `plus-nine-shortcut`
- **Scene:** a launcher with a "+10" boost and a small "step back". **Friend:** Zwip rides the boost.
- **Play:** tap +10, then −1 (or −2) buttons as needed, type the landing.
- **Right / Wrong:** right, the shortcut streak meets the slow count. Wrong, the slow count runs and lands elsewhere.
- **Harder / 10:** T1 +9; T2 +9, +8; T3 +19, +18 and −9 (take 10, step forward).
- **Build:** mental/compensate; G2-FL-1. base 20-80 (T3 30-90); add 9 | 8, 9 | 18, 19, −9. Answer: `boosts;steps;result` `1;-1;56`. id = sum.

### 31. Repair the Frog Trail · `back-through-ten-frog`
- **Scene:** a space frog's trail `52 − 2 → 50 − 4 → 46` with one wrong number. **Friend:** Zwip reads the log.
- **Play:** tap the wrong number, type the repair.
- **Right / Wrong:** right, the frog leaps the trail. Wrong, the hops are redrawn to scale and miss the flag.
- **Harder / 10:** T1 error in the landing; T2 error in a hop size (two hops do not add to the number taken); T3 error in the ten.
- **Build:** bridge/sub; G2-FL-2. a = ten + (1-5), ten 20-90, b crosses. Exactly one number changed, chosen so only one repair fixes the whole trail: the question shows the sum above (`52 − 6`). Answer: `slot;value`. id = sum+slot+wrong.

### 32. Row-Break Rambler · `minus-nine-minus-eight`
- **Scene:** a hundred board laid out 0-9, 10-19, …, a token on 52. **Friend:** Zwip walks the rows.
- **Play:** tap "walk to the row start", set the steps still left, then tap the final square.
- **Right / Wrong:** right, the token glides up a row. Wrong, each step is numbered from the start.
- **Harder / 10:** T1 −9; T2 −8, −7; T3 the numbers in the row above are hidden.
- **Build:** mental/compensate; G2-FL-2. a = tens 2-9, ones 1-5; b 6-9, b above ones. Answer: `rowStart;rest;result` `50;4;46`. id = a+b.

### 33. Fill to a Hundred · `tens-bonds-to-100`
- **Scene:** a fuel tank gauge 0 to 100 with some ten-bars in. **Friend:** Zwip carries bars.
- **Play:** tap to add or remove ten-bars (gauge unmarked above the start), then type how many tens were needed.
- **Right / Wrong:** right, the engine roars. Wrong, the tank is re-marked in tens.
- **Harder / 10:** T1 gauge marked; T2 marks only at 0 and 100; T3 starts like 35: tens and ones.
- **Build:** tens/bond100; G2-FL-3. start tens 1-9; T3 1-9 plus ones 1-9. Answer: `bars;ones;need` `6;0;6`, T3 `6;5;65`. id = start+tank shape (widen: T1 has 9 starts, add units 5).

### 34. Tens Leap Landing · `tens-jump-line`
- **Scene:** a launcher set "leap 3 tens" on a line from 0 to 100. **Friend:** Zwip is the passenger.
- **Play:** type the landing spot (or move the target ring by ±10 and ±1), then "Launch".
- **Right / Wrong:** right, touchdown in the ring. Wrong, the flight shows each ten as an arc.
- **Harder / 10:** T1 from a whole ten; T2 from any number, forwards or backwards; T3 past 100 on a longer line, or "how many tens to land on 83?".
- **Build:** tens/pmTens; G2-FL-3. a 10-99, leap 1-9 tens, result 0-190. Answer: the number. id = start+leap+dir.

### 35. Crate Convoy · `syllabus-g2-adds-subtracts-multiples-of-10`
- **Scene:** a convoy of crates of ten; more arrive or some leave. **Friend:** Zwip flags them through.
- **Play:** plus and minus whole crates on the far platform, then type the total of items.
- **Right / Wrong:** right, the convoy departs. Wrong, crates are counted "ten, twenty, thirty".
- **Harder / 10:** T1 `30 + 20`; T2 `80 − 50`; T3 hundreds (`300 + 400`) with crates of a hundred.
- **Build:** operon mental/tens; G2-FL-3, G1-OP-7. unit 10 (T3 100); a 2-5 | 2-9 | 2-9 units, result 1-10 units. Answer: the number. id = a+b+sign.

### 36. Fact and Its Giant Twin · `fact-grows-tens`
- **Scene:** two consoles, one small, one giant, and loose number tiles. **Friend:** Zwip blows up the giant one.
- **Play:** tap tiles into `_ + _ = _` on each console.
- **Right / Wrong:** right, the small fact projects onto the giant. Wrong, rods on the giant do not match cubes on the small one.
- **Harder / 10:** T1 addition, 6 tiles; T2 subtraction; T3 two extra trap tiles (`7` and `700`).
- **Build:** tens/derive; G2-FL-11. parts 1-9, whole ≤ 10. Answer: `a,b,c;A,B,C`; addends in either order. id = fact+sign.

### 37. Shrink the Fact · `derived-fact-match`
- **Scene:** a screen shows `80 − 50 = 30` and a shrink ray. **Friend:** Zwip holds the ray.
- **Play:** fire, then type the three numbers of the small fact.
- **Right / Wrong:** right, the screen shrinks to fit. Wrong, your fact is blown up again and compared.
- **Harder / 10:** T1 tens sums; T2 tens differences; T3 hundreds (`600 − 200`).
- **Build:** tens/derive; G2-FL-11. whole 4-10, both parts 1-9. Answer: `a;b;c`; turned addition accepted. id = fact+scale.

### 38. Card Hop to Target · `mental-hundreds-hop`
- **Scene:** a hopper on a 3-digit number, a flag, jump cards `+300 +100 +20 +10 +5 +1` and minus cards. **Friend:** Zwip plants the flag.
- **Play:** tap cards to hop, tap a played card to take it back, Check.
- **Right / Wrong:** right, flag reached; fewest cards gives a double streak (never required). Wrong, hundreds, tens and ones are compared.
- **Harder / 10:** T1 adding, no carries; T2 adding and taking away; T3 targets just under a hundred (`+300 −2`).
- **Build:** tens/hundreds; G2-FL-4. start 101-899; change hundreds 1-4, tens 1-4, ones 2-8; result 100-999. Answer: card list `+300,+20,+5`; any list that lands right. id = start+target.

### 39. Digit Dials · `mental-mix-challenge`
- **Scene:** a cargo lock with three wheels showing `472` and an order `+20`. **Friend:** Zwip reads the order.
- **Play:** turn the right wheel with minus and plus.
- **Right / Wrong:** right, the hatch opens. Wrong, the number is shown in blocks before and after your turn.
- **Harder / 10:** T1 one wheel, no carry; T2 two orders in a row; T3 orders that carry (`472 + 30`), so two wheels move.
- **Build:** tens/hundreds; G2-FL-4. n 101-899; part ones 2-8 | tens 10-40 | hundreds 100-400. Answer: the lock number `492`. id = n+orders.

### 40. Hundreds, Tens or Ones? · `which-digit-changes`
- **Scene:** three loading bins marked with a flat, a rod and a cube; cards like `472 + 300`. **Friend:** Zwip sorts too.
- **Play:** tap a card, tap a bin; 4 cards a round; then type one card's answer.
- **Right / Wrong:** right, bins seal. Wrong, the card's number is built and only the changing blocks move.
- **Harder / 10:** T1 adding; T2 taking away; T3 bin "two digits" for carries (`496 + 8`).
- **Build:** tens/digit; G2-FL-4. n 111-887; step 1-9 units of 1, 10, 100; no carry until T3. Answer: sorter string plus `;value`. id = cards.

### 41. Double Trouble Mirror · `double-trouble-mirror`
- **Scene:** a number in rods and cubes, a mirror copy beside it. **Friend:** Zwip holds the mirror.
- **Play:** "push together", trade ten cubes for a rod with a button, type the double.
- **Right / Wrong:** right, the blocks fuse. Wrong, tens are doubled, then ones, then added.
- **Harder / 10:** T1 to 20, no trade; T2 to 34 with trade; T3 to 50, type before pushing.
- **Build:** facts/double; G2-FL-5. n 11-24 | 15-34 | 26-50. Answer: the double. id = n.

### 42. Double Zone Parking · `near-doubles-detective`
- **Scene:** a parking zone "40 to 50" on a number line and a number dial. **Friend:** Zwip is the warden.
- **Play:** dial a number, "park": its double drives in.
- **Right / Wrong:** right, parked. Wrong, the double stops short or overshoots the zone.
- **Harder / 10:** T1 zones 10 wide; T2 zones 5 wide; T3 "the smallest (or biggest) number that fits".
- **Build:** facts/near; G2-FL-5. zone low even 10-90, high ≤ 100; dial 1-50. Answer: the number; any whose double is inside (T3: the one extreme). id = zone+mode.

### 43. Double or Half? · `syllabus-g2-doubles-halves-to-50`
- **Scene:** arrows between star pairs `17 → 34`, `86 → 43`. **Friend:** Zwip traces arrows.
- **Play:** tap an arrow, label it ×2 or ½; one pair per round is wrong: mark it and type the right number.
- **Right / Wrong:** right, the constellation lights. Wrong, the pair is shown as two bars.
- **Harder / 10:** T1 3 arrows up to 40; T2 4 arrows, up to 100; T3 traps that are "+10" or digit swaps.
- **Build:** facts/double and half; G2-FL-5 (also FL-6). h 6-20 | 11-50 | 16-50. Answer: `double,half,fix:36`. id = pairs.

### 44. Half It Hunt · `half-it-hunt`
- **Scene:** a clue "half of me is 43" and a long star strip. **Friend:** Zwip hunts.
- **Play:** jump along the strip by ±10 and ±1, tap "here".
- **Right / Wrong:** right, the star bursts. Wrong, the found number splits into two halves beside the clue.
- **Harder / 10:** T1 halves to 20; T2 to 50; T3 "half of half of me is 12".
- **Build:** facts/half; G2-FL-6. half 6-20 | 11-50 | T3 quarter 6-25. Answer: the number. id = clue.

### 45. Halving Machine · `halving-machine`
- **Scene:** a machine with a tens chute and a ones chute. **Friend:** Zwip cranks.
- **Play:** the number splits (`74` → `70` and `4`), type half of each, pull the joiner.
- **Right / Wrong:** right, the answer pops out. Wrong, the chute's blocks are dealt into two trays.
- **Harder / 10:** T1 even tens (`68`); T2 odd tens (`74`); T3 the child also does the split.
- **Build:** facts/half; G2-FL-6. n even 22-48 | 30-98 | 50-100. Answer: `halfTens;halfOnes;total` `35;2;37`. id = n.

### 46. The Halfway Flag · `midpoint-five-rule`
- **Scene:** a line between two tens on the bridge rail, a flag and arriving ships. **Friend:** Zwip holds the flag.
- **Play:** plant the flag halfway, then send each number to the lower or upper dock.
- **Right / Wrong:** right, docks light. Wrong, the steps to each ten are counted.
- **Harder / 10:** T1 2 ships, ticks shown; T2 3 ships including the halfway one (the flag says "halfway goes up"); T3 hundreds rails (`130` to `140`) without tick labels.
- **Build:** estimate/midpoint; G2-FL-7. lower ten 10-90 | 10-90 | 100-980. Answer: `flag;n1:up,...`. id = ten+numbers.

### 47. Tipping Point · `round-or-not-sort`
- **Scene:** a hill between two tens, a ball on numbered steps. **Friend:** Zwip rolls it.
- **Play:** move the ball to the asked step ("first that rolls up", or "last that rolls back"), let go.
- **Right / Wrong:** right, it rolls the right way. Wrong, it rolls and shows the distance to both tens.
- **Harder / 10:** T1 "first up"; T2 also "last back"; T3 hundred hills (`300` to `400`: 350, 349).
- **Build:** estimate/roundSort; G2-FL-7. lower ten 10-90 (9 hills × 2 questions), T3 100-900. Answer: the step. id = hill+question.

### 48. Sweep or Top Up · `round-to-ten-hop`
- **Scene:** ten-rods and loose cubes; a broom and a cube dispenser. **Friend:** Zwip holds the broom.
- **Play:** sweep cubes away or add cubes until only rods remain, then type the rounded number.
- **Right / Wrong:** right, rods stack. Wrong, both ways are counted and the shorter is shown.
- **Harder / 10:** T1 ones not 5; T2 ones 5 allowed ("five tops up" sign); T3 3-digit with flats.
- **Build:** estimate/roundHop; G2-FL-7. n 11-98 | 11-98 | 101-398 (nearest ten). Answer: `moved;rounded` `3;70`; the longer way is wrong. id = n.

### 49. About How Many Receipt · `about-how-many-receipt`
- **Scene:** a cargo receipt with 2 or 3 amounts. **Friend:** Zwip is the cashier.
- **Play:** beside each line set the nearest ten with ±10, then type the "about" total.
- **Right / Wrong:** right, the receipt prints. Wrong, the line rounded the wrong way shows on a line between its tens.
- **Harder / 10:** T1 2 lines; T2 3 lines; T3 lines ending in 5 and one "take away" voucher.
- **Build:** estimate/receipt, whole numbers instead of money; G2-FL-8. amounts 11-49 | 12-89 | 15-95. Answer: `r1,r2,r3;total`. id = amounts.

### 50. Estimate Then Add · `estimate-then-add`
- **Scene:** a number line flag and a sum `38 + 53`. **Friend:** Zwip marks the line.
- **Play:** plant the estimate with ±10, then type the exact sum.
- **Right / Wrong:** only the exact sum is judged; the flag's distance is shown. Wrong, tens and ones are added in steps.
- **Harder / 10:** T1 line with tens labelled; T2 ends only labelled; T3 `a − b`.
- **Build:** estimate/exact; G2-FL-8. a, b 21-89. Answer: `sum` (estimate kept, never judged). id = sum.

### 51. Lorry Load Check · `syllabus-g2-estimates-sum-to-nearest-10`
- **Scene:** a space lorry with a limit sign (100) and two loads. **Friend:** Zwip drives.
- **Play:** round each load, then "it fits" or "too heavy".
- **Right / Wrong:** right, the lorry leaves or waits. Wrong, both loads are placed on a 100 bar.
- **Harder / 10:** T1 clear cases; T2 totals near 80 and 120; T3 limits 150 or 200, three loads.
- **Build:** estimate/estSum; G2-FL-8. loads 12-98. Keep only cases where the rounded total and the exact total give the same verdict, and the rounded total is not equal to the limit. Answer: `r1,r2;fit` (`yes|no`). id = loads+limit.

### 52. Which Tank Holds More? · `product-magnitude-check`
- **Scene:** two fuel tanks labelled `4 × 19` and `3 × 31`. **Friend:** Zwip taps the glass.
- **Play:** round the two-digit number on each tank, tap the fuller tank.
- **Right / Wrong:** right, it glows. Wrong, the rounded groups are stacked as rods side by side.
- **Harder / 10:** T1 same number of groups (`4 × 19`, `4 × 31`); T2 different; T3 closer (rounded results 10 to 20 apart).
- **Build:** estimate/magnitude replaced by a × b comparison; G2-FL-9. a 2-5, b 11-49 not ending in 0 or 5; rounded and exact products must order the same way and differ. Answer: `r1;r2;A|B`. id = both.

### 53. Round-Up Rockets · `round-then-times`
- **Scene:** 3 to 5 rockets, each with 19 crates. **Friend:** Zwip loads.
- **Play:** turn each load's dial to the tidy ten (one dial moves all), type the ballpark total.
- **Right / Wrong:** right, launch. Wrong, rockets are counted in tens.
- **Harder / 10:** T1 loads 19, 21; T2 up to 48; T3 up to 98.
- **Build:** estimate/estProd; G2-FL-9. load 11-29 | 11-49 | 12-98 (not x0 or x5), rockets 2-5. Answer: `round;total` `20;80`. id = load+rockets.

### 54. Fix the Rounding · `syllabus-g3-estimates-by-rounding`
- **Scene:** an estimate sentence `38 + 53 ≈ 20 + 50` with one badly rounded number. **Friend:** Zwip frowns at it.
- **Play:** tap the bad number, dial it right.
- **Right / Wrong:** right, the sign relights. Wrong, the number sits on a line between its neighbours.
- **Harder / 10:** T1 tens; T2 tens, with take-away; T3 hundreds (`298 + 405`).
- **Build:** estimate/estSum; G2-FL-9, G3-FL-7. tens 12-98 | 12-98 | 120-960. Answer: `position;value`. id = sum+slot+wrong.

### 55. Digit Sleuth · `answer-detective`
- **Scene:** a solved sum `47 + 36 = 93` on a screen. **Friend:** Zwip has a magnifier.
- **Play:** run the check `93 − 36` (type it), tap the wrong digit, dial the right one.
- **Right / Wrong:** right, the digit flips. Wrong, the sum is rebuilt column by column.
- **Harder / 10:** T1 wrong tens digit; T2 either digit, with carries; T3 subtraction checked by adding.
- **Build:** check/detective; G2-FL-10. a, b 23-68. Exactly one digit of the answer changed. Answer: `check;place:digit` `57;t:8`. id = sum+place+digit.

### 56. Two-Lock Gate · `check-it-two-ways`
- **Scene:** a bridge gate with two locks, an estimate lock and an undo lock. **Friend:** Zwip has the keys.
- **Play:** fill `40 + 40 = _` in one and `83 − 36 = _` in the other.
- **Right / Wrong:** right, the gate lifts. Wrong, the lock that failed shows its line.
- **Harder / 10:** T1 rounded numbers given; T2 child rounds; T3 the sum shown may be wrong: after both locks, say "keep" or "fix".
- **Build:** check/inverse; G2-FL-10. a 23-68, b 19-47. Answer: `estimate;inverse` or `estimate;inverse;keep|fix`. id = a+b+shown.

### 57. Pick the Undo · `syllabus-g2-checks-answers-with-inverse-and-estimating`
- **Scene:** `72 − 38 = 34` and four addition cards. **Friend:** Zwip fans them.
- **Play:** tap the undoing card, type its total, then say whether the subtraction was right.
- **Right / Wrong:** right, the card slots in. Wrong, a part-whole bar shows the three numbers.
- **Harder / 10:** T1 correct sums; T2 look-alikes (`72 + 38`); T3 the shown answer can be wrong, and an addition to undo.
- **Build:** check/inverse; G2-FL-10, G2-PSR-9. a 53-88, b 19-47. Answer: `card;total;right|wrong`. id = sum+shown.

---

## G3: Table Flats

### 58. Fact Relay · `syllabus-g4-instant-table-fact-recall`
- **Scene:** relay pods: `4 → ×6 → ? → ÷3 → ?`. **Friend:** Zwip carries the baton.
- **Play:** type each result; it becomes the next pod's input.
- **Right / Wrong:** right, the baton flies on. Wrong, the broken leg shows as an array.
- **Harder / 10:** T1 × then ÷, tables 2-5; T2 3 legs, to 10; T3 4 legs with + table facts.
- **Build:** recall/table; G3-FL-1. every step a table fact or exact division, values ≤ 100. Answer: list `24,8`. id = chain.

### 59. Catch the Answer · `syllabus-g3-recalls-table-facts-quickly`
- **Scene:** a fact card and bubbles that bob in place. **Friend:** Zwip holds the net.
- **Play:** tap the right bubble to net it; 3 facts a round.
- **Right / Wrong:** right, netted. Wrong, the array for the fact builds row by row.
- **Harder / 10:** T1 tables 2, 5, 10; T2 to 10×10; T3 with divisions.
- **Build:** recall/table; G3-FL-1. a, b 2-10; 6 bubbles with near misses (±a, ±b). Answer: list `42,16,45`. id = facts.

### 60. Truth Belt · `syllabus-g4-instant-table-fact-judgment`
- **Scene:** a conveyor of fact cards and two hatches, "true" (tick) and "false" (cross). **Friend:** Zwip works the belt.
- **Play:** tap a card, tap a hatch; 5 cards; the belt waits.
- **Right / Wrong:** right, hatches shut. Wrong, the misjudged card shows its array.
- **Harder / 10:** T1 wrong facts far off; T2 off by one group; T3 off by 2 and divisions.
- **Build:** recall/judge; G3-FL-2. a, b 3-10; 1 to 4 false per round. Answer: sorter `c0:true,...`. id = cards.

### 61. Next Door Facts · `true-or-trap-facts`
- **Scene:** an array of 6 rows of 7 lit, "6 × 7 = 42". **Friend:** Zwip adds and removes rows.
- **Play:** add or remove a group to reach the neighbour asked, then type its product.
- **Right / Wrong:** right, the new row sparks. Wrong, rows are counted on from 42.
- **Harder / 10:** T1 one group, rows of 2 to 5; T2 to 10; T3 two groups away, or the column neighbour.
- **Build:** recall/judge; G3-FL-2. a, b 3-9. The array count is not shown. Answer: `rows;cols;product`. id = known+asked.

### 62. Landmark Lanes · `syllabus-g3-bridges-through-10-and-100`
- **Scene:** a ten lane (rod) and a hundred lane (flat); cards `68 + 7`, `396 + 8`. **Friend:** Zwip is at the junction.
- **Play:** send each card to the lane of the biggest landmark it crosses, then type one answer.
- **Right / Wrong:** right, lanes light. Wrong, the hop passes its landmark on a line.
- **Harder / 10:** T1 3 cards, adding; T2 with take-away; T3 near misses (`386 + 8` crosses a ten only).
- **Build:** bridge/add; G3-FL-3 (also FL-4). ten crossings: 2-digit or 3-digit; hundred crossings h 200-900, gap and rest 1-8. Answer: sorter plus `;value`. id = cards.

### 63. Start From the Finish · `ten-bridge-hop`
- **Scene:** a rocket landed on 75; its log says "hop 7, passing 70". **Friend:** Zwip rewinds.
- **Play:** set the hop from the finish back to the ten, then the rest, type the start.
- **Right / Wrong:** right, the rocket replays forwards. Wrong, your start flies forward and misses.
- **Harder / 10:** T1 the flight went up; T2 up or down; T3 3-digit.
- **Build:** bridge/hop; G3-FL-3. finish = ten ± (1-5), hop 2-9 crossing it; tens 20-90 (T3 120-890). Answer: `first;second;start` `5;2;68`. id = finish+hop+dir.

### 64. Slide the Stop · `hundred-bridge-hop`
- **Scene:** a long line from 100 to 1000 and `396 + 8`. **Friend:** Zwip pushes the stop marker.
- **Play:** slide the stop (±100) to the hundred crossed, type the first hop, the leftover and the result.
- **Right / Wrong:** right, streaks. Wrong, the line magnifies around the stop.
- **Harder / 10:** T1 adding; T2 taking away (`504 − 7`); T3 two-digit hops (`380 + 45`).
- **Build:** bridge/hop100; G3-FL-4. h 200-900; gap and rest 1-8 (T3 tens). Answer: `stop;first;rest;result`. id = sum.

### 65. Warp Shift · `syllabus-g3-multiplies-by-10-100-mentally`
- **Scene:** a place value rack (Th, H, T, O) with digit tiles for `47`, and a "×10" or "×100" warp. **Friend:** Zwip pulls the warp lever.
- **Play:** move each digit left with buttons, fill empty places with 0, Check.
- **Right / Wrong:** right, warp streak. Wrong, ten copies of each block regroup.
- **Harder / 10:** T1 ×10; T2 ×100; T3 3-digit ×10, and "? × 10 = 350".
- **Build:** blockopolis shift; G3-FL-5, G3-PV-6. n 2-99 | 2-99 | 2-999. Answer: the product (T3: the factor). id = n+factor+mode.

### 66. Tens Rod Rows · `tens-table-twist`
- **Scene:** a solar panel frame for rows of ten-rods, order `4 × 60`. **Friend:** Zwip hands rods.
- **Play:** plus and minus rows and rods per row, type the answer "in tens", then as a number.
- **Right / Wrong:** right, the panel powers up. Wrong, rods are counted as tens.
- **Harder / 10:** T1 to 5 × 50; T2 to 9 × 90; T3 `6 × ? = 420`.
- **Build:** tens/timesTens; G3-FL-6. a 2-5 | 2-9, b 2-5 | 2-9 (×10). Answer: `rows;rods;tens;number` `4;6;24;240`; rows and rods may be swapped. id = a+b+mode.

### 67. Ballpark Bingo · `ballpark-bingo`
- **Scene:** a 3×3 bingo screen of round totals; problems are called. **Friend:** Zwip calls.
- **Play:** tap the square for each of 3 problems to make your marks.
- **Right / Wrong:** right, the line flashes. Wrong, each number rounds on a line between hundreds.
- **Harder / 10:** T1 adding; T2 with take-away; T3 squares 100 apart and numbers near 50 (`349`, `351`).
- **Build:** estimate/estSum; G3-FL-7. numbers 120-960 rounded to hundred, results > 0; squares distinct. Answer: list of squares in call order `700,300,500`. id = problems.

### 68. Same Estimate · `round-and-multiply-guess`
- **Scene:** a target "about 300" and six cargo cards `49 × 6`, `52 × 6`, `61 × 4`. **Friend:** Zwip holds the target.
- **Play:** tap every card whose rounded product is the target.
- **Right / Wrong:** right, they load. Wrong, each card shows its rounded form.
- **Harder / 10:** T1 same multiplier; T2 mixed; T3 look-alikes (`35 × 6` rounds to 240, not 180).
- **Build:** estimate/estProd; G3-FL-8. a 12-98 rounded to ten (5 up), b 3-9; 2 to 4 right cards, at least 2 wrong. Answer: card ids `c0,c3`. id = target+cards.

### 69. Build the Route · `partition-or-compensate`
- **Scene:** step cards `47`, `+30`, `+6` (plus a trap) and a track with slots. **Friend:** Zwip lays track.
- **Play:** tap cards into order, type the result.
- **Right / Wrong:** right, the ship rides the track. Wrong, the route is flown and stops short.
- **Harder / 10:** T1 split route; T2 jump-and-back (`62 − 30 + 1` for `62 − 29`); T3 trap card `−1` against `+1`.
- **Build:** mental/compensate; G3-FL-9. base 34-97, b 19-69, result 1-150. Answer: `cards;result` `47,+30,+6;83`; any route of the offered cards equal to the sum. id = sum+cards.

---

## G4: Strategy Straight

### 70. Missing Tens · `syllabus-g4-calculates-tens-and-thousands-mentally`
- **Scene:** a broken code `30 × __ = 1 200` and a dial. **Friend:** Zwip reads the console.
- **Play:** set the leading digit and the number of zeros, "try".
- **Right / Wrong:** right, the code unlocks. Wrong, the product you made is shown beside the target in a place chart.
- **Harder / 10:** T1 gap a multiple of ten; T2 of a hundred; T3 division gaps.
- **Build:** tens/timesTens; G4-FL-1. digits 2-9, powers 1-2, products ≤ 90 000. Answer: the number. id = equation+gap.

### 71. Zero Stack · `zero-count-sprint`
- **Scene:** `30 × 40`, the basic fact `12` on a crate, a stack of zero rings. **Friend:** Zwip stacks rings.
- **Play:** add or remove zeros after the fact, then Check. No timer.
- **Right / Wrong:** right, the tower glows. Wrong, the factors split into `3 × 4 × 10 × 10`.
- **Harder / 10:** T1 2 zeros in all; T2 3 or 4; T3 facts that end in 0 (`50 × 40`: fact 20, then 2 zeros).
- **Build:** tens/zeros, counting zeros added after the basic fact; G4-FL-1. d 1-9 × 10 or 100. Answer: the product `1200`. id = factors.

### 72. Round Note Change · `near-ten-jump`
- **Scene:** a fuel till: cost `99`, `298`; you hold round notes of fuel credits. **Friend:** Zwip is at the till.
- **Play:** hand over the round note, set the change (or extra) and type the total.
- **Right / Wrong:** right, the till rings. Wrong, the overpayment is shown as a bar past the cost.
- **Harder / 10:** T1 +9, +99; T2 +98, +298; T3 a little over (`+101`, `+302`): pay the extra.
- **Build:** mental/compensate; G4-FL-2. base 120-780; add 99, 98, 199, 298, 101, 302. Answer: `note;correction;total` `100;-1;445`. id = sum.

### 73. Fix the Correction · `syllabus-g4-rounding-compensation-mentally`
- **Scene:** a flight log `502 − 298 → 502 − 300 − 2`. **Friend:** Zwip spots smoke.
- **Play:** tap the wrong step, flip its sign or change its size, type the result.
- **Right / Wrong:** right, smoke clears. Wrong, the jumps are drawn on a line.
- **Harder / 10:** T1 wrong sign, adding; T2 subtracting; T3 wrong size.
- **Build:** mental/compensate; G4-FL-2. base 120-780; b within 2 of 100, 200, 300. Answer: `correction;result` `+2;204`. id = sum+wrong step.

### 74. Double-Half Machine · `double-half-machine`
- **Scene:** two cylinders `16 × 25` with halve and double levers. **Friend:** Zwip works the levers.
- **Play:** press "halve left, double right" (or the other way), undo, stop when easy, type the product.
- **Right / Wrong:** right, the machine hums. Wrong, the rectangle is cut and restacked to show the area unchanged.
- **Harder / 10:** T1 `× 5`; T2 `× 25`, `× 50`; T3 two or three presses.
- **Build:** mental/dh; G4-FL-3. even 12-48 (×4 multiples for 25) with 5, 25, 50; 15, 35 in T3. Lever refuses to halve an odd number. Answer: `product`; any press path. id = pair.

### 75. Slice and Restack · `syllabus-g4-uses-doubling-and-halving-to-simplify`
- **Scene:** a solar sheet drawn as a grid rectangle `18 × 5`. **Friend:** Zwip cuts.
- **Play:** tap the side to halve, "slice and stack", until one side is round, type the area.
- **Right / Wrong:** right, the sheet unfurls. Wrong, rows are counted in tens.
- **Harder / 10:** T1 one cut; T2 two cuts (`36 × 25`); T3 type the new sides before the cut.
- **Build:** mental/dh; G4-FL-3. sides: even 12-44 with 5 | 25 | 15, 35. Answer: `w;h;area`; any halve-double pair with the same area and one side a multiple of 10 counts. id = sides.

### 76. High or Low? · `syllabus-g4-estimates-products-and-quotients`
- **Scene:** `48 × 6` rounded to `50 × 6`, a gauge with the estimate marked. **Friend:** Zwip watches the needle.
- **Play:** type the estimate, say "the real answer is higher" or "lower", then slide-check.
- **Right / Wrong:** right, needle goes there. Wrong, the extra or missing columns of the array flash.
- **Harder / 10:** T1 rounding up; T2 both ways; T3 both factors two-digit, one rounded.
- **Build:** estimate/estProd; G4-FL-4, G4-FL-5, G3-FL-8. a 12-98 not ending 0, b 3-9 (T3 11-19). Answer: `estimate;higher|lower`. id = a+b.

### 77. Bracket the Answer · `round-then-multiply-bet`
- **Scene:** `48 × 6` with a low flag and a high flag on a long gauge. **Friend:** Zwip flies between them.
- **Play:** set both flags with ±10 and ±100.
- **Right / Wrong:** right, the exact value lands inside; a tighter bracket gives a brighter streak. Wrong, it lands outside, shown with `40 × 6` and `50 × 6`.
- **Harder / 10:** T1 2-digit × 1-digit; T2 larger; T3 2-digit × 2-digit.
- **Build:** estimate/estProd; G4-FL-4. a 12-98, b 3-9 (T3 11-49). Right: low < exact < high and high − low ≤ 10·b (T3 the four-rounded bounds). Flags start at 0. Answer: `low;high`. id = a+b.

### 78. Friendly Fit · `compatible-numbers-match`
- **Scene:** `412 ÷ 8` and docking numbers `400`, `410`, `420`, `480`. **Friend:** Zwip docks.
- **Play:** tap the friendly number, type the estimate.
- **Right / Wrong:** right, clean docking. Wrong, the groups of 8 leave a gap or a remainder.
- **Harder / 10:** T1 2-digit ÷ 1-digit; T2 3-digit; T3 the divisor is rounded too (`412 ÷ 79`).
- **Build:** estimate/estQuot; G4-FL-5. d 3-9, q 2-9 × 10, a = d·q ± 1..3; only one bubble divides exactly and is near (within 5%). Answer: `friendly;estimate` `400;50`. id = a+d.

### 79. Trick Maker · `strategy-picker`
- **Scene:** a trick card (round and adjust / double-half / basic fact and zeros / split) and number tiles. **Friend:** Zwip deals.
- **Play:** tap tiles and a sign into `_ ○ _` that the trick makes easy, then type its answer.
- **Right / Wrong:** right, the trick plays out. Wrong, the trick is tried on your numbers and shows why it does not help.
- **Harder / 10:** T1 2 tricks; T2 4; T3 bigger tiles with decoys.
- **Build:** mental/strategy; G4-FL-6. Rules: round-adjust: one number within 2 of a multiple of 10 or 100, with + or −; double-half: ×, one of 5, 25, 50 with an even number; zeros: × of two multiples of 10; split: + of two two-digit numbers without near-round. Answer: `a,op,b;result`; every expression meeting the rule counts. id = trick+tiles.

### 80. Trick Lanes · `mental-or-paper-sort`
- **Scene:** three lanes with trick icons; calculation cards wait at the top. **Friend:** Zwip directs.
- **Play:** tap a card, tap a lane; 4 cards.
- **Right / Wrong:** right, lanes glow. Wrong, the card is worked with your lane's trick and with the easy one.
- **Harder / 10:** T1 two lanes; T2 three; T3 a "use paper" lane (`3 847 + 2 968`).
- **Build:** mental/headOrPaper widened; G4-FL-6. Lane pools of 12 or more, unambiguous: near-round (`346 + 99`), double-half (`16 × 25`), zeros (`30 × 40`), paper. Answer: sorter. id = cards.

### 81. Fact Family Tiles · `fact-family-match`
- **Scene:** three tiles `11`, `12`, `132` beside `11 × 12 = 132`. **Friend:** Zwip juggles them.
- **Play:** tap tiles into `_ ÷ _ = _`, then into the second division.
- **Right / Wrong:** right, the family orbits together. Wrong, the array is split by your divisor.
- **Harder / 10:** T1 to 5×12; T2 to 12×12; T3 a factor hidden (`? × 12 = 132`).
- **Build:** recall/families; G4-FL-7. a, b 3-12, a ≠ b. Answer: `c,a,b;c,b,a`; either order of the two divisions. id = a+b.

### 82. Grid Zoom · `times-table-fact-sprint`
- **Scene:** a 12×12 star grid shown in four quadrants, target `132`. **Friend:** Zwip holds the lens.
- **Play:** tap a quadrant to zoom, tap the cell (cells are blank; row and column headers only).
- **Right / Wrong:** right, the cell's array shines. Wrong, your cell shows its product.
- **Harder / 10:** T1 to 6×6; T2 to 10×10; T3 to 12×12, plus "find two cells".
- **Build:** recall/table; G4-FL-7. any cell with the product counts. Answer: `r×c` `11x12` (T3 two, `,`). id = product+mode.

---

## G5: Percent Pit Stop

### 83. Slice the Rectangle · `split-and-multiply-race`
- **Scene:** a solar sail `48 × 6` with a cut line. **Friend:** Zwip cuts.
- **Play:** move the cut with ±10 and ±1, type each part's area, then the sum.
- **Right / Wrong:** right, sail opens. Wrong, the failing part shows its grid.
- **Harder / 10:** T1 to 29; T2 to 69; T3 to 98.
- **Build:** mental/splitMult; G5-FL-1. a 13-29 | 13-69 | 23-98, b 3-9. Answer: `cut;p1;p2;total`; any cut with right parts counts. id = a+b.

### 84. Whole From the Parts · `syllabus-g5-multiplies-two-digit-by-one-digit-mentally`
- **Scene:** two engine parts `240` and `48`, and candidate products. **Friend:** Zwip reassembles.
- **Play:** tap the product they came from, type the whole.
- **Right / Wrong:** right, engine starts. Wrong, your product is split to show other parts.
- **Harder / 10:** T1 3 candidates; T2 4 close ones (`48 × 6`, `46 × 8`, `42 × 8`); T3 type both factors.
- **Build:** mental/splitMult; G5-FL-1. a 13-98 not ending 0, b 3-9; parts (tens·b, ones·b). Answer: `a x b;total`; T3 any pair giving exactly those parts. id = a+b.

### 85. Place Value Blitz · `tens-and-hundreds-blitz`
- **Scene:** a place chart to ten-thousands, digit tiles and zero tiles, `70 × 300`. **Friend:** Zwip fills the chart.
- **Play:** tap tiles into columns.
- **Right / Wrong:** right, `21 000` blazes. Wrong, the factors split into digit fact and tens.
- **Harder / 10:** T1 `× 10`; T2 `40 × 600`; T3 division `24 000 ÷ 60`.
- **Build:** tens/timesTens; G5-FL-2. digits 2-9, powers 1-2; result ≤ 810 000. Answer: the number. id = expression.

### 86. Zero Shuffle · `zeros-sidestep`
- **Scene:** two asteroids `70 × 300` with zeros that can hop across, plus four cards. **Friend:** Zwip nudges zeros.
- **Play:** move zeros with arrows, then tap every card with the same product.
- **Right / Wrong:** right, matches orbit. Wrong, each card's product is written.
- **Harder / 10:** T1 one zero moves; T2 two or three; T3 traps with one zero more or less.
- **Build:** tens/timesTens; G5-FL-2. 2 or 3 right cards, at least 1 wrong. Answer: card ids `c0,c2`. id = base+cards.

### 87. Under, Exactly, Over · `decimal-pairs-to-one`
- **Scene:** three bays "< 1", "= 1", "> 1"; pair cards `0.6 + 0.7`. **Friend:** Zwip weighs them.
- **Play:** tap a card, tap a bay; 4 cards.
- **Right / Wrong:** right, bays close. Wrong, the pair fills a ten-strip.
- **Harder / 10:** T1 tenths; T2 hundredths (`0.45 + 0.55`); T3 `0.6 + 0.39`.
- **Build:** mental/decPartners; G5-FL-3. addends 0.1-0.9 | 0.05-0.95 | 0.01-0.99; each bay used in most rounds. Answer: sorter `c0:under,c1:one,...`. id = pairs.

### 88. Jug Pour · `syllabus-g5-calculates-simple-decimals-mentally`
- **Scene:** a fuel jug and a scoop labelled `2.5 L`, order "4 scoops". **Friend:** Zwip pours.
- **Play:** tap the scoop that many times (the jug has no level marks until Check), type the total.
- **Right / Wrong:** right, the jug glows. Wrong, the levels appear scoop by scoop.
- **Harder / 10:** T1 `0.5`, `1.5`; T2 `2.5`, `0.25`, `1.2`; T3 `0.3 + 0.45` two different scoops.
- **Build:** mental/decimals; G5-FL-3. scoop × 2-10. Answer: `scoops;total` `4;10`. id = scoop+count.

### 89. Link the Facts · `known-fact-derive-puzzle`
- **Scene:** a lit fact `4 × 3 = 12`, a target `4 × 0.3`, link tiles `÷10`, `×10`, `÷100`, `×100`. **Friend:** Zwip connects cables.
- **Play:** tap the link, type the new answer.
- **Right / Wrong:** right, current flows. Wrong, your link is applied to 12 and compared on an array.
- **Harder / 10:** T1 one factor tenths; T2 tens or hundredths; T3 both changed (two links).
- **Build:** mental/deriveFact; G5-FL-4. a, b 2-9. Answer: `links;value` `d10;1.2`; any links with the same overall factor. id = fact+target.

### 90. Stack the Shares · `unit-fraction-first`
- **Scene:** a fuel bar of 24 cut in eighths, one share lit "⅛ of 24 = 3". **Friend:** Zwip stacks.
- **Play:** tap to stack copies of the share to make `3/8`, type the total.
- **Right / Wrong:** right, the stack fits. Wrong, the bar shades your number of shares beside 3/8.
- **Harder / 10:** T1 halves, quarters; T2 eighths, fifths, tenths; T3 the share value is typed first.
- **Build:** mental/unitFrac; G5-FL-4. den 3,4,5,6,8,10, n 2 to den−1, share 2-9. Answer: `copies;total` `3;9`. id = n+den+whole.

### 91. Ten Percent Stacks · `percent-from-ten-percent-builder`
- **Scene:** a cargo of 360 with 10%, 5% and 1% blocks. **Friend:** Zwip stacks.
- **Play:** plus and minus blocks to reach the percent, type the amount.
- **Right / Wrong:** right, loaded. Wrong, the cargo is cut in ten with each block's value.
- **Harder / 10:** T1 multiples of 10; T2 with 5%; T3 with 1%.
- **Build:** mental/pctBuild; G5-FL-5. base 40, 60, 80, 120, 200, 360; p 10-60 | 15-85 | 1-99 with whole result. Answer: `percentBuilt;amount`. id = p+base.

### 92. Percent Slide · `syllabus-g5-finds-common-percentages-mentally`
- **Scene:** `360` on a place rail with a decimal point puck. **Friend:** Zwip flicks the puck.
- **Play:** slide the point for 10% or 1%, then type the asked percent.
- **Right / Wrong:** right, the puck sparks. Wrong, the digits move one column at a time.
- **Harder / 10:** T1 10%; T2 1%, 50%, 25%; T3 20%, 75%, and decimals (`1%` of `250`).
- **Build:** mental/pct; G5-FL-5. base 40-500; p 10 | 1, 50, 25 | 20, 75, 1. Answer: `value` `3.6`. id = p+base.

### 93. Two Tanks · `halve-the-halve`
- **Scene:** a tank of 80 and two empty tanks. **Friend:** Zwip turns the taps.
- **Play:** "pour half" into the next tank, type each level.
- **Right / Wrong:** right, all three bubble. Wrong, the level is shown against a half mark.
- **Harder / 10:** T1 multiples of 20; T2 to 200 and `60` (15); T3 "and three quarters is?".
- **Build:** mental/halveHalve; G5-FL-6. base multiple of 4, 20-400. Answer: `half;quarter` (T3 `;threeQuarters`). id = base.

### 94. Sale Shelf · `quarter-and-three-quarters-shop`
- **Scene:** space shop tags `80` with a "¼ off" sticker. **Friend:** Zwip shops.
- **Play:** fold the price bar in half and half again, take a quarter away, type the price to pay.
- **Right / Wrong:** right, sold. Wrong, the bar shows four equal parts.
- **Harder / 10:** T1 pay ¼; T2 pay ¾; T3 `25% off`, `75% off`, decimals (`30` → `22.50`).
- **Build:** mental/pct; G5-FL-6. price 20-200 multiple of 4 (T3 any even). Money shown with `F.money`. Answer: `quarter;pay` `20;60`. id = price+sticker.

### 95. Dial the Factors · `round-then-calc-estimator`
- **Scene:** `4.8 × 52` with a dial under each factor. **Friend:** Zwip reads the gauge.
- **Play:** dial each factor to a friendly number, type the estimate.
- **Right / Wrong:** right, gauge locks. Wrong, the factor badly rounded shows on a line.
- **Harder / 10:** T1 2-digit × 1-digit; T2 decimals; T3 2-digit × 2-digit.
- **Build:** estimate/estProd; G5-FL-7. factors 1.2-9.8 and 12-98 (not x5 endings). Friendly = nearest whole (one digit) or nearest ten. Answer: `f1;f2;estimate` `5;50;250`. id = factors.

### 96. Size Order · `syllabus-g5-estimates-before-calculating`
- **Scene:** three or four calculation crates. **Friend:** Zwip lines them up.
- **Play:** tap crates in order, smallest estimate first.
- **Right / Wrong:** right, a ramp of light. Wrong, each crate shows its rounded product.
- **Harder / 10:** T1 3 crates far apart; T2 4; T3 estimates 1.5 times apart.
- **Build:** estimate/magnitude; G5-FL-7. factors 0.6-9.8 and 11-98; neighbouring estimates differ by at least ×1.5 and exact order equals estimate order. Answer: list `c2,c0,c1`. id = crates.

### 97. Right Size Door · `answer-in-the-right-ballpark`
- **Scene:** three airlock doors `24.96`, `249.6`, `2 496` for `4.8 × 52`. **Friend:** Zwip knocks.
- **Play:** dial a rounded estimate, then open a door.
- **Right / Wrong:** right, airlock opens. Wrong, the door's number is compared with the estimate on a ×10 scale.
- **Harder / 10:** T1 whole numbers; T2 one decimal; T3 two decimals.
- **Build:** estimate/magnitude; G5-FL-8. doors = exact, ×10, ÷10. Answer: `estimate;door` `250;249.6`; any estimate within a factor 1.5 of exact. id = factors.

### 98. Move the Point · `ten-times-too-big-spotter`
- **Scene:** a damaged readout `4.8 × 52 = 2 496` with a point puck. **Friend:** Zwip holds the spanner.
- **Play:** slide the point left or right, or leave it, then Check.
- **Right / Wrong:** right, readout repaired. Wrong, the rounded product is shown beside your value.
- **Harder / 10:** T1 ten times too big; T2 too small; T3 some readouts already right.
- **Build:** estimate/tooBig; G5-FL-8. a 1.2-9.9, b 12-98; shown = exact × 10^k, k −2..2. Answer: the value `249.6`. id = a+b+k.

---

## G6: Power Peak Circuit

### 99. Square Side Sprint · `square-sprint`
- **Scene:** a landing pad of area 144 on a grid. **Friend:** Zwip paces the edge.
- **Play:** stretch the square with minus and plus, type the side. No next pad until Next.
- **Right / Wrong:** right, the pad lights. Wrong, your side builds a square of another area.
- **Harder / 10:** T1 to 10; T2 to 12; T3 to 15, and cubes (volume 27).
- **Build:** recall/square, inverted; G6-FL-1. side 2-10 | 3-12 | 4-15; cubes 2-5. The grid cells are not drawn until Check. Answer: the side. id = area+shape.

### 100. Square Pairs · `square-memory-pairs`
- **Scene:** face-down star cards. **Friend:** Zwip flips with you.
- **Play:** flip two, keep a power with its value.
- **Right / Wrong:** pairs glow; a mismatch shows both values, then turns back. The round is won when all are paired.
- **Harder / 10:** T1 3 pairs of squares; T2 4 pairs; T3 6 pairs with cubes.
- **Build:** recall/squarePick; G6-FL-1. n² for 2-15, n³ for 2-6; no two cards in a round with equal value (8² and 4³ both 64). Answer: matched pairs `13^2:169,...`. id = card set.

### 101. Grain Piles · `chessboard-grains`
- **Scene:** a chessboard with grain doubling square by square; loose piles `256`. **Friend:** Zwip carries sacks.
- **Play:** tap a pile, tap its square.
- **Right / Wrong:** right, the pile settles. Wrong, the doubling is replayed up to that square.
- **Harder / 10:** T1 squares 1-6, first ones filled; T2 to 10; T3 to 12, only square 1 filled.
- **Build:** recall/grains; G6-FL-2. square k holds 2^(k−1); 3 piles. Answer: `pile:square,...`. id = squares+anchors.

### 102. Anchor Ladder · `doubling-ladder`
- **Scene:** a tall ladder with rung `2⁸ = 256` lit. **Friend:** Zwip climbs.
- **Play:** "double" climbs, "halve" goes down, type each new value, stop at the target.
- **Right / Wrong:** right, Zwip reaches the flag. Wrong, the bad rung wobbles with the step from its neighbour.
- **Harder / 10:** T1 1-2 rungs up; T2 up or down; T3 jump of 3, or `2¹⁰`.
- **Build:** recall/pow2; G6-FL-2. anchor k 4-10, target k 3-12. Answer: values in climb order `512,1024`. id = anchor+target.

### 103. Fermi Quest · `fermi-quest`
- **Scene:** a telescope on a big question and a size scale of tens. **Friend:** Zwip asks.
- **Play:** round each given fact to one digit with dials, then type your estimate.
- **Right / Wrong:** right (same size, within a factor 3), the star falls on the scale. Wrong, the facts are multiplied out in steps.
- **Harder / 10:** T1 two facts; T2 three; T3 no dials, pick the facts.
- **Build:** estimate/fermi widened; G6-FL-3. 12 or more questions per tier (seconds in a day, minutes in a week, breaths in an hour, days old at 10, pages in a shelf of books, seats in 40 rockets ...), each with its facts stored so the reference product is exact. Answer: the number. id = question+numbers.

### 104. Zoomia Fact Chain · `fermi-chain-builder`
- **Scene:** a question and fact tiles, some useless. **Friend:** Zwip links the chain.
- **Play:** tap useful tiles, round each to one figure with dials, "multiply".
- **Right / Wrong:** right, the chain lights. Wrong, a useless or badly rounded tile falls off with its reason icon.
- **Harder / 10:** T1 2 useful of 4; T2 3 of 5; T3 3 of 6 with a tempting wrong unit.
- **Build:** estimate/fermiChain; G6-FL-3. 12 or more chains per tier with varied numbers (`23` per row, `18` rows ...). Answer: `tiles;rounded;product` `a,c;20,20;400`. id = chain+numbers.

### 105. Ballpark Bouncer · `ballpark-bouncer`
- **Scene:** a space station door; cards with claimed answers. **Friend:** Zwip is the doorman's mate.
- **Play:** for 3 cards, type a rounded check, then "let in" or "bounce".
- **Right / Wrong:** right, doors open and shut. Wrong, the rounded product is set beside the claim.
- **Harder / 10:** T1 claims ×10 off; T2 ×10 both ways; T3 decimals, claims 30% off with a close check.
- **Build:** estimate/magnitude; G6-FL-4. a, b 12-98 (T3 decimals); false claims ×10, ÷10 (T3 ±30%); estimate accepted within 25% of exact. Answer: `e1:in,e2:out,...`. id = cards.

### 106. Estimate Before You Press · `estimate-before-you-press`
- **Scene:** a number line and a big "=" button. **Friend:** Zwip hovers over the button.
- **Play:** slide the marker to where `38 × 52` should land, then press.
- **Right / Wrong:** right, the answer lands in your zone (±15%). Wrong, the rounded product is drawn on the line.
- **Harder / 10:** T1 line with labelled thousands; T2 ends only; T3 decimals and division.
- **Build:** estimate/magnitude; G6-FL-4. a, b 12-98; marker starts at 0, step = line/100. Answer: marker value. id = expression.

### 107. Three Way Check · `three-way-check`
- **Scene:** three robot pilots with answers to `34 × 26`. **Friend:** Zwip referees.
- **Play:** check by a second method (split: type the two parts), then tap the robot that disagrees.
- **Right / Wrong:** right, the robot reboots. Wrong, the split is shown in full.
- **Harder / 10:** T1 one robot ×10 off; T2 off by 10 or 100; T3 off in the tens partial.
- **Build:** check/threeWay; G6-FL-5. a, b 12-49; two robots agree on the right value. Answer: `p1;p2;robot`. id = a+b+wrong.

### 108. Undo to Verify · `undo-to-verify`
- **Scene:** a reverse conveyor: `17 → ×6 → +14 → 116`. **Friend:** Zwip flips the belt.
- **Play:** tap inverse gears in reverse order, type each value, then "matches" or "does not".
- **Right / Wrong:** right, the start number rolls out. Wrong, your gears run forward and miss.
- **Harder / 10:** T1 one step; T2 two steps; T3 three steps, some finished results are wrong.
- **Build:** check/undo; G6-FL-5. start 12-68, steps +, −, × 2-9, exact ÷. Answer: `gears;values;yes|no`. id = chain+shown.

---

## No grade: the four drills

These four have no grade, no catalogue row and five tiers. They are the app's plain practice exercises (saved progress keys `addition`, `subtraction`, `multiplication`, `division`). Designed for completeness; **do not build until the owner says so** (see spec 106). The frame has 3 tiers: T1 = tiers 1-2, T2 = tier 3, T3 = tiers 4-5.

### 109. Launch Pad Plus · `mental-addition`
- **Scene:** two fuel pods joining. **Friend:** Zwip waits to lift off.
- **Play:** type the sum on the pad.
- **Right / Wrong:** right, lift off. Wrong, tens rods and unit cubes join and are counted.
- **Harder / 10:** as below.
- **Build:** local generator. T1 1-digit + 1-digit (with and without carry) | T2 2-digit + 1-digit, no carry | T3 2- or 3-digit with carry. Answer: the sum. id = a+b.

### 110. Cargo Drop · `mental-subtraction`
- **Scene:** a hold of crates, some beamed away. **Friend:** Zwip beams.
- **Play:** type how many remain.
- **Right / Wrong:** right, hatch shuts. Wrong, a number line counts up from the smaller number.
- **Harder / 10:** as below.
- **Build:** local generator. T1 within 18 | T2 2-digit − 1-digit, no borrow | T3 2- or 3-digit with borrowing; never negative. Answer: the difference. id = a+b.

### 111. Engine Arrays · `mental-multiplication`
- **Scene:** rows of thrusters. **Friend:** Zwip fires them.
- **Play:** type the product.
- **Right / Wrong:** right, they flare in rows. Wrong, the array is counted row by row.
- **Harder / 10:** as below.
- **Build:** local generator. factors T1 0-5 | T2 0-10 | T3 0-12, and 11-20 × 0-9. Answer: the product. id = a+b.

### 112. Deal the Stars · `mental-division`
- **Scene:** stars to share between ships. **Friend:** Zwip deals.
- **Play:** type how many each ship gets.
- **Right / Wrong:** right, ships fly off. Wrong, the stars are dealt one each in turn.
- **Harder / 10:** as below.
- **Build:** local generator, exact only. T1 divisor 1-5, quotient 0-5 | T2 1-10 | T3 1-12, and divisor 1-9 with quotient 11-20. Answer: the quotient. id = dividend+divisor.

---

## Check

### Maths, engine and plan problems (fixed in the designs above, to confirm)

| Game | Problem | Fix |
|---|---|---|
| 59, 71, 82, 99, others | The plan sets a clock ("before time runs out", "drifts away", "as fast as they can"). | All untimed. |
| 1, 3, 4, 5, 11-14 | Built K/G1 games have small pools (as few as 3 to 8 questions in tier 1): 10 different is not possible. | Wider ranges or layouts per Build line. |
| 3, 6 (K) | "Doubles to 5 + 5" has only 5 facts. | Numbers repeat with a new layout: owner to accept. |
| 32 Row-Break | On a 1-100 board the row starts at 51, but the bridge is at 50. | Board rows 0-9. |
| 47 Tipping Point | The answer is always "ten + 5", only 9 hills. | Also "last that rolls back" and hundred hills. |
| 51 Lorry | Rounding can give the opposite verdict to the exact total. | Such cases are excluded. |
| 52 Which Tank | Engine draws 2-digit × 2-digit (far above G2). | a × near-ten comparison. |
| 49 Receipt | Engine uses dollars-and-cents rounded to whole; the plan says round to a ten. | Whole numbers, nearest ten. |
| 62 Landmark Lanes | `396 + 8` crosses a ten and a hundred. | Rule: the biggest landmark crossed. |
| 68 Same Estimate | "Rounds to 300" depends on which factor is rounded. | Only the two-digit factor, shown on the sign. |
| 71 Zero Stack | Engine counts zeros of the product; the plan counts zeros added after the fact (differs for `50 × 40`). | Plan's meaning; the answer is the product. |
| 79, 80 Tricks | `47 + 8` fits two strategies. | Only unambiguous cards, or any rule-fitting build. |
| 82 Grid Zoom | 144 cells do not fit a phone at 44 px. | Quadrant zoom. |
| 100 Square Pairs | 8² and 4³ are both 64. | Never in the same round. |
| 103 Fermi Quest | Engine has 8 fixed questions. | 12 or more per tier with varying facts. |

### Can be won by guessing

- **Two or three choices:** 4, 40, 43, 51, 60, 87. Fix: several cards per round, plus a typed value (40, 43, 51).
- **Pick one of several:** 59, 68, 84, 97. Fix: 3 facts per round (59), all matching cards (68), type the whole (84), estimate first (97).
- **Keep pressing until it works:** 38, 48, 74, 75, 102. Judged on Check or on each typed rung; nothing shows "done" before.
- **1 in 2 parts of an answer:** 57 keep/wrong, 76 higher/lower: always paired with a typed number.

### Too alike

| Games | How they differ |
|---|---|
| 9, 10 | Count on with a die / count back with a gear. |
| 11, 12 | Choose a partner card / move cans into a ten-frame. |
| 13, 14 | Complete a mirror half / reverse a machine. |
| 15, 16 | Find the wrong note / dock sums by nearest double. |
| 21, 28, 29 | Set two hops / choose a tool / pack crates. |
| 22, 23, 31, 32 | Back hops / crates / repair a log / hundred board. |
| 24, 25, 36, 37 | Match / build with rods / arrange tiles / shrink. Closest set on the island: if fewer are ever wanted, merge 37 into 36. |
| 46, 47, 48 | Plant halfway / find the tipping step / move blocks. |
| 55, 56, 57 | Find a digit / two checks / pick the inverse. |
| 70, 71, 85, 86 | Missing factor / add zeros / build in a chart / match products. |
| 72, 73 | Do the compensation / repair one. |
| 74, 75 | Levers / cut a rectangle. |
| 105, 106 | Accept or reject a claim / place an estimate. |

### Age fit

- **K:** all eight are built without reading; keep numerals to 10 (20 in Fold and Fair Trucks T3).
- **G1:** 27 (two routes, written steps) and 26 (two-digit ± two-digit) are G3-level work filed in G1 (`regrade`). Keep tier 1 without regrouping.
- **G2:** 39 and 54 reach hundreds only in tier 3; 52 and 53 are multiplication by rounding, the upper edge of G2.
- **G4:** 82 and 81 use tables to 12 × 12; tier 1 stays to 6.
- **G6:** 103 and 104 are reading heavy: one short line per tile, speaker button.

### Catalogue and competency points (report only, nothing changed)

- Catalogue rows with no own competency id (all K and most G1 FL skills) are fine; activity `competencyIds` are kept as they are.
- G2-FL-4, FL-7 and FL-11 use `add-subtract-one-digit-to-two-digit` though they are about hundreds, rounding and derived facts.
- G6-FL-1, FL-2 use `multiplies-two-digit-by-one-digit-mentally` for squares, cubes and powers of 2; G5-FL-6 and FL-4 too.
- G4-FL-7 (tables to 12 × 12) uses `calculates-tens-and-thousands-mentally`.
- Activity grade differs from the id: 28 (`g2`, G2, listed in G1-FL-7, plays G1 ranges), 24 (`g2`, G1), 27 (`g3`, G1), 54 (`g3`, G2), 58 and 60 (`g4`, G3). Activity `activity.json` grade decides the variant.
- `syllabus-g2-adds-subtracts-multiples-of-10` uses the Operon generator and `syllabus-g3-multiplies-by-10-100-mentally` the Blockopolis one, and neither has a Zoomia plan entry: the titles Crate Convoy (35) and Warp Shift (65) are new.
- Four `mental-*` activities are in no catalogue row.
