# Numeria: scene designs for the 165 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a game had a maths or
design problem, the design already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Numeria is a toy-box village of counting things: meadows, a river, bridges and signposts. Tizon the fire sheep is
exploring and needs a way through; every solved puzzle lights a lantern on the path.

| Grade | Place | Variant | Where Tizon is | Games |
|---|---|---|---|---|
| K | Counting Creek | k | paddling stones at the creek, among otters, ducks and frogs | 54 |
| G1 | Lantern Meadow | g1 | on the meadow path with a ten-rod backpack | 22 |
| G2 | Market Bridge | g2 | crossing the hundred-plank bridge to market | 24 |
| G3 | Stepping-Stone Valley | g3 | down the valley where the road counts in thousands | 16 |
| G4 | Signpost City | g4 | in the square, under the million signs | 14 |
| G5 | Cloud Observatory | g5 | on the tower: billions above, frost below | 17 |
| G6 | Mirror Lake | g6 | on the frozen lake where the line runs both ways | 16 |
| (none) | Old Toy Shed | meadow | sorting out old toys (unlisted activities) | 10 |

165 games; no other grade or activity is added.

## Shared by all games

- **Screen (390x700):** goal card with a speaker button at the top, one play area where the maths happens, controls
  under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place, minus and plus, a number pad.
  Dragging and finger drawing are optional extras, never the only way. `answer()` is non-null as soon as anything is set.
- **Tizon:** waits at the edge of the play area, never covers an object, never hints.
- **Right:** a lantern lights on Tizon's path and Tizon hops forward. **Wrong:** the lantern stays dim, the play area
  replays the count slowly, the child tries again.
- **K:** playable without reading. The goal is spoken at the start of each round (speaker button repeats it); controls
  are pictures, dots and numerals. Words appear only as decoration.
- **No live readout of the judged quantity** (running total, marker value, nest count). It appears after Check.
- **Rounds:** 10 per game, all different, no timers, no score for speed. Chance never decides right or wrong. Animals
  may move, but what is judged is fixed when the round starts.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **Notation:** thousands: en `3,070,400`, fr `3 070 400` (narrow no-break space). Decimal: en `0.75`, fr `0,75`.
  Negatives use the true minus `−`. Temperatures `−4 °C`. Ordinals en `1st 2nd 3rd`, fr `1er 2e 3e` (`1re` for a
  feminine noun). Judged strings are language-neutral: digits, `-` for minus, dot decimal, no separators; `judge()` also
  accepts `−` and a comma.
- **Frame:** `worlds/numeria/` exists (theme and world.json, used by the `_template` starter game); it has no shell yet.
- **Art:** lanterns, stones, toys, number plates, bridges, drawn in SVG with theme tokens.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tiers 1 to 3 written
  T1 | T2 | T3. Rounds 1 to 3 use the simplest sub-case, later rounds add the twists.
- **id** = game key plus every number and variant of the question. The shell re-rolls a repeated id; where a source is
  narrow (1st to 5th, I to XII, teens) vary objects, sides and direction so there are far more than 10 ids.
- **Answer strings:** one number `37`; several fields `a;b`; a row `3,5,8`; card sorting uses `F.sorter` format
  `card:bin,...` (or set matching pairs `number-count`).
- **"Family"** is the old generator in `shared/world-games/<family>.ts` (K: the scene component
  `shared/scenes/world/<Name>Game.tsx` already draws it). It is a source of ranges, rules and wrong-answer reasons.
  Port what you need; `index.ts` is deleted. The old engine used one pick from options: the designs replace picking
  with doing wherever possible.

## Keepsakes: one lantern per skill

Each catalogue skill keeps a lantern with its own motif and shape. K-NS-1..16: stair, finger, die, circle of stones,
empty basket, scales, apple, numeral, arrow, footprint, gap, crown, two halves, rosette, pencil, ten-rod. G1-NS-1..11:
duckling, backwards arrow, lily pad, hand, post box, word card, medal, plus-one, crocodile, flag, jar. G2-NS-1..10:
plank, cheque, stairs, road flag, drum, train, rocket, block, clock, pair of shoes. G3-NS-1..9: sign, ladder, gate,
telescope, frog, coin, Roman stone, thermometer, lift. G4-NS-1..8: paint brush, podium, comma, ruler, tower, rupee-style
comma, snowflake, climber. G5-NS-1..7: billion block, mountain, ranking board, newspaper, mirror, lift button, one line.
G6-NS-1..8: rope, divider machine, relay baton, reef, jump card, ring, magnifier, two lifts.

---

## K: Counting Creek (variant k)

Every K game ports the rules of its existing creek family, so ranges below are the engine's own. T4 in a family is not
used (tiers are 1 to 3).

### Counting aloud and one-to-one

#### 1. Balloon Pop Parade · `count-the-teens`
- **Scene / Friend:** balloons with numbers bob above the meadow; Tizon waits to walk under them.
- **Play:** pop balloons in counting order. Right pops sparkle; a wrong balloon only wobbles (not a try until Check).
- **Right / Wrong:** all popped in order, Check lights the lantern. Wrong, the row of popped numbers is read back.
- **Harder / 10:** T1 1-10 | T2 a run of 8 starting 8-15 | T3 a run of 10 ending 21-30, shuffled positions.
- **Build:** family next (steps 1); K-NS-1. answer = popped numbers in order `8,9,10`. id = run.

#### 2. Robot Skips a Number · `preschool-count-to-thirty`
- **Scene / Friend:** a tin robot counts aloud on the bridge; Tizon listens.
- **Play:** robot says one number per tap of "Next word"; tap "Stop!" at the first wrong word, then pick the number it should have said.
- **Right / Wrong:** right, the robot bows. Wrong, the count replays with each number lit.
- **Harder / 10:** T1 from 1, word before stays, only skips, stop at 2-11 | T2 start 8-19, only current word | T3 start 16-23, up to 30, also repeats and "thirty" for thirteen/twenty.
- **Build:** family robotcount (`RobotCountGame.tsx`); K-NS-1. answer `position-number` e.g. `5-13`. id = start+slip.

#### 3. Fruit Basket Count · `preschool-how-many-all-together`
- **Scene / Friend:** fruit on a cloth, a basket beside Tizon.
- **Play:** tap each fruit to move it into the basket (a voice counts), then tap the numeral.
- **Right / Wrong:** right, Tizon carries the basket. Wrong, fruit hop out one by one with the count.
- **Harder / 10:** T1 2-5 | T2 4-8, mixed fruit | T3 7-12, numerals only, no dots.
- **Build:** family fruitbasket (`FruitBasketGame.tsx`); K-NS-2. answer = total (only after all fruit are in). id = fruit set+n.

#### 4. Last Number Tag · `preschool-how-many-last-tag`
- **Scene / Friend:** an otter counts animals; a rack of number tags; Tizon holds the rack.
- **Play:** tap "count" to let the otter count one animal at a time, then tap the tag that says how many.
- **Right / Wrong:** right, the tag hangs on the group. Wrong, the last number word is said again with its animal.
- **Harder / 10:** T1 2-6, counted ones keep a tag | T2 4-10, counted ones hide in reeds | T3 two kinds counted one after the other, asked about one. Rack always holds more tags than said (6 or 10).
- **Build:** family lasttag; K-NS-2. answer = number. id = kind+counts+asked.

#### 5. Touch Once · `preschool-one-to-one`
- **Scene / Friend:** pond critters, some overlapping slightly; Tizon on the bank.
- **Play:** tap each once (a star appears; a second tap buzzes and is remembered), press Done, the pond hides, tap how many.
- **Right / Wrong:** right, the critters line up. Wrong, untouched or twice-touched critters flash.
- **Harder / 10:** T1 3-5 spread | T2 6-10 close | T3 one kind only among 3-5 others.
- **Build:** family touchonce; K-NS-2. answer = `n` when each touched once, else `miss:k` / `twice:k`; example = n. id = kind+n+layout.

### See it at a glance

#### 6. Dot Snap · `dot-pattern-snap`
- **Scene / Friend:** an otter turns cards on a stump; Tizon rings a bell when the child snaps.
- **Play:** tap "Next card" or "SNAP!"; snap each card with the same amount as the one before, drawn another way. Then Check.
- **Right / Wrong:** right, matched pairs stick together. Wrong, the run is laid out with each amount shown.
- **Harder / 10:** T1 1-5, previous stays in view | T2 3-8, previous turned over | T3 4-10, neighbours differ by one. 2-3 snaps per round; card turning is untimed.
- **Build:** family dotsnap (`DotSnapGame.tsx`); K-NS-3. answer = snapped places from 1 `3-6`, or `0`. id = card amounts.

#### 7. Flash Dots · `preschool-flash-dots`
- **Scene / Friend:** fireflies light up over lily pads; Tizon covers its eyes then looks.
- **Play:** tap "Look" (a glance, repeatable), then tap the pad with the number.
- **Right / Wrong:** right, fireflies settle on the pad. Wrong, the picture stays lit and groups into "five and more".
- **Harder / 10:** T1 1-5 die faces or fingers in order | T2 1-5 scattered, shorter | T3 6-10 as five and some, two dice or hands.
- **Build:** family fireflyflash; K-NS-3. answer = number; pads 1-5 or 1-10. id = picture+n.

#### 8. Ten-Frame Rebuild · `ten-frame-flash`
- **Scene / Friend:** a picture flashes on a slate; an empty ten-frame of pebbles; Tizon passes pebbles.
- **Play:** tap "Look", then tap spaces to place or remove pebbles, Check.
- **Right / Wrong:** right, the frame glows. Wrong, the picture and frame show side by side.
- **Harder / 10:** T1 copy a frame of 1-5 | T2 die face or fingers (1-5) | T3 6-10. Any spaces count.
- **Build:** family tenflash; K-NS-3. answer = pebble count. id = picture kind+n.

### Same count, zero, more and fewer

#### 9. Still the Same? · `preschool-still-the-same`
- **Scene / Friend:** ducks on the grass and pond; Tizon asks "did any leave?".
- **Play:** tap "Move them": ducks form a ring, bunch or spread; some may visibly walk out or swim in. Tap "Same" or "Different" on two ponds, then Check.
- **Right / Wrong:** right, both ponds cheer. Wrong, the move replays with ducks numbered.
- **Harder / 10:** T1 4-7, nothing / one out / one in | T2 8-12, one out and one in | T3 13-19, several both ways. Half keep the number.
- **Build:** family stillsame (`StillSameGame.tsx`); K-NS-4. Two ponds per round (guessing 1 in 4). answer `same;different`. id = both ponds' start+change.

#### 10. Tricky Rows · `preschool-which-row-has-more`
- **Scene / Friend:** Otter's row and Beaver's row of things; Tizon between them.
- **Play:** tap the row with more, or the "=" stone. Tapping things to mark them is allowed as a helper.
- **Right / Wrong:** right, the winning row marches. Wrong, things pair off one to one, leftovers glow.
- **Harder / 10:** T1 3-8, rows start together, differ 2-3 | T2 6-12 differ 1-2 | T3 11-20 on two lines. A third equal.
- **Build:** family trickyrows; K-NS-4. answer `top|bottom|same`. id = counts+spacing+thing.

#### 11. Cottage Count Sort · `same-in-a-circle`
- **Scene / Friend:** gnome groups and cottages with number doors; Tizon guides gnomes home.
- **Play:** tap a group, tap a cottage.
- **Right / Wrong:** right, lights come on in the cottages. Wrong, the odd group is counted gnome by gnome at its door.
- **Harder / 10:** T1 3-8, 2 cottages two apart, number and dots | T2 6-13, 3 cottages, numbers | T3 11-20, 2 cottages one apart, count the gnomes already in each yard, 3 groups.
- **Build:** family cottagesort; K-NS-4. answer = sorter `g1:h1,...`. id = group sizes+shapes.

#### 12. Empty Basket · `preschool-empty-basket`
- **Scene / Friend:** a basket of apples; Tizon eats until full.
- **Play:** tap apples to feed Tizon until it shakes its head, then tap the number stone for what is left (0 first).
- **Right / Wrong:** right, the basket flips to show it. Wrong, the basket empties out one by one.
- **Harder / 10:** T1 0-4 apples, stones with dots | T2 0-5 beside pears that stay, numerals | T3 asked about apples, pears or bananas (never there). About 4 in 10 are zero.
- **Build:** family emptybasket; K-NS-5. answer = number. id = fruit counts+asked.

#### 13. Zero Gate · `preschool-is-zero-a-number`
- **Scene / Friend:** a beaver's gate lets only numbers through; Tizon holds the gate.
- **Play:** tap a card, then "gate" or "reeds"; then tap the card saying how many frogs sit on the pads (often none).
- **Right / Wrong:** right, the gate swings. Wrong, the misplaced card floats back and is named aloud.
- **Harder / 10:** T1 5 cards, 0-3 and pictures | T2 6 cards, 0-5 and letters | T3 7 cards, 0-10, letters and signs, count one kind only. 0 always among the cards.
- **Build:** family zerogate; K-NS-5. answer = sorter `card:bin,...;n`. id = card set+frog count.

#### 14. More, Fewer, Same Chute · `preschool-which-has-more`
- **Scene / Friend:** rafts carry two groups down the creek to three chutes; Tizon waves them on.
- **Play:** for each raft tap the chute: more, fewer or same (arrow and size pictures, spoken).
- **Right / Wrong:** right, rafts splash through. Wrong, the groups line up one above the other.
- **Harder / 10:** T1 3 rafts, 1-5, neat lines | T2 4 rafts, 3-7 loose | T3 4 rafts, 5-10, differ by one.
- **Build:** family morechute; K-NS-6. answer = chute per raft `m,f,s`. id = all pairs.

#### 15. Make It Fair · `preschool-same-or-not`
- **Scene / Friend:** two plates of berries for two friends; Tizon fetches from a bush.
- **Play:** tap plus or minus spaces on a plate until both have the same; Check.
- **Right / Wrong:** right, both friends eat. Wrong, berries pair off, extra ones hop.
- **Harder / 10:** T1 1-5 | T2 3-7, gap up to 3 | T3 5-10, one tight and one spread; some start already equal (change nothing).
- **Build:** family makefair; K-NS-6. answer `a;b` (accept any equal pair that keeps the fixed plate as the family rules). id = start counts+layouts.

#### 16. Pair Them Up · `preschool-compare-groups`
- **Scene / Friend:** frogs and lily pads (or ducks and hats) face each other; Tizon between.
- **Play:** tap one of each to link them, then tap the group with more, or "same".
- **Right / Wrong:** right, pairs dance. Wrong, links redraw and the leftover glows.
- **Harder / 10:** T1 2-5, neat rows | T2 4-7 loose | T3 6-10, differ by one.
- **Build:** family pairup; K-NS-6. answer `left|right|same`; links are free. id = counts+kinds+layout.

### Give exactly n, numerals

#### 17. Picnic Plates · `grab-a-handful`
- **Scene / Friend:** plates with number cards, one pile of acorns; Tizon sets the table.
- **Play:** tap a plate to add an acorn, tap its acorn to take one back.
- **Right / Wrong:** right, a bell per plate. Wrong, only the wrong plate counts its acorns aloud.
- **Harder / 10:** T1 2 plates to 5, dots on cards | T2 3 plates to 10 | T3 teen number and two plates already begun (one over, one under).
- **Build:** family picnic; K-NS-7. answer `a,b,c` acorns per plate. id = wanted+start.

#### 18. Give Me Some · `preschool-give-n`
- **Scene / Friend:** an animal's bowl and a feeder; the animal asks for a number; Tizon works the feeder.
- **Play:** tap to drop one treat, tap the bowl to take one out; "Done".
- **Right / Wrong:** right, the animal munches. Wrong, treats jump out as they are counted.
- **Harder / 10:** T1 1-5 | T2 6-10 | T3 two kinds, each with its own number (2-7).
- **Build:** family feed; K-NS-7. answer `n` or `a;b`. id = animal+treats+numbers.

#### 19. Leave Exactly · `preschool-take-n`
- **Scene / Friend:** a boat of animals at the jetty; Tizon waits to sail.
- **Play:** tap riders to step off until the boat holds the asked number; tap a rider on the jetty to put it back; "Sail".
- **Right / Wrong:** right, the boat leaves. Wrong, riders are counted and the extra one waves.
- **Harder / 10:** T1 keep 1-3 of up to 5 | T2 up to 10 | T3 two kinds, keep some of each.
- **Build:** family boat (`leaveboat.ts`, `LeaveBoatGame.tsx`); K-NS-7. answer = riders left `n` or `a;b`. id = kinds+start+keep.

#### 20. Numeral Twins · `preschool-numeral-twins`
- **Scene / Friend:** numbered lily pads and ponds of fish; Tizon holds the string.
- **Play:** tap a number, tap its pond. One card has no twin.
- **Right / Wrong:** right, strings glow. Wrong, the pond on a bad line counts its fish.
- **Harder / 10:** T1 3 lines, 0-6 | T2 4 lines, 3-12 in ten-boxes | T3 up to 20 with a pair ten apart and one apart.
- **Build:** family creektwins; K-NS-8. answer `number-fish` pairs, smallest number first, `2-2,5-5`. id = card set.

#### 21. Key the Number · `preschool-show-the-number`
- **Scene / Friend:** creek animals and a blank name tag; Tizon holds the tag.
- **Play:** count, then tap digit keys to write how many; "erase" key.
- **Right / Wrong:** right, the tag clips on. Wrong, animals hop into ten-frames and are counted.
- **Harder / 10:** T1 0-10 in one ten-frame | T2 10-20 in two frames | T3 11-20 in uneven rows or a mixed pond (one kind).
- **Build:** family numbertag; K-NS-8. answer = digits typed. id = layout+kind+n.

#### 22. Number Hunt · `preschool-number-hunt`
- **Scene / Friend:** a sign, cards among reeds and fish; Tizon holds the net.
- **Play:** tap every card matching the sign, then Check.
- **Right / Wrong:** right, the cards fly into the net. Wrong, missed cards rustle, wrong ones show their ten-frame.
- **Harder / 10:** T1 6 cards, 0-9 | T2 8 cards, to 20, two under leaves | T3 9 cards, sign 11-20, look-alikes (ten more/less, 6 and 9), three leaves.
- **Build:** family numberhunt; K-NS-8. Sign dots and cards numerals, or the reverse. answer = picked card places `1,4`. id = sign+cards.

### One more, one less; counting on and back

#### 23. Pop-Up One More · `pop-up-one-more`
- **Scene / Friend:** bubbles rise from the creek; a card says +1 or −1 (stone picture); Tizon blows bubbles.
- **Play:** in each row tap the bubble with the new number.
- **Right / Wrong:** right, bubbles pop into lanterns. Wrong, stones are added or removed under the number.
- **Harder / 10:** T1 one row to 10 with dots, mostly more | T2 three rows to 10 | T3 three rows 9-20 (cross 10, reach 20, teens).
- **Build:** family bubbletrail; K-NS-9. answer `a,b,c`. No number repeats in a round. id = rows.

#### 24. Neighbour Houses · `preschool-neighbour-houses`
- **Scene / Friend:** three houses in a street, one numbered; Tizon delivers plates.
- **Play:** tap a plate, tap an empty house.
- **Right / Wrong:** right, doors open. Wrong, footsteps count along the street.
- **Harder / 10:** T1 middle given 1-9, dots | T2 middle 9-19, often at a ten | T3 an end house given, up to 20; spare plates one past each end and ten away.
- **Build:** family nextdoor; K-NS-9. answer `left,mid,right`. id = first+given.

#### 25. Tower Up, Tower Down · `preschool-one-more-less`
- **Scene / Friend:** a stone tower with a sign; Tizon carries stones.
- **Play:** tap add or take a stone, then hang the number plate that fits.
- **Right / Wrong:** right, a flag tops the tower. Wrong, stones are counted from the bottom.
- **Harder / 10:** T1 all in view 1-10 | T2 wrapped tower, to 20, also "change the stones to fit the sign" (may be no change) | T3 also undo Otter's change.
- **Build:** family onestone; K-NS-9. answer `move;number` (`add;7`, `leave;5`). id = task+number.

#### 26. Frog Hops Back · `preschool-count-backward`
- **Scene / Friend:** a frog on numbered lily pads, in no order; Tizon on the far bank.
- **Play:** tap pads in backward order.
- **Right / Wrong:** right, the frog reaches Tizon. Wrong, the path replays and pauses at the jump.
- **Harder / 10:** T1 from 3-6 to 0, dots | T2 from 7-10 to 0 | T3 from 11-20 down 4-6 steps to a flag, with pads beyond it.
- **Build:** family frogback; K-NS-10. answer `6,5,4,...`. id = start+stop+layout.

#### 27. Cover and Count On · `preschool-count-on-from`
- **Scene / Friend:** ducks under a leaf marked with their number, loose ducks beside it.
- **Play:** tap each loose duck, then tap the number stone it gets; the last is the total.
- **Right / Wrong:** right, the leaf lifts and all ducks match. Wrong, the leaf lifts and they are counted on.
- **Harder / 10:** T1 3-6 hidden + 1-3 | T2 6-12 + 2-4, stones mixed | T3 11-16 + 4-5.
- **Build:** family leafducks; K-NS-10. answer = numbers given `7,8,9`. id = hidden+loose.

#### 28. Hidden Bag · `preschool-hidden-bag`
- **Scene / Friend:** Tizon's marble bag by the water.
- **Play:** tap the bag; a marble jumps out with a splash and is gone; tap the number left.
- **Right / Wrong:** right, the bag opens to show it. Wrong, marbles return one by one, counting back.
- **Harder / 10:** T1 4-5 start, 2-3 out | T2 6-9, 2-4 | T3 9-12, 3-5. About 1 in 4 empties to 0.
- **Build:** family marblebag; K-NS-10. answer = number. id = start+out.

#### 29. Rocket Countdown · `rocket-countdown`
- **Scene / Friend:** a toy rocket on the jetty; Tizon in the capsule.
- **Play:** tap the next lower number each step; the screen fades; at a set step the rocket asks which number it is on; count on down and tap LAUNCH at zero.
- **Right / Wrong:** right, lift-off with a flame trail. Wrong, the countdown replays.
- **Harder / 10:** T1 from 3-6 | T2 7-10 | T3 11-20, only the start shown.
- **Build:** family rocket; K-NS-10. answer `said;launchedAt` (number at the check, step of launch). id = start+checkAt.

### Order, compare, parts

#### 30. Line Up the Cards · `line-up-the-cards`
- **Scene / Friend:** stepping stones with cards, some washed away; Tizon waits to cross.
- **Play:** tap a card, tap a stone; leave a stone empty for each lost card, then make that card with plus/minus.
- **Right / Wrong:** right, Tizon crosses. Wrong, the line is counted aloud and stops at the break.
- **Harder / 10:** T1 5 stones in 0-6, 1 lost, dots | T2 6 stones in 0-10 | T3 7 stones, 2 lost. Ends never lost.
- **Build:** family cardline; K-NS-11. answer = the row `0-1-2`. id = row+lost.

#### 31. Missing Card · `missing-card-hard`
- **Scene / Friend:** cards pegged on a washing line close together; Tizon holds pegs.
- **Play:** tap the + where the counting jumps, then tap the lost number.
- **Right / Wrong:** right, the card pegs in. Wrong, the line is read with a pause at each neighbour pair.
- **Harder / 10:** T1 5 cards in 0-8, dots | T2 7 cards in 0-10 | T3 whole 0-10 with two lost, ends too (two lines of cards on a phone).
- **Build:** family cardgap; K-NS-11. answer = finished row `0-1-2`. id = row+gaps.

#### 32. Track Repair · `preschool-number-track`
- **Scene / Friend:** a toy train track of numbered tiles, mixed up, one missing.
- **Play:** tap two tiles to swap them; set the missing number with plus/minus.
- **Right / Wrong:** right, the train runs. Wrong, the train stops at the first bad joint.
- **Harder / 10:** T1 5 places, neighbours swapped, dots | T2 7 places, far swap | T3 8 places, two swaps.
- **Build:** family trackfix; K-NS-11. answer = track `0-1-2`. Missing tile never first or last. id = start track.

#### 33. Wrong Crown Hunt · `number-showdown`
- **Scene / Friend:** pairs of frog knights with numbers, some crowns on the wrong one.
- **Play:** tap a frog to give or take the crown of its pair.
- **Right / Wrong:** right, the knights bow. Wrong, both numbers stack as pebble towers side by side.
- **Harder / 10:** T1 3 pairs far apart, number path | T2 4 close pairs, twins (no crown) | T3 4 very close, one not yet crowned. Some rounds crown the smaller. At least one right and one wrong crown.
- **Build:** family crownfix; K-NS-12. answer = crown side per pair `L,R,none`. id = pairs+rule.

#### 34. Beat the Number · `preschool-bigger-number`
- **Scene / Friend:** numbered fish; the otter holds a target number.
- **Play:** tap every fish bigger than the target, then Check.
- **Right / Wrong:** right, fish jump. Wrong, target and wrong fish shown as pebble rows.
- **Harder / 10:** T1 5 fish, gaps of 2+, number path | T2 6 fish with the target and its neighbours | T3 two targets (beat both).
- **Build:** family beatfish; K-NS-12. answer = picked numbers sorted `6,9`. id = target+fish.

#### 35. Crocodile Mouth · `preschool-bigger-smaller-same`
- **Scene / Friend:** a friendly crocodile between two numbers; Tizon feeds it.
- **Play:** tap to turn the mouth left, right or shut; missing-number rows also take a card.
- **Right / Wrong:** right, it chomps a lantern. Wrong, pebble rows appear under both numbers.
- **Harder / 10:** T1 three mouths, far apart, number path | T2 close, one row reversed (pick the number) | T3 three rows with a missing number.
- **Build:** family crocmouth; K-NS-12. answer = per row `mouth` or `card`. Any card that makes the row true is accepted. id = rows.

#### 36. Slide the Divider · `decompose-to-ten`
- **Scene / Friend:** a row of pebbles with a twig stick; Tizon writes splits on leaves.
- **Play:** move the stick with arrows, record both parts, find new ways; "Keep" each way.
- **Right / Wrong:** right, leaves line up as a list. Wrong, the repeated or wrong way is shown against the pebbles.
- **Harder / 10:** T1 whole 4-6, 2 ways | T2 6-8, one part under a leaf, 3 ways | T3 8-10, hidden part, all ways.
- **Build:** family splitstick; K-NS-13. answer = ways by smaller part `1,2,3`. id = whole+stick start.

#### 37. Make the Whole · `preschool-another-way`
- **Scene / Friend:** turtle pads and a raft marked with a number.
- **Play:** tap two pads to load the raft, then another pair; T3 tap "no more ways".
- **Right / Wrong:** right, the raft sails. Wrong, turtles are counted on the raft.
- **Harder / 10:** T1 4-6 in sight, seats, 2 ways | T2 6-8 numbers with dots, 3 ways | T3 8-10 numbers only.
- **Build:** family turtleraft; K-NS-13. answer = smaller parts `1,2`, plus `;done` in T3. id = whole+pads.

#### 38. Two Hands · `preschool-two-hands`
- **Scene / Friend:** two big cartoon hands; Tizon keeps a list.
- **Play:** tap fingers up and down, tap "Keep", find another way.
- **Right / Wrong:** right, hands clap. Wrong, raised fingers are counted one by one.
- **Harder / 10:** T1 whole 3-5, dots, 2 ways | T2 5-7, every way, not told how many | T3 6-9, fingers in mittens with counts.
- **Build:** family twohands; K-NS-13. answer = kept ways `1+4,2+3`, any order. id = whole+rule.

### Places and writing

#### 39. Colour the Nth · `preschool-colour-the-nth`
- **Scene / Friend:** identical toy boats in a line by a flag; Tizon holds paint.
- **Play:** tap boats to paint them as the card says (spoken): a place or an amount.
- **Right / Wrong:** right, flags up. Wrong, boats are counted from the flag.
- **Harder / 10:** T1 5 boats, one job | T2 6, flag either side, 3rd-5th and last | T3 7 boats, two paints (red place, blue place or amount).
- **Build:** family paintboats; K-NS-14. answer = paint per boat `0,r,0,b,0`; any set of n boats for an amount. id = jobs+flag.

#### 40. Place or Amount? · `preschool-ordinal-or-count`
- **Scene / Friend:** duck photos with hats; signs "only the 3rd" (one duck with a ribbon picture) and "3 ducks" (three hats), spoken.
- **Play:** tap a photo, tap its sign (or "neither").
- **Right / Wrong:** right, photos hang on the line. Wrong, ducks in the wrong photo are counted from the flag.
- **Harder / 10:** T1 5 ducks, flag left | T2 6, either side | T3 8, flag per photo, numbers swapped round.
- **Build:** family ducksigns; K-NS-14. answer = sorter `p1:place,p2:amount`. id = photos.

#### 41. Race Places · `preschool-who-is-nth`
- **Scene / Friend:** swimmers race to a flag (frozen as a photo); Tizon is judge's helper.
- **Play:** tap a box, tap a ribbon (1st-5th, last) or a number (how many in front/behind).
- **Right / Wrong:** right, ribbons pinned. Wrong, swimmers light one by one from the flag.
- **Harder / 10:** T1 4 in a line, 1 place + 1 count | T2 5, flag either side | T3 separate lanes, 3 places + 1 count.
- **Build:** family racejudge; K-NS-14. answer = cards per box `2,0`; "last" and the last ribbon both accepted. id = order+asks.

#### 42. Spot the Backwards · `preschool-pick-the-right-way`
- **Scene / Friend:** a beaver's painted signs with dot counts; Tizon holds the brush.
- **Play:** tap a wrong digit to flip it back (or turn it over, or swap the two); leave good ones.
- **Right / Wrong:** right, signs hang. Wrong, the correct stroke path is traced over the bad sign.
- **Harder / 10:** T1 one digit, mirrored | T2 mirrored or upside down | T3 teens and 20, mirrored or swapped. Never test 0 or 8 mirrored.
- **Build:** family signfix; K-NS-15. answer = sign values as they look. id = signs+faults.

#### 43. Trace the Numeral · `trace-the-numeral`
- **Scene / Friend:** stepping stones on a 3x5 board; Tizon hops along the child's path.
- **Play:** tap stone after stone (buttons) to draw the numeral from the right start.
- **Right / Wrong:** right, the path blazes. Wrong, the model path replays.
- **Harder / 10:** T1 trace 1-9 along arrows | T2 grey shape of 0-9, choose start and direction | T3 count 0-15 fish and write it from memory, a box per digit.
- **Build:** family numtrace (`NumTraceGame.tsx`, accepted paths in `numtrace.ts`); K-NS-15. answer = stones per digit `0.3.6/..`. id = numeral+tier.

#### 44. Write the Teens · `trace-the-teens`
- **Scene / Friend:** a sand bank with two boxes; Tizon reads the teen word aloud.
- **Play:** draw both digits, ten first, stone by stone or by finger; arrows move the pencil.
- **Right / Wrong:** right, the tide keeps the number. Wrong, the model strokes draw over, ten first.
- **Harder / 10:** T1 trace faint digits | T2 empty boxes and a fish picture | T3 "ten and six more", no word to copy. 11-19 plus 20 (more than 10 ids).
- **Build:** family teenwrite (accepted strokes in `teenwrite.ts`); K-NS-15. answer = both stroke paths. id = n+tier.

#### 45. Skip-Count Hops · `skip-count-hops`
- **Scene / Friend:** a frog crosses the creek in equal hops; Tizon chants along.
- **Play:** tap the next landing pad (and name it from T2).
- **Right / Wrong:** right, the chant sings through. Wrong, the chant replays up to the bad landing.
- **Harder / 10:** hops of 2, 5, 10; T1 numbered pads (tens to 100) | T2 blank pads, name it | T3 hop size not told.
- **Build:** family hopchant; K-NS-16. answer `pad;number`. id = step+start+tier.

#### 46. Tens Staircase · `tens-staircase`
- **Scene / Friend:** a staircase of ten-rods; Tizon climbs each new step.
- **Play:** tap "add step", tap its number; stop at the flag.
- **Right / Wrong:** right, Tizon reaches the flag lantern. Wrong, rods light ten at a time with the chant.
- **Harder / 10:** T1 pick up to 100, signs stay | T2 one start sign, all tens offered, stop at flag | T3 no sign, count existing steps first.
- **Build:** family tensstairs; K-NS-16. answer = numbers given `40,50,60`. id = start+flag.

## G1: Lantern Meadow (variant g1)

Most G1 games replace a small hand-written bank (19 to 27 questions) with a generator. The six `syllabus-g1-*`
activities are local scripted games: their `index.ts` holds the ranges and wrong-answer reasons to reuse.

### Counting on and back, skip counting

#### 47. Duckling Parade · `count-on-hop-chart`
- **Scene / Friend:** ducklings wind along the meadow path; only the first wears a number; Tizon calls another.
- **Play:** tap the duckling that should wear the called number; tapped ducklings can show a pebble to keep your place.
- **Right / Wrong:** right, it quacks and the line lights. Wrong, numbers appear one by one from the first.
- **Harder / 10:** T1 start 1-20, 2-5 on | T2 start 23-60, 4-9 on | T3 start 96-117, crosses a ten, up to 120.
- **Build:** local (variants start/hop in index.ts); G1-NS-1. answer = duckling position. id = start+target.

#### 48. Fix the Number Chart · `missing-number-chart-patch`
- **Scene / Friend:** a number chart path with fallen pieces (L, row, column shapes); Tizon holds them.
- **Play:** tap a piece, tap its hole.
- **Right / Wrong:** right, the path closes. Wrong, the row and column neighbours light (+1 across, +10 down).
- **Harder / 10:** T1 1-30, 2 row pieces | T2 to 70, 3 pieces, column pieces | T3 to 120, L pieces, 3 holes and 1 spare.
- **Build:** new generator, chart 10 wide; G1-NS-1. answer = sorter `piece:hole`. Pieces that fit two holes are not generated. id = holes.

#### 49. Backwards Dot Castle · `backwards-stairs`
- **Scene / Friend:** numbered dots on a slate; lines draw a lantern, tent, boat or castle.
- **Play:** tap dots counting backwards from the start number.
- **Right / Wrong:** right, the picture colours in. Wrong, the line breaks at the first skip.
- **Harder / 10:** T1 8 dots from 10-30 | T2 10 dots from 40-90 crossing a ten | T3 12 dots from 100-120.
- **Build:** new; 10 pictures as point lists; G1-NS-2. answer = dot order `83,82,81`. id = picture+start.

#### 50. Crack the Ten · `count-back-rocket`
- **Scene / Friend:** a number muncher, ten-rods and loose cubes; Tizon hands cubes.
- **Play:** tap a loose cube to feed it; when none are left tap a rod to crack it; after the asked bites set the dial to what is left.
- **Right / Wrong:** right, muncher burps a lantern. Wrong, the blocks left are counted.
- **Harder / 10:** T1 from 12-30, 2-4 bites | T2 31-70, crosses one ten | T3 71-120, 3-9 bites, crossing.
- **Build:** new; G1-NS-2. answer = dial number. id = start+bites.

#### 51. Frog's Fly Chase · `skip-count-frog-hops`
- **Scene / Friend:** a frog on a number path, a fly; Tizon watches.
- **Play:** tap +10, −10, +2, −2 leaps to land on the fly; "Land".
- **Right / Wrong:** right with the fewest leaps, the frog catches it. Wrong, "you can do it in fewer" or the frog is shown short.
- **Harder / 10:** T1 even targets 10-60 from 0, forwards | T2 from any even start, some −2 | T3 odd starts, both directions, to 120.
- **Build:** new; G1-NS-3. answer = leap list `10,10,-2`; judge: lands on fly and length = minimum. id = start+target.

#### 52. Kite Tails of Ten · `ten-jump-hundred-square`
- **Scene / Friend:** three kites with tails, loose numbered bows; Tizon holds the strings.
- **Play:** tap a bow, tap a space on a tail.
- **Right / Wrong:** right, kites soar. Wrong, the bad joint shows the tens digit jump.
- **Harder / 10:** T1 decade tails 10-60 | T2 tails such as 7,17,27 climbing | T3 tails falling, to 120.
- **Build:** new; G1-NS-3. answer = sorter `bow:slot`. Tails have different ones digits. id = tail starts+gaps.

#### 53. Muddy High Fives · `five-hand-count`
- **Scene / Friend:** a fence of handprints counting by fives, mud on some digits; Tizon scrubs after Check.
- **Play:** tap a muddy print, stamp 0 or 5 (buttons).
- **Right / Wrong:** right, mud falls. Wrong, fingers are counted five by five.
- **Harder / 10:** T1 5 to 50, 2 muddy | T2 to 100, 3 muddy | T3 backwards, from 120, 4 muddy, tens digit muddy too (pad).
- **Build:** new; G1-NS-4. answer `digit,digit,digit`. id = start+muddy places+direction.

#### 54. Meet at the Station · `three-step-tracks`
- **Scene / Friend:** two toy train tracks side by side, stations 0-30; Tizon waits on a platform.
- **Play:** tap the first station where both trains will stop; trains move after Check.
- **Right / Wrong:** right, both toot. Wrong, both trains run and light their stops.
- **Harder / 10:** pairs of step 2,3 | 2,5 | 3,5 | 3,4 (T3); start stations 0-5 offsets to reach 10 distinct.
- **Build:** new; G1-NS-4. answer = station number. A pair with no meeting at or under 30 is not generated. id = steps+starts.

### Reading numerals and words, places

#### 55. Number Dash · `numeral-match-dash`
- **Scene / Friend:** a meadow road with 3 gates; Tizon is the runner.
- **Play:** hear (and replay) a number, tap the gate that shows it; 5 gates in a row make one round.
- **Right / Wrong:** right, Tizon arrives. Wrong, the bad gate is shown as ten-rods against the number.
- **Harder / 10:** T1 to 20, far choices | T2 to 100 with swapped digits (38/83) | T3 mirrored digits and teen/ty (13/30). No running clock.
- **Build:** new; G1-NS-5. answer = lanes `2,1,3,1,2`. id = called numbers.

#### 56. Light-Up Signs · `syllabus-g1-reads-writes-to-100`
- **Scene / Friend:** bundles of ten and loose sticks; a two-digit light-bar sign; Tizon carries bundles.
- **Play:** tap bars on and off (7 per digit) to write the number shown.
- **Right / Wrong:** right, the sign buzzes bright. Wrong, sticks are counted by tens then ones.
- **Harder / 10:** T1 11-30 | T2 to 99, zeros (40) | T3 100 (third digit), number given as word or line position.
- **Build:** local ranges; G1-NS-5. answer = the number read from bars (`?` if not a digit, judged wrong). id = n+source.

#### 57. Number Word Crossword · `syllabus-g1-number-words-to-20`
- **Scene / Friend:** a small crossword of 3 words, clues are numerals; Tizon holds letter tiles.
- **Play:** tap a square, tap a letter tile; speaker reads each clue.
- **Right / Wrong:** right, words light. Wrong, the bad word is read aloud letter by letter.
- **Harder / 10:** T1 0-10, shared letters prefilled | T2 0-20 | T3 teens and twenty, only shared letters given.
- **Build:** `F.words`; G1-NS-6. 12+ hand-fitted crossing layouts per language (French: un..vingt, accents kept). answer = words `seven,ten,nine` in the shown language; judge per language. id = layout.

#### 58. Word Peek Pairs · `word-number-snap`
- **Scene / Friend:** face-down cards on a cloth; Tizon peeks too.
- **Play:** flip two; pairs stay open, others turn back on the next tap; Check when all found.
- **Right / Wrong:** all found passes. Misses are not tries; the pair just turns back.
- **Harder / 10:** T1 3 pairs 0-10 | T2 4 pairs 0-20 | T3 5 pairs with teen/ty-like words.
- **Build:** G1-NS-6. answer = the matched numbers sorted `7,12`; judge = all of them. id = numbers+layout.

#### 59. Overtake Race · `count-and-ordinal-race`
- **Scene / Friend:** toy runners; Tizon follows the one with the flag.
- **Play:** tap "next overtake" to watch one runner pass another, then set the chosen runner's place badge and Check.
- **Right / Wrong:** right, the badge turns into a medal. Wrong, the race replays with places numbered.
- **Harder / 10:** T1 3 runners, 2 overtakes | T2 6 runners, 3 | T3 10 runners, 4, some overtakes involve others.
- **Build:** G1-NS-7. answer = place 1-10, shown as ordinal. Overtakes are fixed at round start. id = order+passes.

#### 60. Queue Puzzle · `ordinal-queue-puzzle`
- **Scene / Friend:** animals to line up at a gate with clue cards; Tizon opens the gate.
- **Play:** tap an animal, tap a place.
- **Right / Wrong:** right, gate opens. Wrong, the broken clue shakes.
- **Harder / 10:** T1 3 animals, 2 direct clues | T2 5, "just behind" | T3 7 to 10, mixed clues.
- **Build:** G1-NS-7. answer = order `fox,owl,cat`; judge checks every clue (generate unique solutions). id = clue set.

### One and ten more, compare, order, estimate

#### 61. Mystery Number Machine · `syllabus-g1-one-more-less-ten-more-less`
- **Scene / Friend:** a crank machine; Tizon turns it.
- **Play:** tap numbers to send through (3 of them), then set the rule (+1, −1, +10, −10) and predict one more output on the pad.
- **Right / Wrong:** right, the machine chimes. Wrong, in and out appear on a number chart.
- **Harder / 10:** T1 ±1 within 30 | T2 all four, within 100 | T3 across tens (39+1, 40−1), no chart.
- **Build:** local ranges; G1-NS-8. answer `+10;57`. id = rule+question number.

#### 62. Number Domino Trail · `ten-more-chart-slide`
- **Scene / Friend:** dominoes leading home to a lantern; joints marked +1, −1, +10, −10.
- **Play:** tap a domino, tap the next space.
- **Right / Wrong:** right, the trail topples to home. Wrong, it stops at the bad joint.
- **Harder / 10:** T1 3 dominoes, ±1 and +10 | T2 4, all four | T3 5 with 2 spare dominoes.
- **Build:** G1-NS-8. answer = domino order. Generate so one chain fits. id = start+joints.

#### 63. Hungry Crocodiles · `crocodile-mouth-compare`
- **Scene / Friend:** two crocodiles with mouths already set, three number spaces.
- **Play:** tap a number card, tap a space, so both mouths open to the bigger side.
- **Right / Wrong:** right, chomp chomp. Wrong, tens-rods appear under the failing pair.
- **Harder / 10:** T1 to 30, same direction | T2 to 100, opposite directions | T3 to 99 with swapped digits, `=` mouth sometimes.
- **Build:** G1-NS-9, reused G2-NS-3; grade G1. answer `a,b,c`; judge both comparisons (any valid placement). id = cards+mouths.

#### 64. Block Balance Builder · `syllabus-g1-compares-two-digit-numbers`
- **Scene / Friend:** a balance scale, a number and a sign on one side; Tizon stacks rods.
- **Play:** plus/minus ten-rods and cubes on the empty side.
- **Right / Wrong:** right, the scale tips as the sign says. Wrong, tens are compared first, then ones.
- **Harder / 10:** T1 to 30 | T2 to 99 `<` `>` | T3 `=`, and "just a bit more" with only ones left to change.
- **Build:** G1-NS-9. answer = built number; any number making it true counts (1 to 100). Sign and word shown together. id = number+sign+side.

#### 65. Flags Either Side · `number-line-lander`
- **Scene / Friend:** a lander over an unmarked spot of the line, number shown; Tizon is the pilot.
- **Play:** choose the two tens flags below and above (two rows of flag buttons).
- **Right / Wrong:** right, it lands. Wrong, the line draws its ten ticks.
- **Harder / 10:** T1 11-49 | T2 to 99 | T3 near a ten (59, 61), to 119.
- **Build:** G1-NS-10. answer `60;70`. n is never a multiple of ten. id = n.

#### 66. No Moving Back · `syllabus-g1-orders-numbers-to-100`
- **Scene / Friend:** empty carriages; numbers arrive one at a time; Tizon drives.
- **Play:** tap a slot for each arriving number; "Undo" removes the last one before Check. The arrival queue is visible.
- **Right / Wrong:** right, the train leaves. Wrong, carriages swap to show the order.
- **Harder / 10:** T1 4 numbers to 30 in 4 slots | T2 5 to 100 | T3 5 numbers in 7 slots with digit swaps.
- **Build:** local ranges; G1-NS-10. answer = slots `12,,38,83`; judge ascending. id = queue.

#### 67. Guess the Jar · `guess-jar-check`
- **Scene / Friend:** a jar of beans; Tizon tips it out.
- **Play:** guess on the pad (not judged), tip, loop beans into tens (tap "loop ten"), then type the true count.
- **Right / Wrong:** right count passes and the guess gets a "close!" or "far" note. Wrong, loops are recounted.
- **Harder / 10:** T1 11-25 | T2 to 40 | T3 to 50, mixed sizes of bean.
- **Build:** G1-NS-11. answer = count. The guess never changes the result. id = n+layout.

#### 68. Scoop About Thirty · `syllabus-g1-estimates-up-to-50`
- **Scene / Friend:** a jar holding ten as a guide, an empty jar, small/middle/big scoops.
- **Play:** tap scoops to pour (tap "tip back" to undo); Check when it looks like the asked amount.
- **Right / Wrong:** within 5 passes. Wrong, the jar empties into tens frames.
- **Harder / 10:** T1 about 20 | T2 about 30 or 40 | T3 10-50, scoops of 3, 4, 7 beans.
- **Build:** G1-NS-11. answer = bean count (hidden until Check); judge |count − target| ≤ 5. No counter shown. id = target+scoop set.

## G2: Market Bridge (variant g2)

Old families: `next` (steps), `order`, `words`, `readLine`/`line`, `oddEven`, `roman` with hints in
`numeriaHints.ts`. G2 numbers go to 1,000 (T1 to 199, T2 to 499, T3 to 999) unless stated.

### Counting to 1,000 and skip counting

#### 69. Mile Markers · `syllabus-g2-counts-reads-writes-to-1000`
- **Scene / Friend:** a road of milestone signs, some blank; Tizon trots along.
- **Play:** tap a blank sign, type it.
- **Right / Wrong:** right, signs light. Wrong, the road counts aloud sign to sign.
- **Harder / 10:** T1 steps of 1 across a hundred | T2 steps of 10 or 50 | T3 steps of 100 and backwards.
- **Build:** next/words; G2-NS-1, G2-NS-7 (reuse). answer = missing numbers `350,400`. id = start+step+holes.

#### 70. Odometer · `hundreds-odometer-count`
- **Scene / Friend:** a toy car's three digit wheels; Tizon rides.
- **Play:** plus/minus each wheel to show the number that comes next (or before).
- **Right / Wrong:** right, the car honks. Wrong, the odometer rolls slowly one step.
- **Harder / 10:** T1 x9 to next ten | T2 x99 rollovers (399 to 400) | T3 before (500 to 499).
- **Build:** next steps [1]; G2-NS-1. answer = 3-digit number. id = start+direction.

#### 71. Bridge Planks · `count-back-bridge-the-hundred`
- **Scene / Friend:** a bridge counting backwards with gaps; Tizon waits to cross.
- **Play:** tap a plank, tap a gap.
- **Right / Wrong:** right, Tizon crosses. Wrong, the plank wobbles and the count replays.
- **Harder / 10:** T1 2 gaps near a ten | T2 across a hundred | T3 4 gaps and 2 decoy planks (290 vs 209).
- **Build:** next down; G2-NS-1. answer = planks in gap order. id = start+gaps.

#### 72. Step Machine · `syllabus-g2-counts-in-steps-of-2-3-5-10`
- **Scene / Friend:** a printing machine with two dials, a target ribbon; Tizon reads it.
- **Play:** set start and step (plus/minus, forwards or back), tap "Print" (preview allowed), then Check.
- **Right / Wrong:** right, ribbons match. Wrong, the first differing number is circled.
- **Harder / 10:** T1 steps 2, 5, 10 from multiples | T2 steps 3, any start | T3 backwards.
- **Build:** next; G2-NS-5, reused G1-NS-3/4, G2-NS-6. answer `start;step`. The preview is the tool, the target is fixed. id = start+step.

#### 73. Drum the Count · `skip-count-rhythm-track`
- **Scene / Friend:** a drum; Tizon taps the beat (no time limit).
- **Play:** type each next number; every entry plays a beat.
- **Right / Wrong:** right, the song plays. Wrong, the drum stops at the bad beat and the step is shown.
- **Harder / 10:** T1 by 2/10 | T2 by 3/5 from any start | T3 backwards. 3 entries per round.
- **Build:** next; G2-NS-5. answer `14,16,18`. id = start+step+direction.

#### 74. Stepping Stone Stream · `skip-count-stepping-stones`
- **Scene / Friend:** stones in rows of three across a stream; Tizon hops.
- **Play:** tap one stone per row, Check at the far bank.
- **Right / Wrong:** right, Tizon reaches the lantern. Wrong, the bad stone sinks a little and the hop size is drawn.
- **Harder / 10:** T1 forwards 2/5/10 | T2 3s from any start | T3 backwards, decoys one step off.
- **Build:** next down/up; G2-NS-5. 4 rows. answer = chosen numbers. id = start+step.

#### 75. Double the Double · `double-the-double-count`
- **Scene / Friend:** a path of 2s; Tizon paints footprints.
- **Play:** tap every second number (to get 4s); T2+ then tap every second footprint (8s).
- **Right / Wrong:** right, two layers glow. Wrong, pairs of 2 are bracketed.
- **Harder / 10:** T1 4s from 0 | T2 8s | T3 starting at any multiple, up to 96.
- **Build:** next steps [4,8]; G2-NS-6. answer = tapped list. id = start+target step+length.

#### 76. The Number Train · `four-and-eight-train`
- **Scene / Friend:** a train in 4s or 8s with blank labels.
- **Play:** tap a tile, tap a carriage.
- **Right / Wrong:** right, the train leaves. Wrong, the gap between neighbours is shown.
- **Harder / 10:** T1 from 0 by 4 | T2 by 8, two blanks | T3 counting down, decoys ±2.
- **Build:** next mid; G2-NS-6. answer = blanks in order. id = start+step+blanks.

#### 77. Treasure Chest Coins · `fifty-coin-count`
- **Scene / Friend:** piles of 50-coins and 100-bars; a chest; Tizon guards it.
- **Play:** tap coins into the chest (no running total), type the total.
- **Right / Wrong:** right, chest closes. Wrong, the counter counts coin by coin.
- **Harder / 10:** T1 from 0, up to 6 coins | T2 from a start such as 250 | T3 mixed 50 and 100 past 900.
- **Build:** next [50,100]; G2-NS-7. answer = total ≤1000. id = start+coins.

#### 78. Hundred Hop Rocket · `hundred-hop-rocket`
- **Scene / Friend:** planets numbered; rocket with Tizon.
- **Play:** tap +100 / −100 boosts until on the target, then type the number of the planet it passed at step k.
- **Right / Wrong:** right, lands. Wrong, the hundreds digit is replayed.
- **Harder / 10:** T1 round hundreds | T2 any 3-digit (340 to 640) | T3 down, and "what is 2 boosts below".
- **Build:** next [100]; G2-NS-7. answer `boosts;planet`, boosts signed. id = start+target.

### Reading, writing, comparing 3-digit numbers

#### 79. Cheque from the Number Bank · `number-dictation-cheque`
- **Scene / Friend:** a toy cheque with three boxes; Tizon is the banker.
- **Play:** hear the amount (replay), type the digits.
- **Right / Wrong:** right, stamped. Wrong, blocks build the spoken number next to the typed one.
- **Harder / 10:** T1 no zeros | T2 teens inside (315) | T3 zeros (305, 350, 300).
- **Build:** words toDigits, `F.words`; G2-NS-2. French speech uses soixante-dix, quatre-vingts. answer = digits. id = n.

#### 80. Three-Way Number Cards · `number-name-match`
- **Scene / Friend:** face-down cards: digits, words, expanded sums.
- **Play:** flip three at a time; a triple stays open.
- **Right / Wrong:** all triples found passes; misses only turn back.
- **Harder / 10:** T1 2 triples | T2 3 | T3 3 with look-alikes (352, 325, 532).
- **Build:** words toWords; G2-NS-2. answer = found numbers. id = numbers+layout.

#### 81. Fix the Numeria Sign · `syllabus-g2-reads-writes-numbers-digits-words-expanded`
- **Scene / Friend:** a signpost with digits, words and expanded form; one wrong; Tizon reads.
- **Play:** tap the wrong board, then correct it (type digits, or pick tiles for words / expanded).
- **Right / Wrong:** right, the post straightens. Wrong, hundreds, tens and ones are shown as blocks.
- **Harder / 10:** T1 wrong digits | T2 wrong expanded (place swap) | T3 wrong words with zeros.
- **Build:** words mixed + `placeValueSlips`; G2-NS-2. answer `board;fix`. id = n+board+slip.

#### 82. Make the Mightiest Number · `digit-card-biggest-number`
- **Scene / Friend:** 3 digit cards, hundreds, tens, ones slots; Tizon carries the number.
- **Play:** tap card, tap slot; build biggest, then smallest.
- **Right / Wrong:** right, a tall or tiny lantern. Wrong, place blocks compare.
- **Harder / 10:** T1 distinct 1-9 | T2 with 0 (no leading zero) | T3 two equal digits, or 4 cards use 3.
- **Build:** order int desc; G2-NS-3. answer `biggest;smallest`. id = digit set.

#### 83. Number Stairs · `syllabus-g2-orders-numbers-to-1000`
- **Scene / Friend:** four boulders and a stair; Tizon climbs.
- **Play:** tap a boulder, tap a step; then tap `<` or `>` between two neighbours.
- **Right / Wrong:** right, Tizon reaches the top. Wrong, hundreds then tens are highlighted.
- **Harder / 10:** T1 different hundreds | T2 same hundreds | T3 digit permutations.
- **Build:** order int asc; G2-NS-3. answer `203,230,302,320;<`. id = numbers+asked pair.

#### 84. Odd Door, Even Door · `last-digit-odd-even-sort`
- **Scene / Friend:** numbered balls rest at the top (no falling), two doors with a paired-dots and lone-dot picture.
- **Play:** tap ball, tap door; 6 balls per round.
- **Right / Wrong:** right, doors open. Wrong, the last digit is shown as pairs of pebbles.
- **Harder / 10:** T1 to 20 | T2 to 199, tens (40) | T3 3-digit with misleading first digit (271, 854).
- **Build:** oddEven; G2-NS-10. answer = sorter `n:odd`. id = numbers.

#### 85. Pairing Party · `odd-even-pairing-party`
- **Scene / Friend:** guests; Tizon hands out partner ribbons.
- **Play:** tap two guests to pair them until nobody can be paired; say odd or even; if even, type the double (k + k).
- **Right / Wrong:** right, dancing. Wrong, the lonely guest waves.
- **Harder / 10:** T1 5-12 guests | T2 to 20 | T3 given only a number 21-50 as ten-groups.
- **Build:** oddEven; G2-NS-10. answer `even;7` or `odd`. id = count+layout.

### Number lines, ten thousand, Roman

#### 86. Mystery Flag on the Road · `mystery-point-on-line`
- **Scene / Friend:** road 0 to 1000 with 0, 500, 1000 signs and tick marks; Tizon by the flag.
- **Play:** type the flag's number.
- **Right / Wrong:** right, flag flaps. Wrong, the hundreds ticks are labelled.
- **Harder / 10:** T1 on hundreds | T2 on fifties | T3 on tens between labelled hundreds (accept exact tick).
- **Build:** readLine; G2-NS-4. answer = number. id = tick.

#### 87. Number Line Darts · `number-line-darts`
- **Scene / Friend:** the line as a dartboard strip; Tizon calls a number.
- **Play:** move the dart with big and small step buttons, then "Throw" (it lands exactly where set).
- **Right / Wrong:** within the tolerance passes; closer gets a bigger star. Wrong, the true spot is marked.
- **Harder / 10:** T1 hundreds, ticks shown | T2 any 3-digit, 500 marked, ±50 | T3 ±25.
- **Build:** line; G2-NS-4. answer = position value; judge |v − n| ≤ tol. No random throw. id = n.

#### 88. Put the Flag Right · `syllabus-g2-places-numbers-on-number-line-0-1000`
- **Scene / Friend:** four flags on the line, one misplaced.
- **Play:** tap the wrong flag, tap its right tick.
- **Right / Wrong:** right, all stand. Wrong, ticks are counted from 0.
- **Harder / 10:** T1 ticks of 100 | T2 ticks of 50 | T3 ticks of 10 zoomed 300-400.
- **Build:** readLine; G2-NS-4. answer `flag;value`. id = flags+wrong one.

#### 89. Block Board Reader · `big-number-slide-reader`
- **Scene / Friend:** thousand cubes, hundred flats, rods, cubes; a board; Tizon slides.
- **Play:** tap the asked blocks onto the board (or read a given board), type the 4-digit number.
- **Right / Wrong:** right, board glows. Wrong, columns light one by one.
- **Harder / 10:** T1 no zeros | T2 one zero column | T3 shuffled column order, two zeros.
- **Build:** order int max 9999 (ranges only); G2-NS-8. answer = number. id = blocks+order.

#### 90. Trading Post to Ten Thousand · `meet-ten-thousand`
- **Scene / Friend:** a trading stall; Tizon swaps blocks.
- **Play:** tap "trade 10 flats for 1 cube" (and rods/cubes) until no more trades, type the total.
- **Right / Wrong:** right, the stall rings. Wrong, the untraded pile of ten flashes.
- **Harder / 10:** T1 one trade | T2 two chains | T3 zeros appear (1,0x0), up to 10,000.
- **Build:** local (place/regroup/zero/order/words in index.ts); G2-NS-8. answer = total; judge also requires no trade left (`traded;total`). id = pile.

#### 91. Roman Clock Puzzle · `roman-clock-faces`
- **Scene / Friend:** a toy clock with some numerals missing; Tizon winds it.
- **Play:** tap a numeral tile 1-12, tap its space (or the reverse: tiles are Roman, spaces show digits).
- **Right / Wrong:** right, the clock chimes. Wrong, count the hour places round the face.
- **Harder / 10:** T1 3 missing of I-VI | T2 4 of I-XII | T3 6 missing, IV/VI/IX/XI traps.
- **Build:** roman max 12 clock; G2-NS-9. answer = sorter `tile:hour`. 4 is written IV; a note says many clocks use IIII and it is accepted as a tile. id = missing set+mode.

#### 92. Roman Stone Builder · `roman-numeral-builder`
- **Scene / Friend:** stone tiles I, V, X; a lintel; Tizon lifts.
- **Play:** tap tiles to build the target; "take off" removes the last.
- **Right / Wrong:** right, the arch holds. Wrong, the tiles add up beside each other.
- **Harder / 10:** T1 1-8 | T2 1-12 | T3 13-39.
- **Build:** roman max 39; G2-NS-9, reuse G3-NS-7. answer = numeral; judge the standard form only (`IIII` rejected with the take-away hint). id = n.

## G3: Stepping-Stone Valley (variant g3)

### Numbers to 10,000

#### 93. Number Name Workshop · `number-word-builder`
- **Scene / Friend:** a workbench of word tiles under a 4-digit number; Tizon sorts tiles.
- **Play:** tap tiles in order to build the name; tap a built tile to remove it.
- **Right / Wrong:** right, the sign is hung. Wrong, thousands, hundreds, tens are read with their tiles.
- **Harder / 10:** T1 no zeros | T2 one inner zero (4,009) | T3 spare tiles (and, hundred) and French soixante/quatre-vingt forms.
- **Build:** words; G3-NS-1. answer = the number the tiles spell (`F.words` compare, so en "and" variants and fr hyphen/1990 spellings are accepted). id = n.

#### 94. Near-Miss Name Hunt · `syllabus-g3-reads-writes-orders-to-10000`
- **Scene / Friend:** a numeral and three spoken-name scrolls; Tizon holds them.
- **Play:** tap the matching name, then type the number of one of the wrong names.
- **Right / Wrong:** right, scrolls roll up. Wrong, the place that differs is boxed.
- **Harder / 10:** T1 differ in thousands | T2 swaps (6,205 / 6,250) | T3 three zero patterns (6,025).
- **Build:** words pick; G3-NS-1/2. answer `name index;number`. The second step stops blind guessing. id = n+names.

#### 95. Spot the Difference Duel · `biggest-number-cards`
- **Scene / Friend:** two 4-digit number stones; Tizon between.
- **Play:** tap the first digit (place) where they differ, then tap the greater number.
- **Right / Wrong:** right, the winner lights. Wrong, places are compared from the left.
- **Harder / 10:** T1 differ at thousands or hundreds | T2 at tens or ones | T3 digit permutations, 3 numbers.
- **Build:** order int desc; G3-NS-2. answer `place;side`. id = pair.

#### 96. Squeeze It In · `thousands-sorting-race`
- **Scene / Friend:** an ordered row of 4-digit stones with gaps; Tizon pushes.
- **Play:** tap a new stone, tap the gap where it fits (2 stones per round in T2+).
- **Right / Wrong:** right, stones settle. Wrong, neighbours compare place by place.
- **Harder / 10:** T1 row of 3 | T2 row of 5 | T3 same thousands and hundreds.
- **Build:** order int asc; G3-NS-2. answer = full row `1204,1240,...`. id = row+new.

#### 97. Thousand Sorting Bins · `syllabus-g3-places-numbers-on-number-line-to-10000`
- **Scene / Friend:** a 0-10,000 line cut into 10 bins (two rows of five on a phone).
- **Play:** tap a number card, tap its bin; 4 cards.
- **Right / Wrong:** right, bins fill. Wrong, the line zooms to the card's thousand.
- **Harder / 10:** T1 clear middles | T2 near edges (3,999) | T3 exact thousands go to the bin that starts with them (stated in goal).
- **Build:** readLine; G3-NS-3. answer = sorter `n:k`. id = cards.

#### 98. Halfway Gate · `midpoint-finder`
- **Scene / Friend:** a gate at the halfway mark; 4 sheep-tag numbers; Tizon opens it.
- **Play:** first set the gate's number (halfway between the two ends), then send each number "before" or "after".
- **Right / Wrong:** right, gate swings. Wrong, the line is folded in half.
- **Harder / 10:** T1 0-10,000 | T2 2,000-4,000 | T3 ends to the hundred (3,400-3,600).
- **Build:** mid; G3-NS-3. answer `mid;n:before,...`. id = ends+numbers.

#### 99. Zoom Line Lander · `zoom-line-lander`
- **Scene / Friend:** a craft above a line with a magnifier; Tizon pilots.
- **Play:** choose the thousand, then the hundred, then the ten; each choice zooms.
- **Right / Wrong:** right, lands on the pad. Wrong, the path of zooms replays.
- **Harder / 10:** T1 targets on hundreds (two zooms) | T2 on tens | T3 starting from a zoomed window, unlabelled ends given once.
- **Build:** readLine; G3-NS-4. answer `3000,400,70`; judged at the end, no early feedback. id = target.

### Counting in multiples

#### 100. Frog Leaps · `skip-count-frog`
- **Scene / Friend:** lily pads, a frog; Tizon marks the landing.
- **Play:** given step and number of leaps, type the pad it reaches (pads past leap 1 unnumbered).
- **Right / Wrong:** right, splash. Wrong, frog leaps one at a time with numbers.
- **Harder / 10:** T1 step 4, 3-5 leaps from 0 | T2 6, 7 | T3 8, 9 from a non-zero start.
- **Build:** next [4,6,7,8,9]; G3-NS-5. answer = number. id = start+step+leaps.

#### 101. Odd One in the Chain · `syllabus-g3-counts-in-multiples`
- **Scene / Friend:** a chain of 6 numbered links, one wrong.
- **Play:** tap the wrong link, type the right number.
- **Right / Wrong:** right, chain closes. Wrong, differences appear between links.
- **Harder / 10:** T1 wrong by a lot | T2 by 1 | T3 by one step's neighbour, backwards chains.
- **Build:** next [4,6,7,8,9]; G3-NS-5, reused G3-NS-6. answer `index;value`. Wrong link never first. id = chain.

#### 102. Quarter Purse · `quarter-coin-count`
- **Scene / Friend:** a purse of 25-coins and a price tag (plain "points", not currency); Tizon shops.
- **Play:** tap coins out to pay, then type how many coins.
- **Right / Wrong:** right, parcel wrapped. Wrong, coins count 25, 50, 75.
- **Harder / 10:** T1 to 100 | T2 to 250 | T3 to 500, also 50s.
- **Build:** next [25,50,100] mid; G3-NS-6. answer = coin count. id = target+coin.

#### 103. Back to the Bottom Step · `thousand-steps`
- **Scene / Friend:** a staircase whose upper steps show numbers; Tizon at the foot.
- **Play:** type the bottom step's number.
- **Right / Wrong:** right, Tizon climbs. Wrong, steps count down one by one.
- **Harder / 10:** T1 step 1,000 | T2 steps 100, 50 | T3 step 25, step size read from two signs.
- **Build:** next [1000] (widened to 25/50/100 per G3-NS-6); answer = number. id = step+start+height.

### Roman numerals to C

#### 104. Split the Roman Stone · `syllabus-g3-reads-roman-numerals-to-100`
- **Scene / Friend:** a stone with XXXIV and a chisel; Tizon taps.
- **Play:** tap between letters to split into parts (XXX, IV), type each part's value, then the total.
- **Right / Wrong:** right, the stone glows. Wrong, the letter table adds beside the part.
- **Harder / 10:** T1 to 39 | T2 XL, L | T3 XC, to 100.
- **Build:** roman max 100; G3-NS-7. answer `30,4;34`; accept any split into valid numerals that keeps subtractive pairs together. id = n.

### Below zero (introduce)

#### 105. Colder Card Duel · `colder-or-warmer-cards`
- **Scene / Friend:** thermometer cards; Tizon with a scarf.
- **Play:** 3 cards, tap them from coldest to warmest.
- **Right / Wrong:** right, frost sparkles. Wrong, the cards line up on one thermometer.
- **Harder / 10:** T1 one below, two above | T2 all below | T3 4 cards with 0.
- **Build:** order neg asc (−10..10); G3-NS-8. answer `-7,-2,3`. id = set.

#### 106. Thermometer Flag Line-Up · `thermometer-hop`
- **Scene / Friend:** a tall thermometer with slots, flags in a tray.
- **Play:** tap a flag, tap its slot; coldest at the bottom.
- **Right / Wrong:** right, mercury rises past each. Wrong, the scale labels appear.
- **Harder / 10:** T1 3 flags, labelled scale | T2 4, only 0 and 10 labelled | T3 5, only 0 labelled.
- **Build:** order neg; G3-NS-8. answer = sorter `flag:slot`. id = flags.

#### 107. Below Zero Lift · `below-zero-lift`
- **Scene / Friend:** a toy tower with basement floors; Tizon in the lift.
- **Play:** read the move ("down 5"), tap the stop floor.
- **Right / Wrong:** right, doors open. Wrong, floors count past 0 one by one.
- **Harder / 10:** T1 cross 0 by a little | T2 floors −9..9 | T3 two moves.
- **Build:** signed walk; G3-NS-9 (G4-NS-7 reuse). answer = floor. id = start+moves.

#### 108. Hop Over Zero · `zero-crossing-count`
- **Scene / Friend:** a line through zero; a marker; Tizon hops with it.
- **Play:** fill each landing number as the marker hops by 1 or 2.
- **Right / Wrong:** right, hops light both sides. Wrong, the line draws 0.
- **Harder / 10:** T1 by 1 from 3 | T2 by 2 from even | T3 by 2 from odd (1 to −1), upwards too.
- **Build:** next [1,2] through0; G3-NS-9. answer `1,-1,-3`. id = start+step+direction.

## G4: Signpost City (variant g4)

#### 109. Sign Painter's Gaps · `number-word-match`
- **Scene / Friend:** a shop sign: numeral and its name with unit words missing; Tizon holds the brush.
- **Play:** tap a gap, tap a tile (million, thousand, hundred).
- **Right / Wrong:** right, paint dries gold. Wrong, the digit groups light under each word.
- **Harder / 10:** T1 thousands | T2 millions | T3 with groups that are zero (3,070,400) so a word is not needed (spare tiles).
- **Build:** words; G4-NS-1. answer = tiles per gap. id = n+gaps.

#### 110. Number Inventor · `syllabus-g4-reads-writes-orders-to-million`
- **Scene / Friend:** digit drums and clue scrolls; Tizon reads clues.
- **Play:** set 6 or 7 drums to fit every clue, then pick how to say it from three names.
- **Right / Wrong:** right, the plaque is mounted. Wrong, the failed clue underlines.
- **Harder / 10:** T1 2 clues | T2 3 with zeros | T3 "biggest such number".
- **Build:** words pick; G4-NS-1. answer `number;name index`; judge clues, so any fitting number passes. id = clues.

#### 111. Draw and Place Duel · `bigger-number-duel`
- **Scene / Friend:** digit cards in a visible queue, a rival's 7-digit number; Tizon deals.
- **Play:** place each card in turn into a free slot (no moving; "Start again" clears all), to beat the rival.
- **Right / Wrong:** right, your tower is taller. Wrong, places are compared from the left.
- **Harder / 10:** T1 5 digits, make bigger | T2 7 digits, make bigger | T3 smallest number that is still bigger.
- **Build:** more/bigger; G4-NS-2. The whole queue is visible, so no luck. answer = number. id = queue+rival.

#### 112. Smudged Sign Fix · `population-lineup`
- **Scene / Friend:** ranked board of 5 town populations, one digit smudged; Tizon wipes.
- **Play:** toggle each digit 0-9 that keeps the order correct, then Check.
- **Right / Wrong:** right, the board shines. Wrong, a failing or missing digit is shown in the order.
- **Harder / 10:** T1 smudge in thousands | T2 in hundreds, tight neighbours | T3 2 to 4 valid digits.
- **Build:** order int; G4-NS-2. answer = digit set `3,4,5`; judge exact set. id = towns+place.

#### 113. Name the Groups · `group-by-three-reader`
- **Scene / Friend:** a long number cut by separators; labels billion, million, thousand.
- **Play:** tap a label, tap a group; then type the value of the boxed group's first digit.
- **Right / Wrong:** right, labels light. Wrong, groups count from the right.
- **Harder / 10:** T1 to millions | T2 billions | T3 zero groups.
- **Build:** place; G4-NS-3. French uses "milliard" for billion. answer `labels;value`. id = n+asked.

#### 114. Zero Ladder to a Billion · `how-big-is-a-billion`
- **Scene / Friend:** a ladder of unit names; Tizon climbs.
- **Play:** tap "+000" to reach the asked rung, then answer "how many of the smaller make the bigger" on the pad.
- **Right / Wrong:** right, the rung glows. Wrong, the zeros are counted in threes.
- **Harder / 10:** pairs thousand/million/billion, ten and hundred versions (10 thousand in 1 million) giving 10+ ids.
- **Build:** ladder (only 3 pairs in the engine: widened); G4-NS-3. answer `rung;count`. id = pair.

#### 115. Label the Million Line · `big-number-zoom-line`
- **Scene / Friend:** a line 0 to 1,000,000 cut into equal parts.
- **Play:** tap a blank tick, pick or type its label (pad with "000" key).
- **Right / Wrong:** right, ticks light. Wrong, the part size is shown.
- **Harder / 10:** T1 10 parts | T2 4 or 5 parts | T3 zoomed window (300,000-400,000).
- **Build:** line; G4-NS-4. answer = labels. id = window+parts+ticks.

#### 116. Halfway Hunt · `halfway-hunt`
- **Scene / Friend:** two landmarks on a line; Tizon drags a lantern.
- **Play:** move the marker by big and small steps to halfway (value hidden until Check; only position).
- **Right / Wrong:** right, both halves match. Wrong, both halves are measured.
- **Harder / 10:** T1 ticks shown | T2 landmarks not from 0 | T3 halfway not on a ten-thousand (type it).
- **Build:** mid; G4-NS-4. answer = number. id = ends.

#### 117. Clock Tower Timeline · `roman-clock-tower`
- **Scene / Friend:** monuments with Roman years; Tizon walks the timeline.
- **Play:** tap a monument, tap a slot, earliest first.
- **Right / Wrong:** right, bells ring. Wrong, years show in digits.
- **Harder / 10:** T1 to 500 style years I-D | T2 up to M | T3 near years (CD/CM traps).
- **Build:** roman max 1000; G4-NS-5. answer = order. id = years.

#### 118. Change One Letter · `syllabus-g4-reads-roman-numerals-to-1000`
- **Scene / Friend:** a stone numeral; letter chisel; Tizon helps.
- **Play:** tap a letter, tap its new letter, to reach the target value.
- **Right / Wrong:** right, the stone glows. Wrong, the value of the new numeral is written.
- **Harder / 10:** T1 to 50 | T2 to 500 | T3 to 1000.
- **Build:** roman; G4-NS-5. answer = new numeral; only standard forms accepted, any that hits the target. id = start+target.

#### 119. Comma Placer · `comma-style-compare`
- **Scene / Friend:** a bare digit row with gaps; Tizon holds comma pebbles.
- **Play:** tap gaps to place commas, first Indian style, then international.
- **Right / Wrong:** right, both rows stamp. Wrong, group sizes (3 then 2) are bracketed.
- **Harder / 10:** T1 6 digits | T2 7 | T3 8 or 9 digits.
- **Build:** lakh; G4-NS-6 (local, non-gating). answer = two comma position lists. Names lakh/crore kept in both languages; commas are used in this game only, with a label. id = n.

#### 120. Lakh to Million Bridge · `lakh-crore-reader`
- **Scene / Friend:** two banks of a bridge, one lakh sign, one million sign.
- **Play:** read the lakh-style number, build it with drums on the other bank.
- **Right / Wrong:** right, the bridge closes. Wrong, place columns align under each other.
- **Harder / 10:** T1 whole lakhs | T2 lakhs and thousands | T3 crore.
- **Build:** lakh; G4-NS-6. answer = number. id = n.

#### 121. Cut the Gap at Zero · `temperature-swing-cards`
- **Scene / Friend:** two thermometer cards either side of zero; Tizon with scissors.
- **Play:** tap the cut at 0, type each part, then the whole gap.
- **Right / Wrong:** right, parts join. Wrong, degrees count on each side.
- **Harder / 10:** T1 to ±6 | T2 ±9 | T3 ±20.
- **Build:** signed gap; G4-NS-8. answer `a;b;gap`. id = pair.

#### 122. Thermometer Climb · `thermometer-walk`
- **Scene / Friend:** a climber on a tall thermometer or lift shaft; Tizon climbs.
- **Play:** tap one-step or five-step up and down to move from start to goal, type how many steps.
- **Right / Wrong:** right, flag planted. Wrong, the steps are numbered.
- **Harder / 10:** T1 upward | T2 downward through 0 | T3 ±25, fives allowed.
- **Build:** signed gap; G4-NS-8. answer = gap; marker position is free. id = start+goal+setting.

## G5: Cloud Observatory (variant g5)

### Large numbers

#### 123. Billion Reader · `place-value-billion-reader`
- **Scene / Friend:** chunk cards ('5 billion', '62 million') and a group grid; Tizon stacks cards.
- **Play:** tap a chunk, tap its group box; then type the digits of each group (empty groups need zeros).
- **Right / Wrong:** right, the telescope opens. Wrong, groups read one at a time.
- **Harder / 10:** T1 millions | T2 billions | T3 two empty groups.
- **Build:** words toDigits; G5-NS-1. answer = full number. id = n.

#### 124. Unit Bins · `syllabus-g5-reads-orders-numbers-to-ten-million`
- **Scene / Friend:** number stones on a still belt; bins thousands, millions, billions.
- **Play:** tap a number, tap its bin; 6 cards.
- **Right / Wrong:** right, bins hum. Wrong, the biggest group is underlined.
- **Harder / 10:** T1 up to 10 million, 2 bins | T2 3 bins | T3 no separators on the cards.
- **Build:** order int ranges; G5-NS-1. answer = sorter. id = cards.

#### 125. Build a Billion · `billion-scale-explorer`
- **Scene / Friend:** crates of 1,000 and bigger blocks; Tizon pushes.
- **Play:** tap "add crate" (and "add 100 crates") until it flips, repeat to the asked block; type how many crates that took.
- **Right / Wrong:** right, block gleams. Wrong, the crates count in hundreds.
- **Harder / 10:** targets million, billion, ten million, 100 million, with starting crates of 10, 100 or 1,000 (10+ ids).
- **Build:** ladder widened; G5-NS-2. answer = count. No running total shown. id = unit+target.

#### 126. A Billion Seconds · `how-long-is-a-billion-seconds`
- **Scene / Friend:** a timeline of minutes, days, years; Tizon drags a pin.
- **Play:** estimate on the timeline (not judged), see the scale (million seconds = about 12 days), then place the pin for the asked amount.
- **Right / Wrong:** judged: right order of magnitude box. Wrong, the ×1000 jump animates.
- **Harder / 10:** 1 thousand, million, billion seconds, plus 10× and 100× and halves: 10+ ids.
- **Build:** ladder; G5-NS-2. answer = box id. Facts: 1,000 s ≈ 17 min, 10^6 s ≈ 12 days, 10^9 s ≈ 32 years. id = amount.

#### 127. Big Number Duel · `big-number-duel`
- **Scene / Friend:** two covered numbers; Tizon lifts tiles.
- **Play:** tap "reveal next digit" (left to right), then choose the bigger when sure, or "same".
- **Right / Wrong:** right, winner flag. Wrong, places compared.
- **Harder / 10:** T1 different lengths shown by tile count | T2 same length | T3 differ late.
- **Build:** more/bigger; G5-NS-3. Choosing before the deciding digit is shown is refused ("look a little more"). No score for speed. answer `L|R|same`. id = pair.

#### 128. Ranking Board · `population-ranking-board`
- **Scene / Friend:** towns ranked by population, two neighbours swapped.
- **Play:** tap the two rows to swap.
- **Right / Wrong:** right, board stamps. Wrong, the first wrong pair lights.
- **Harder / 10:** T1 5 rows, millions | T2 6, same millions | T3 7, digit swaps.
- **Build:** order int asc; G5-NS-3. answer = swapped pair. id = rows.

#### 129. About How Many? · `about-how-many-sign`
- **Scene / Friend:** a story card with an exact number; a lens; a sign; Tizon paints.
- **Play:** slide the lens to the place the story needs, then type the rounded number.
- **Right / Wrong:** right, sign hung. Wrong, the neighbours either side are shown.
- **Harder / 10:** T1 nearest thousand | T2 ten thousand / million | T3 rounding up through 9s.
- **Build:** round; G5-NS-4. Story must name the precision ("to the nearest million"). answer `place;value`. id = n+place.

#### 130. Round the Headline · `round-the-headline`
- **Scene / Friend:** 4 headlines with exact figures beneath; one rounded wrongly; Tizon reads.
- **Play:** tap the wrong one, type the right figure.
- **Right / Wrong:** right, the paper prints. Wrong, the deciding digit is boxed.
- **Harder / 10:** T1 obvious | T2 halfway-near | T3 wrong place used.
- **Build:** round; G5-NS-4. answer `k;value`. id = figures.

### Negatives

#### 131. Mirror at Zero · `distance-from-zero-walk`
- **Scene / Friend:** a mirror at 0; a flag; Tizon walks.
- **Play:** drop the opposite flag, type how many steps each is from zero.
- **Right / Wrong:** right, reflections meet. Wrong, steps counted from 0.
- **Harder / 10:** T1 to 6 | T2 to 12 | T3 to 30 by ticks of 5, or start from the distance.
- **Build:** signed dist; G5-NS-5. answer `opposite;distance`. id = n.

#### 132. Negatives and Intervals · `syllabus-g5-orders-negatives-intervals-across-zero`
- **Scene / Friend:** a gate over a stretch such as −5 to 2; floating integer cards.
- **Play:** tap every card inside the gate.
- **Right / Wrong:** right, gate closes. Wrong, the line shows the cards' spots.
- **Harder / 10:** T1 ends included, stated with filled dots | T2 wider | T3 end excluded (open dot and words).
- **Build:** order neg; G5-NS-5. answer = picked set sorted. id = gate+cards.

#### 133. Temperature Ladder · `temperature-ladder-order`
- **Scene / Friend:** rungs and integer cards; a switch "coldest to warmest / distance from zero".
- **Play:** order the cards, then flip the switch and reorder.
- **Right / Wrong:** right, both ladders glow. Wrong, the card shows its distance.
- **Harder / 10:** T1 4 cards | T2 5 | T3 6, pairs of opposites (equal distance: either order accepted).
- **Build:** order neg; G5-NS-5. answer `-7,-2,3|...`. id = cards.

#### 134. Hop the Line · `hop-the-line-integers`
- **Scene / Friend:** a number line, an expression like −3 + 5; Tizon hops.
- **Play:** set the arrow length and direction, then tap where it lands.
- **Right / Wrong:** right, arrow flies. Wrong, hops counted one at a time.
- **Harder / 10:** T1 add positive | T2 add negative | T3 subtract.
- **Build:** signed add; G5-NS-6. answer `arrow;end`. id = expression.

#### 135. Integer Lift · `integer-lift-game`
- **Scene / Friend:** a lift with buttons +4, −7, +2 etc.; Tizon rides.
- **Play:** press a set of buttons (each once) to reach the target floor, then "Go".
- **Right / Wrong:** right, doors open. Wrong, floors visited one by one.
- **Harder / 10:** T1 2 of 3 buttons | T2 3 of 4 | T3 4 of 6, crossing zero twice.
- **Build:** signed walk; G5-NS-6. answer = chosen buttons; any set summing right passes. id = start+target+buttons.

#### 136. Weather Log · `temperature-gap-across-zero`
- **Scene / Friend:** a weather log with 3 signed changes; Tizon keeps it.
- **Play:** type the running temperature after each day.
- **Right / Wrong:** right, sun or snow stamps. Wrong, the thermometer replays that day.
- **Harder / 10:** T1 one crossing | T2 three changes ±9 | T3 two-digit changes.
- **Build:** signed gap; G5-NS-6. answer `-3,4,-1`. id = start+changes.

### One line for every number

#### 137. One Line for All · `one-line-zoom`
- **Scene / Friend:** ticks labelled with fractions; cards written as decimals; Tizon pins.
- **Play:** tap a card, tap the tick with the same value.
- **Right / Wrong:** right, pairs merge. Wrong, both cut into the same parts.
- **Harder / 10:** T1 halves, quarters | T2 tenths, fifths | T3 negatives.
- **Build:** order rat (values); G5-NS-7. French decimal comma. answer = sorter `card:tick`. id = cards.

#### 138. Hidden Number · `which-number-is-hiding`
- **Scene / Friend:** a curtain over the line; clue cards; Tizon peeks.
- **Play:** plant a "greater than" or "less than" flag for each clue (3 clues), then type the hidden number.
- **Right / Wrong:** right, curtain opens. Wrong, the flags' stretch shows.
- **Harder / 10:** T1 integers | T2 tenths | T3 hundredths.
- **Build:** mid between; G5-NS-7. The last clue ("has one decimal digit and ends in 5") fixes exactly one answer. answer = number. id = clues.

#### 139. Number Line Sort Race · `number-line-sort-race`
- **Scene / Friend:** cards of fractions, decimals and negatives; slots in order.
- **Play:** tap card, tap slot, least to greatest. No timer ("race" is Tizon's hop after Check).
- **Right / Wrong:** right, Tizon races the line. Wrong, cards drop onto the line.
- **Harder / 10:** T1 3 cards | T2 4 | T3 5 with close values (0.7, ¾).
- **Build:** order rat; G5-NS-7. answer = sequence; equal values not generated. id = set.

## G6: Mirror Lake (variant g6)

#### 140. Sign Rules Tug of War · `sign-rules-tug-of-war`
- **Scene / Friend:** a rope with factor pullers; Tizon referees.
- **Play:** count the negative pullers, choose + or −, then type the product.
- **Right / Wrong:** right, the rope moves. Wrong, pairs of negatives flip each other.
- **Harder / 10:** T1 2 pullers to 6 | T2 3 | T3 4, to 9.
- **Build:** signed mulSign; G6-NS-1. answer `sign;product`. id = factors.

#### 141. Sign Pattern Detective · `sign-pattern-detective`
- **Scene / Friend:** a table climbing by the factor; Tizon with a magnifier.
- **Play:** fill the next three rows past zero.
- **Right / Wrong:** right, pattern glows. Wrong, the step between rows is shown.
- **Harder / 10:** T1 3 × −4 down | T2 (−4) × k | T3 gaps in the middle of the table.
- **Build:** signed mul; G6-NS-1. answer `0,4,8`. id = table+gaps.

#### 142. Divide and Check Machine · `divide-and-check-machine`
- **Scene / Friend:** a machine with a multiply-back checker; Tizon cranks.
- **Play:** type the quotient, then drop it in the checker (the checker shows q × divisor, a tool), Check.
- **Right / Wrong:** right, the original returns. Wrong, the checker's result differs.
- **Harder / 10:** T1 one negative to 6 | T2 either | T3 to 12, missing divisor.
- **Build:** signed div; G6-NS-2. The checker multiplying is allowed: the sign rule is the skill; a third failed try reveals. answer = number. id = a+b+form.

#### 143. Sign Slip Hunt · `sign-slip-hunt`
- **Scene / Friend:** a page of 6 division facts, 1-3 with wrong sign.
- **Play:** tap each slip, type the right quotient.
- **Right / Wrong:** right, page stamps. Wrong, the checking product shows.
- **Harder / 10:** T1 1 slip | T2 2 | T3 3, also wrong values with right signs.
- **Build:** signed mulSign; G6-NS-2. answer `2:-4,5:3`. id = facts.

#### 144. Sign Sprint · `sign-sprint`
- **Scene / Friend:** a 3x3 board of signed answers, 5 calls listed.
- **Play:** tap a call, tap the matching cell (no clock).
- **Right / Wrong:** right, a lantern line lights. Wrong, the call recomputes.
- **Harder / 10:** T1 × to 6 | T2 × and ÷ | T3 near-twins (−18, 18).
- **Build:** signed mixed; G6-NS-3. answer = sorter `call:cell`. id = board+calls.

#### 145. Sign Chain Relay · `sign-chain-relay`
- **Scene / Friend:** a relay with blank operation batons; Tizon runs.
- **Play:** tap a slot to cycle × and +, Check.
- **Right / Wrong:** right, baton reaches the flag. Wrong, the chain computes step by step.
- **Harder / 10:** T1 2 slots | T2 3 | T3 with − too; standard order of operations, stated on screen.
- **Build:** signed mixed; G6-NS-3. answer = ops; every assignment that hits the target passes. id = numbers+target.

#### 146. Rational Line Lander · `rational-line-lander`
- **Scene / Friend:** a lake line from −1 to 1; a dial; Tizon skates.
- **Play:** choose the number of equal parts per unit, then tap the ticks for both values.
- **Right / Wrong:** right, both land. Wrong, the values show between ticks.
- **Harder / 10:** T1 halves/quarters | T2 fifths and tenths (−¾ and 0.2 needs 20) | T3 −2 to 2, thirds with sixths.
- **Build:** line rational; G6-NS-4. Parts offered 2,3,4,5,6,8,10,12,20; any that holds both passes. answer `parts;a,b`. id = values.

#### 147. Robot's Reef Claim · `order-the-rationals`
- **Scene / Friend:** a diving robot claims which depth is higher; a tape; Tizon.
- **Play:** tap to stretch the tape to each depth, tap Accept or Reject, then pick the rule card that explains.
- **Right / Wrong:** right, reef lights. Wrong, depths shown on one vertical line.
- **Harder / 10:** T1 decimals | T2 fraction vs decimal | T3 close ones (−0.3 vs −⅓).
- **Build:** order rat; G6-NS-4. answer `accept|reject;rule`. id = claim.

#### 148. Rational Arithmetic Relay · `rational-arithmetic-relay`
- **Scene / Friend:** a converter pad between runners.
- **Play:** convert both to one form (tap fraction or decimal tiles), type the signed answer.
- **Right / Wrong:** right, baton passes. Wrong, the two arrows add on a line.
- **Harder / 10:** T1 same form | T2 mixed quarters/decimals | T3 subtraction of negatives.
- **Build:** signed walk ranges; G6-NS-5. answer = value (`-0.5`, `-1/2` both accepted). id = sum.

#### 149. Rational Jump Walk · `rational-jump-walk`
- **Scene / Friend:** walker on the line, start and goal; jump cards.
- **Play:** tap the card(s) that link them.
- **Right / Wrong:** right, walker arrives. Wrong, the walk shows the landing.
- **Harder / 10:** T1 one card, halves | T2 quarters, one card | T3 two cards.
- **Build:** line rational; G6-NS-5. answer = chosen cards; any sum equal passes. id = start+goal+cards.

#### 150. Family Rings · `number-family-sort`
- **Scene / Friend:** nested rings natural, integer, rational, "not a fraction"; Tizon rolls stones.
- **Play:** tap a number, tap the smallest ring.
- **Right / Wrong:** right, rings pulse. Wrong, the number shows as a fraction or not.
- **Harder / 10:** T1 whole and negative | T2 fractions, decimals, −6/2 (integer) | T3 π, √2.
- **Build:** kin sort; G6-NS-6. Natural includes 0 = stated on the ring as "0, 1, 2, ..." named "whole numbers" (fr "entiers naturels", which includes 0). answer = sorter. id = set.

#### 151. Which Family Wall · `which-family-wall`
- **Scene / Friend:** a painted claim on a wall; number cards; Tizon.
- **Play:** tap True or False; if false, tap a card that breaks it.
- **Right / Wrong:** right, the wall cracks or holds. Wrong, a counter-example or proof picture.
- **Harder / 10:** 12+ claims (every integer is rational; every rational is an integer; ...).
- **Build:** kin catch; G6-NS-6. answer `true` or `false;card`; any breaking card passes. id = claim+cards.

#### 152. Between Any Two · `between-any-two`
- **Scene / Friend:** two bounds; a magnifier; Tizon squeezes between.
- **Play:** type a number between them; it becomes a new bound; do this 3 times.
- **Right / Wrong:** right, zoom deepens. Wrong, the line shows which side it fell on.
- **Harder / 10:** T1 tenths (0.3, 0.4) | T2 0.3, 0.31 | T3 negatives.
- **Build:** mid between; G6-NS-7. answer `a,b,c`; judge each strictly between the current bounds. Which bound moves is fixed (alternate, stated by arrow). id = start bounds.

#### 153. Midpoint Hunt · `midpoint-hunt`
- **Scene / Friend:** one end and the midpoint marked; missing end.
- **Play:** move the flag to the other end with step buttons.
- **Right / Wrong:** right, both halves shine. Wrong, halves measured.
- **Harder / 10:** T1 integers | T2 decimals | T3 quarters, negatives.
- **Build:** mid; G6-NS-7. answer = value. id = end+mid.

#### 154. Rope Flags · `distance-across-zero`
- **Scene / Friend:** flag at −7, rope of length 11; Tizon pulls the rope.
- **Play:** plant both possible other-end flags.
- **Right / Wrong:** right, both ropes tighten. Wrong, rope length counted.
- **Harder / 10:** T1 integers ±10 | T2 ±20 | T3 halves.
- **Build:** signed gap; G6-NS-8. answer = both values sorted `-18,4`. id = flag+length.

#### 155. Elevator Gap · `elevator-gap`
- **Scene / Friend:** two shafts, floors above and below ground.
- **Play:** tap which travels farther (or "same"), then type the bigger distance.
- **Right / Wrong:** right, doors ding. Wrong, both gaps count floor by floor.
- **Harder / 10:** T1 one crosses zero | T2 both | T3 a shorter-looking one that is longer.
- **Build:** signed gap; G6-NS-8. answer `a|b|same;d`. id = floors.

## Unlisted activities: Old Toy Shed (variant meadow)

These ten have no grade and are in `catalogue/unlisted.json` ("children no longer get them"). Designed here because
the folder holds them; recommended **not** to build (see Check).

#### 156. Baseline Toy Count · `baseline-counting-quantities`
- **Scene / Friend:** toy shelf; Tizon.
- **Play:** by round: tap toys and give the numeral; glance-and-name 1-5; match digit to group; tap the bigger group.
- **Right / Wrong:** lantern / recount aloud.
- **Harder / 10:** counts 1-20, subitize 1-5, digits 0-9, groups 1-10.
- **Build:** local four kinds, each with its own competencyId (frame sends `r.competency`). answer = number or `left|right`. id = kind+n.

#### 157. Next, Before, Bigger · `number-sense-counting-range`
- **Scene / Friend:** signposts.
- **Play:** type the next or previous number, or tap the bigger of two.
- **Right / Wrong:** sign lights / number line shows.
- **Harder / 10:** to 100 | 1,000 | 10,000.
- **Build:** local; math.number-sense.counting-range. answer = number. id = question.

#### 158. Frost Signs · `number-sense-negative-numbers`
- **Scene / Friend:** thermometer in the shed.
- **Play:** move a marker to "one above/below"; tap the colder; tap the bigger debt.
- **Right / Wrong:** frost lantern / line shows.
- **Harder / 10:** ±10 | ±20 | debts to 50, ±100.
- **Build:** local; negative-numbers. answer = number or `a|b`. id = question.

#### 159. Pair or Spare · `number-sense-odd-even`
- **Scene / Friend:** toy blocks.
- **Play:** send numbers to odd or even; find the one that differs.
- **Right / Wrong:** pairs click / lone block waves.
- **Harder / 10:** 20 | 100 | 10,000.
- **Build:** local; odd-even. answer = sorter or picked number. id = numbers.

#### 160. Toy Queue · `number-sense-ordinals`
- **Scene / Friend:** toys in a queue.
- **Play:** tap the toy at the asked place (or type the place of a toy).
- **Right / Wrong:** the toy bows / count from the front.
- **Harder / 10:** to 5 | 10 | 20 (scrolling-free: two rows).
- **Build:** local; ordinals. French 1er/2e. answer = place. id = row+place.

#### 161. Old Stones · `number-sense-roman-numerals`
- **Scene / Friend:** toy stones.
- **Play:** build or read a numeral.
- **Right / Wrong:** stone glows / letter values.
- **Harder / 10:** 10 | 100 | 1000.
- **Build:** local; roman-numerals. answer = numeral or number. id = n+direction.

#### 162. Bead String · `number-sense-skip-counting`
- **Scene / Friend:** bead string number line.
- **Play:** type the next bead after three.
- **Right / Wrong:** beads click / hops shown.
- **Harder / 10:** step 2 | 5 | 10 | 25 | 50.
- **Build:** local; skip-counting. answer = number. id = start+step.

#### 163. Count to Ten · `preschool-count-in-order-10`
- **Scene / Friend:** toy train cars numbered 1-10.
- **Play:** tap cars in counting order.
- **Right / Wrong:** train toots / count replays.
- **Harder / 10:** runs within 1-10, shuffled positions, with a distractor repeat card.
- **Build:** local; preschool-count-in-order. answer = order. id = run+layout. Same job as Balloon Pop (see Check).

#### 164. Count to Five · `preschool-count-in-order-5`
- **Scene / Friend:** hand puppets numbered 1-5.
- **Play:** tap in counting order, hearing each word.
- **Right / Wrong:** puppets bow / count replays.
- **Harder / 10:** 3, 4, 5 long, forwards and layouts.
- **Build:** local; preschool-count-in-order. answer = order. id = length+layout.

#### 165. Pencil Toy · `preschool-trace-the-numeral`
- **Scene / Friend:** a toy drawing slate.
- **Play:** tap stones to trace 0-9 from the right start.
- **Right / Wrong:** path glows / model replays.
- **Harder / 10:** arrows, then grey shape, then from memory.
- **Build:** reuse numtrace rules; preschool-numeral-formation. answer = stone path. id = digit+tier.

## Check

### Maths and design fixes applied above
| Where | Problem | Fix |
|---|---|---|
| Big Number Duel | score for stopping early rewards guessing | no score; a choice before the deciding digit is refused |
| Draw and Place Duel | cards drawn one by one against a rival: luck decides | the whole card queue is visible |
| Number Line Darts | a throw would add chance | the dart lands where the child set it |
| Guess the Jar | a guess cannot be right or wrong | only the counted total is judged |
| Number Line Sort Race, Sign Sprint, Number Dash | timers in the plan | removed |
| Odd Door / Unit Bins | falling and sliding numbers are timed | numbers wait |
| Still the Same? | two choices and 3 tries always pass | two ponds judged per round |
| Halfway Gate | before/after alone is a coin flip | child sets the gate value, sorts four numbers |
| Near-Miss Name Hunt | 3 names, 3 tries | a second typed step |
| Zero Ladder, Build a Billion, Billion Seconds | only 3 engine pairs: repeats in 10 rounds | widened with starting sizes and multiples |
| Quarter Purse, Back to the Bottom Step | engine covers fewer steps than the catalogue skill (25, 50, 100, 1000) | ranges widened |
| Hidden Number | open clue stretch has many answers | the last clue fixes one |
| Between Any Two | endless in the plan | 3 steps per round |
| Zero Gate / Family Rings | "natural" differs by country about 0 | natural includes 0 and is shown as 0, 1, 2, ... |

### Guessable games (acceptable, or watch)
Which Family Wall, Robot's Reef Claim, Tricky Rows and Elevator Gap have few choices per step; each asks for a second
action or has at least three options. Say so if the owner wants two claims per round.

### Too-alike games
- Balloon Pop Parade and Count to Ten / Count to Five do the same job (another reason not to build the unlisted ones).
- G2 skip counting: Drum, Stepping Stones, Step Machine, Double the Double, Number Train, Mile Markers. They differ in
  action (type, choose, set a machine, thin out, place labels, fill signs) but share the maths.
- Temperature and below-zero games (G3 to G5): Thermometer Flag Line-Up, Colder Card Duel and Temperature Ladder are
  close; Thermometer Climb and Cut the Gap share a skill.
- Order games: Squeeze It In, Number Stairs, Ranking Board, Smudged Sign, No Moving Back.

### Age fit
- K games keep the engine's own ranges. Count to 30 and teen writing sit at the top of preschool.
- G1 Meet at the Station is a common-multiple puzzle: keep pairs small (the skill says introduce-only for 3s).
- G1 ordinals stop at 10th (skill says first to tenth; the plan said 20th).
- G2 Roman stays near I to XII in T1 and T2; T3 to 39 is stretch and local (non-gating).

### Catalogue and competency points (report only)
- G1 `crocodile-mouth-compare` is primary in G1-NS-9 and reused in G2-NS-3.
- Several activities carry one competency id broader than their skill (all G5/G6 negatives use
  `orders-negatives-intervals-across-zero`, including sign rules, division, families; G2 odd/even and Roman use
  `counts-reads-writes-to-1000`). Kept as they are.
- `decompose-to-ten`, `preschool-another-way` and `preschool-two-hands` carry `math.addition.preschool-decompose-five`;
  compare and order games carry `math.comparing-ordering.*`. Kept.
- `count-the-teens` counts past the teens (to 30) under Count to 30: title is the plan's, fine.
- Ten activities are unlisted and have no grade: recommend leaving them as they are (their ids must stay readable for
  saved answers). Owner decides.
- G4-NS-7 has only reuse rows (`below-zero-lift`, `zero-crossing-count`); no G4 game is missing.
- `catalogue/K.json` K-NS-1 lists `preschool-count-in-order`, which has no folder; `preschool-count-in-order-10` (the
  exercise it stands for in `activityIds.ts`) is in `unlisted.json`. Nothing here depends on it; worth a look.
