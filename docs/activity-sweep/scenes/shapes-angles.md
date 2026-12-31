# Geomeria: scene designs for the 159 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a plan or engine had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Geomeria is a folded-paper land of shapes and mirrors. Kubo, a paper fox, always wants to fold or build something.

| Grade | Place | Where Kubo is | How the island grows |
|---|---|---|---|
| K (26) | Paper Meadow | in the grass with a toy box | shapes, stepping stones, a first solid pond |
| G1 (18) | Folding Harbour | on the jetty with a paper boat | roads, ropes, a shape shop |
| G2 (28) | Crease Orchard | under the tree with a mirror | polygons, corners, rulers, chocolate squares |
| G3 (19) | Tile Town | on a roof laying tiles | four-sided houses, floor plans, block stacks |
| G4 (27) | Compass Cliffs | by the lighthouse with a protractor | angles, mirrors, wheels |
| G5 (22) | Blueprint Yard | at the drawing table | family trees, nets, exact drawings |
| G6 (18) | Surveyor's Peak | at the summit theodolite | crossing roads, proofs, constructions |

`baseline-shape-recognition` (no grade, unlisted) is game 0, played in the K variant.

## Shared by all games

- **Screen (390x700):** goal card with Kubo's wish and a speaker button, one paper mat in the middle where the maths happens, a tray and a large "Check" button below. No scrolling.
- **Controls:** real `<button>` elements for everything. Tap a thing, then tap its place. Turning, swinging, sliding and stretching use − and + buttons (big and small step). Grid points are buttons. Dragging is optional and never required. `answer()` is non-null as soon as anything is chosen.
- **K games work without reading:** the question is a picture (a model shape, a stencil, a solid) plus speech; buttons carry drawings; numbers are numerals with dots. The goal is spoken at the start of each round when sound is on, and the speaker button repeats it.
- **Kubo:** brings the order, stays off the objects, never hints.
- **Right:** the paper snaps into shape and Kubo's ears flap. **Wrong:** the fold does not meet and opens again; the mat shows why.
- **No live readout of the judged quantity.** Counters, angle numbers, lengths and "halves match" lights appear after Check. A readout the child needs as an instrument (protractor scale, ruler marks, the angle reading in an explorer) is allowed, but it is never the answer by itself.
- **Chance never decides.** No round is a single yes/no: yes/no ideas are asked as a batch of 3 to 6 items judged together, or as a choice plus the reason.
- **Rounds:** 10 per game, all different, no time limit, 3 tries.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond). Shapes on the mat are also told apart by outline and pattern.
- **Notation:** French decimal comma (`3,5 cm`), `°` and `cm` in both languages, point names as capital letters. Judged strings are language-neutral: shape ids in English (`square`), plain numbers with a dot, no unit; `judge()` also turns a comma into a dot.
- **Frame:** `worlds/geomeria/` does not exist yet. See `specs/feature/115-geomeria-mini-games/implementation.md`.
- **Art:** flat folded paper with a lighter and a darker face per shape, drawn in SVG with theme tokens. No emoji for the maths objects.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tiers are written T1 | T2 | T3. Rounds 1 to 3 use the simplest sub-case, later rounds add the twists.
- **id** = game key plus every value of the question. The shell re-rolls a repeated id, so each game needs far more than 10 ids per tier.
- **Answer strings:** one value; several fields `a;b`; a list `a,b,c`; sorting `card:bin,...` (the `F.sorter` format). Where several answers are correct, `judge()` checks the property, never equality with `example`.
- **Port:** where a Build line says "port X", the existing mechanic lives in `shared/world-games/X.ts` (ranges, judging) and `shared/scenes/world/XGame.tsx` (play and drawing). Copy the logic into `game.html`; do not import.
- "Engine `family/kind`" means the generic generator in `shared/world-games/geomeria.ts`: a source of ranges only. `index.ts` is deleted.

## Keepsakes: one origami figure per skill

| Grade | Skill number: figure |
|---|---|
| K-GEO | 1 ball, 2 door, 3 twin birds, 4 fan, 5 star, 6 box, 7 leaf, 8 drum, 9 boat, 10 house |
| G1-GEO | 1 flag, 2 pinwheel, 3 tent, 4 lantern, 5 gift, 6 castle, 7 crab, 8 snail, 9 bridge |
| G2-GEO | 1 frog, 2 fish, 3 die, 4 basket, 5 kite, 6 butterfly, 7 corner flag, 8 heron, 9 arrow, 10 chocolate box |
| G3-GEO | 1 frame, 2 diamond bird, 3 quilt, 4 cake, 5 puzzle swan, 6 clock, 7 crane, 8 rail fence, 9 spirit level, 10 cube lamp, 11 periscope |
| G4-GEO | 1 star map, 2 ladder, 3 peacock, 4 lighthouse, 5 sundial, 6 sail, 7 mountain, 8 beehive, 9 snowflake, 10 twin swans, 11 wheel, 12 pyramid lamp |
| G5-GEO | 1 family tree, 2 sphinx, 3 pinwheel wagon, 4 water lily, 5 tri-hat, 6 window, 7 scissors heron, 8 compass rose, 9 unfolding box, 10 lookout tower |
| G6-GEO | 1 weathervane, 2 crossroads owl, 3 rail signal, 4 domino fox, 5 scroll, 6 treasure chest, 7 bridge truss, 8 shortcut hare, 9 twin peaks |

---

## K: Paper Meadow

### 0. Shape Peek · `baseline-shape-recognition`
- **Scene:** a shape half hidden under a folded paper flap. **Friend:** Kubo lifted the corner.
- **Play:** tap the matching picture button among 4.
- **Right / Wrong:** right, the flap opens. Wrong, it opens a bit more and the corners are dotted.
- **Harder / 10:** T2 turned shapes; T3 long rectangles and thin triangles.
- **Build:** no grade, keep `tiers` [1,2,3], competency baseline-shapes. Shapes circle, square, triangle, rectangle; identity = shape+turn+size+flap side. Answer `triangle`.

### 1. Feed the Shape Gobbler · `preschool-name-shapes`
- **Scene:** a paper Gobbler and a small pile of shapes. **Friend:** Kubo says what it wants.
- **Play:** tap shapes to send them into the mouth, tap one inside to take it back, Check.
- **Right / Wrong:** right, it chews and burps confetti. Wrong, it spits back the odd one and draws the asked outline beside it.
- **Harder / 10:** T1 one named shape, upright; T2 two names, turned, ovals and rectangles as decoys; T3 three or "two of these and one of those", rhombus decoy.
- **Build:** port gobbler; K-GEO-1. 6 to 9 pieces, sizes 0.6 to 1. Answer: eaten kinds sorted `circle+square`. id = order+pile.

### 2. Shape Bingo Bash · `shape-bingo`
- **Scene:** a paper bingo card and a caller flag. **Friend:** Kubo waves the called shape.
- **Play:** tap every cell with the called shape to stamp it, Check.
- **Right / Wrong:** right, the line lights and confetti. Wrong, missed cells wiggle, wrong stamps peel off.
- **Harder / 10:** T1 3x3, one call; T2 3x3, two calls, oval and rectangle decoys; T3 4x4, three calls, rhombus.
- **Build:** port shapebingo; K-GEO-1. Answer: stamped cell indices sorted `0,4,8`. id = card+calls.

### 3. Shape Sorter Box · `shape-sorter-box`
- **Scene:** a toy box with three holes. **Friend:** Kubo tidies up.
- **Play:** tap a toy, tap the hole (or the basket for shapes with no hole), Check when all are placed.
- **Right / Wrong:** right, each drops with a clunk. Wrong, that toy sticks and the hole outline is laid over it.
- **Harder / 10:** T1 4 toys; T2 5 with oval or rectangle to the basket; T3 6, a square tipped on its corner, rhombus.
- **Build:** port sorterbox; K-GEO-1. Answer: `t1:circle,t2:basket`. id = toys.

### 4. Rectangle Gate · `preschool-is-it-a-rectangle`
- **Scene:** paper shapes queue at a gate with a picture of the wanted family. **Friend:** Kubo is the gatekeeper.
- **Play:** for each marcher tap the gate (through) or the arrow (back); then Check.
- **Right / Wrong:** right, the parade passes. Wrong, the marcher stands straight and its corners are dotted and counted.
- **Harder / 10:** T1 rectangle or hexagon, near upright, 4 marchers; T2 any turn, slants and trapezoids; T3 two gates, gapped and bent shapes, 6 marchers.
- **Build:** port marchgate; K-GEO-2. Squares count as rectangles (T3). Answer: `m1:rect,m2:back`. id = kinds+turns.

### 5. Shape Poses Poster · `tilted-shapes`
- **Scene:** a toy box and 3 to 5 empty poster frames. **Friend:** Kubo wants a poster of one shape in many poses.
- **Play:** pick the right toy, then per frame tap "turn", "longer", "bigger" buttons until it differs, stamp it in; Check.
- **Right / Wrong:** right, each frame gets a "still a rectangle" stamp with voice. Wrong, the two twin poses flash, or the wrong toy's corners are counted.
- **Harder / 10:** T1 3 frames, 2 knobs; T2 4 frames, 4 knobs; T3 5 frames, wonky starting toys.
- **Build:** port shapeposter; K-GEO-2. Shape rect or hex. judge: right family, all poses differ, no "broken" knob. Answer: `toy;pose,pose,pose`. id = shape+decoys+frames.

### 6. Same Shape Strings · `preschool-match-shapes`
- **Scene:** paper boats on the left, mooring posts on the right. **Friend:** Kubo holds the strings.
- **Play:** tap a boat, tap the post with the same shape; Check.
- **Right / Wrong:** right, boats pull in. Wrong, the two shapes are laid on top of each other and do not cover.
- **Harder / 10:** T1 3 boats; T2 4 with oval; T3 turned and re-proportioned outlines; one post has no boat.
- **Build:** port shaperopes; K-GEO-3. Colour is a lure and is never the match. Answer: `b1:p3,...`. id = kinds+angles.

### 7. Stepping Stone Trail · `shape-pairs-trail`
- **Scene:** a river of stones, a sign with one shape. **Friend:** Kubo waits on the far bank.
- **Play:** tap neighbouring stones row by row to hop; "back" undoes; Check on the bank.
- **Right / Wrong:** right, Kubo jumps for joy. Wrong, the first bad stone tips and its shape is set over the sign.
- **Harder / 10:** T1 3x4 stones; T2 4x5 turned; T3 4x6, stretched versions, look-alike shapes.
- **Build:** port shapestones; K-GEO-3. Any path of only matching neighbour stones from first to last row wins. Answer: `s0-1,s1-1,...`. id = target+layout.

### 8. Odd Shadow Out · `shape-shadow-match`
- **Scene:** cave walls, each with three shadows. **Friend:** Kubo holds a lantern.
- **Play:** on each wall tap the shadow that is a different shape; Check.
- **Right / Wrong:** right, colours appear. Wrong, the two matching shadows slide together and the third stays out.
- **Harder / 10:** T1 2 walls, very different shapes; T2 3 walls, turned; T3 3 walls, near shapes and re-proportioned.
- **Build:** port oddshadow; K-GEO-3. Answer: `s2,s0,s1`. id = walls.

### 9. Trace the Sides · `preschool-count-the-sides`
- **Scene:** a big paper field shaped as a polygon. **Friend:** Kubo stands on a corner.
- **Play:** tap "walk" to send Kubo along the next side, each side lights; then tap the number (numeral with dots).
- **Right / Wrong:** right, the field folds into a fan. Wrong, the sides light one at a time and are counted aloud.
- **Harder / 10:** T1 3 to 5 sides; T2 3 to 6 with very uneven sides, turned; T3 4 to 7, footprints wash away.
- **Build:** port walksides; K-GEO-4. No running counter. Answer `5`. id = outline+turn+start.

### 10. Pen Sticks · `side-tapper`
- **Scene:** a dot field with a paper turtle. **Friend:** Kubo asks for a pen with a number of sticks.
- **Play:** tap dot, tap neighbour dot to lay a stick; tap a stick to remove; Check.
- **Right / Wrong:** right, the gate shuts and the turtle wriggles. Wrong, the gap glows, or the sticks are counted, or the turtle is shown outside.
- **Harder / 10:** T1 3 or 4 sticks; T2 4 or 5; T3 5 or 6 on a 5x5 field.
- **Build:** port pensticks; K-GEO-4. judge: exactly n sticks, one closed loop, turtle inside. Answer: stick list `0-1,1-6,...`. id = n+turtle+size.

### 11. Ladybird Stop · `preschool-sides-or-corners`
- **Scene:** a big shape with a ladybird walking its edge. **Friend:** Kubo counts stops.
- **Play:** tap "walk"; at each stop tap the corner button or the side button (picture buttons); Check after the last.
- **Right / Wrong:** right, she flies off. Wrong, she walks back to the wrong stop and the spot is zoomed.
- **Harder / 10:** T1 4 stops, corner or side; T2 5 stops with straight, curved, corner; T3 6 stops, more shapes, turned.
- **Build:** port ladybird; K-GEO-5. Answer: `c,s,c,u`. id = shape+angle+stops.

### 12. Pointy or Round Hoops · `corners-and-curves`
- **Scene:** two hoops on the grass with picture signs (a spike, a bubble). **Friend:** Kubo rolls the hoops out.
- **Play:** tap a shape, tap a hoop; Check.
- **Right / Wrong:** right, hoops spin. Wrong, the shape's edge is traced and each corner pings.
- **Harder / 10:** T1 4 clear shapes; T2 6 with mixed straight and curved; T3 overlapping hoops: corners only, both, curve only.
- **Build:** port hoops; K-GEO-5. Answer: `h1:corner,h2:none`. id = shapes.

### 13. Corner Pop · `corner-pop`
- **Scene:** a paper shape with balloons tied to points of its edge. **Friend:** Kubo gives a paper pin.
- **Play:** tap each balloon on a corner (popped ones can be re-inflated), Check.
- **Right / Wrong:** right, corners sparkle and are counted aloud. Wrong, a balloon on a side or curve shows the flat edge under it.
- **Harder / 10:** T1 upright plain shapes; T2 house, arrow, leaf; T3 corners beside curves, turned.
- **Build:** port balloons; K-GEO-5. Answer: popped ids sorted `b1,b4`. id = shape+turn+extras.

### 14. Name Tag Parade · `preschool-name-the-thing`
- **Scene:** 3 to 5 solids on a paper stage. **Friend:** Kubo announces them.
- **Play:** tap a solid, tap a picture tag (hear the name with the speaker); Check.
- **Right / Wrong:** right, each takes a bow. Wrong, the tag's solid is shown beside the thing and both turn.
- **Harder / 10:** T1 plain solids; T2 everyday objects; T3 squashed, lying and tipped objects.
- **Build:** port nametags; K-GEO-6. cube, sphere, cylinder, cone. Answer: `t1:cube,...`. id = things.

### 15. Solid Flip Pairs · `preschool-solid-match`
- **Scene:** face-down paper cards. **Friend:** Kubo shuffles.
- **Play:** tap two cards; a pair (same solid, different colour or look) stays up. Then, as the judged step, tap the name spoken: "show me all the cylinders".
- **Right / Wrong:** right, the pairs fly to the shelf. Wrong, the two solids turn side by side.
- **Harder / 10:** T1 3 pairs, plain; T2 3 pairs, objects; T3 4 pairs, turned objects.
- **Build:** port solidflip; K-GEO-6. The turn count never fails a child. judge: the two cards of the asked solid. Answer: card ids sorted `p2,p5`. id = solids+deck+asked.

### 16. Solid Fishing Pond · `solid-bingo`
- **Scene:** a pond with floating solids, a fisher's sign showing only a speaker. **Friend:** Kubo holds the rod.
- **Play:** hear the name, tap a solid to hook it, 3 to 5 calls, then Check.
- **Right / Wrong:** right, the bucket fills. Wrong, the caught solid is named and turned beside the called one.
- **Harder / 10:** T1 3 calls, 6 afloat; T2 4 of 7, objects; T3 5 of 8, turned.
- **Build:** port solidpond; K-GEO-6. Answer: caught solid ids in call order `sphere,cube,cone`. id = calls+afloat.

### 17. Letterbox or Toy Chest · `preschool-solid-or-flat`
- **Scene:** a thin letterbox slot and a deep toy chest. **Friend:** Kubo sorts the post.
- **Play:** tap an item, tap slot or chest; Check after 4 to 6.
- **Right / Wrong:** right, lid closes. Wrong, the item turns sideways: flat ones become a line, solid ones stay thick.
- **Harder / 10:** T1 4 items; T2 6, coins and leaves against objects; T3 flat picture and solid twin with the same outline.
- **Build:** port flatpost; K-GEO-7. Answer: `i1:slot,i2:chest`. id = items.

### 18. Lamp Turner · `shadow-guess`
- **Scene:** a lamp, a turntable and a wall. **Friend:** Kubo makes shadows.
- **Play:** for each of 3 to 4 things, turn it with two buttons, watch the shadow, then drop it in "flat" or "solid"; Check.
- **Right / Wrong:** right, the lamp dims and brightens. Wrong, a side view shows paper-thin or thick.
- **Harder / 10:** T1 obvious; T2 disc against ball; T3 tube ring, card square, cube, can (same first shadow).
- **Build:** engine flat/flatSolid; K-GEO-7. Flat: circle, triangle, square, rectangle cards. Solid: sphere, cube, cylinder, cone. T1 3 items, T2 and T3 4. Answer: sorter string. id = items+start angles.

### 19. Ramp Predictor · `preschool-roll-or-stack`
- **Scene:** a ramp and a block stack. **Friend:** Kubo waits at the bottom.
- **Play:** 5 turns lined up; for each tap "rolls / stays" or "stacks on top / falls off"; then "let go" (Check) runs them all.
- **Right / Wrong:** right, all five behave as said. Wrong, the odd one runs again slowly, its flat and curved faces tinted.
- **Harder / 10:** T1 upright solids; T2 objects, lying cylinders; T3 turned and tipped.
- **Build:** port slideramp; K-GEO-8. Answer: `r1:roll,r2:stay,...`. id = turns.

### 20. Tilt the Tray · `solids-roll-bins`
- **Scene:** a tray with solids and a basket below. **Friend:** Kubo holds the other end.
- **Play:** tap the solids that will roll (T3 first tap "turn" to lay a can down or stand it up), then tilt (Check).
- **Right / Wrong:** right, rollers drop, the rest stay. Wrong, the mistaken one is replayed.
- **Harder / 10:** T1 count of rollers fixed; T2 roll n and keep m; T3 turning cylinders.
- **Build:** port tilttray; K-GEO-8. judge: exactly n roll, m stay, by pose. Answer: `s1:roll,s2:stay`. id = items.

### 21. Tallest Tower · `stack-the-tower`
- **Scene:** a shelf of solids and a base plate with a height mark. **Friend:** Kubo wants to climb to the mark.
- **Play:** tap solids to stack them, tap "turn" to stand or lay, tap the top to remove; Check.
- **Right / Wrong:** right, Kubo climbs up. Wrong, the tower wobbles at the first round or lying piece and it falls.
- **Harder / 10:** T1 3 floors; T2 4 with turnable cans; T3 5 with cones on top only.
- **Build:** port towerup; K-GEO-8. Answer: bottom-up `s2,s5,s1` with pose `:up|down`. id = shelf+floors.

### 22. Fill the Outline · `preschool-bigger-shape`
- **Scene:** an empty picture outline on a grid mat. **Friend:** Kubo's paper got lost.
- **Play:** tap a piece, tap a cell to place; "turn" button; tap a placed piece to lift; Check.
- **Right / Wrong:** right, the picture comes alive. Wrong, holes blink and overlaps lift.
- **Harder / 10:** T1 3 pieces, no turning; T2 4 to 5, turning; T3 2 spare pieces.
- **Build:** port jigfill; K-GEO-9. judge: outline exactly covered. Widen PICTURES to 10+ per tier (mirror images count). Answer: covered cells with piece kind. id = picture+spares.

### 23. Pick Two Pieces · `tangram-two`
- **Scene:** a glowing target shape and a tray of pieces. **Friend:** Kubo points at the glow.
- **Play:** tap two pieces (turn button from T2), Check.
- **Right / Wrong:** right, they click into the target. Wrong, they are laid on the target: gap or overhang shows.
- **Harder / 10:** T1 4 pieces; T2 turning; T3 5 pieces with near-miss slopes.
- **Build:** port seaglass; K-GEO-9. Any pair that exactly makes the target is accepted. Widen SHAPES to 10+ per tier. Answer: `p1@0+p3@2`. id = target+tray.

### 24. Slide Together · `two-make-one`
- **Scene:** two paper pieces apart on the mat. **Friend:** Kubo pushes from behind.
- **Play:** tap "slide" until the edges touch, then tap the picture of the new shape.
- **Right / Wrong:** right, the seam vanishes. Wrong, the chosen picture is laid over and does not fit.
- **Harder / 10:** T1 upright; T2 tilted; T3 reverse: pick which two make the shown shape.
- **Build:** port slidejoin; K-GEO-9. Answer: shape id (T1 and T2) or pair `tri+tri`. id = pair+tilt.

### 25. Shape Hunt in Town · `preschool-shape-hunt`
- **Scene:** a paper street with windows, signs, wheels; a card with the wanted shape. **Friend:** Kubo carries the card.
- **Play:** tap every object with that shape (tap again to unpick), Check.
- **Right / Wrong:** right, the objects glow. Wrong, the outline is drawn over each missed or wrong object.
- **Harder / 10:** T1 6 objects, flat shapes; T2 9, turned, look-alikes; T3 solids.
- **Build:** port streethunt; K-GEO-10. Flat: circle, square, triangle, rectangle; solids include cuboid at T3. Answer: ids sorted `i2,i5`. id = target+objects.

### 26. Trace and Name · `preschool-shapes-around`
- **Scene:** one everyday object on an album page. **Friend:** Kubo holds the pencil.
- **Play:** tap the corner dots (or "next bit" on a curve) to trace; the object becomes a shape; tap its picture.
- **Right / Wrong:** right, it goes in the album. Wrong, the chosen outline is laid on the drawing.
- **Harder / 10:** T1 4 flat shapes, 3 cards; T2 adds oval, turned, 4 cards; T3 solids.
- **Build:** port traceshape; K-GEO-10. Every shape appears before one repeats; never the same object twice running. Answer `rectangle`. id = art+angle+stretch.

---

## G1: Folding Harbour

### 27. Spell the Shape · `shape-name-hunt`
- **Scene:** a paper flag showing one shape, empty sail boxes. **Friend:** Kubo paints the name on a boat.
- **Play:** tap tiles in order, tap a box to take a tile back, Check.
- **Right / Wrong:** right, the boat sails with its name. Wrong, the name is read aloud part by part under the shape.
- **Harder / 10:** T1 syllable tiles; T2 letters; T3 letters plus extra ones, no boxes.
- **Build:** port spellshape; G1-GEO-1. circle, triangle, square, rectangle, pentagon, hexagon, turned (T2+); en and fr tiles differ (`carré`). Answer: the spelled word; judge compares to the current language. id = shape+turn+rack.

### 28. Flat or Solid, Then Name · `syllabus-g1-names-2d-3d-shapes`
- **Scene:** shapes roll in on a cart. **Friend:** Kubo unloads.
- **Play:** for each item tap flat or solid, then its name from that group; Check.
- **Right / Wrong:** right, flats slide into the folder, solids onto the shelf. Wrong, a side view shows its thickness.
- **Harder / 10:** T1 2 items; T2 3, turned; T3 4 with look-alikes (circle / sphere / cylinder).
- **Build:** port shapecart; G1-GEO-1 and GEO-4. Flat 6 names, solids sphere, cube, cuboid, cylinder, cone, pyramid. Answer: `flat.square+solid.cube`. id = items+turns.

### 29. Turn and Stretch to Fit · `syllabus-g1-shape-orientation-invariance`
- **Scene:** a tilted frame cut into a paper sail, loose patches. **Friend:** Kubo mends the sail.
- **Play:** tap a patch, turn and size buttons, then "sew on" (Check).
- **Right / Wrong:** right, the sail fills. Wrong, the patch is laid over the hole; corners that miss are circled.
- **Harder / 10:** T1 no turning, 2 patches; T2 4 patches turned; T3 4 near shapes.
- **Build:** port turnfit; G1-GEO-2. 8 turns, 3 sizes; symmetry periods accept equivalent turns. Answer: `shape;turn;size`. id = hole+patches.

### 30. Tilted Hoop Sort · `tilted-shape-sort`
- **Scene:** tide pools marked with a shape hoop. **Friend:** Kubo casts the hoops.
- **Play:** tap a shape, tap a hoop; Check.
- **Right / Wrong:** right, shapes float. Wrong, the shape turns level and its sides are counted.
- **Harder / 10:** T1 4 shapes, 2 hoops; T2 5 shapes with "other"; T3 6 with curvy and open traps.
- **Build:** port tidehoops; G1-GEO-2. Answer: `s1:triangle,s2:other`. A square is a rectangle: never put a square in a rectangle-or-other round. id = figures+turns.

### 31. Bead the Shape · `sides-and-corners-count`
- **Scene:** a polygon frame on a jetty post, a box of round and long beads. **Friend:** Kubo threads necklaces.
- **Play:** first set two dials (how many corners, how many sides) before beading, then tap each corner and each side to bead it; Check.
- **Right / Wrong:** right, the necklace clicks shut. Wrong, beads count one at a time.
- **Harder / 10:** T1 3 and 4 sides; T2 5, 6, turned; T3 uneven and dented shapes up to 8.
- **Build:** engine flat/corners; G1-GEO-3. Answer: `corners;sides;beadedCount`; all corners and sides must be beaded. id = outline+turn.

### 32. Triangle Repair Shop · `what-makes-a-triangle`
- **Scene:** a broken paper triangle on the workbench. **Friend:** Kubo brings it in.
- **Play:** tap the faulty part, pick a tool (close gap, straighten, remove a side), or stamp "good"; Check.
- **Right / Wrong:** right, it rings like a bell. Wrong, the rule is shown: 3 straight sides, closed.
- **Harder / 10:** T1 one gap or curve; T2 extra side; T3 two faults, thin triangles.
- **Build:** port trirepair; G1-GEO-3. judge: final figure is a closed 3 straight sides. Answer: `tool@side,...` or `good`. id = case+turn+size.

### 33. Feel the Mystery Bag · `mystery-solid-bag`
- **Scene:** a paper sack; a hand slot. **Friend:** Kubo hid a solid.
- **Play:** tap spots on the bag to feel (square face, point, curve), then tap the solid's picture.
- **Right / Wrong:** right, it pops out. Wrong, the bag opens halfway and the felt parts light on your choice and the real one.
- **Harder / 10:** T1 pictures of clues; T2 words and no list kept; T3 find the bag holding a named solid among 3.
- **Build:** port solidbag; G1-GEO-4. cube, cuboid, sphere, cylinder, cone, pyramid. Clues must be enough to decide (all 5 spots open). Answer: solid id or bag index. id = target+order.

### 34. Geomeria Shower · `shape-scavenger-hunt`
- **Scene:** paper rain: objects hang in 3 columns over a basket. **Friend:** Kubo holds a solid sign.
- **Play:** per shower move the basket with left and right, or tap "none" for the grass; after 3 to 4 showers, Check.
- **Right / Wrong:** right, the basket fills with matches. Wrong, the wrong catch turns beside the sign solid.
- **Harder / 10:** T1 3 showers, pictures; T2 4 with an empty shower; T3 two signs alternating.
- **Build:** port solidrain; G1-GEO-5. Objects wait until the child chooses (no timing). Cube counts as cuboid. Answer: column per shower `0,2,g,1`. id = targets+items.

### 35. Wrong Label Fixer · `syllabus-g1-matches-3d-shapes-to-objects`
- **Scene:** a shop shelf with objects and solid labels. **Friend:** Kubo stuck the labels in a hurry.
- **Play:** tap a label, tap the right solid name; leave correct ones; Check.
- **Right / Wrong:** right, the shop opens. Wrong, the labelled solid is shown inside the object's outline.
- **Harder / 10:** T1 3 things, picture labels; T2 4 with cuboid; T3 turned things, pyramid.
- **Build:** port labelfix; G1-GEO-5. 1 or 2+ wrong labels. A cube labelled cuboid counts as right. Answer: final labels `cube,cone,sphere`. id = things+tags.

### 36. Copy the Block Tower · `block-tower-model`
- **Scene:** a picture of a tower, a building mat with 3 columns. **Friend:** Kubo's tower fell.
- **Play:** tap a block (cube, long cuboid, tall cuboid, roof), tap a column; undo; Check.
- **Right / Wrong:** right, a flag goes on top. Wrong, the two towers are compared floor by floor.
- **Harder / 10:** T1 3 blocks; T2 5 with cuboids; T3 7 blocks, two look-alike colours told by shape.
- **Build:** new (was flat/rollStack); G1-GEO-6. Columns of height 0 to 3, cuboid long spans 2. Answer: `col0|col1|col2` block ids bottom-up. id = tower.

### 37. Invent a Creature · `syllabus-g1-builds-composite-shapes`
- **Scene:** a blank paper beach and a wish card: parts to use (pictures with counts). **Friend:** Kubo wants a friend made from "2 triangles, 1 square, 3 circles".
- **Play:** tap a shape, tap a spot; turn button; arrange freely; then set the count dial for each shape used; Check.
- **Right / Wrong:** right, the creature blinks and walks. Wrong, the shapes hop out in groups and are counted.
- **Harder / 10:** T1 3 pieces; T2 5; T3 7 with "and no rectangles" or a square made of two triangles.
- **Build:** engine flat/build (new); G1-GEO-6. judge: counts placed match the card and dials match placed; positions free. Answer: `kind=n,...|dial,...`. id = card.

### 38. House Splitter · `tangram-house`
- **Scene:** a house drawing with dots on its outline. **Friend:** Kubo wants to know what it is made of.
- **Play:** tap two dots to cut; undo; then tap each piece and its name; Check.
- **Right / Wrong:** right, the pieces fly apart and rebuild. Wrong, the odd piece is outlined and its corners counted.
- **Harder / 10:** T1 2 pieces; T2 3; T3 block model into cubes and cuboids.
- **Build:** port splitter; G1-GEO-6. SPLIT_TIERS figures, mirrored; any cut set giving only basic shapes is accepted. Answer: `cuts|names`. id = figure+flip.

### 39. Colour the Squares · `syllabus-g1-copies-a-figure-on-a-grid`
- **Scene:** a model mosaic beside an empty grid. **Friend:** Kubo tiles the harbour wall.
- **Play:** tap cells to colour (2 colours with marks at T3); Check.
- **Right / Wrong:** right, waves wash the wall clean and shiny. Wrong, rows are compared one by one.
- **Harder / 10:** T1 4x4, 4 cells; T2 5x5, 7 cells; T3 6x6, 10 cells, two marks.
- **Build:** engine flat/match (new grid); G1-GEO-7. Random connected figure. Answer: filled cells `3,7:b`. id = figure.

### 40. Pen Robot Boat · `dot-paper-twin`
- **Scene:** model drawing and empty dot paper with a paper pen boat. **Friend:** Kubo steers.
- **Play:** tap arrow cards into a program, remove the last, "go" (Check) draws it.
- **Right / Wrong:** right, the twin boat sails. Wrong, both drawings overlay and the first different line flashes.
- **Harder / 10:** T1 R U L D; T2 diagonals; T3 copy starts at another dot.
- **Build:** port pencopy; G1-GEO-7. Paper 7x6, PEN_FIGURES plus mirrors. judge: same set of lines from the copy's start, any order of travel. Answer: moves `U,U,R`. id = figure+mirror+start.

### 41. Straight or Curved Roads · `curved-or-straight-sort`
- **Scene:** road and rope pieces on a bench. **Friend:** Kubo builds the harbour road.
- **Play:** tap a piece, tap a basket (straight, curved, both); Check.
- **Right / Wrong:** right, a toy car drives over them. Wrong, a ruler is laid along the piece.
- **Harder / 10:** T1 4 clear pieces; T2 gentle curves and slanted straights; T3 mixed pieces (hook, cane), basket "both".
- **Build:** port roadsort; G1-GEO-8. Answer: `p1:straight,...`. id = forms+turns.

### 42. Build the Path · `syllabus-g1-straight-and-curved-lines`
- **Scene:** two paper towns at different heights. **Friend:** Kubo waits at the far one.
- **Play:** tap pieces to lay them end to end; undo; Check.
- **Right / Wrong:** right, the cart arrives. Wrong, pieces are counted by kind, or the road's end misses the town.
- **Harder / 10:** T1 3 pieces, level; T2 4 with a climb; T3 5 and "start with a curve".
- **Build:** port pathbuild; G1-GEO-8. Any road with the asked counts, first kind and end height. Answer: forms `flat,arch,up`. id = request.

### 43. Ruler Bridge · `connect-the-dots-ruler`
- **Scene:** posts in the water, a paper ruler. **Friend:** Kubo wants to cross.
- **Play:** move and turn the ruler with buttons so it touches the two posts, set both ends, "draw" (Check).
- **Right / Wrong:** right, Kubo walks over. Wrong, the bridge misses a post: gap circled.
- **Harder / 10:** T1 gentle slopes; T2 steep with a decoy post; T3 two bridges at a corner.
- **Build:** port rulerbridge; G1-GEO-9. END_TOL 10, TURN 15. Buttons snap so both posts are reachable. Answer: end points `x1,y1,x2,y2;...`. id = posts.

### 44. Pull the String Tight · `ruler-line-draw`
- **Scene:** a loose string between pegs on a board. **Friend:** Kubo ties knots.
- **Play:** pick the pegs, pull the middle with arrow buttons until tight, Check.
- **Right / Wrong:** right, the string twangs. Wrong, a ruler shows the bulge or the pearl missed.
- **Harder / 10:** T1 pull one string; T2 tie the named pegs then pull; T3 pull it through a pearl.
- **Build:** port stringtight; G1-GEO-9. STEP 12, max 7 pulls each way; no "tight!" light before Check. Answer: `peg,peg;offset`. id = pegs+mode.

---

## G2: Crease Orchard

Polygons on this grade are drawn on a dot grid. Vertex = corner; French "sommet".

### 45. Polygon Name Strings · `polygon-name-match`
- **Scene:** apples cut as polygons on the left, name tags on the right. **Friend:** Kubo ties labels.
- **Play:** tap a polygon, tap a name; Check.
- **Right / Wrong:** right, the apples drop into the basket. Wrong, the sides are numbered one by one.
- **Harder / 10:** T1 3 pairs, 3 to 6 sides; T2 4 pairs irregular; T3 5 pairs, dented, up to 8 sides.
- **Build:** engine props/polyName; G2-GEO-1. triangle, quadrilateral, pentagon, hexagon, heptagon, octagon. Answer: sorter string. id = polygons.

### 46. Peg Board Polygons · `syllabus-g2-describes-polygons-by-sides-and-vertices`
- **Scene:** a peg board and a band; the order names a polygon. **Friend:** Kubo orders a shape.
- **Play:** tap pegs in order, tap the first again to close; undo; Check.
- **Right / Wrong:** right, the band snaps. Wrong, your corners are counted; crossed bands untangle.
- **Harder / 10:** T1 3, 4 sides; T2 5, 6; T3 "7 vertices" or a second rule "two equal sides".
- **Build:** engine props/polyCount (new board 5x5); G2-GEO-1. judge: simple polygon, exactly n turns (3 pegs in a line do not count as a corner). Answer: peg list. id = order.

### 47. Vertex Crowd Tap · `vertex-tap-count`
- **Scene:** a crowd of paper polygons under the tree. **Friend:** Kubo calls "all with 5 corners".
- **Play:** tap every match, Check.
- **Right / Wrong:** right, they dance. Wrong, corners ping on each mistaken one.
- **Harder / 10:** T1 6 shapes; T2 8 irregular; T3 9 with dented shapes and curved decoys.
- **Build:** engine props/polyCount; G2-GEO-1. target 3 to 8; 2 to 4 matches. Answer: ids sorted. id = target+crowd.

### 48. Rule Hoops Sort · `syllabus-g2-counts-shape-properties`
- **Scene:** two overlapping hoops on the grass with picture rules. **Friend:** Kubo rolls them in.
- **Play:** tap a shape, tap a region (left, both, right, outside); Check.
- **Right / Wrong:** right, hoops glow. Wrong, the shape's property is traced.
- **Harder / 10:** T1 one hoop; T2 two hoops "square corner" and "4 sides"; T3 solids: "has a flat face", "has a curved face", "rolls".
- **Build:** engine props/polyCount; G2-GEO-2 (reuse GEO-4). Flat rules: n sides 3 to 6, square corner, all sides equal. Answer: `s1:both,...`. id = rules+shapes.

### 49. Twin Spotter · `shape-twins`
- **Scene:** two paper shapes side by side, property cards below. **Friend:** Kubo says they may be twins.
- **Play:** tap every card true of both, Check.
- **Right / Wrong:** right, the twins high-five. Wrong, each chosen property is shown on both.
- **Harder / 10:** T1 3 cards; T2 5; T3 6 including "all sides equal" against rectangle and rhombus.
- **Build:** engine props/clues; G2-GEO-2. Pairs from square, rectangle, rhombus, triangle, pentagon, hexagon, right triangle. Properties: n sides, n corners, square corners, equal sides, closed, curved. Answer: card ids. id = pair+cards.

### 50. Mystery Shape Clues · `mystery-shape-clues`
- **Scene:** 6 candidate shapes on leaves, clue cards face down. **Friend:** Kubo hides one.
- **Play:** flip clues; tap candidates to fold them away; tap the one left and Check.
- **Right / Wrong:** right, it unfolds into its keeper. Wrong, the failing clue is shown on your shape.
- **Harder / 10:** T1 2 clues; T2 3; T3 3 with a "not" clue.
- **Build:** engine props/clues; G2-GEO-2. Candidates must leave exactly one. Answer: shape id. id = candidates+clues.

### 51. Cube Fact Machine · `syllabus-g2-counts-faces-edges-vertices-of-3d-shapes`
- **Scene:** a paper machine with three dials and a solid on top. **Friend:** Kubo feeds it.
- **Play:** turn the solid (buttons), set faces, edges, corners dials, "go" (Check).
- **Right / Wrong:** right, the machine chimes. Wrong, each part lights and counts for the wrong dial only.
- **Harder / 10:** T1 cube, cuboid, square pyramid; T2 triangular prism, tetrahedron; T3 pentagonal, hexagonal prisms and pyramids.
- **Build:** engine props/solidCount; G2-GEO-3. SOLID_FEV values; 10 solids = 7 SOLID_FEV plus hex prism (8,18,12), pentagonal pyramid (6,10,6), octahedron (8,12,6). Answer: `f;e;v`. id = solid+view.

### 52. Corner and Edge Stickers · `solid-sticker-count`
- **Scene:** a see-through solid, strip and dot stickers. **Friend:** Kubo decorates a lantern.
- **Play:** tap every edge (strip) and every corner (dot), turn to reach hidden ones, then tap which total is bigger and by how many; Check.
- **Right / Wrong:** right, the lantern lights. Wrong, the missed ones pulse dashed; counts appear.
- **Harder / 10:** T1 cube, cuboid, tetrahedron; T2 prisms; T3 pyramids with 5 and 6 sided bases.
- **Build:** engine props/solidCount; G2-GEO-3. Counters hidden until Check. Answer: `stickers;bigger;difference`. id = solid+view.

### 53. Cube Painter · `faces-of-the-solid`
- **Scene:** a spinning solid and pots of paint. **Friend:** Kubo paints blocks.
- **Play:** turn with arrows, tap each face once to paint, then tap the face shapes it has and how many of each; Check.
- **Right / Wrong:** right, the block is stamped. Wrong, the solid unfolds flat and faces count.
- **Harder / 10:** T1 cube, cuboid; T2 prisms, square pyramid; T3 pentagonal and hexagonal (two face shapes).
- **Build:** engine props/solidCount; G2-GEO-3. 10 solids as game 51. Answer: `square=6` or `rectangle=3,triangle=2`. id = solid+view.

### 54. Name the Rule · `sort-shapes-by-properties`
- **Scene:** two baskets already full of shapes. **Friend:** Kubo forgot his rule.
- **Play:** tap a rule label, tap a basket, for both; Check.
- **Right / Wrong:** right, the labels tie on. Wrong, a shape that breaks your rule hops out.
- **Harder / 10:** T1 3 labels; T2 4; T3 5 with two rules that fit most but not all.
- **Build:** engine props/sortProps; G2-GEO-4. Rules: 3 sides, 4 sides, square corner, all sides equal, has a curve. Exactly one label fits each basket. Answer: `rule;rule`. id = rules+shapes.

### 55. Odd One Out · `odd-one-out-shape`
- **Scene:** five shapes on a shelf. **Friend:** Kubo says four share a secret.
- **Play:** tap the odd shape, then tap the secret (the property); Check.
- **Right / Wrong:** right, the four fold into a star. Wrong, the property is counted on each.
- **Harder / 10:** T1 number of sides; T2 square corners; T3 equal sides or curved edge, with colour and size distractors.
- **Build:** engine props/oddOne; G2-GEO-4. Only one property may separate exactly one shape. Answer: `index;property`. id = shelf.

### 56. Five-Side Fence · `draw-on-dot-grid`
- **Scene:** a dot grid orchard with sheep. **Friend:** Kubo asks for a pen with n sides.
- **Play:** tap dot, tap dot for each straight fence; undo; Check.
- **Right / Wrong:** right, the sheep jump in. Wrong, sides are counted, or the gap glows.
- **Harder / 10:** T1 3, 4 sides; T2 5 with 2 sheep inside; T3 6 with sheep in and wolf out.
- **Build:** engine props/polyName; G2-GEO-5. 5x5 grid; straight-through dots merge into one side. Answer: dot list. id = n+animals.

### 57. Shape Recipe · `shape-recipe-draw`
- **Scene:** a recipe card with two ingredients. **Friend:** Kubo cooks a shape.
- **Play:** tap dots to draw, close it, Check.
- **Right / Wrong:** right, the shape pops out of the pan. Wrong, the missing ingredient is shown.
- **Harder / 10:** T1 sides only plus one corner; T2 "5 sides, 1 square corner"; T3 "4 sides, 2 square corners, not a rectangle".
- **Build:** engine props/clues; G2-GEO-5. Recipes are pre-listed and each solvable on 5x5. Judge the properties. Answer: dot list. id = recipe.

### 58. Fix the Shape · `syllabus-g2-draws-shapes-with-given-attributes`
- **Scene:** a wrong shape on the grid, a target card. **Friend:** Kubo folded it wrong.
- **Play:** tap a corner then a dot to move it; dropping on a neighbour merges; tap a side to add a corner; Check.
- **Right / Wrong:** right, the paper smooths. Wrong, sides are numbered.
- **Harder / 10:** T1 one change; T2 two; T3 keep a square corner while changing the count.
- **Build:** engine props/polyName; G2-GEO-5. Start n 3 to 7, target differs by 1 or 2. Answer: dot list. id = start+target.

### 59. Mirror Butterfly · `fold-and-mirror-butterfly`
- **Scene:** a paper butterfly and a movable fold line. **Friend:** Kubo wants the wings to meet.
- **Play:** move the dashed line with buttons (and turn it at T2), "fold" (Check).
- **Right / Wrong:** right, it flies. Wrong, the flap lands and the unmatched spots show.
- **Harder / 10:** T1 vertical line, off-centre figure; T2 horizontal too; T3 diagonal, figures with no line: stamp "no mirror".
- **Build:** engine sym/symSort (new art); G2-GEO-6. Random symmetric grid figures. Answer: `direction;position` or `none`. id = figure.

### 60. Mirror Painter · `syllabus-g2-recognises-line-of-symmetry`
- **Scene:** half a picture beside a dotted fold. **Friend:** Kubo paints blossoms.
- **Play:** tap squares on the other side, Check.
- **Right / Wrong:** right, the paper folds shut with a print. Wrong, it folds and mismatches flash.
- **Harder / 10:** T1 4 cells by 4x4; T2 8 cells, horizontal fold; T3 two marks, 6x6.
- **Build:** engine sym/lines; G2-GEO-6. Answer: filled cells. id = half+axis.

### 61. Fold Flap Test · `symmetric-or-not`
- **Scene:** 4 cards, each a shape with a dotted line. **Friend:** Kubo checks folds.
- **Play:** stamp mirror or not on every card, then flip them (Check).
- **Right / Wrong:** right, the good ones close like books. Wrong, the flap shows the overhang.
- **Harder / 10:** T1 letters and hearts; T2 rectangles' diagonal (not a mirror); T3 parallelogram, tilted lines.
- **Build:** engine sym/symSort; G2-GEO-6. 3 to 5 cards, at least one of each kind. Answer: sorter string. id = cards+lines.

### 62. Set Square Tester · `corner-checker`
- **Scene:** drawn shapes and a paper set square. **Friend:** Kubo inspects corners.
- **Play:** tap a corner to lay the square there, tap "fits" on it; mark all square corners; Check.
- **Right / Wrong:** right, each gets a red square mark with shape. Wrong, the square is laid again and the gap or overlap is coloured.
- **Harder / 10:** T1 one shape; T2 turned shapes; T3 85° and 95° traps over two shapes.
- **Build:** engine angle/right; G2-GEO-7. Angles of non-fits 60 to 80 and 100 to 130 (T3 ±5). Answer: corner ids. id = shape+turn.

### 63. Open the Hinge · `right-angle-room-hunt`
- **Scene:** a door, a book, a laptop, a box lid. **Friend:** Kubo wants it "square".
- **Play:** open with big and small buttons, "click" (Check).
- **Right / Wrong:** right, it clicks and the corner mark appears. Wrong, the set square slides in and shows too small or too wide.
- **Harder / 10:** T1 big steps of 30°; T2 15°; T3 5° steps, frame tilted.
- **Build:** engine angle/right; G2-GEO-7. Target 90; also "open it less than / more than a square corner" in rounds 7+. Accept exact 90 or the asked side. Answer: angle. id = object+start+tilt+ask.

### 64. Fold Your Own Corner · `syllabus-g2-recognises-right-angles`
- **Scene:** a paper sheet to fold, then objects. **Friend:** Kubo teaches the trick.
- **Play:** tap "fold" twice (round 1, then the tester stays), slide it into corners and tick those that fit; Check.
- **Right / Wrong:** right, the objects get stickers. Wrong, the tester shows the gap.
- **Harder / 10:** T1 3 objects; T2 5 turned; T3 window panes and roof corners, near misses.
- **Build:** engine angle/right; G2-GEO-7. Angles as game 62. Answer: ids. id = objects.

### 65. Draw a Seven · `draw-segment-ruler`
- **Scene:** a start dot and a ruler. **Friend:** Kubo wants a line of n cm.
- **Play:** place the ruler's zero with buttons, move the pencil with −/+, "lift" (Check).
- **Right / Wrong:** right, the line becomes a paper stem. Wrong, it is measured aloud from zero.
- **Harder / 10:** T1 1 to 10 cm from zero; T2 the ruler's zero is not at its end; T3 start at mark 3, or "2 cm longer than this one".
- **Build:** engine lines/segment; G2-GEO-8. 2 to 12 cm whole. No length label. Answer: length. id = length+start mark.

### 66. Stepping Stone Lengths · `measure-the-segment-trail`
- **Scene:** a path of 3 segments across a stream. **Friend:** Kubo hops when the length is right.
- **Play:** slide the ruler to each segment, set its length with a stepper; Check.
- **Right / Wrong:** right, stones rise. Wrong, the ruler sits on the wrong one and counts gaps.
- **Harder / 10:** T1 zero placed for you; T2 slide it yourself; T3 ruler starts at 2 (broken ruler), slanted segments.
- **Build:** engine lines/segment; G2-GEO-8. Lengths 2 to 9. Answer: `4,7,3`. id = lengths+offsets.

### 67. Longer Path Duel · `syllabus-g2-line-segments-and-points-on-a-straight-line`
- **Scene:** two bent paths. **Friend:** Kubo and a snail race.
- **Play:** tap your guess, then measure each segment with the ruler, set the two totals, pick the longer; Check.
- **Right / Wrong:** right, the winner finishes first. Wrong, segments are straightened end to end.
- **Harder / 10:** T1 2 pieces each; T2 3; T3 equal totals possible ("same").
- **Build:** engine lines/segment; G2-GEO-8 (reuse GEO-9). Pieces 2 to 6 cm. The guess never counts. Answer: `totalA;totalB;winner`. id = pieces.

### 68. Wonky Fence Post · `ruler-line-up`
- **Scene:** five posts in a field. **Friend:** Kubo wants a straight fence.
- **Play:** tap two posts to lay a ruler through them (as often as wanted), tap the wonky one, Check.
- **Right / Wrong:** right, it hops into line. Wrong, the ruler shows your post was on the line.
- **Harder / 10:** T1 level line, big offset; T2 slanted; T3 offset of one dot step, unequal spacing.
- **Build:** engine lines/collinear; G2-GEO-9. Exactly 4 collinear. Answer: post index. id = posts.

### 69. Nudge the Middle Star · `connect-the-straight-dots`
- **Scene:** stars A and C fixed on a dot sky, B off. **Friend:** Kubo draws constellations.
- **Play:** move B with arrow buttons, "shine" (Check) lays the line.
- **Right / Wrong:** right, the three link. Wrong, the line A to C passes beside B.
- **Harder / 10:** T1 level or upright; T2 45°; T3 slopes 1 in 2 and "B must be twice as near A".
- **Build:** engine lines/collinear; G2-GEO-9. Grid 7x7. Any dot on segment AC except A and C. Answer: `x,y`. id = A+C+start.

### 70. Peek Behind the Curtain · `rows-times-columns-link`
- **Scene:** a curtain over a tile wall showing the first row and column. **Friend:** Kubo pulls the cord.
- **Play:** type the total on the number pad, "lift" (Check).
- **Right / Wrong:** right, the wall is revealed. Wrong, rows appear one by one with running totals.
- **Harder / 10:** T1 2 to 4 rows; T2 up to 6x7; T3 only tick marks on the edges.
- **Build:** engine props/rows; G2-GEO-10. r 2 to 6, c 2 to 7. Answer: `24`. id = r x c.

### 71. Cut the Chocolate · `syllabus-g2-splits-rectangle-into-rows-and-columns`
- **Scene:** a plain chocolate bar. **Friend:** Kubo shares with friends.
- **Play:** tap edge marks to add or remove cut lines, then enter the number of squares; Check.
- **Right / Wrong:** right, the bar snaps apart. Wrong, rows and columns are counted, unequal pieces shaded.
- **Harder / 10:** T1 2x3; T2 up to 4x5; T3 marks finer than needed so the child must space evenly.
- **Build:** engine props/rows; G2-GEO-10. rows 2 to 5, columns 2 to 6; pieces must be squares. Answer: `rows;cols;total`. id = r x c.

### 72. Lay the Strips · `tile-the-rectangle`
- **Scene:** an empty floor and paper strips. **Friend:** Kubo lays a floor.
- **Play:** tap a strip, tap a row; then set how many strips and how many tiles; Check.
- **Right / Wrong:** right, the floor shines. Wrong, strips count, then tiles by strips.
- **Harder / 10:** T1 strips of 3 or 4; T2 strips of 2 to 6; T3 two strip lengths that together fill each row.
- **Build:** engine props/rows; G2-GEO-10. rows 2 to 6, strip 2 to 6. Answer: `strips;tiles` with floor covered. id = rows+strip.

---

## G3: Tile Town

Definitions on this island are inclusive: a square is a rectangle and a rhombus; a rectangle and a rhombus are parallelograms; a rhombus is a kite; a parallelogram is a trapezoid (French trapèze). No item may be right under one convention and wrong under the other (see Check).

### 73. Rectangle Club Door · `rectangle-club`
- **Scene:** a club door with a rope, shapes queuing. **Friend:** Kubo is the doorman.
- **Play:** let in or send away each of 5 shapes, Check.
- **Right / Wrong:** right, the music starts. Wrong, corners get the set square and opposite sides are compared.
- **Harder / 10:** T1 upright; T2 turned, squares; T3 near-rectangles (86° slant).
- **Build:** engine quad/hierarchy; G3-GEO-1. Squares are in. Answer: sorter string. id = queue.

### 74. Many Names · `square-is-a-rectangle`
- **Scene:** one shape in a spotlight, 6 name tags. **Friend:** Kubo hosts a show.
- **Play:** flip every true name, Check.
- **Right / Wrong:** right, confetti. Wrong, the missing or false property is shown on the shape.
- **Harder / 10:** T1 square, rectangle; T2 rhombus, parallelogram; T3 kite, trapezoid, turned.
- **Build:** engine quad/hierarchy; G3-GEO-1. Tags: quadrilateral, square, rectangle, rhombus, parallelogram, kite. Answer: tag list. id = shape+size+turn.

### 75. Lean the Frame · `lean-the-rectangle`
- **Scene:** a hinged stick frame on a shed wall. **Friend:** Kubo pushes it.
- **Play:** first lean or stretch it to what the card asks, then tap every name that still fits; Check.
- **Right / Wrong:** right, it holds. Wrong, right angles or equal sides light where they are gone or kept.
- **Harder / 10:** T1 rectangle leans; T2 square frame leans to rhombus; T3 "make it a rectangle again".
- **Build:** engine quad/lean; G3-GEO-2. sides 2 to 6 units, lean 0, 15, 30, 45°. judge names by the final shape. Answer: `lean;names`. id = sides+ask.

### 76. Stick Builder · `kite-and-trapezoid-spot`
- **Scene:** a pile of sticks and an order card. **Friend:** Kubo wants a kite or a trapezoid.
- **Play:** tap 4 sticks into the 4 places of a hinge ring, choose "parallel pair" or "touching pairs" hinge, Check.
- **Right / Wrong:** right, it flies (kite) or stands as a table. Wrong, equal neighbours or parallel sides are highlighted.
- **Harder / 10:** T1 kite from two pairs; T2 trapezoid (parallel sides of different length); T3 rhombus, parallelogram orders.
- **Build:** engine props/clues (new); G3-GEO-2. Sticks 2 to 8, lengths labelled; a closing set must exist. judge: the order of lengths satisfies the named shape. Answer: `a,b,c,d;hinge`. id = order+pile.

### 77. Shape Maker Switches · `syllabus-g3-classifies-quadrilaterals`
- **Scene:** a paper machine with three switches and a shape window. **Friend:** Kubo runs the workshop.
- **Play:** set equal sides (none, two pairs, four), right angles (0, 4), parallel pairs (0, 1, 2); "make" (Check).
- **Right / Wrong:** right, the shape slides out stamped. Wrong, the machine builds what you set next to the target.
- **Harder / 10:** T1 target drawn; T2 target named; T3 target described by two clues.
- **Build:** engine props/sortProps; G3-GEO-3. Targets square, rectangle, rhombus, parallelogram, trapezoid, kite, plain quadrilateral, turned. Judge the most precise set. Answer: `sides;right;parallel`. id = target+mode+turn.

### 78. Mystery Hoop Zone · `quad-sorting-hoops`
- **Scene:** three overlapping hoops, one empty region glowing. **Friend:** Kubo points.
- **Play:** tap the tray shape for that region; T2+ fill two regions; Check.
- **Right / Wrong:** right, the hoops spin. Wrong, each hoop rule ticks or crosses on the shape.
- **Harder / 10:** T1 two hoops; T2 three; T3 the region may be impossible: tap "nothing fits".
- **Build:** engine props/sortProps; G3-GEO-3. Rules: 4 right angles, 4 equal sides, 2 parallel pairs. Answer: shape id(s) or `none`. id = rules+region+tray.

### 79. Stamp the Slice · `syllabus-g3-splits-shapes-into-equal-parts-unit-fractions`
- **Scene:** one slice labelled 1/n and an empty cake outline. **Friend:** Kubo bakes.
- **Play:** tap "stamp" places and turn the slice; then tap how many slices made it; Check.
- **Right / Wrong:** right, the whole cake appears. Wrong, gaps and overlaps show.
- **Harder / 10:** T1 halves, quarters; T2 thirds, sixths; T3 eighths, triangle cuts, and "which slice is 1/6".
- **Build:** engine quad/parts; G3-GEO-4. n in 2,3,4,5,6,8; circle, square, hexagon cakes. Answer: covered places + `n`. id = shape+n+start.

### 80. Quarter Cutter · `name-the-piece`
- **Scene:** a paper square on a grid. **Friend:** Kubo needs equal pieces.
- **Play:** tap two edge points to cut, undo; then tap a piece and its fraction; Check.
- **Right / Wrong:** right, pieces stack exactly. Wrong, square units in each piece are counted.
- **Harder / 10:** T1 halves; T2 quarters by straight or diagonal cuts; T3 thirds and eighths, shade 3 pieces.
- **Build:** engine quad/equalParts; G3-GEO-4. 4x4 or 6x6 grid; judge equal area, any shapes. Fraction k/n, n 2,3,4,6,8. Answer: `cuts;k/n`. id = n+k+board.

### 81. Zigzag Halves · `fair-share-cutter`
- **Scene:** a square cake on a grid and a balance. **Friend:** Kubo and a cousin share.
- **Play:** tap grid points to draw a bendy cut from one side to the other, "weigh" (Check).
- **Right / Wrong:** right, level. Wrong, it tips and unit squares are counted per side.
- **Harder / 10:** T1 4x4; T2 the cut must bend at least twice; T3 cakes of odd outlines, or three equal pieces.
- **Build:** engine quad/parts; G3-GEO-5. Area by shoelace on grid points. judge: equal halves (and rules). Answer: point list. id = cake+rules.

### 82. Another Half · `same-area-different-look`
- **Scene:** a half-shaded tile pattern. **Friend:** Kubo wants a different floor.
- **Play:** tap cells (or half-cells by triangle) on an empty board, Check.
- **Right / Wrong:** right, both floors are laid side by side. Wrong, shaded squares are counted against half.
- **Harder / 10:** T1 4x4 half; T2 quarter, or 6x4; T3 half-triangles, and "not a turn or flip of the model".
- **Build:** engine quad/equalArea; G3-GEO-5. judge: same area, not the same cells. Answer: cell list. id = model+fraction.

### 83. Clock Hand Corner · `syllabus-g3-identifies-right-angles`
- **Scene:** the town clock. **Friend:** Kubo asks for a quarter turn.
- **Play:** turn the minute hand with −/+, then pick the time; Check.
- **Right / Wrong:** right, the bell rings. Wrong, a corner mark is laid between the hands.
- **Harder / 10:** T1 from 12; T2 quarter turn from 3 or 6; T3 half and three-quarter turns, anticlockwise.
- **Build:** engine angle/right; G3-GEO-6. Only the minute hand turns (hour hand fixed, a turn of one hand, not a real clock time): show minutes 00 to 55. Answer: final minute `45`. id = start+turn+direction.

### 84. Quarter Turn Tour · `corner-checker-hunt`
- **Scene:** a map with landmarks north, east, south, west; a paper penguin guide. **Friend:** Kubo tours.
- **Play:** tap turn cards (quarter left or right, half, three-quarter) to face the landmark list; "go" (Check).
- **Right / Wrong:** right, photos are taken. Wrong, the turns replay with wedges.
- **Harder / 10:** T1 one turn; T2 two; T3 three turns, one card used once.
- **Build:** engine angle/right; G3-GEO-6. Any sequence that visits in order. Answer: card list. id = start+landmarks.

### 85. Open Wider Lineup · `angle-compare-sort`
- **Scene:** three or four hinged gates. **Friend:** Kubo lets the geese through.
- **Play:** drag-free: tap two gates to swap until smallest to widest, then tag each smaller / equal / bigger than a right angle; Check.
- **Right / Wrong:** right, geese march. Wrong, the corner checker is laid on the first wrong gate.
- **Harder / 10:** T1 3 gates, far apart; T2 4; T3 short arms opened wide and long arms narrow.
- **Build:** engine angle/compare; G3-GEO-7. 20 to 170° step 5, at least 10° apart, one may be 90. Answer: `order;tags`. id = angles+arm lengths.

### 86. Floor Plan Stickers · `syllabus-g3-identifies-parallel-perpendicular-lines`
- **Scene:** a house plan. **Friend:** Kubo is the builder.
- **Play:** each of 4 wall pairs is numbered; stick parallel, perpendicular or neither; Check.
- **Right / Wrong:** right, the house rises. Wrong, the walls are extended dashed until they meet or not.
- **Harder / 10:** T1 upright walls; T2 the plan turned; T3 walls that do not touch but would meet at 90, and slanted "neither".
- **Build:** engine lines/relation; G3-GEO-8. Answer: sorter string. id = plan+pairs.

### 87. Level and Plumb · `horizon-and-plumb`
- **Scene:** a shelf, a picture on a string, a window. **Friend:** Kubo decorates.
- **Play:** tilt each with −/+ (spirit bubble visible as the instrument), then tag horizontal or vertical; Check.
- **Right / Wrong:** right, the room is tidy. Wrong, the water line and plumb line are drawn.
- **Harder / 10:** T1 one item; T2 the room itself is drawn crooked; T3 3 items, one must be neither (a ramp).
- **Build:** engine lines/direction; G3-GEO-9. Tilt steps 5°, start ±10 to 40. The bubble is a tool: judge final angles 0 or 90 plus tags. Answer: `angle,angle;tags`. id = items+tilts.

### 88. Road Planner · `line-drawing-challenge`
- **Scene:** a town grid with one road and marked houses. **Friend:** Kubo delivers post.
- **Play:** tap two grid points per road; Check.
- **Right / Wrong:** right, the cart drives. Wrong, the distance to the given road is measured at two places.
- **Harder / 10:** T1 horizontal or vertical; T2 diagonal roads; T3 slopes 1 in 2, then a perpendicular road through a house.
- **Build:** engine lines/direction; G3-GEO-9. 7x7 grid; judge direction and passing through the house. Answer: point pairs. id = road+houses+ask.

### 89. Straws and Clay · `straws-and-clay-build`
- **Scene:** a table with clay balls and straws around a ghost frame. **Friend:** Kubo wants a skeleton solid.
- **Play:** first set how many balls and straws to take, then tap ghost corners and edges to build; Check.
- **Right / Wrong:** right, the frame stands. Wrong, leftovers or missing pieces are shown.
- **Harder / 10:** T1 cube, tetrahedron; T2 cuboid with 3 straw lengths, square pyramid; T3 prisms and pyramids up to 6 sides.
- **Build:** engine props/solidCount; G3-GEO-10. SOLID_FEV. Answer: `balls;straws` (+ lengths for cuboid) and all placed. id = solid+colouring.

### 90. Build from Views · `build-and-view`
- **Scene:** top, front and side photo cards, a 3x3 building mat. **Friend:** Kubo lost the model.
- **Play:** tap a mat square to add a cube (− mode removes), Check.
- **Right / Wrong:** right, the city lights. Wrong, your three views are drawn beside the cards.
- **Harder / 10:** T1 2x2 up to 3 cubes high; T2 3x2; T3 3x3, several solutions.
- **Build:** engine solid/total; G3-GEO-11. Heights 0 to 3. judge: the three silhouettes match, any build. Answer: height grid `2,0,1;1,1,0`. id = model.

### 91. Camera Tour · `syllabus-g3-recognizes-3d-shapes-from-views`
- **Scene:** a solid on a ring with a paper camera. **Friend:** Kubo wants one photo.
- **Play:** move the camera (left, right, up), "snap" (Check).
- **Right / Wrong:** right, the photo goes in the album. Wrong, both photos are shown side by side.
- **Harder / 10:** T1 cylinder, cone, cube; T2 block stacks; T3 four solids, pick which solid and where the camera stood.
- **Build:** engine solid/views; G3-GEO-11. 6 solids plus 3x2 stacks of heights 1 to 3. The viewfinder is hidden until Check. Accept every position giving the same picture. Answer: `solid;position`. id = solid+wanted view.

---

## G4: Compass Cliffs

Angles are drawn with arms of varied length and any starting direction. Where the child makes an angle, no degree readout shows before Check.

### 92. Line Family Photos · `line-family-sort`
- **Scene:** 5 drawn figures and three picture frames. **Friend:** Kubo makes a family album.
- **Play:** tap a figure, tap segment, ray or line, then its name tag (`AB`, `BA`, ...); Check.
- **Right / Wrong:** right, the photos hang. Wrong, the ends are zoomed: dot stops, arrow goes on.
- **Harder / 10:** T1 3 figures; T2 5; T3 ray names where order matters.
- **Build:** engine lines/family; G4-GEO-1. Letters A to Z, any angle. Rays: start letter first; lines and segments accept both orders. Answer: `f1:ray:AB,...`. id = figures.

### 93. Draw the Name · `syllabus-g4-identifies-points-lines-segments-rays-parallel-perpendicular`
- **Scene:** lettered pegs on the cliff map. **Friend:** Kubo reads "ray CD".
- **Play:** tap two points, then tap each end cap (dot or arrow); Check.
- **Right / Wrong:** right, a zip line appears. Wrong, the drawing is read back with its true name.
- **Harder / 10:** T1 segment, line; T2 rays; T3 "a segment parallel to AB through E", "perpendicular to".
- **Build:** engine lines/family; G4-GEO-1 and GEO-2. 6x6 grid, 5 points. Answer: `C,D;dot,arrow`. id = points+ask.

### 94. Letter Line Tracer · `parallel-perpendicular-hunt`
- **Scene:** a big folded-paper letter on the lighthouse. **Friend:** Kubo paints signs.
- **Play:** pick the parallel brush or the perpendicular brush, tap two strokes; find all asked pairs; Check.
- **Right / Wrong:** right, the sign lights. Wrong, the strokes extend and the angle mark shows.
- **Harder / 10:** T1 E, H, L, T; T2 F, N, Z, M, turned; T3 figures of 6 strokes.
- **Build:** engine lines/relation; G4-GEO-2. 14+ letters and figures. judge all pairs of the asked kind. Answer: `par:1-3,...;perp:1-4,...`. id = figure+turn+ask.

### 95. Slide the Set Square · `draw-parallel-perpendicular-tool`
- **Scene:** a line, a point, a ruler and a set square. **Friend:** Kubo drafts the harbour.
- **Play:** choose which edge rests on the ruler, slide with −/+, "draw" (Check).
- **Right / Wrong:** right, the line glows. Wrong, the two directions are compared, or it misses the point.
- **Harder / 10:** T1 level line; T2 slanted; T3 two steps: a parallel then a perpendicular.
- **Build:** engine lines/relation; G4-GEO-2. Line angle step 15°. Answer: `direction;offset`. id = line+point+ask.

### 96. Degree Cards · `angle-type-sort`
- **Scene:** cards slide down a chute to 5 bins with small pictures. **Friend:** Kubo sorts the post.
- **Play:** tap card, tap bin; Check.
- **Right / Wrong:** right, bins clap shut. Wrong, the card opens into the drawn angle beside a square corner and a straight line.
- **Harder / 10:** T1 acute, right, obtuse; T2 all five; T3 89, 91, 179, 181.
- **Build:** engine angle/type; G4-GEO-3. 5 to 355° (never 0 or 360). 5 cards. Answer: sorter string. id = degrees.

### 97. Swing the Arm · `syllabus-g4-names-acute-right-obtuse-straight-reflex-angles`
- **Scene:** a paper crane arm on the cliff. **Friend:** Kubo names an angle.
- **Play:** swing with big and small buttons both ways, "lock" (Check).
- **Right / Wrong:** right, the crane lifts. Wrong, the arc is compared with the 90° and 180° marks.
- **Harder / 10:** T1 acute, right, obtuse; T2 straight, reflex; T3 "less obtuse than this", two angle names in one build.
- **Build:** engine angle/type; G4-GEO-3 (reuse G3-GEO-7). Steps 15° and 5°; right and straight must be exact. Answer: degrees. id = name+start direction.

### 98. Protractor Parking · `syllabus-g4-measures-draws-angle-with-protractor`
- **Scene:** an angle and a loose see-through protractor. **Friend:** Kubo asks how wide the path is.
- **Play:** move and turn the protractor until centre on vertex, zero on an arm; type the size; Check.
- **Right / Wrong:** right, it parks. Wrong, the correct placement is shown, then the count from zero.
- **Harder / 10:** T1 tens; T2 fives; T3 any degree, arms left-opening.
- **Build:** engine angle/read; G4-GEO-4. 10 to 170°. Snap to vertex. Tolerance ±1° at T3. Answer: degrees. id = angle+direction. Placement never fails a right reading.

### 99. Small or Big Angle · `protractor-reader`
- **Scene:** a tilted angle already under a two-scale protractor. **Friend:** Kubo is confused by two numbers.
- **Play:** tap smaller or bigger than a square corner, then tap the reading; Check.
- **Right / Wrong:** right, the right scale lights. Wrong, the scale starting at zero on the arm is traced.
- **Harder / 10:** T1 left-zero; T2 either scale; T3 readings near 90.
- **Build:** engine angle/read; G4-GEO-4. 20 to 160° step 5 (never 90); choices x, 180−x, x±10. Both parts judged. Answer: `bigger;120`. id = angle+zero side.

### 100. Angle Builder · `angle-builder`
- **Scene:** a base line, a protractor and a free second arm. **Friend:** Kubo builds a ramp.
- **Play:** move the arm with −/+ (10 and 1) reading the scale, "build" (Check).
- **Right / Wrong:** right, a marble rolls down. Wrong, the scale that starts at your base lights and counts.
- **Harder / 10:** T1 tens, base to the right; T2 base to the left; T3 ones, tilted base.
- **Build:** engine angle/type; G4-GEO-4. 15 to 165°. The protractor is the tool; no number beside the arm. Answer: degrees. id = angle+base.

### 101. Line or Circle? · `syllabus-g4-angles-on-line-and-around-point`
- **Scene:** a signpost or a windmill with one missing angle. **Friend:** Kubo mends it.
- **Play:** tap the 180 card or 360 card, type the angle; Check.
- **Right / Wrong:** right, it turns. Wrong, the angles fold together into a straight line or a full turn.
- **Harder / 10:** T1 one known on a line; T2 around a point; T3 two or three knowns.
- **Build:** engine angle/line; G4-GEO-5. knowns multiples of 5, result ≥ 20. Answer: `180;65`. id = knowns.

### 102. Swing the Signpost · `straight-line-missing-angle`
- **Scene:** an arm on a straight road, one side labelled. **Friend:** Kubo asks for the angle on the other side.
- **Play:** swing the arm until the labelled side matches, then type the other side's angle; Check.
- **Right / Wrong:** right, the sign points home. Wrong, both angles slide into a half disc.
- **Harder / 10:** T1 tens; T2 fives; T3 two arms, three angles.
- **Build:** engine angle/line; G4-GEO-5. 20 to 160°. The live readout the plan asked for is dropped. Answer: `arm;other`. id = given.

### 103. Last Slice Wanted · `pizza-slice-angles`
- **Scene:** a round pie with labelled slices and a gap. **Friend:** Kubo is hungry.
- **Play:** tap the wedge card that fills the gap (T2+: two wedges), Check.
- **Right / Wrong:** right, the pie is whole. Wrong, the wedge overlaps or leaves a crack.
- **Harder / 10:** T1 2 slices known; T2 3 known, two wedges; T3 gap over 180.
- **Build:** engine angle/point; G4-GEO-5. multiples of 5, gap 30 to 240. Wedge cards drawn at the same size with no readable difference under 15°. Answer: wedge degrees sorted. id = slices.

### 104. Side Sorting Slides · `triangle-sides-sort`
- **Scene:** triangles with side lengths and three chutes. **Friend:** Kubo waits below.
- **Play:** tap triangle, tap chute; Check.
- **Right / Wrong:** right, they slide. Wrong, sides are laid side by side like sticks.
- **Harder / 10:** T1 upright; T2 turned; T3 only tick marks, no numbers.
- **Build:** engine tri/sortSides; G4-GEO-6. sides 3 to 9, real triangles; equilateral goes to equilateral only (chute says "exactly two" for isosceles). Answer: sorter string. id = triples.

### 105. Gallery Slip-ups · `syllabus-g4-classifies-triangles-by-sides-and-angles`
- **Scene:** framed triangles with name plaques. **Friend:** Kubo wrote the plaques.
- **Play:** tap each wrong plaque and pick the correct one; Check.
- **Right / Wrong:** right, visitors clap. Wrong, sides and corners of that triangle are marked.
- **Harder / 10:** T1 sides names; T2 angle names; T3 both words ("right isosceles").
- **Build:** engine tri/sides; G4-GEO-6 and GEO-7. 4 frames, 1 to 3 wrong. Answer: final plaques. id = frames.

### 106. Roaming Apex · `syllabus-g3-classifies-triangles`
- **Scene:** a triangle whose top corner rides a rail. **Friend:** Kubo pushes the peak.
- **Play:** move the apex with buttons, stop and paint: "here it is right"; do the asked type(s); Check.
- **Right / Wrong:** right, the peak turns into a tent. Wrong, the largest angle is shown with a square corner.
- **Harder / 10:** T1 make acute or obtuse; T2 make right; T3 make two different right positions, or right isosceles.
- **Build:** engine tri/angles; G4-GEO-7. Rail on a grid above base 4 to 8, right positions on grid points. No degree readout. Answer: apex positions. id = base+rail+ask.

### 107. Guess the Triangle · `triangle-angle-sort`
- **Scene:** 4 triangles on cards and a square-corner tool. **Friend:** Kubo bets paper beans.
- **Play:** guess each, may lay the tool on any corner, then confirm; flip (Check).
- **Right / Wrong:** right, angles print on the backs. Wrong, the flipped card shows the largest angle.
- **Harder / 10:** T1 clear; T2 turned; T3 80° and 100° near misses.
- **Build:** engine tri/sortAngles; G4-GEO-7. acute largest 60 to 85, obtuse 95 to 140. Judged on the final tags only. Answer: sorter string. id = angle sets.

### 108. Equal-Check Stamps · `regular-or-not-checker`
- **Scene:** a polygon on the workbench, two stamps (compare sides, compare angles). **Friend:** Kubo runs quality control.
- **Play:** tap two sides or two corners to compare (a paper overlay shows them), then stamp regular or irregular and, if irregular, why; Check.
- **Right / Wrong:** right, gold stamp. Wrong, all sides are laid in a row and all corners stacked.
- **Harder / 10:** T1 triangle, square against stretched ones; T2 pentagon, hexagon; T3 rhombus and rectangle traps.
- **Build:** engine quad/regular; G4-GEO-8. 3 to 8 sides. Answer: `regular` or `irregular;sides|angles|both`. id = shape.

### 109. Why Not Regular? · `syllabus-g4-distinguishes-regular-from-irregular-polygons`
- **Scene:** four crooked paper badges, three reason cards. **Friend:** Kubo's cutter is broken.
- **Play:** tap badge, tap reason (sides, angles, both, or "it is regular"); Check.
- **Right / Wrong:** right, badges are pinned. Wrong, the badge's sides or angles are compared.
- **Harder / 10:** T1 3 badges; T2 4; T3 near-regular ones, turned regular ones.
- **Build:** engine quad/regular; G4-GEO-8. Shapes with equal tick and angle marks drawn so it can be read, not guessed by eye. Answer: sorter string. id = badges.

### 110. Mirror Line Hunt · `fold-and-find-mirrors`
- **Scene:** a big paper shape with edge points. **Friend:** Kubo looks for every fold.
- **Play:** tap two points to add a line (tap a line to remove), then "fold all" (Check).
- **Right / Wrong:** right, it folds into a fan. Wrong, the bad fold shows its overhang; a missing one is only counted.
- **Harder / 10:** T1 rectangle, isosceles; T2 square, equilateral, rhombus; T3 regular pentagon, hexagon, and shapes with none.
- **Build:** engine sym/lines; G4-GEO-9. 0 to 6 lines; letters and grid figures widen to 12+. Answer: point pairs sorted. id = shape+turn.

### 111. Mirror Count Shelves · `syllabus-g4-finds-lines-of-symmetry`
- **Scene:** shape cards and shelves 0, 1, 2, 3, 4 (mirror pictures). **Friend:** Kubo tidies the shop.
- **Play:** tap card, tap shelf; Check.
- **Right / Wrong:** right, shelves sparkle. Wrong, the card's folds are drawn one by one.
- **Harder / 10:** T1 shelves 0, 1, 2; T2 up to 4; T3 parallelogram, kite, "5 or more" shelf.
- **Build:** engine sym/lines; G4-GEO-9. 5 cards from 14+ shapes. Answer: sorter string. id = cards+turns.

### 112. Corner Reflections · `diagonal-mirror-puzzle`
- **Scene:** a grid with a mirror line and half a figure. **Friend:** Kubo wants the twin shore.
- **Play:** tap the mirrored dot of each corner, join, Check.
- **Right / Wrong:** right, the water shimmers. Wrong, each dot's steps to the mirror are counted.
- **Harder / 10:** T1 vertical mirror, 3 corners; T2 diagonal, 4; T3 diagonal, figure touching the line, 5.
- **Build:** engine sym/symSort; G4-GEO-10. 8x8 grid. judge the point set. Answer: points sorted. id = figure+mirror.

### 113. Mirror Mend · `symmetric-completion`
- **Scene:** a mosaic that almost matches. **Friend:** Kubo's tiles slipped.
- **Play:** tap wrong tiles and repaint from 3 colours with marks; Check.
- **Right / Wrong:** right, it gleams. Wrong, the pair rows are folded together.
- **Harder / 10:** T1 1 to 2 errors; T2 3, horizontal; T3 4 errors, two axes.
- **Build:** engine sym/symSort; G4-GEO-10. 6x6; either side of a pair may be changed, judge symmetry of the result with at most as many changes as errors. Answer: final grid. id = grid.

### 114. Wheel Label Drop · `circle-parts-label-match`
- **Scene:** a big paper wheel with numbered parts. **Friend:** Kubo builds a cart.
- **Play:** tap a tag (centre, radius, diameter), tap a part; Check.
- **Right / Wrong:** right, the wheel rolls. Wrong, the part is traced: to the edge, or edge to edge through the middle.
- **Harder / 10:** T1 3 tags; T2 extra lines that are chords; T3 "which lines are radii" (several).
- **Build:** engine circ/parts; G4-GEO-11. random line set and turn. Answer: sorter string. id = figure.

### 115. Compass Spinner · `compass-circle`
- **Scene:** a compass and a ruler. **Friend:** Kubo wants a round window.
- **Play:** open the compass with −/+, place the needle on the dot, "spin" (Check).
- **Right / Wrong:** right, the window opens. Wrong, the circle is drawn and measured against the ask.
- **Harder / 10:** T1 radius 2 to 6 cm; T2 half centimetres; T3 the order gives the diameter, or "through point P".
- **Build:** engine circ/compass; G4-GEO-11. Ruler marks visible, no number readout. Answer: radius (`3.5`). id = ask+centre.

### 116. String Across the Circle · `syllabus-g4-names-parts-of-a-circle`
- **Scene:** pegs around a ring and one in the middle. **Friend:** Kubo asks for a part.
- **Play:** tap two pegs to stretch the string, Check.
- **Right / Wrong:** right, it hums. Wrong, the string's name is shown beside the asked one.
- **Harder / 10:** T1 radius, diameter; T2 chord that is not a diameter; T3 "a diameter perpendicular to this one".
- **Build:** engine circ/parts; G4-GEO-11. 12 pegs, turned. Any correct pair. Answer: `p3,c`. id = ask+given.

### 117. Same Base, Two Solids · `solid-sorter`
- **Scene:** a base card with a prism ghost and a pyramid ghost. **Friend:** Kubo wants both built.
- **Play:** set faces, edges, vertices dials for each, then "spin" (Check).
- **Right / Wrong:** right, both rise. Wrong, the parts are counted on base, top and sides.
- **Harder / 10:** T1 base 3, 4; T2 5, 6; T3 base 7, 8 shown only as a polygon.
- **Build:** engine props/nPrism; G4-GEO-12. base n 3 to 8: prism (n+2, 3n, 2n), pyramid (n+1, 2n, n+1). 6 bases x turned views and "one dial set given" give 10+. Answer: `f,e,v;f,e,v`. id = n+given+turn.

### 118. Solid Detective · `syllabus-g4-describes-prisms-and-pyramids-by-faces-edges-vertices`
- **Scene:** a clue card and 4 spinning solids. **Friend:** Kubo lost one.
- **Play:** turn solids, pick the one matching all clues; Check.
- **Right / Wrong:** right, case closed. Wrong, the failing number is counted on your solid.
- **Harder / 10:** T1 faces only plus a face shape; T2 three numbers; T3 one number plus "has 2 pentagon faces".
- **Build:** engine props/nPrism; G4-GEO-12. Never offer two solids matching all clues (cube and cuboid never together unless a face clue separates them). Answer: solid id. id = clues+options.

---

## G5: Blueprint Yard

### 119. Family Tree Orchard · `shape-family-tree-builder`
- **Scene:** a paper tree with empty branches. **Friend:** Kubo draws the family.
- **Play:** tap a shape card, tap a branch (general high, special low); Check.
- **Right / Wrong:** right, leaves open. Wrong, the property the child branch must inherit is shown.
- **Harder / 10:** T1 quadrilateral, parallelogram, rectangle, square; T2 rhombus and two parents for square; T3 kite, trapezoid.
- **Build:** engine quad/hierarchy; G5-GEO-1. Trees drawn from 10+ sub-trees. Answer: `node:slot,...`; accept swaps of equivalent sibling slots. id = subtree.

### 120. Who Belongs? · `syllabus-g5-classifies-2d-shapes-in-hierarchy`
- **Scene:** a family crest and a gallery of 8 shapes. **Friend:** Kubo hosts the reunion.
- **Play:** tap every member, Check.
- **Right / Wrong:** right, a group photo. Wrong, the family's rule is tested on the shape.
- **Harder / 10:** T1 rectangles; T2 parallelograms, rhombuses; T3 trapezoids, kites, "rectangle but not square".
- **Build:** engine quad/hierarchy; G5-GEO-1. Inclusive definitions. Answer: ids. id = family+gallery.

### 121. Ask the Sphinx · `mystery-shape-twenty-questions`
- **Scene:** a paper sphinx hides a quadrilateral; 7 candidates. **Friend:** Kubo whispers.
- **Play:** tap questions (4 equal sides? right angle? ...), fold away candidates, name it.
- **Right / Wrong:** right, the sphinx bows. Wrong, the answers already given are checked against your pick.
- **Harder / 10:** T1 5 candidates; T2 7; T3 questions limited to 3, chosen to suffice.
- **Build:** engine props/clues; G5-GEO-2. 7 quadrilaterals. The hidden shape is the one meeting every property answered "yes" most precisely; the child can ask until one is left. Fewer questions earns confetti only. Answer: shape id. id = hidden+candidates+menu.

### 122. Crossing Sticks · `diagonal-detective`
- **Scene:** two diagonal sticks on a kite frame. **Friend:** Kubo stretches paper over them.
- **Play:** set each length, the crossing angle and where they cross with −/+, "stretch" (Check), after naming the shape asked or predicted.
- **Right / Wrong:** right, the kite flies. Wrong, the diagonals' equal / square / halved marks are compared.
- **Harder / 10:** T1 build a square or rectangle; T2 rhombus, parallelogram; T3 kite, and "name what these sticks will make".
- **Build:** engine quad/diagonals; G5-GEO-2. lengths 4 to 10, angles 30 to 90 step 15, crossing quarter points. Most precise name. Answer: `d1,d2,angle,cross1,cross2` or name. id = ask+start.

### 123. Wagon Wheel Workshop · `syllabus-g5-names-parts-of-circle`
- **Scene:** a bare wheel and loose parts with job cards. **Friend:** Kubo is the wheelwright.
- **Play:** read the card ("chord", "radius"...), tap two places (or hub), fit all parts; spin (Check).
- **Right / Wrong:** right, it runs true. Wrong, it wobbles at the misfit part.
- **Harder / 10:** T1 centre, radius, diameter; T2 chord; T3 circumference, arc, sector with description only.
- **Build:** engine circ/parts; G5-GEO-3. 12 positions. Answer: `part:points,...`. id = card set.

### 124. Roll the Wheel · `circle-label-and-measure`
- **Scene:** a wheel on a ribbon marked in wheel diameters. **Friend:** Kubo measures the way around.
- **Play:** roll with a button one full turn, mark where it ends, tap "just over 3 diameters"; then label radius, diameter, circumference; Check.
- **Right / Wrong:** right, the ribbon wraps the wheel exactly. Wrong, the ribbon is wrapped to show short or long.
- **Harder / 10:** T1 pick the mark among 1, 2, 3+, 4; T2 given diameter in cm, pick the nearest whole cm; T3 given radius.
- **Build:** engine circ/parts; G5-GEO-3. d 2 to 12 cm, circumference ≈ 3.14 d rounded, choices differ by at least 3 cm or one diameter. Answer: `mark;labels`. id = d+mode.

### 125. Double or Halve · `radius-diameter-flipper`
- **Scene:** wheel orders on a conveyor, a machine with double and halve levers. **Friend:** Kubo takes orders.
- **Play:** pick the lever, type the number; Check.
- **Right / Wrong:** right, the wheel rolls out. Wrong, the line across the wheel splits into two radii.
- **Harder / 10:** T1 r to d; T2 d to r; T3 halves (d 7), or the order gives a box side.
- **Build:** engine circ/flip; G5-GEO-4. r 2 to 25, T3 .5 allowed. Answer: `double;14`. id = order.

### 126. Snug Circle Box · `circle-in-a-box-measure`
- **Scene:** a square gift box of labelled width. **Friend:** Kubo wants a lid circle.
- **Play:** set the radius with −/+ on an unlabelled circle control; "close lid" (Check).
- **Right / Wrong:** right, snug. Wrong, gaps or overhang show with the diameter across.
- **Harder / 10:** T1 even widths; T2 odd widths (half cm); T3 two circles in a 2:1 box.
- **Build:** engine circ/box; G5-GEO-4. side 6 to 30. The child types the radius; the drawing does not snap or auto-scale to the answer. Answer: radius. id = side+kind.

### 127. Tear and Line Up · `syllabus-g4-triangle-angles-sum-180`
- **Scene:** a paper triangle with two angles written, and a straight edge. **Friend:** Kubo tears corners.
- **Play:** tap "tear" for each corner and place it on the line, type the third angle; Check.
- **Right / Wrong:** right, the corners close the line. Wrong, your wedge leaves a gap or overlaps.
- **Harder / 10:** T1 right triangle; T2 any; T3 isosceles with one angle given.
- **Build:** engine angle/tri; G5-GEO-5. multiples of 5, each ≥ 20. Answer: angle. id = a,b,kind.

### 128. Smallest Corner First · `missing-angle-triangle-puzzle`
- **Scene:** three roof triangles, each with a hidden angle. **Friend:** Kubo builds roofs.
- **Play:** type each hidden angle, order the roofs smallest first; Check.
- **Right / Wrong:** right, the roofs are set. Wrong, the first wrong one shows 180 as a half disc.
- **Harder / 10:** T1 3 triangles easy tens; T2 fives; T3 right and isosceles marks instead of numbers.
- **Build:** engine angle/tri; G5-GEO-5. hidden angles distinct. Answer: `a,b,c;order`. id = triangles.

### 129. Cut It in Two · `quad-angle-tear-and-fit`
- **Scene:** a four-sided paper sail with 3 angles. **Friend:** Kubo has only triangle tools.
- **Play:** tap two opposite corners to cut, set how many degrees each triangle gives, type the missing angle; Check.
- **Right / Wrong:** right, the sail is hoisted. Wrong, the two half discs are shown.
- **Harder / 10:** T1 rectangle-like; T2 general; T3 two equal unknown angles.
- **Build:** engine angle/quad; G5-GEO-6. a, b 60 to 120, c 60 to 110 step 5, convex. Answer: `180,180;d`. id = a,b,c.

### 130. Angle Scales · `syllabus-g5-finds-unknown-angles-angle-sums`
- **Scene:** a balance: known angles on one pan, a full triangle or quad on the other. **Friend:** Kubo weighs corners.
- **Play:** choose the other pan (180 or 360), add degree weights until level, Check.
- **Right / Wrong:** right, level. Wrong, it tips; the equation is shown.
- **Harder / 10:** T1 triangle; T2 quadrilateral; T3 shape with equal marks (isosceles, parallelogram).
- **Build:** engine angle/quad; G5-GEO-6. Weights 100, 50, 10, 5. The beam stays still until Check. Answer: `total;x`. id = knowns.

### 131. Matching Wedges · `crossing-lines-angle-pairs`
- **Scene:** two paper roads crossing, four wedges (or six at T3). **Friend:** Kubo matches them.
- **Play:** tap two wedges to pair them, type the unknown ones; Check.
- **Right / Wrong:** right, pairs fold onto each other. Wrong, folding shows mismatch.
- **Harder / 10:** T1 pair only; T2 one angle given, fill three; T3 three lines.
- **Build:** engine angle/vert; G5-GEO-7. 20 to 160 step 5, not 90. Answer: `pairs;values`. id = angle+turn+lines.

### 132. Scissor Setter · `find-the-crossed-angle`
- **Scene:** paper scissors with one angle target at the far side. **Friend:** Kubo cuts.
- **Play:** turn one blade with −/+, "snip" (Check).
- **Right / Wrong:** right, a shape is snipped. Wrong, the opposite wedge is folded across.
- **Harder / 10:** T1 opposite angle given; T2 neighbour angle given; T3 sum of the two opposite angles given.
- **Build:** engine angle/vert; G5-GEO-7. 20 to 160. No readout on the handles. Answer: blade angle. id = target+form.

### 133. Two Arcs Meet · `compass-circle-pattern`
- **Scene:** a base segment and a compass. **Friend:** Kubo marks a roof truss.
- **Play:** set each radius with −/+ on the ruler, swing from each end, tap the crossing; Check.
- **Right / Wrong:** right, the truss stands. Wrong, the drawn sides are measured.
- **Harder / 10:** T1 isosceles; T2 scalene; T3 the sides are given by description ("equilateral of 6").
- **Build:** engine circ/compass; G5-GEO-8. base 5 to 9, sides 3 to 8, valid triangles. Either crossing. Answer: `r1,r2`. id = sides.

### 134. Angle then Side · `protractor-triangle-builder`
- **Scene:** a ruler, a protractor and a drawing mat. **Friend:** Kubo orders a roof.
- **Play:** set base length, ray angle, length along ray, then "close" (Check).
- **Right / Wrong:** right, the roof is built. Wrong, yours is overlaid on the order with the wrong part highlighted.
- **Harder / 10:** T1 right angle; T2 any angle; T3 two angles and the base.
- **Build:** engine angle/tri; G5-GEO-8. base 4 to 9 cm, angle 30 to 120 step 5, side 3 to 8. Answer: `base,angle,side` or `base,a,b`. id = spec.

### 135. Drawing Steps Desk · `syllabus-g5-draws-shape-accurately-from-specification`
- **Scene:** shuffled step cards and tools. **Friend:** Kubo mixed up the plan.
- **Play:** tap cards into order, tap a tool for each; "draw" (Check) plays them.
- **Right / Wrong:** right, the figure draws itself. Wrong, the run stops at the first impossible step.
- **Harder / 10:** T1 3 steps; T2 4; T3 5 with one extra card not needed.
- **Build:** engine angle/type; G5-GEO-8. Recipes: side-angle-side, angle-side-angle, three sides, rectangle, circle with radius; numbers vary. Accept every order that works. Answer: `step:tool,...`. id = recipe+numbers.

### 136. Fold-Out Builder · `draw-the-net`
- **Scene:** a grid and face squares. **Friend:** Kubo wants a box.
- **Play:** tap a face, tap a cell; "fold" (Check).
- **Right / Wrong:** right, the box closes. Wrong, it folds to the overlap or the hole.
- **Harder / 10:** T1 cube, finish a 4-face start; T2 cuboid; T3 square pyramid and triangular prism from scratch.
- **Build:** engine solid/net; G5-GEO-9. Judge by folding (any valid net). Answer: placed `face@cell` list. id = solid+start faces+sizes.

### 137. Will It Fold? · `net-fold-tester`
- **Scene:** three flat nets and a target solid. **Friend:** Kubo tests them.
- **Play:** tap yes or no on each net, "fold" (Check).
- **Right / Wrong:** right, the good ones become boxes. Wrong, the bad fold shows the doubled face.
- **Harder / 10:** T1 1-4-1 nets; T2 all 11 cube nets; T3 cuboid and prism nets with a face of the wrong size.
- **Build:** engine solid/net; G5-GEO-9. 3 nets per round, at least one of each answer. Answer: sorter string. id = nets.

### 138. Net Matchmaker · `syllabus-g5-identifies-net-of-cube-solids`
- **Scene:** net cards and 4 solid bins. **Friend:** Kubo's post office.
- **Play:** tap net, tap solid; Check.
- **Right / Wrong:** right, each folds in the bin. Wrong, face shapes are counted against the solid.
- **Harder / 10:** T1 cube, pyramid; T2 cuboid, triangular prism; T3 pentagonal prism, tetrahedron, one "none".
- **Build:** engine solid/net; G5-GEO-9. 4 cards from 6 solids, several nets each. Answer: sorter string. id = cards.

### 139. Draw the Three Views · `build-from-views`
- **Scene:** a block model on a turntable, three blank grids. **Friend:** Kubo draws plans.
- **Play:** tap cells on top, front, side grids; Check.
- **Right / Wrong:** right, a blueprint is stamped. Wrong, the model turns to the wrong view.
- **Harder / 10:** T1 2x2; T2 3x2; T3 3x3 with hidden cubes.
- **Build:** engine solid/total; G5-GEO-10. heights 0 to 3; "front" and "side" (from the right) marked by arrows on the floor. Answer: `top;front;side` bit rows. id = model.

### 140. Which Solid Fits? · `top-front-side-match`
- **Scene:** three view cards and three turning models. **Friend:** Kubo matches plans.
- **Play:** turn models, pick one; T2+ also tap the view that disproves one other; Check.
- **Right / Wrong:** right, the plan clips on. Wrong, the differing view flashes.
- **Harder / 10:** T1 different footprints; T2 same top; T3 two views shared.
- **Build:** engine solid/views; G5-GEO-10. 3x2 heights 1 to 3; exactly one model matches all three. Answer: `model;view`. id = models.

---

## G6: Surveyor's Peak

Diagrams carry arc marks, parallel arrows and point letters. Angles are multiples of 5 between 20 and 160. "Reason" names are the same across all G6 games: straight line 180°, around a point 360°, triangle 180°, vertically opposite, corresponding, alternate, co-interior.

### 141. Domino Angles · `angle-chase`
- **Scene:** paper dominoes standing on a crossing-lines figure. **Friend:** Kubo tips the first.
- **Play:** tap the next angle you can work out, type it; it falls and unlocks the next, up to the target; Check.
- **Right / Wrong:** right, the line of dominoes falls. Wrong, the chosen step's rule is drawn.
- **Harder / 10:** T1 2 steps; T2 3 with parallels; T3 4 with a triangle and a dead-end branch.
- **Build:** engine angle/chain; G6-GEO-1. 4 figure families, angles varied. Judge all values on a valid path. Answer: `angle:value,...`. id = figure+values.

### 142. Highlight and Fill · `line-and-point-fill`
- **Scene:** rays from a point on the summit map. **Friend:** Kubo shades.
- **Play:** tap the angles that complete the line or full turn with x, then type x; Check.
- **Right / Wrong:** right, the shading closes. Wrong, the chosen wedges are stacked and do not make 180 or 360.
- **Harder / 10:** T1 line; T2 full turn; T3 two unknowns, one a double of the other.
- **Build:** engine angle/point; G6-GEO-1. 3 to 5 rays. Answer: `set;x`. id = angles.

### 143. Spin the Crossroads · `cross-lines-explorer`
- **Scene:** two roads, one rotatable, a log table. **Friend:** Kubo keeps the log.
- **Play:** turn to 2 asked positions, record the four readings (type the hidden ones), tap the rule that always holds; Check.
- **Right / Wrong:** right, the rule is pinned. Wrong, the table row that breaks your rule lights.
- **Harder / 10:** T1 one hidden reading; T2 two; T3 rule between neighbours and opposites, third road.
- **Build:** engine angle/vert; G6-GEO-2. One reading given by the protractor, the others typed. Answer: `values;rule`. id = positions.

### 144. Opposite Detector · `opposite-or-not`
- **Scene:** 3 figures with two highlighted angles each. **Friend:** Kubo's detector.
- **Play:** set each lever to opposite or not, then a reason card; Check.
- **Right / Wrong:** right, it beeps. Wrong, the two lines through the vertex are traced.
- **Harder / 10:** T1 two lines; T2 three lines; T3 near-opposites at different vertices.
- **Build:** engine angle/pairs; G6-GEO-2. Answer: `yes:reason,no:reason,...`. id = figures.

### 145. Fill the Eight · `parallel-lines-explorer`
- **Scene:** two parallel tracks and a crossing road, 8 spots, one given. **Friend:** Kubo lays signals.
- **Play:** tap one of the two value chips, tap spots; Check.
- **Right / Wrong:** right, the train passes. Wrong, a tracing of one crossing slides onto the other.
- **Harder / 10:** T1 level tracks; T2 tilted; T3 only the value in words ("60 more than x").
- **Build:** engine angle/parallel; G6-GEO-3. a 30 to 150, not 90. Answer: 8 values. id = a+position+tilt.

### 146. Trace the Letter · `f-or-z-hunt`
- **Scene:** parallel lines with a crossing line, letter stencils. **Friend:** Kubo stencils.
- **Play:** choose F or Z, tap the 3 segments it uses, tap the two angles, say equal or add to 180; Check.
- **Right / Wrong:** right, the letter prints. Wrong, the stencil is laid where you traced.
- **Harder / 10:** T1 asked letter given; T2 mirrored letters; T3 C for co-interior.
- **Build:** engine angle/pairs; G6-GEO-3. Any correct pair of that type. Answer: `letter;a1,a2;rel`. id = figure+letter.

### 147. Parallel Roads Test · `co-interior-check`
- **Scene:** 3 road pairs, each with two inside angles. **Friend:** Kubo certifies roads.
- **Play:** type each sum, stamp parallel or not; Check.
- **Right / Wrong:** right, trams run. Wrong, the roads are extended and meet (or never).
- **Harder / 10:** T1 co-interior; T2 sum off by 5; T3 corresponding and alternate pairs mixed in (equality test).
- **Build:** engine angle/parallel; G6-GEO-4. Answer: `sum:yes,...`. id = angle pairs.

### 148. Rewind the Rails · `angle-chain-puzzle`
- **Scene:** signals along crossing tracks, the last angle shown. **Friend:** Kubo runs the line backwards.
- **Play:** at each link pick the rule and dial the earlier angle, back to the start; Check.
- **Right / Wrong:** right, the train returns. Wrong, the first broken link derails and shows its rule.
- **Harder / 10:** T1 2 links; T2 3; T3 4 with two possible rules at a link (either accepted).
- **Build:** engine angle/chain; G6-GEO-4. p 100 to 160, r 30 to p−40. Answer: `rule:value,...`. id = chain.

### 149. Reason Builder · `reason-card-match`
- **Scene:** a solved diagram with blank reason scrolls. **Friend:** Kubo asks "why?".
- **Play:** tap word tiles to build a short reason for each step; Check.
- **Right / Wrong:** right, the scroll is sealed. Wrong, the step's angles light and the key word is underlined.
- **Harder / 10:** T1 one step; T2 two; T3 three with near tiles (alternate / corresponding).
- **Build:** engine angle/reason; G6-GEO-5. Tiles are whole phrases ("angles", "on a straight line", "add to 180°") with a fixed order per language; judge the set, not word order within a language. The diagram must decide line against co-interior. Answer: reason ids. id = diagram.

### 150. Wrong Reason Detective · `reason-or-wrong`
- **Scene:** a detective board: 3 or 4 steps with reasons. **Friend:** Kubo suspects.
- **Play:** tap the faulty steps and pick the right reason (or right value); Check.
- **Right / Wrong:** right, case closed. Wrong, the diagram highlights what the step really uses.
- **Harder / 10:** T1 one bad reason; T2 up to two; T3 a right reason with wrong arithmetic.
- **Build:** engine angle/reasonCheck; G6-GEO-5. 0 to 2 faults ("all good" button). Answer: final reasons and values. id = solution.

### 151. Compass Studio · `compass-studio`
- **Scene:** a studio desk with one segment or one angle. **Friend:** Kubo wants it split fairly.
- **Play:** set the radius, tap a centre point to draw an arc, repeat, tap two crossing points to rule the line; Check.
- **Right / Wrong:** right, the two halves fold onto each other. Wrong, both halves are measured.
- **Harder / 10:** T1 perpendicular bisector; T2 angle bisector; T3 both, or a bisector through a point.
- **Build:** engine circ/compass; G6-GEO-6. Segment 6 to 12, angle 40 to 140. Radius must exceed half the segment or arcs do not meet (shown). judge the line. Answer: `centres,radius;line`. id = figure.

### 152. Treasure by Bisector · `treasure-by-bisector`
- **Scene:** a map with two palm trees and a coast corner. **Friend:** Kubo digs.
- **Play:** draw the perpendicular bisector and the angle bisector with guided arcs, tap the crossing, "dig" (Check).
- **Right / Wrong:** right, a chest. Wrong, distances to both palms and both coasts are compared.
- **Harder / 10:** T1 one bisector and a path; T2 two; T3 ask "nearer palm A and equally far from the coasts" (choose a region point).
- **Build:** engine angle/line (new construction); G6-GEO-6. 8x8 map, pre-checked crossings on screen. judge the point within tolerance. Answer: `x,y`. id = map.

### 153. Stick Triangle Lab · `stick-triangle-lab`
- **Scene:** a bin of sticks and two piles "closed" and "open". **Friend:** Kubo experiments.
- **Play:** first predict, then pick 3 sticks, "hinge", drop the build on a pile; 3 builds with the asked outcomes; Check.
- **Right / Wrong:** right, the closed ones become flags. Wrong, the two short sticks fall flat along the long one.
- **Harder / 10:** T1 one that closes; T2 one closing, one not; T3 an isosceles and a flat case (a+b=c is open).
- **Build:** engine tri/ineq; G6-GEO-7. sticks 2 to 12. Any choice meeting the asked outcomes. Answer: `triples:pile`. id = bin+ask.

### 154. Slipped Arc · `arc-triangle-builder`
- **Scene:** a construction gone wrong beside its order. **Friend:** Kubo's cousin drew it.
- **Play:** tap the bad arc or base, reset its opening, "redraw" (Check).
- **Right / Wrong:** right, the apex lands. Wrong, the sides are measured against the order.
- **Harder / 10:** T1 one arc wrong; T2 base may be wrong; T3 two wrong, or arcs that never meet.
- **Build:** engine tri/ineq; G6-GEO-7. sides 4 to 9 valid triangles, varied (not only 5, 6, 7). Answer: `base,r1,r2`. id = order+fault.

### 155. Shortcut Hunt · `will-it-close`
- **Scene:** three towns on a map, road meters. **Friend:** Kubo wants a shortcut.
- **Play:** move the middle town, try to beat the direct road; then sort 4 sets of three lengths into "town triangle possible" or not; Check.
- **Right / Wrong:** right, the map folds. Wrong, the long road is laid against the two short ones.
- **Harder / 10:** T1 clear sets; T2 sums one apart; T3 sums exactly equal (flat: no).
- **Build:** engine tri/ineq; G6-GEO-8. lengths 2 to 15. Exploration is not judged; only the 4 sets are. Answer: sorter string. id = sets.

### 156. Longest Side Limit · `longest-side-limit`
- **Scene:** two fixed beams and a sliding third side. **Friend:** Kubo builds a bridge.
- **Play:** slide the end with −/+, "lock shortest" and "lock longest" whole-cm lengths; Check.
- **Right / Wrong:** right, both bridges stand. Wrong, the beams lie flat showing why.
- **Harder / 10:** T1 longest only; T2 both; T3 "how many whole lengths work?".
- **Build:** engine tri/limit; G6-GEO-8. a, b 3 to 12. Shortest |a−b|+1, longest a+b−1 (when a=b shortest is 1). The drawing does not say "closed" before locking. Answer: `min;max` or count. id = a,b+mode.

### 157. Same Triangle Sorter · `same-triangle-sorter`
- **Scene:** labelled cut-outs on a belt, a model triangle and two bins. **Friend:** Kubo checks copies.
- **Play:** tap cut-out, tap "identical copy" or "different"; Check.
- **Right / Wrong:** right, stacked copies line up. Wrong, sides are matched pair by pair, flipping if needed.
- **Harder / 10:** T1 turned; T2 mirrored (still identical); T3 sides 1 apart, and same angles but bigger.
- **Build:** engine tri/congruent; G6-GEO-9. 4 cut-outs, scalene sides 3 to 9. Answer: sorter string. id = model+cutouts.

### 158. Flexible Frame · `flexible-frame`
- **Scene:** stick frames with 3, 4, 5 sticks and a garden gate. **Friend:** Kubo's gate sags.
- **Play:** wiggle each frame, then add diagonal struts (tap two corners) until the gate holds, using as few as asked; Check.
- **Right / Wrong:** right, the gate swings firm. Wrong, it still sags at the four-sided hole.
- **Harder / 10:** T1 4-sided (1 strut); T2 5 (2) and 6 (3); T3 tell which of several braced frames are rigid.
- **Build:** engine tri/rigid; G6-GEO-9. 4 to 7 sides, existing struts vary. judge: every face a triangle. Answer: strut list, or frame ids at T3. id = frame+struts.

---

## Check

### Maths errors in the plan or engine, fixed above

| Game | Problem | Fix |
|---|---|---|
| Stick Builder | "four sticks of different lengths" can never make a kite | pick two equal pairs for kites; different lengths allowed for trapezoids |
| Roll the Wheel | ribbon length is not a whole number | marks in diameters, "just over 3"; cm answers rounded from 3.14 d |
| Longest Side Limit | a third side has no largest real value | whole-cm limits, stated as such |
| Mirror Count Shelves | no shelf for 3 lines, though the equilateral triangle has 3 | shelves 0 to 4, "5 or more" at T3 |
| Clock Hand Corner | turning only the minute hand does not give a real clock time | hour hand fixed, asked as a turn; the minutes are read, not a time |
| angleReason engine | `x = 180 − a` fits both straight line and co-interior | the diagram decides; never text only |
| nPrism / solidCount engine | cube and cuboid have the same counts | never both as options without a face clue |
| trapezoid clue in engine ("exactly one pair") | conflicts with the inclusive hierarchy and French "trapèze" | inclusive everywhere; sorting items chosen so both readings agree where possible (owner to confirm) |
| Slipped Arc | only the 5, 6, 7 triangle | many triangles |

### Guessable or solvable by the screen, fixed above
- Every yes/no engine (rectangle, right angle, symmetry, net, closes, hierarchy, regular) now asks a batch or a choice plus reason.
- Live readouts removed: Swing the Signpost angle, Corner and Edge Sticker counters, Zigzag Halves balance, Snug Circle Box fit, Longest Side "closed", Camera Tour viewfinder, Pull the String "tight".
- Constant answers removed: Flexible Frame ("triangle is rigid"), Lean the Frame ("parallelogram"), Tear and Line Up ("180"), Bead the Shape (the two totals are always equal, so both are predicted and beaded).
- Memory games (Solid Flip Pairs) never judge luck in turning cards.

### Narrow pools to widen (10 different questions)
Fill the Outline and Pick Two Pieces pictures; line family figures, horizontal or vertical items, circle parts, symmetry shapes, solid lists (10 solids for counting games); K games with 4 solids rely on looks, turns and order in the id.

### Games that look alike, kept apart by the action
- Faces, edges, vertices (Cube Fact Machine, Stickers, Cube Painter, Straws and Clay, Same Base, Solid Detective): predict, tag, paint and name faces, build a skeleton, compare prism and pyramid, identify from clues.
- Protractor (Parking, Small or Big, Builder): place the tool, choose the scale, draw.
- Right angles (Set Square, Open the Hinge, Fold Your Own Corner): test drawn corners, make the angle, test real objects.
- Classify quadrilaterals and hierarchy (Club Door, Many Names, Switches, Hoops, Family Tree, Who Belongs): sort a queue, name one shape, set properties, place a region, order families, pick members.
- Nets (Fold-Out, Will It Fold, Matchmaker): build, judge, identify.
- Triangle inequality (Stick Lab, Shortcut Hunt, Longest Side): experiment, sort sets, find limits.

### Age fit
- K games need speech and picture buttons. Trace the Sides and Pen Sticks use numerals with dots.
- G1 Spell the Shape is a reading game by design; keep syllables at T1.
- G6 constructions on a phone use snapping points; a tolerance of one snap step is right, more precision is not asked.

### Catalogue and competency points (report only, nothing changed)
- Many G5 and G6 activities carry `classifies-2d-shapes-in-hierarchy` as competency although they are about circles, vertical angles, views or rigid frames. G3 line, area and equal-part games carry `classifies-quadrilaterals`. Copy the existing id; fix in a separate pass.
- Ids do not always match grades: `syllabus-g3-classifies-triangles` is G4; `syllabus-g4-triangle-angles-sum-180` is G5; `syllabus-g4-names-acute-...` is also reused in G3 skills. The grade in `activity.json` counts.
- `baseline-shape-recognition` has no grade and sits in `catalogue/unlisted.json`. Owner: keep, or delete.
- All 158 graded activities have a catalogue row; no new row is needed.
