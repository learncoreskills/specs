# Patternia: scene designs for the 103 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a game had a maths or design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Patternia is a garden of music, little machines and balances. Trilli, the songbird, is always making a tune or running a machine. A pattern that is right plays as a song; a wrong one breaks exactly at the wrong beat.

| Grade | Place | Where Trilli is | How the island grows | Games |
|---|---|---|---|---|
| K | Drumbeat Dell | on a drum in the grass | drums, bead strings, a music train | 12 |
| G1 | Balance Bay | on the harbour scale | boats, a frog pond, a bat cave, tile paths | 13 |
| G2 | Stepping Stone Stream | hopping the stones | seesaws, sacks, number trails, a long stair | 17 |
| G3 | Cog Orchard | feeding the fruit machines | hoppers, tables, lantern ribbons | 10 |
| G4 | Clockwork Terrace | winding the machines | matchstick builds, parcels, shelves | 13 |
| G5 | Letter Conservatory | conducting the letter machine | glass room, value tokens, twin lanes, a grid | 18 |
| G6 | The Great Organ Hall | at the organ keys | tiles, brackets, number line, nth-term pipes | 20 |

## Shared by all games

- **Screen (390x700):** goal card with Trilli's request and a speaker button at the top, one garden stage in the middle where the maths happens, controls under it, large "Check" button. No scrolling.
- **Controls:** real `<button>` elements for everything: tap a thing then its place; dials and markers have minus and plus buttons. Dragging is optional. `answer()` is non-null as soon as anything is chosen, placed or typed.
- **Trilli:** brings the request, stays off the objects, never hints.
- **Right:** the pieces play in order as a tune and Trilli sings. **Wrong:** the tune plays up to the first wrong beat and stops there with a gap, the stage shows why, the child tries again.
- **Sound is extra:** every sound has its own picture and (for readers) word. Every game is winnable muted and with reduced motion.
- **No live readout of the judged thing.** Scales and seesaws stay propped (locked) until Check; counters, totals, bar comparisons and lit targets appear after Check.
- **K games need no reading:** pictures, shapes and the speaker only.
- **Rounds:** 10 per game, all different, no time limit. Anything that moves (falling numbers, a racing robot, a train) waits for the child. Chance never decides right or wrong.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **Notation:** whole numbers only. Signs `+ − × ÷ =`, `□` or `?` for the unknown, letters in italics, `2n + 3`, `2(n + 3)`. Ordered pairs `(2, 4)` in English, `(2 ; 4)` in French. Money `$3` in English, `3 $` in French (no-break space). Judged strings are language-neutral.
- **Frame:** `worlds/patternia/` does not exist yet. See implementation.md.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3, written T1 | T2 | T3. Rounds 1 to 3 of a session use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number and variant of the question. The shell re-rolls a repeated id, so each tier needs far more than 10 possible ids.
- **Answer strings:** one number `12`; several fields `a;b`; a list `a,b,c`; card sorting uses `F.sorter` format `card:bin,...`; icons by their key (`drum,bell`); expressions from tiles as token keys joined by spaces (`2 n + 3`).
- **judge()** accepts every correct answer (equal cards are interchangeable, several sums or stamps may be right), not only `example`.
- **Port:** 25 games already have their own play screen in `shared/world-games/<file>.ts` with its component in `shared/scenes/`. "Port `<file>`" means: keep that screen's idea, numbers, variety rules and slip cases, rewritten as `game.html`, ten rounds.
- "Engine" is the old generator family/kind in `shared/world-games/patternia.ts`: a source of ranges only. `index.ts` is deleted.

## Keepsakes: one instrument note per skill

A music note carrying a little instrument, one per skill.

| Grade | Notes, in skill order (1, 2, 3 ...) |
|---|---|
| K (K-ALG-1..5) | drum, bell, clapper, flute, triangle |
| G1 (1..7) | harbour horn, rattle, whistle, shell horn, tambourine, xylophone, marimba |
| G2 (1..7) | kalimba, hand drum, wood block, bongo, chimes, panpipes, ocarina |
| G3 (1..7) | banjo, ukulele, accordion, clarinet, recorder, harmonica, lute |
| G4 (1..7) | trumpet, trombone, tuba, saxophone, mandolin, gong, maracas |
| G5 (1..9) | violin, viola, cello, harp, oboe, bassoon, celesta, zither, sitar |
| G6 (1..10) | piano, organ, French horn, timpani, double bass, harpsichord, glass harp, theremin, vibraphone, carillon |

---

## K: Drumbeat Dell

Instrument and move icons come from the frame (`F.icon`: drum, bell, horn, keys, guitar, violin, clap, stomp, wave, jump). Every K round: a tap on an icon plays its sound; the speaker replays the request.

### 1. What Comes Next? · `preschool-what-comes-next`
- **Scene:** a band on a stage; a row of played beats, then dark spots; a star marks the spots Trilli wants lit.
- **Friend:** Trilli conducts and points at the starred spot.
- **Play:** tap an instrument; it lands on the starred spot.
- **Right / Wrong:** right, the spot lights and the band plays through. Wrong, the beats play two by two and stop at the spot.
- **Harder / 10:** T1 star on the next spot | T2 third or fourth spot | T3 two starred spots, up to eight ahead.
- **Build:** port `lights` (pairs of pieces from 6 instruments, shown 4-7); G K-ALG-1. Answer: instruments of the starred spots `drum` or `drum,bell`. id = pair+shown length+spots.

### 2. AB Bead String · `ab-bead-string`
- **Scene:** a bead string on a twig with 4 or 5 beads and empty knots; a bowl of loose beads.
- **Friend:** Trilli holds the end of the string in her beak.
- **Play:** tap a bead to thread it; tap a threaded bead to take it back.
- **Right / Wrong:** right, the string rings bead by bead. Wrong, beads click in turn and the first wrong one wobbles.
- **Harder / 10:** T1 2 slots, two beads differing in colour and shape | T2 3 slots, a third bead in the bowl | T3 4 slots, beads differing by size or shape only.
- **Build:** port `beads`; K-ALG-1. 5 colours, 4 shapes, 3 sizes. Answer: list of bead keys `red-star-mid,blue-round-mid`. id = bead set+shown length.

### 3. Clap Stomp Copy · `clap-stomp-copy`
- **Scene:** a lane of dancing-shoe tiles showing a two-beat rhythm, then empty tiles; move pads below.
- **Friend:** Trilli does the moves.
- **Play:** tap pads to fill the empty tiles in order; tap a tile to clear it.
- **Right / Wrong:** right, the whole rhythm is danced. Wrong, it is danced up to the first wrong tile.
- **Harder / 10:** T1 2 slots, 2 pads with words under icons | T2 3 slots, 3 pads | T3 4 slots.
- **Build:** port `echo`; K-ALG-1. Pieces clap, stomp, drum, bell, horn, keys; shown 4-7. The plan's "pick a strip" became filling tiles (not guessable). Answer: list `clap,stomp`. id = pads+shown length.

### 4. Pattern Train · `pattern-train`
- **Scene:** a music train of 6 or 7 wagons with damaged ones in the middle; a depot with two instruments.
- **Friend:** Trilli rides the engine.
- **Play:** tap a wagon then an instrument.
- **Right / Wrong:** right, the train toots its tune and rolls off. Wrong, wagons play in turn and the train brakes at the wrong one.
- **Harder / 10:** T1 one empty wagon | T2 one wrong wagon to find | T3 two empty and one wrong.
- **Build:** port `train`; K-ALG-1. 2 of 6 instruments. Answer: the whole train `drum,bell,drum,...`. id = pair+length+damaged spots.

### 5. Fill the Gap · `preschool-fill-the-gap`
- **Scene:** a tune on a washing line of pegged cards, closed up with no hole; scissors and spare cards.
- **Friend:** Trilli sings it and hiccups.
- **Play:** tap between two cards then a spare card to add it, or tap a card then the scissors to remove it.
- **Right / Wrong:** right, the tune flows. Wrong, the repeat blocks are bracketed and the odd block stays open.
- **Harder / 10:** T1 AB, one missing, unit shown above | T2 AAB/ABB, missing or extra | T3 ABC too, not told which.
- **Build:** port `splice` (one unique one-change fix; 7-10 beats); K-ALG-2. Answer: the repaired tune `drum,bell,...`. id = damaged tune.

### 6. Fix the Pattern · `fix-the-pattern`
- **Scene:** a band looping on a round stage, one player off beat; a rubber stamp to mark the repeating part.
- **Friend:** Trilli covers one ear.
- **Play:** first tap how many beats the part has (stamp of 1-3 boxes) and fill it, then tap the wrong beat and its right sound.
- **Right / Wrong:** right, the loop goes round cleanly. Wrong, the child's stamp prints under the row and mismatches stand out.
- **Harder / 10:** T1 AB, one wrong beat | T2 AAB/ABB, wrong or missing | T3 ABC, one wrong and one missing.
- **Build:** port `mend` (unit unique); K-ALG-2. 6 sounds. Answer: `unit;row`, e.g. `drum,bell;drum,bell,drum,bell,drum,bell`. id = damaged row.

### 7. Clap and Stomp · `abb-clap-stomp`
- **Scene:** a paper rhythm tape torn at both ends; empty squares before and after the middle piece.
- **Friend:** Trilli holds the torn scraps.
- **Play:** tap a square then a pad (pads fill left to right by default).
- **Right / Wrong:** right, the tape mends and plays. Wrong, it plays from the start and tears again at the first wrong square.
- **Harder / 10:** T1 clap-stomp-stomp, 1 before and 2 after, bar lines shown | T2 also ABC, 2 before | T3 3 before, 3-4 after, 4 pads.
- **Build:** port `rewind`; K-ALG-3. Answer: the missing beats in order `stomp,clap,stomp`. id = pads+phase+kept length.

### 8. ABC Parade · `abc-parade`
- **Scene:** 2 or 3 lines of animals marching past a flag; dance cards at the side.
- **Friend:** Trilli is bandleader with a baton.
- **Play:** tap an animal to send it into the selected line; then tap the dance card with the same shape.
- **Right / Wrong:** right, each line dances. Wrong, a line stops at the wrong animal, or its dance goes out of step beat by beat.
- **Harder / 10:** T1 2 lines, add 1, bar lines | T2 3 lines, add 2 | T3 add 3, a look-alike ABA dance card.
- **Build:** port `parade`; K-ALG-3. 12 animals; units ABB, ABC, AAB. Answer: per line `animals:dance` joined `|`. id = casts+lengths.

### 9. Invent a New Pattern · `pattern-maker`
- **Scene:** a drum festival; old flags fly with picture patterns; a stamp with 3 or 4 boxes and music pieces.
- **Friend:** Trilli hoists the new flag.
- **Play:** tap pieces into the stamp, then Check; the stamp prints along the flag.
- **Right / Wrong:** right, "drum, bell, bell" is sung. Wrong, the matching old flag lights beside it (or the single repeated piece is shown).
- **Harder / 10:** T1 2 pieces, avoid 1 flag, stamp up to 3 | T2 avoid 2, up to 4 | T3 3 pieces, avoid 3.
- **Build:** port `stamp` (`judgeStamp`); K-ALG-4. Many answers pass. Answer: stamp `drum,bell,bell`. id = flags+pieces.

### 10. Pattern for a Friend · `pattern-gallery`
- **Scene:** an animal friend with two or three favourite sounds; an empty song of 6, 9 or 8 spots; a loop ribbon.
- **Friend:** Trilli presents the song.
- **Play:** tap sounds to fill the song, then tap the ribbon boundary to mark the part that repeats.
- **Right / Wrong:** right, the friend dances. Wrong, a picture shows what is missing: an unloved or missing sound, no repeat, wrong size, ribbon off.
- **Harder / 10:** T1 2 sounds, part of 2 or 3, 6 spots | T2 part of 3, 9 spots | T3 3 sounds, part of 4, 8 spots.
- **Build:** port `gift` (`judgeGift`); K-ALG-4. Answer: `song;part`. Any song meeting the wish passes. id = friend+liked+offered+spots.

### 11. Same Pattern · `preschool-pattern-translate`
- **Scene:** dancers in a row doing moves; an empty row of lamps, instruments or singers underneath.
- **Friend:** Trilli wants a twin show.
- **Play:** tap a picture for each dancer.
- **Right / Wrong:** right, both rows play together. Wrong, the first place where one move got two pictures, or two moves got one, is linked in both rows.
- **Harder / 10:** T1 AB | T2 AAB, ABB, ABC | T3 longer units with one picture fixed as a clue.
- **Build:** port `dub` (`judgeDub`); K-ALG-5. 4 moves, 3 picture sets. Any one-to-one code passes. Answer: picture list. id = dance+offered+clue.

### 12. Sound to Colour · `sound-to-colour`
- **Scene:** a row of paper lanterns (colour plus shape); a key card pairing each colour with a sound pad.
- **Friend:** Trilli lights the lanterns one by one.
- **Play:** tap a pad for each lantern in order; tap the row to take one back.
- **Right / Wrong:** right, the concert plays. Wrong, lantern and pad are shown side by side at the first slip.
- **Harder / 10:** T1 AB, 2 colours | T2 3 kinds of unit | T3 longer units, an extra unused pair, sometimes sound to colour.
- **Build:** port `lantern`; K-ALG-5. 4 colours, 4 sounds. Answer: list `clap,stomp,clap,stomp`. id = unit+pairs+direction.

---

## G1: Balance Bay

### 13. Same-As Matchmaker · `syllabus-g1-equals-means-the-same-as`
- **Scene:** boats in a harbour, each carrying a sum or a number; rope bridges.
- **Friend:** Trilli flies from boat to boat.
- **Play:** tap two boats to tie an "=" bridge; tap a bridge to untie. Some boats have no partner.
- **Right / Wrong:** right, tied boats sail. Wrong, both boats unload as dots in two rows.
- **Harder / 10:** T1 totals 4-10, dots | T2 7-18 | T3 sums with − and three terms.
- **Build:** port `bridges` (`judgeBridges`); G1-ALG-1. Answer: pairs `b0~b2,b1~b4`, ids and pairs sorted; any pairing of equal totals is right. id = boat texts.

### 14. Balance the Scale · `balance-the-scale`
- **Scene:** a harbour scale propped on a block; crates (and balloons) on one pan, the other to load.
- **Friend:** Trilli sits on the beam.
- **Play:** tap crates 1-6 from the rack on and off; Check pulls the prop.
- **Right / Wrong:** right, level, the boat leaves. Wrong, it tips and both pans are counted out.
- **Harder / 10:** T1 totals 5-10, cube crates, gap 1-6 | T2 11-18, each crate once | T3 three crates or a balloon that takes away.
- **Build:** port `harbourscale`; G1-ALG-1. Answer: total added `7`; any crates with that total (up to 6 of them) pass. id = both loads.

### 15. Balance or Tilt · `equation-sorter`
- **Scene:** three propped seesaw scales with a sum on each side.
- **Friend:** Trilli guesses which way, the child knows.
- **Play:** for each scale tap "left down", "level" or "right down" (drawn arrows); then Check pulls all props.
- **Right / Wrong:** right, all three swing as called. Wrong, the first miss unrolls its sums as dot rows.
- **Harder / 10:** T1 sum against a number, to 10 | T2 sum against sum, to 12 | T3 three terms or take away, to 18.
- **Build:** port `tipcall` (each round has a level scale and a big-number trap); G1-ALG-2. Answer: `right,level,left`. id = three scales.

### 16. Fib Finder · `true-or-false-sentences`
- **Scene:** a puppet stage with four sentence cards, one a fib.
- **Friend:** Trilli watches the parrot or monkey puppet.
- **Play:** tap the fib, then type the number that makes it true (tap which number in the card is replaced).
- **Right / Wrong:** right, the puppet bows. Wrong, the tapped card's two sides are built as dot towers.
- **Harder / 10:** T1 to 10, sign on either side | T2 two sums | T3 to 20 with −.
- **Build:** port `fib`; G1-ALG-2. Answer: `card;number`. Accept any number-and-place in the fib that makes it true. id = four cards.

### 17. Frog Hop Gap · `syllabus-g1-finds-missing-number`
- **Scene:** lily pads in a pond; a frog on the start pad, a flag or a hop size.
- **Friend:** Trilli marks the flag.
- **Play:** set the hop with − and + (or pick the landing pad); Check makes the frog jump.
- **Right / Wrong:** right, splash and croak on the flag. Wrong, the frog lands short or long, pad by pad.
- **Harder / 10:** T1 to 10, all pads numbered | T2 to 20, some numbered | T3 crosses ten, none numbered.
- **Build:** port `frogPond` (two "hop" rounds for each "end" round); G1-ALG-3. Answer: the number. id = start+hop+mode.

### 18. Mystery Box Sums · `mystery-box-sums`
- **Scene:** a closed music box with a total on its lid, some counters already inside, a tray of shells.
- **Friend:** Trilli turns the key on Check.
- **Play:** tap shells into the slot, tap the slot to take one back. No running count on the box.
- **Right / Wrong:** right, the box plays. Wrong, the lid opens and all counters line up against the total.
- **Harder / 10:** T1 totals to 10 | T2 to 14 | T3 to 20, total written first (`11 = 8 + □`) or last.
- **Build:** equal/missAdd equalsFirst; G1-ALG-3. a 1-9, hidden 1-9, total ≤ 10 | 14 | 20. Answer: number added. id = a+hidden+form.

### 19. Hidden Start · `hidden-start-puzzles`
- **Scene:** a cave with bats (or crabs on a beach); some flew out or in.
- **Friend:** Trilli saw what moved.
- **Play:** rewind: put creatures back or take them away with − and +, then Check.
- **Right / Wrong:** right, the scene replays forward and matches. Wrong, replaying forward ends at the wrong count.
- **Harder / 10:** T1 to 10, creatures drawn | T2 11-20 | T3 in the dark, numbers only.
- **Build:** port `batCave` (modes out, in, gone); G1-ALG-4. Answer: the hidden number. id = mode+whole+part+creature.

### 20. Tunnel Wagon · `syllabus-g1-continues-repeating-pattern`
- **Scene:** a coloured train entering a tunnel; wagon numbers on the tunnel wall.
- **Friend:** Trilli waits at the far end.
- **Play:** tap a paint pot for each asked wagon (colour plus shape).
- **Right / Wrong:** right, the train comes out and matches. Wrong, it rolls out counted one by one to the wagon.
- **Harder / 10:** T1 AB/AAB, 2 wagons to 12th | T2 ABC, to 16th | T3 4-long units, 3 wagons to 20th.
- **Build:** port `tunnelwagon`; G1-ALG-5. Answer: colours `red,blue`. id = unit+targets.

### 21. Depot Train Builder · `pattern-train-builder`
- **Scene:** a train part built, a depot of single cars and coupled pairs with a stock count, empty track.
- **Friend:** Trilli runs the depot.
- **Play:** first tap how many cars repeat (1-6), then tap blocks to couple; tap the end to uncouple.
- **Right / Wrong:** right, the train plays round. Wrong, the repeat is bracketed and the first off car flashes.
- **Harder / 10:** T1 AB, AAB, ABB, 4 slots | T2 AABB, ABC, 5 | T3 4-long, 6.
- **Build:** port `depottrain` (stock must allow the answer, with a tempting wrong pair); G1-ALG-5. Answer: `partLength;row`. id = unit+shown+stock.

### 22. Pattern Detective · `pattern-detective`
- **Scene:** six number footprints on sand, two missing; four rule badges.
- **Friend:** Trilli with a magnifying leaf.
- **Play:** tap a badge, then type the two missing prints on the pad.
- **Right / Wrong:** right, a tail shows at the end of the trail. Wrong, the badge walks the trail and stops at the first print it misses.
- **Harder / 10:** T1 +2, +5, +10 | T2 also back, gaps anywhere | T3 ±3, 4, 6, 9, gap at the start.
- **Build:** port `prints`; G1-ALG-6. Start 1-40; numbers 0-100. Answer: `rule;a,b` (`add2;9,11`). id = start+rule+gaps.

### 23. Rule Machine · `rule-machine-peek`
- **Scene:** a printing machine with a start card, empty boxes and a flag on one box.
- **Friend:** Trilli pulls the lever.
- **Play:** turn the step dial, then type the last box; Check prints the list.
- **Right / Wrong:** right, the flag number prints and a tune plays. Wrong, the printed list misses the flag, which stays beside it.
- **Harder / 10:** T1 4 boxes, steps 1-5 | T2 5 boxes, flag third | T3 6 boxes, steps down too.
- **Build:** port `stepdial`; G1-ALG-6. Numbers 0-30. Answer: `step;last`. id = start+step+boxes.

### 24. Growing Staircase · `growing-tile-staircase`
- **Scene:** figures 1, 2, 3 made of stone tiles; a 7x7 building square.
- **Friend:** Trilli hops up each step.
- **Play:** tap squares to lay or lift tiles for figure 4 (or 5), then set "how many more each time".
- **Right / Wrong:** right, Trilli climbs it. Wrong, the new tiles of each figure light in turn.
- **Harder / 10:** T1 adds 1-2, new tiles marked | T2 adds 2-4, two arms | T3 build figure 5.
- **Build:** port `growtiles` (`judgeGrow`, shape compared after shifting); G1-ALG-7. Board cells are buttons. Answer: `shapeText;add`. id = shape+start+flip+turn.

### 25. Tile Shop Order · `next-shape-builder`
- **Scene:** a tile shop: figures 1-3 on the wall, an order ticket for figure 5 to 8, a bin and a crate.
- **Friend:** Trilli is the customer.
- **Play:** +1 and +5 tiles into the crate (and minus), set "more each time", Check.
- **Right / Wrong:** right, the crate is wrapped. Wrong, the figure builds up one size at a time beside the crate.
- **Harder / 10:** T1 order 5, figures marked | T2 order 5-8 | T3 figure 2 hidden (1 and 3 only).
- **Build:** port `tileorder` (`judgeOrder`); G1-ALG-7. Max 20 tiles. Answer: `tiles;add`. id = pattern+extra+order.

---

## G2: Stepping Stone Stream

### 26. Pick the Key · `syllabus-g2-finds-missing-number-in-equation`
- **Scene:** a chest or door locked with an equation, four operation keys, a bar picture.
- **Friend:** Trilli holds the key ring.
- **Play:** tap a key, tap the two known numbers in order, then type the missing number.
- **Right / Wrong:** right, the lock opens on a prize. Wrong, the typed number goes into the equation and the two sides show unequal.
- **Harder / 10:** T1 wholes 8-20, bar shown | T2 23-60, bar on request | T3 41-100 with carrying, equation turned round, tables to 10.
- **Build:** port `keychest`; G2-ALG-1. Six forms `?+b, a+?, ?−b, a−?, a×?, ?×b`. Answer: `u,op,v;n` (ops + - * /); both addend orders pass. id = form+numbers.

### 27. Mystery Weight · `hidden-weight-scale`
- **Scene:** a propped scale: a sack and weights on one pan, weights on the other.
- **Friend:** Trilli pecks the sack.
- **Play:** tap a matching weight to lift it from both pans (split a big weight with "break"), then type the sack's weight.
- **Right / Wrong:** right, a sack-sized weight balances it. Wrong, the typed weight goes in and the scale tips.
- **Harder / 10:** T1 to 10, one weight beside the sack | T2 to 20 | T3 to 50, two weights each side, or a sack that lost some (`□ − 3 = 9`, lift adds back).
- **Build:** equal/missSub; G2-ALG-1. sack 2-30, weights 1-20. Answer: sack weight (lifting is not judged). id = form+numbers.

### 28. Missing Number Fix It · `missing-number-fix-it`
- **Scene:** a tin robot's slate with a wrong solution, `7 + 12 = 19` for `7 + □ = 12`.
- **Friend:** Trilli spotted a sour note.
- **Play:** tap "test it" to see the robot's number put back into the sum, then type the right number.
- **Right / Wrong:** right, the robot chimes. Wrong, the child's number is put back and both sides are counted.
- **Harder / 10:** T1 addition | T2 `a − □` and `□ − b` | T3 also × and ÷ with tables 2, 5, 10.
- **Build:** equal/missMix; G2-ALG-1. +/− to 20 | 50 | 100. Robot slips: copied total, added all, one off. Answer: the number. id = equation+robot slip.

### 29. Hidden Array Rows · `hidden-array-rows`
- **Scene:** a seed bed under a cloth: total on the sign, one row of dots peeking out.
- **Friend:** Trilli lifts the cloth on Check.
- **Play:** + and − add rows below the first; rows are drawn but not counted or totalled.
- **Right / Wrong:** right, every seed sprouts. Wrong, the cloth lifts: rows counted by skip counting against the total.
- **Harder / 10:** T1 rows of 2, 5 | T2 2-5 | T3 up to 6 in a row, or number of rows known and row length asked.
- **Build:** equal/missMul; G2-ALG-2. k 2-6, hidden 2-6, total ≤ 30. The cloth is a fixed size. Answer: hidden factor. id = k+hidden+which.

### 30. Times Mystery Box · `times-mystery-box`
- **Scene:** a number line of stones across the stream to a box flag, `□ × 4 = 20`.
- **Friend:** Trilli hops when asked.
- **Play:** tap "hop" (arcs of 4 stack on the line, unnumbered) and "back"; type the number of hops.
- **Right / Wrong:** right, the box opens. Wrong, the hops are numbered and their landing shown.
- **Harder / 10:** T1 jumps of 2, 5, 10 | T2 2-5 | T3 up to 10, box in either place.
- **Build:** equal/missMul; G2-ALG-2. jump 2-10, hops 2-10. The line extends past the flag. Answer: hop count. id = jump+hops+place.

### 31. Backwards Trail · `syllabus-g2-continues-sequences-and-states-rule`
- **Scene:** stepping stones; the middle ones carry numbers, the first two are bare.
- **Friend:** Trilli wants to hop back to the bank.
- **Play:** tap a rule badge, then type the two earlier stones.
- **Right / Wrong:** right, she hops home. Wrong, the rule is applied forward from the typed stones and misses.
- **Harder / 10:** T1 +2, +5, +10 | T2 also 3 | T3 steps of 100 or counting down.
- **Build:** seq/next (backwards); G2-ALG-3 (reused 4, 5). start 1-30 (100s: to 900). Answer: `rule;first,second`. id = start+step.

### 32. Sequence Train · `sequence-train`
- **Scene:** numbered wagons crossing a trestle, three empty; crates of numbers.
- **Friend:** Trilli loads with her beak.
- **Play:** tap crate then wagon.
- **Right / Wrong:** right, the train whistles each number. Wrong, jump arcs appear and the first uneven one breaks.
- **Harder / 10:** T1 steps 2, 10 | T2 2, 3, 5, 10 | T3 start past 50, gaps anywhere after the first two.
- **Build:** seq/next; G2-ALG-3. start 1-50; 6 crates with near misses. Answer: list of the three. id = start+step+gaps.

### 33. Step Rule Match · `step-rule-match`
- **Scene:** strips of numbers on lily leaves; rule signs on posts.
- **Friend:** Trilli reads a strip aloud.
- **Play:** tap a strip then a sign (`F.sorter`).
- **Right / Wrong:** right, each leaf floats to its post. Wrong, the first wrong strip shows its jumps.
- **Harder / 10:** T1 3 strips, +2 +5 +10 | T2 4 strips, +3 | T3 5 strips with counting down and two starting alike.
- **Build:** seq/rule; G2-ALG-3. Every sign used at least once. Answer: sorter string. id = strips.

### 34. Hundred Stairs · `hundred-stairs-sequence`
- **Scene:** a wide stair up a waterfall, three numbers on each step.
- **Friend:** Trilli waits at the top.
- **Play:** tap one number per step from the bottom; tap a lower step to redo.
- **Right / Wrong:** right, the stair plays up the scale. Wrong, she hops up to the first step that is not +100 and stops.
- **Harder / 10:** T1 4 steps from a hundred | T2 5 steps, start like 130 | T3 6 steps, start like 247, decoys with +10 and +110.
- **Build:** seq/next, step 100; G2-ALG-4. start 100-400, end ≤ 999. Answer: list. id = start+decoys.

### 35. Count Down Code · `count-down-code`
- **Scene:** a stone safe with a countdown `940, 840, 740, □` and three digit wheels.
- **Friend:** Trilli listens at the door.
- **Play:** + and − on each wheel.
- **Right / Wrong:** right, the door swings. Wrong, the drop between each pair is shown, then from the last to the child's code.
- **Harder / 10:** T1 down 10 or 100 from round numbers | T2 down 100 or 2, 5 | T3 crossing a hundred (`312, 302, 292`), two codes.
- **Build:** seq/next, negative step; G2-ALG-4. Result 0-999. Answer: the number (T3 `a,b`). id = start+step.

### 36. Rule Detective · `sequence-rule-detective`
- **Scene:** six chime stones, one carved wrong.
- **Friend:** Trilli strikes them; one clanks only after Check.
- **Play:** tap the broken stone, type its right number, tap the rule.
- **Right / Wrong:** right, the six chimes ring. Wrong, jumps are drawn and the two uneven ones glow.
- **Harder / 10:** T1 +2, +5, +10 | T2 +3, counting down | T3 +100 and off-by-one breaks.
- **Build:** seq/broken; G2-ALG-5. Break at position 3-5 of 6, value not elsewhere in the row. Answer: `pos;value;rule`. id = start+step+pos+value.

### 37. Fill the Gap Sequence · `fill-the-gap-sequence`
- **Scene:** a path of stones with two or three bare ones between numbered ends.
- **Friend:** Trilli cannot hop over a bare stone.
- **Play:** tap a stone, type on the pad.
- **Right / Wrong:** right, she hops across. Wrong, equal-jump arcs from the ends show the miss.
- **Harder / 10:** T1 one gap | T2 two gaps | T3 three gaps with only one pair of neighbours, counting down too.
- **Build:** seq/fill; G2-ALG-5. Steps 2, 3, 5, 10, ±; two neighbouring terms always visible. Answer: list in path order. id = start+step+gaps.

### 38. Move One Over · `balance-scale-reasoning`
- **Scene:** two pans with block stacks `8 + 5` and `7 + 6`, scale propped.
- **Friend:** Trilli nudges a block.
- **Play:** tap a stack to lift one block, tap another to put it there; then tap "more", "same" or "less" sign.
- **Right / Wrong:** right, the prop drops and the scale agrees. Wrong, matching blocks fade in pairs, leftovers stay.
- **Harder / 10:** T1 to 10 | T2 to 20 | T3 two-digit stacks drawn as rods, difference 0, ±1, ±2.
- **Build:** equal/compare; G2-ALG-6. a, b 4-9 | 8-19 | 12-39; other side a−1, b+1+d, d in {0, ±1, ±2}; no totals. Answer: `<`, `>` or `=`. id = four numbers.

### 39. Gap Gates · `greater-lesser-equal-flip`
- **Scene:** three river gates (left is more, same, right is more); three rafts, each with two sums.
- **Friend:** Trilli works the gate rope.
- **Play:** tap the matching numbers to see the gap between them, then send each raft to a gate.
- **Right / Wrong:** right, all rafts pass. Wrong, the wrong raft's gaps are added as + and − arrows.
- **Harder / 10:** T1 one number equal on both | T2 both differ by 1-3 | T3 two-digit, gaps in opposite directions.
- **Build:** equal/compare; G2-ALG-6. 6-9 | 10-30 | 20-80; at least one "same" per round in T2-T3. Three rafts, so guessing is 1 in 27. Answer: sorter string. id = rafts.

### 40. Why Is It Bigger? · `syllabus-g2-compares-expressions-by-reasoning`
- **Scene:** two signs with sums; a heron's speech bubble claims one is bigger (or same), sometimes wrongly.
- **Friend:** Trilli asks "why?".
- **Play:** tap the true sign (> = <), then tap the picture reason: "one part is bigger, the other the same", "one more here, one less there", "both parts bigger", "same parts swapped", "one take-away is bigger".
- **Right / Wrong:** right, the heron nods. Wrong, the matching parts are linked and compared part by part.
- **Harder / 10:** T1 one part same | T2 shift by one, swaps | T3 take-aways (`15 − 7` vs `15 − 8`), two digits.
- **Build:** equal/compare; G2-ALG-6 (reused 7). Parts 3-9 | 5-30 | 10-60. Exactly one reason fits. Answer: `sign;reason`. id = sums.

### 41. Equal Sides · `equal-sides-scale`
- **Scene:** a seesaw propped on a stump: `9 + 4` and `7 + □`, friends sitting as block stacks.
- **Friend:** Trilli sits in the middle.
- **Play:** − and + set the box; Check removes the stump.
- **Right / Wrong:** right, level and a two-note chord. Wrong, it tips and both sides are built as ten-frames.
- **Harder / 10:** T1 to 12 | T2 to 20, box either place | T3 to 100, with a − side.
- **Build:** equal/balance; G2-ALG-7. Box never 0; a, b 2-9 | 3-12 | 15-60. Answer: the number. id = equation.

### 42. Make It Balance Cards · `make-it-balance-cards`
- **Scene:** a sum on the left raft, two or three empty slots on the right, a hand of number cards.
- **Friend:** Trilli wants the rafts level.
- **Play:** tap cards into slots; tap a slot to return.
- **Right / Wrong:** right, the rafts bob level. Wrong, both sides stack as blocks side by side.
- **Harder / 10:** T1 two cards | T2 two cards, neither may appear on the left | T3 three cards, or `□ − □`.
- **Build:** equal/balance; G2-ALG-7. Target 6-12 | 10-20 | 20-60; 6 cards with at least two solutions. Any matching total passes. Answer: cards `8,5` (order kept for −). id = left sum+hand.

---

## G3: Cog Orchard

### 43. Mystery Box Multiply · `mystery-box-multiply`
- **Scene:** a fruit press labelled `□ × 6 = 42`; crates of 6 to stack.
- **Friend:** Trilli cranks the press on Check.
- **Play:** + and − set the guess; crates appear, no bar comparison until Check.
- **Right / Wrong:** right, juice fills to the mark. Wrong, a bar of guess × 6 stands beside a bar of 42; adjust.
- **Harder / 10:** T1 tables 2, 5, 10 | T2 3, 4, 6 | T3 7, 8, 9, box in either place.
- **Build:** equal/missMul; G3-ALG-1. factors 2-10. Answer: hidden factor. id = factors+place.

### 44. Table Drawers · `syllabus-g3-solves-missing-number-equations`
- **Scene:** a seed cabinet with drawers marked 3 times table, 4 times table and so on; equation labels.
- **Friend:** Trilli pulls a drawer.
- **Play:** tap a label then a drawer; then type each hole.
- **Right / Wrong:** right, drawers close with a click. Wrong, the drawer's table is listed with the line it needs, or missing.
- **Harder / 10:** T1 3 labels, × only | T2 ÷ too | T3 4 labels, `□ ÷ 7 = 6`.
- **Build:** equal/missMul+missDiv; G3-ALG-1 (reused 2). Factors 2-9; each label is solved by exactly one offered drawer (other factor not offered). Answer: `drawer:number` per label. id = labels.

### 45. Missing Number Clue · `division-detective`
- **Scene:** a detective board in the orchard: `□ ÷ 7 = 6` and clue cards with multiplications.
- **Friend:** Trilli in a leaf hat.
- **Play:** tap the clue card that tells the same story, then type the number.
- **Right / Wrong:** right, the case stamp lands. Wrong, an array of the clue is drawn and split into rows.
- **Harder / 10:** T1 `12 ÷ □ = 3` small tables | T2 `□ ÷ b = a` | T3 tables to 9, near-miss clues (`7 + 6`, `42 × 7`).
- **Build:** equal/missDiv; G3-ALG-2. factors 2-9. Both orders of the right product are one card. Answer: `clue;number`. id = equation.

### 46. Number Table Colouring · `syllabus-g3-explains-patterns-in-tables`
- **Scene:** a tiled orchard floor, numbers in rows of ten.
- **Friend:** Trilli drops paint seeds.
- **Play:** tap the next multiples to colour them, then tap the sentence about their last digits or digit sum.
- **Right / Wrong:** right, coloured tiles play in order. Wrong, a missed or extra tile rings, or the sentence is tested on a tile that breaks it.
- **Harder / 10:** T1 2, 5, 10 | T2 4, 9 | T3 3, 6, 11 on a shifted window (31-90).
- **Build:** seq/feature; G3-ALG-3. Table k in {2,3,4,5,6,9,10,11}, window of 4-6 rows starting 1, 11, 21 or 31; first two multiples pre-coloured. Sentences true for exactly one. Answer: `numbers;sentence`. id = k+window.

### 47. Even Stripes · `table-pattern-spotter`
- **Scene:** a times table under a vine net: row and column headers visible, products hidden.
- **Friend:** Trilli tugs the net on Check.
- **Play:** tap row headers to paint the rows that are all even (or all end in 0 or 5, or all odd nowhere), then tap the reason.
- **Right / Wrong:** right, net lifts, stripes shine. Wrong, the net lifts and the failing row shows its odd product.
- **Harder / 10:** T1 4 rows, even | T2 6 rows, "all in the 5s (end in 0 or 5)" | T3 choose rows and columns, a shuffled header order.
- **Build:** seq/feature; G3-ALG-3. Headers are 4-7 distinct factors from 2-10; property even, multiple of 5, multiple of 10; columns include odd ones so a row is all-even only if its header is even. Answer: `headers;reason`. id = headers+property.

### 48. Function Machines · `syllabus-g3-completes-function-machine-tables`
- **Scene:** a cog machine marked `× 3`, fruit balls with inputs, a two-column basket table.
- **Friend:** Trilli drops the balls.
- **Play:** tap an input to drop it, type its output.
- **Right / Wrong:** right, the machine plays a tune. Wrong, the wrong ball goes through again as equal groups.
- **Harder / 10:** T1 3 rows, × 2, 5 or + | T2 × 3-6, − | T3 4 rows, one asks the input.
- **Build:** machine/table; G3-ALG-4. k × 2-9 or + / − 2-20; inputs 2-12 distinct. Answer: list of the holes. id = rule+inputs.

### 49. Find the Machine Rule · `g3-finds-machine-rule`
- **Scene:** a covered machine with three in-out pairs; a sign dial (+ − ×) and a number dial.
- **Friend:** Trilli peeks under the cover.
- **Play:** set both dials, then type the output for a new input.
- **Right / Wrong:** right, the cover flies off. Wrong, the child's rule runs on the shown inputs and the first mismatch rings.
- **Harder / 10:** T1 + only | T2 + or − | T3 ×, including pairs where the first one also fits +.
- **Build:** machine/rule; G3-ALG-5. k 2-12 (× 2-9); three inputs distinct, rule unique over them. Answer: `op;k;out`. id = rule+inputs+new.

### 50. Will It Land? · `syllabus-g3-continues-number-sequence-states-rule`
- **Scene:** a path of lanterns, a glowing target far off.
- **Friend:** Trilli makes her own guess bubble.
- **Play:** tap "yes" or "no" (the guess, not judged), type the next terms until the target is reached or passed, then tap why: "lands on it" or "jumps over it", with the rule.
- **Right / Wrong:** right, lanterns sing to the target. Wrong, the first off jump dims.
- **Harder / 10:** T1 +2, 5, 10 | T2 +3, 4, 25 | T3 counting down; targets that share the last digit but are missed.
- **Build:** seq/next; G3-ALG-6 (reused 7). start 1-50; 3-5 terms to type. Answer: `terms;landsOrPasses`. id = start+step+target.

### 51. Number Rain Catch · `sequence-detective`
- **Scene:** numbered fruit hanging from branches, a basket with the line so far (7, 14, 21).
- **Friend:** Trilli shakes the branch.
- **Play:** tap fruit in order into the basket (they sway, never fall away); tap the last to drop it back.
- **Right / Wrong:** right, the fruit play the tune. Wrong, jumps drawn in the basket show the odd one.
- **Harder / 10:** T1 catch 3, +2, 5, 10 | T2 catch 4, +3, 4, 6 | T3 catch 4, +7, 8, 9 or down.
- **Build:** seq/next; G3-ALG-6. 9 fruit with near misses (±1, other table). Answer: list caught in order. id = start+step+fruit.

### 52. Rule Robot · `rule-in-a-sentence`
- **Scene:** a number row on a banner; a little robot; word tiles "start at ☐, then add/take away ☐".
- **Friend:** Trilli reads the sentence to the robot.
- **Play:** pick the start tile, the verb tile and the amount tile.
- **Right / Wrong:** right, the robot builds the same row and they sing together. Wrong, its row is printed under and differs at a visible spot.
- **Harder / 10:** T1 +2, 5, 10 | T2 take away | T3 row shown from its second card of a longer story ("the first number is hidden").
- **Build:** seq/sentence; G3-ALG-7. start 1-200; step 2-25. Answer: `start;add|sub;step`. id = start+step.

---

## G4: Clockwork Terrace

### 53. Rule Ribbon · `syllabus-g4-generates-pattern-from-rule`
- **Scene:** a ribbon of hanging lanterns, start and rule on a brass plate.
- **Friend:** Trilli hangs each lantern.
- **Play:** type lanterns 2-4, then type a far one (8th to 12th).
- **Right / Wrong:** right, lights run down the ribbon. Wrong, each jump is numbered up to the far lantern.
- **Harder / 10:** T1 add | T2 subtract or add up to 25 | T3 "double" or "× 3", far = 6th.
- **Build:** seq/next; G4-ALG-1 (also G3-ALG-4). start 1-50, step 3-25; × starts 1-5. Answer: `t2,t3,t4;far`. id = start+rule+n.

### 54. Machine Duel · `pattern-machine-builder`
- **Scene:** two clockwork machines, same start, different add cards, a finish flag number.
- **Friend:** Trilli holds the flag.
- **Play:** set for each machine the number of turns to reach or pass the flag, then tap the one that gets there first (or "tie").
- **Right / Wrong:** right, both print and the winner rings. Wrong, strips print side by side, counted.
- **Harder / 10:** T1 same start, steps 2-5 | T2 steps 3-9 | T3 different starts, ties possible.
- **Build:** seq/next; G4-ALG-1. flag 30-100; turns ≤ 20. Answer: `turnsA;turnsB;winner`. id = starts+steps+flag.

### 55. Highlighter Hunt · `pattern-feature-hunt`
- **Scene:** a long printed strip of 10 terms from "add n"; three highlighters marked with shapes.
- **Friend:** Trilli with inky feet.
- **Play:** tap a highlighter, tap terms to colour, then tap the hidden-feature sentence.
- **Right / Wrong:** right, the colours pulse to a beat. Wrong, the sentence is tested term by term to the first failure.
- **Harder / 10:** T1 alternate even/odd | T2 last digit repeats | T3 sum of neighbours or "all in the 3 times table".
- **Build:** seq/feature; G4-ALG-2. start 1-20, step 2-9. Feature bank: all even, all odd, alternates, ends repeat every 2 or 5, all multiples of k, digit sum repeats. Judge the sentence (any one of the true ones offered: offer exactly one true); colouring is a tool. Answer: the sentence key. id = start+step+feature.

### 56. Said or Secret · `rule-or-not-sort`
- **Scene:** a rule scroll ("start at 4, add 6") and claim cards; three pots: rule says it, true but not said, false.
- **Friend:** Trilli carries claims to pots.
- **Play:** tap a card then a pot; a term strip can be unrolled.
- **Right / Wrong:** right, pots lid themselves. Wrong, the claim is checked on the strip and against the scroll's words.
- **Harder / 10:** T1 3 cards, one per pot | T2 4 cards | T3 5 cards with "every term" traps true only for the first few.
- **Build:** seq/feature; G4-ALG-2. Claims: starts at s, goes up by d (said); parity, last digit, multiple of (true unsaid); near misses (false). "False" includes claims that fail by the 8th term. Answer: sorter string. id = rule+cards.

### 57. Match Mistake · `growing-matchstick-patterns`
- **Scene:** shapes 1-4 of matchsticks and a tin robot's table up to 6, one count wrong.
- **Friend:** Trilli counts along.
- **Play:** tap the wrong row, then add stick groups to build that shape and set its count.
- **Right / Wrong:** right, the robot clicks its heels. Wrong, shapes build with each new group flashing.
- **Harder / 10:** T1 triangles (2n+1), wrong at 5 | T2 squares (3n+1) | T3 houses or pentagons (5n+1, 4n+1), wrong at 3-6.
- **Build:** seq/grow; G4-ALG-3. Four chain families plus ladders (3n+2); robot error ±1, ±step. Answer: `row;count`. id = family+row+wrong.

### 58. Which Guess Grows? · `shape-pattern-predictor`
- **Scene:** two beetles with rule signs ("3 more each time", "4 more each time") over shapes 1-3.
- **Friend:** Trilli judges the contest.
- **Play:** tap "grow" to add one group at a time to test, tap the beetle that fits, set the 6th shape's count.
- **Right / Wrong:** right, the winner builds shape 6. Wrong, both rules are run under the real shapes.
- **Harder / 10:** T1 differ by step | T2 agree on shape 1, differ later | T3 rules "times position" vs "add", 7th-10th shape.
- **Build:** seq/grow; G4-ALG-3. a 2-5, b 0-3, n 5-6 | 6-8 | 7-10. Answer: `beetle;count`. id = a+b+rival+n.

### 59. Riddle Match · `syllabus-g4-uses-symbol-box-for-unknown`
- **Scene:** a box sentence on a gate, three riddle leaves.
- **Friend:** Trilli whispers the riddles (speaker per leaf).
- **Play:** tap the matching leaf, type the number.
- **Right / Wrong:** right, the gate opens. Wrong, the riddle is acted on the typed number and misses.
- **Harder / 10:** T1 `□ + a = b` | T2 `b − □ = a`, `□ − a = b` | T3 `a × □`, `□ ÷ a`, leaves with swapped order traps.
- **Build:** algebra/box1; G4-ALG-4. a, x 5-60; × 2-9 by 2-12. Answer: `leaf;number`. id = sentence.

### 60. Bar Box · `balance-the-mystery-box`
- **Scene:** a total bar on top, a shelf of bar pieces (box pieces and number pieces).
- **Friend:** Trilli slides bars.
- **Play:** tap pieces into the bottom bar to copy the sentence, then type the box value (bars are drawn not to scale until Check).
- **Right / Wrong:** right, bars line up exactly. Wrong, the typed value sizes the boxes and the bar is short or long.
- **Harder / 10:** T1 `□ + 8 = 20` | T2 `3 × □ = 21` | T3 `3 × □ + 4 = 19`.
- **Build:** algebra/box1 and box2; G4-ALG-4 (reused 5). m 2-6, x 2-12, a 1-20. Answer: `pieces;x` (pieces sorted). id = sentence.

### 61. Peel the Parcel · `undo-the-steps-solver`
- **Scene:** a parcel in two paper layers marked `× 3` and `+ 4`, total on the tag.
- **Friend:** Trilli pulls ribbons.
- **Play:** tap the layer to peel first; type the tag after each peel.
- **Right / Wrong:** right, the music box inside plays. Wrong, a wrong peel order or number is replayed forward and misses the tag.
- **Harder / 10:** T1 +/− then nothing else (one layer twice: + then +) | T2 × then + | T3 × then −, or `(□ + a) × m`.
- **Build:** algebra/box2; G4-ALG-5. m 2-6, x 2-9, a 1-9. Answer: `firstLayer;mid;x`. id = sentence.

### 62. Rule Shelves · `syllabus-g4-describes-relationship-between-columns`
- **Scene:** two-column table cards; shelves "add", "times", "times then add".
- **Friend:** Trilli files cards.
- **Play:** tap a card then a shelf, then set each shelf rule's numbers for one highlighted card.
- **Right / Wrong:** right, cards hum in place. Wrong, the shelf's rule runs on the card's rows until one fails.
- **Harder / 10:** T1 add, times | T2 all three | T3 4 cards whose first rows look alike.
- **Build:** machine/rule; G4-ALG-6 (reused 7, G3-ALG-5). m 2-9, a 1-12; three rows, inputs not starting at 0. Answer: sorter string`;m,a`. id = cards.

### 63. Odd Row Out · `function-machine-tables`
- **Scene:** a printed table on a machine roller, one output wrong.
- **Friend:** Trilli found a jam.
- **Play:** tap the wrong row, tap the rule tile, type the right output.
- **Right / Wrong:** right, the roller spins. Wrong, the chosen rule runs down the rows.
- **Harder / 10:** T1 × rule, 4 rows | T2 + or × | T3 two-step, 5 rows, wrong one first.
- **Build:** machine/table; G4-ALG-6. m 2-12, a 2-20; only one rule tile fits all other rows. Answer: `row;rule;output`. id = rule+inputs+wrong.

### 64. Middle Column · `two-step-machine`
- **Scene:** a two-chamber machine; table with in, hidden middle, out.
- **Friend:** Trilli looks in the window.
- **Play:** given the first step, type the middle numbers, then dial the second step.
- **Right / Wrong:** right, both chambers chime. Wrong, a row is pushed through step by step.
- **Harder / 10:** T1 × then + | T2 × then − | T3 first step unknown too, one middle number given.
- **Build:** machine/two; G4-ALG-7. m 2-6, a 1-9, inputs 1-8 distinct. T3 judge any pair of steps matching all rows and the given middle. Answer: `mids;op1;k1;op2;k2`. id = steps+inputs.

### 65. Probe the Machine · `guess-my-rule-table`
- **Scene:** a shy machine that accepts 4 numbers per round; two dials.
- **Friend:** Trilli chooses what to whisper in.
- **Play:** tap input chips (up to 4) to see outputs, then dial × m and + a and Check.
- **Right / Wrong:** right, the machine sings. Wrong, the child's rule is run on the fed inputs beside the real outputs.
- **Harder / 10:** T1 chips include 0 and 1, + a only positive | T2 no 0 | T3 − a, chips from 2-12.
- **Build:** machine/two; G4-ALG-7. m 2-6, a 1-9 (T3 ±). Any dial setting equal to the rule; rule shown only through fed rows, and with no row fed Check is off (answer null). Answer: `m;a`. id = m+a+chips.

---

## G5: Letter Conservatory

### 66. Bag Builder · `expression-story-match`
- **Scene:** a phrase leaf ("5 more than a number"), a tray, bags marked n, marbles, op tiles.
- **Friend:** Trilli shakes a bag.
- **Play:** tap bags, marbles and `+ − × ÷` into the tray.
- **Right / Wrong:** right, the tray plays. Wrong, n = 4 is poured into bags and compared with the phrase acted out.
- **Harder / 10:** T1 more than, times | T2 less than, shared by | T3 two parts ("3 more than twice a number").
- **Build:** algebra/letter; G5-ALG-1. Phrases: k more, k less, k times, shared by k, twice plus k; k 2-9. Judge by value for n = 2, 5, 11 (`n + 5` and `5 + n` both pass). Answer: tokens. id = form+k.

### 67. Translator Slips · `syllabus-g5-writes-expressions-with-a-letter`
- **Scene:** a tin translator printing 3 phrase-to-expression slips, one or two wrong.
- **Friend:** Trilli stamps "oops".
- **Play:** tap each wrong slip and rebuild its expression with tiles.
- **Right / Wrong:** right, the translator rings. Wrong, a number goes into both phrase and slip.
- **Harder / 10:** T1 one wrong (+ for ×) | T2 two, order of − | T3 `2(n + 3)` against `2n + 3`.
- **Build:** algebra/letter; G5-ALG-1. k 2-12; at least one slip right. Judge by value. Answer: `slip:tokens|...` sorted by slip. id = slips.

### 68. Formula Stages · `formula-machine`
- **Scene:** an organ-like formula machine `P = 2 × (l + w)` with letter slots and stage windows.
- **Friend:** Trilli drops tokens.
- **Play:** tap value tokens into slots, then type each stage.
- **Right / Wrong:** right, pipes toot in order. Wrong, the first wrong stage is redrawn (lengths or tiles).
- **Harder / 10:** T1 `A = l × w` | T2 perimeter | T3 `T = m × n + a`, decoy tokens.
- **Build:** algebra/formula; G5-ALG-2. w 2-9, l up to 15, m 2-6, a 1-9. Answer: `slots;stages`. id = formula+values.

### 69. Fence the Field · `syllabus-g5-uses-letter-for-unknown-substitutes`
- **Scene:** a garden plot on a grid; sign "l = 7, w = 4, P = 2l + 2w".
- **Friend:** Trilli walks the fence on Check.
- **Play:** − and + on the two sides, then type the fence total.
- **Right / Wrong:** right, she goes round in step. Wrong, fence pieces are counted side by side.
- **Harder / 10:** T1 to 9 | T2 to 15, letters a, b | T3 `P = 2(l + w)`, `l = w + 3`.
- **Build:** algebra/formula; G5-ALG-2. w 2-9, l w..15. Grid labels only the lengths set, never the total. Answer: `l;w;P`. id = l+w+formula.

### 70. Table Scan · `balance-scale-equation-puzzle`
- **Scene:** a roller table of n and `n + 7` in a music box window; only inputs shown until a row is opened.
- **Friend:** Trilli turns the roller.
- **Play:** scroll with up and down buttons, open rows, tap the row whose output is 15; then `4 × n = 36`.
- **Right / Wrong:** right, the box stops on a chord. Wrong, the row's output shows against the target, higher or lower.
- **Harder / 10:** T1 + | T2 ×, − | T3 ÷ and only 3 rows may be opened.
- **Build:** algebra/eq1; G5-ALG-3. n 2-15, k 2-9; two equations per round. Answer: `n1;n2`. id = both equations.

### 71. Mend the Working · `syllabus-g5-solves-one-step-equation-checks`
- **Scene:** a page of working: equation, the step, the answer, a check line that does not match.
- **Friend:** Trilli holds the eraser.
- **Play:** tap the broken line, then pick the right operation and type the answer and check.
- **Right / Wrong:** right, both sides of the check ring together. Wrong, the typed answer is substituted and weighed.
- **Harder / 10:** T1 + slip | T2 wrong inverse for − and × | T3 ÷, or a right step with wrong arithmetic.
- **Build:** algebra/eq1; G5-ALG-3. x 2-20, k 2-12. Answer: `line;op;x;check`. id = equation+slip.

### 72. Cups and Counters · `two-step-mystery-number`
- **Scene:** a table: 2-4 upturned cups plus loose counters equals a pile.
- **Friend:** Trilli guards the cups.
- **Play:** tap to take loose counters from both sides, then deal the pile to cups, then Check.
- **Right / Wrong:** right, cups lift to show equal counts. Wrong, cups are filled with the child's deal and the total no longer matches.
- **Harder / 10:** T1 2 cups | T2 3-4 cups, pile to 30 | T3 `3x + 4 = 19` written only, counters optional.
- **Build:** algebra/eq2; G5-ALG-4. m 2-4, x 2-9, a 1-9, pile ≤ 40. Answer: counters per cup. id = m+x+a.

### 73. Which Way First? · `undo-the-steps-machine`
- **Scene:** a rewind belt under a two-step machine; two beetles propose orders.
- **Friend:** Trilli sends a test fruit.
- **Play:** tap each beetle to run a test number, pick the order that returns it, type x for the real output.
- **Right / Wrong:** right, the belt plays backwards as a tune. Wrong, x goes forward and misses the output.
- **Harder / 10:** T1 × then + | T2 × then − | T3 ÷ then +.
- **Build:** algebra/eq2; G5-ALG-4. m 2-6, x 2-10, a 1-12. Answer: `order;x`. id = equation.

### 74. Ten-Bead Splitter · `syllabus-g5-finds-pairs-two-unknowns`
- **Scene:** a bead string with a sliding divider; a music sheet of stamped splits; `a + b = 10, a > b`.
- **Friend:** Trilli slides the bead.
- **Play:** − and + move the divider, "stamp" records the split, tap a stamp to remove.
- **Right / Wrong:** right, stamps play high to low. Wrong, a wrong stamp greys with why, or the sheet leaves a silent gap.
- **Harder / 10:** T1 totals 6-9 | T2 10-13 | T3 `a ≥ b`, or `a − b > 2`; 10-15.
- **Build:** algebra/pairs; G5-ALG-5. Positive whole numbers (each side at least 1). No "missing" count shown. Answer: pairs sorted `6+4,7+3,8+2,9+1`. id = total+condition.

### 75. Diagonal Hunt · `sum-ten-pairs-grid`
- **Scene:** a tiled glass floor, a down the side, b across the top.
- **Friend:** Trilli hops on tapped tiles.
- **Play:** tap every cell that fits; tap again to clear.
- **Right / Wrong:** right, the diagonal lights as a scale. Wrong, a wrong cell shows its sum; missed ones leave the line broken.
- **Harder / 10:** T1 `a + b = s` | T2 with `a > b` | T3 with `a < b`, or `a − b = d`.
- **Build:** algebra/pairs; G5-ALG-5. Grid 1-8 (buttons ≥ 40px), s 4-12, d 1-4. Answer: cells `6:4,7:3` sorted. id = rule.

### 76. Sticks in Two Colours · `matchstick-pattern-rule`
- **Scene:** shapes 1-3 of a pentagon chain (or other), all sticks plain; two dyes (dot and square marks).
- **Friend:** Trilli dips sticks.
- **Play:** tap sticks to dye the repeating groups and the fixed stick, then fill `□ × n + □`.
- **Right / Wrong:** right, groups sound one by one. Wrong, the rule builds shape 3 and leaves or lacks sticks.
- **Harder / 10:** T1 triangle or square chains, 0-2 extra end sticks | T2 also houses | T3 also pentagons and ladders, up to 3 extra sticks.
- **Build:** seq/posRule; G5-ALG-6. Group size a 2-5 by family, fixed part b = the family base (1 or 2) plus extra end sticks. Dyeing is a tool, the rule is judged. Answer: `a;b`. id = family+extra+orientation.

### 77. Two Windows Rule · `syllabus-g5-expresses-general-rule-for-sequence`
- **Scene:** a long wall of lamps with shutters; two far-apart windows show their numbers (lamp 3: 11, lamp 7: 23).
- **Friend:** Trilli sits by the switch.
- **Play:** build `□ × position + □` with dials, then type the value at a third lamp.
- **Right / Wrong:** right, all lamps light in a run. Wrong, the rule's numbers appear in the two windows, one differs.
- **Harder / 10:** T1 windows 1 and 3 | T2 two apart | T3 far apart, negative second part.
- **Build:** seq/posRule; G5-ALG-6. a 2-9, b −2..9. Answer: `a;b;value`. id = a+b+windows.

### 78. Beat the Counter · `rule-to-term-machine`
- **Scene:** a slow tin robot counting terms one by one; a shortcut machine with a position slot.
- **Friend:** Trilli cheers the child.
- **Play:** tap the position into the slot, set the two machine parts, type the term. The robot moves only one step per child tap, so it never wins by time.
- **Right / Wrong:** right, a jump arc clears the robot. Wrong, the machine runs on position 1, 2, 3 against the sequence.
- **Harder / 10:** T1 10th | T2 30th | T3 100th, minus rules.
- **Build:** seq/far; G5-ALG-7. a 2-9, b −1..9, n 10|30|100. Answer: `term`. id = a+b+n.

### 79. Estimate the 50th · `term-fifty-predictor`
- **Scene:** a tall organ pipe scale; first five terms as short pipes.
- **Friend:** Trilli flies up to the marker.
- **Play:** move the estimate marker (not judged), then type the exact 50th term.
- **Right / Wrong:** right, the tall pipe sounds and the gap from the estimate is shown kindly. Wrong, terms 1, 10, 20 are built by the rule.
- **Harder / 10:** T1 `a × n` | T2 `a × n + b`, n 20 or 50 | T3 given terms only, n 50 or 100.
- **Build:** seq/far; G5-ALG-7. a 2-9, b 0-9. Answer: the term (estimate ignored; answer null until typed). id = a+b+n.

### 80. Twin Lanes · `syllabus-g5-generates-two-patterns-pairs-terms`
- **Scene:** two garden lanes with rule posts (+2, +4) and pair slots.
- **Friend:** Trilli and a shadow bird hop one lane each.
- **Play:** tap "step", then type both new numbers into the pair; finish with the 6th pair.
- **Right / Wrong:** right, two-part harmony. Wrong, the lane that slipped plays flat at that step.
- **Harder / 10:** T1 both from 0 | T2 different steps 3-9 | T3 different starts, asked "when one shows 24, the other shows?".
- **Build:** seq/twin; G5-ALG-8. a 2-9, b = other 2-9. Answer: `x1,y1;x2,y2;x3,y3`. id = rules+starts.

### 81. Twin Table Gaps · `twin-pattern-table`
- **Scene:** a two-column ledger with a rule card over each, gaps in both.
- **Friend:** Trilli pecks at gaps.
- **Play:** tap a gap, type.
- **Right / Wrong:** right, rows ring in pairs. Wrong, that column's jumps are drawn.
- **Harder / 10:** T1 2 gaps | T2 4 gaps | T3 counting down in one column, a gap in row 1.
- **Build:** seq/twin; G5-ALG-8. 5 rows; steps 2-12; each column keeps two neighbouring values. Answer: list in reading order. id = rules+gaps.

### 82. Bar Partners · `pair-relationship-spotter`
- **Scene:** block stacks for each pair of terms side by side on a shelf.
- **Friend:** Trilli compares heights.
- **Play:** build the taller bar with copies of the shorter (or add blocks), for each pair; then tap the statement.
- **Right / Wrong:** right, bars chime together. Wrong, the statement is tried on every pair and one fails.
- **Harder / 10:** T1 twice, three times | T2 4, 5 times, "half of" | T3 "3 more than" traps beside "times".
- **Build:** seq/link; G5-ALG-9. a 1-4, k 2-5 or d 2-6; 3 pairs. Exactly one statement fits all. Answer: the statement key `times3`. id = pairs.

### 83. Plot the Pairs · `plot-the-twin-patterns`
- **Scene:** a trellis grid with numbered axes; a list of pairs.
- **Friend:** Trilli lands where tapped.
- **Play:** move a cursor with x and y buttons (or tap a crossing), drop dots, then tap the relationship.
- **Right / Wrong:** right, dots join in a line that plays. Wrong, the misplaced dot shows its own pair.
- **Harder / 10:** T1 second = 2 × first | T2 3×, + 2 | T3 first is the larger (`half`), a missing pair to extend.
- **Build:** seq/twin; G5-ALG-9. Axes 0-12 (T3 0-20 step 2), 3-4 pairs. Dots never snap or glow before Check. Answer: `dots;relation`. id = pairs.

---

## G6: The Great Organ Hall

### 84. Chop the Phrase · `function-machine-build`
- **Scene:** a phrase ribbon, scissors between words, machine slots.
- **Friend:** Trilli snips.
- **Play:** tap cut points, drop chunks' op tiles into slots in order, run a test number.
- **Right / Wrong:** right, the machine plays. Wrong, the phrase is acted on the test number beside the machine.
- **Harder / 10:** T1 "3 more than twice n" | T2 "5 less than 4 times n" | T3 "twice the sum of n and 3".
- **Build:** machine/build; G6-ALG-1. m 2-9, a 1-12, forms mn+a, mn−a, m(n+a), n/m+a. Answer: the slot ops in order `*2,+3` (judge by value). id = form+m+a.

### 85. Phrase Shelves · `word-to-expression-match`
- **Scene:** organ-pipe shelves labelled `2n + 3`, `3n + 2`, `2(n + 3)`; phrase cards.
- **Friend:** Trilli carries cards.
- **Play:** `F.sorter`.
- **Right / Wrong:** right, each shelf hums. Wrong, a number is run through card and shelf.
- **Harder / 10:** T1 3 cards, clear | T2 4 cards with − order | T3 brackets and "less than".
- **Build:** algebra/letter; G6-ALG-1. Shelves and cards from k 2-9 forms; near-miss shelves. Answer: sorter string. id = shelves.

### 86. Label the Lab · `algebra-tiles-lab`
- **Scene:** an expression `3a + 5b + 2a + 4` on big keys; name tags.
- **Friend:** Trilli in a lab coat.
- **Play:** tap a tag (term, coefficient, letter, constant) then the part; then tap two terms to link the alike pair.
- **Right / Wrong:** right, tagged keys play. Wrong, the tag shows its meaning by lighting a right part type in a different example.
- **Harder / 10:** T1 two tags | T2 four tags | T3 `− 2x`, `a` with coefficient 1, `ab`.
- **Build:** algebra/collect; G6-ALG-2. Coefficients 1-9, 3-4 terms. Any correct part for a tag passes. Answer: `tag:index,...;i-j`. id = expression+tags.

### 87. Magnet Mat · `like-terms-sorter`
- **Scene:** a steel mat with magnet piles headed a, b, x, plain number; term tiles.
- **Friend:** Trilli with a horseshoe magnet.
- **Play:** tap tile then pile.
- **Right / Wrong:** right, piles clack. Wrong, the odd tile's letter part is enlarged beside the pile's.
- **Harder / 10:** T1 a, b | T2 x and constants, negatives | T3 `a²`, `ab`, `ba`.
- **Build:** algebra/like; G6-ALG-2. 6-8 tiles. `ab` and `ba` share a pile. Answer: sorter string (identical texts interchangeable). id = tiles.

### 88. Slip Spotter · `simplify-slip-hunt`
- **Scene:** four lines of simplifying on a score, one wrong.
- **Friend:** Trilli hears the sour line.
- **Play:** tap the wrong line, then build the right result with tiles.
- **Right / Wrong:** right, the score plays through. Wrong, tiles for that line are laid out and collected.
- **Harder / 10:** T1 `3a + 2a = 5a²` | T2 `×` instead of +, sign slips | T3 mixed letters `2a + 3b = 5ab`.
- **Build:** algebra/slipCollect; G6-ALG-3. c 2-9. Answer: `line;result`. id = lines.

### 89. Tile Stacker · `tile-collector`
- **Scene:** floor tiles + and − (shape and sign) of a, b and ones.
- **Friend:** Trilli sweeps cancelled pairs.
- **Play:** tap two tiles: alike opposite pairs vanish; then set the coefficient of each letter with − and +.
- **Right / Wrong:** right, the stack sings. Wrong, the child's expression lays its tiles beside the start for comparison.
- **Harder / 10:** T1 one letter, one negative | T2 two letters | T3 a zero coefficient, constants.
- **Build:** algebra/collect; G6-ALG-3. Terms −6..6. Dials show only what the child set. Answer: `a;b;c`. id = terms.

### 90. Scavenger Coins · `substitution-scavenger`
- **Scene:** an attic with labelled coins (length 5, width 3, height 2, decoys) and a formula card.
- **Friend:** Trilli digs coins out.
- **Play:** tap coin then slot, type the value.
- **Right / Wrong:** right, coins chime into the card. Wrong, the slots are checked against labels, then the sum is shown in steps.
- **Harder / 10:** T1 `l × w` | T2 `2l + w` | T3 `l² + h`, two decoys with close labels.
- **Build:** algebra/formula; G6-ALG-4. values 2-12. Answer: `slots;value`. id = formula+values.

### 91. Value Ladder · `value-or-not`
- **Scene:** an organ ladder of rungs; formula cards with values filled in (`2n + 1, n = 4`).
- **Friend:** Trilli climbs.
- **Play:** tap a card then a rung.
- **Right / Wrong:** right, rungs play upward. Wrong, the first out-of-order pair is evaluated step by step.
- **Harder / 10:** T1 3 cards | T2 4 cards with × and + | T3 5 with squares and brackets.
- **Build:** algebra/formula (the old checkX engine does not match the plan); G6-ALG-4. n 2-9; distinct values ≤ 100. Answer: card list low to high. id = cards.

### 92. Bracket Stickers · `bracket-your-negative`
- **Scene:** a formula with letter holes, a value card `a = −2`, bracket stickers.
- **Friend:** Trilli peels stickers.
- **Play:** stick brackets (or not), drop the value in, type the result.
- **Right / Wrong:** right, the note rings true. Wrong, with and without brackets are computed side by side.
- **Harder / 10:** T1 `3a + 5` | T2 `a²`, `10 − a` | T3 `2a² − a`.
- **Build:** algebra/bracket; G6-ALG-5. a −6..−1, m 2-6, c 1-9. Brackets required where the sign would change meaning (`a²`, `− a`); accepted anyway elsewhere. Answer: `bracketed;value`. id = formula+a.

### 93. Number Line Walker · `negative-sub-sprint`
- **Scene:** organ keys as a number line, a walker at a.
- **Friend:** Trilli is the walker's guide.
- **Play:** for each step of `3a + 5`, −1, +1, −5, +5 to move the walker and "mark".
- **Right / Wrong:** right, keys play the path. Wrong, the steps replay as equal jumps from 0.
- **Harder / 10:** T1 `a + k` | T2 `ma + c` | T3 `c − ma`.
- **Build:** algebra/negSub; G6-ALG-5. a −6..−1, line −36..36 shown as a moving window. Answer: marks `-6,-1` (only step results judged). id = expression+a.

### 94. Area Boxes · `bracket-boxes`
- **Scene:** a garden bed `2 × (x + 3)` split in two boxes.
- **Friend:** Trilli plants each box.
- **Play:** pick a tile for each box area, then the sum appears from the picks; Check.
- **Right / Wrong:** right, beds bloom. Wrong, unit squares fill the number box to show 2 × 3.
- **Harder / 10:** T1 `k(x + c)` | T2 `k(x − c)` | T3 `k(2x + c)`, `x(x + c)`.
- **Build:** algebra/expand; G6-ALG-6. k 2-9, c 1-9. Answer: `box1;box2`. id = expression.

### 95. Test the Expansion · `expand-slip-hunt`
- **Scene:** a beetle's claim `3(x + 4) = 3x + 4`, two test machines.
- **Friend:** Trilli turns the cranks.
- **Play:** choose a test x, run both sides by typing each result, say "same" or "not", then fix with tiles.
- **Right / Wrong:** right, the beetle bows. Wrong, the area picture of the bracket is drawn.
- **Harder / 10:** T1 missing multiply | T2 minus sign slip | T3 a claim that is right (fix not needed).
- **Build:** algebra/slipExpand; G6-ALG-6. k 2-6, c 1-9, test x 2-10. Answer: `left;right;verdict;fixed`. id = claim.

### 96. Return Track · `function-machine-reverse`
- **Scene:** a top track `× 3 → + 4`, an empty track below, output parcel.
- **Friend:** Trilli pushes the parcel home.
- **Play:** place inverse stage tiles, type the input.
- **Right / Wrong:** right, parcel rolls home in reverse tune. Wrong, the input runs forward and misses.
- **Harder / 10:** T1 two stages | T2 with ÷ | T3 three stages.
- **Build:** machine/reverse; G6-ALG-7. m 2-9, a 1-12, x 2-15. Answer: `ops;x`. id = stages+output.

### 97. Window Then Feed · `mystery-machine-guess`
- **Scene:** a machine with a covered input, output shown; a long slider rail.
- **Friend:** Trilli opens the window.
- **Play:** set a window of 5 on the rail (a first try, not judged), then feed numbers one at a time (at most 3) and lock the input.
- **Right / Wrong:** right, the cover lifts. Wrong, the locked number runs forward, too high or low.
- **Harder / 10:** T1 `× m + a`, inputs to 20 | T2 to 50 | T3 `× m − a` or `÷ m + a`, to 100.
- **Build:** machine/reverse; G6-ALG-7. m 2-9. Answer: the input. id = m+a+x.

### 98. Steps Shuffle · `balance-scales-two-step`
- **Scene:** slips of a worked solution for `3x + 5 = 20`, blown about; a balance drawing.
- **Friend:** Trilli catches slips.
- **Play:** tap slips into order, tap a "both sides" label for each arrow.
- **Right / Wrong:** right, the solution scrolls like a song. Wrong, the balance acts each step and tips where it goes wrong.
- **Harder / 10:** T1 + then ÷ | T2 − | T3 `x/3 + 2`, with one spare wrong slip.
- **Build:** algebra/eq2; G6-ALG-8. m 2-9, x 2-12, a 1-15. Answer: `lines;labels`. id = equation.

### 99. Check Ledger · `check-your-x`
- **Scene:** a ledger page: equation, an empty x box, rows for each calculation.
- **Friend:** Trilli is the auditor with spectacles.
- **Play:** type x (solve), then fill the left side row by row and tick "matches".
- **Right / Wrong:** right, a seal is stamped. Wrong, the first wrong row is redone with tiles.
- **Harder / 10:** T1 `mx + a` | T2 `mx − a` | T3 x on both halves (`2x + 3x + 1`), or a given wrong x to reject.
- **Build:** algebra/checkX; G6-ALG-8. m 2-9, x 2-12, a 1-12. Answer: `x;rows;yesno`. id = equation.

### 100. Receipt Equations · `equation-from-story`
- **Scene:** a shop shelf and a receipt: 3 pens and a $2 ruler, total $11.
- **Friend:** Trilli at the till.
- **Play:** tap one of 4 equation cards, then type the price of one.
- **Right / Wrong:** right, the till plays. Wrong, the card is drawn as items and totalled against the receipt.
- **Harder / 10:** T1 `kp = t` or `p + c = t` | T2 `kp + c = t` | T3 change back (`kp − c`), five contexts.
- **Build:** algebra/story; G6-ALG-9. k 2-6, c 1-9, p 2-12. Money formatted per language. Answer: `card;p`. id = context+numbers.

### 101. Think of a Number · `think-of-a-number`
- **Scene:** a thought bubble on a music stand, riddle clues one line each.
- **Friend:** Trilli is the mind reader.
- **Play:** build the equation with letter, operation and number tiles, then set the letter.
- **Right / Wrong:** right, the bubble pops into notes. Wrong, the riddle is acted on the child's number.
- **Harder / 10:** T1 two clues | T2 with − | T3 brackets ("add 2, then times 3").
- **Build:** algebra/think; G6-ALG-9. m 2-9, a 1-12, x 2-12. Judge the equation by value. Answer: `tokens;x`. id = riddle.

### 102. Difference Detective · `difference-detective`
- **Scene:** clue pipes 5, 8, 11 above a ghost row of multiples that can shift.
- **Friend:** Trilli tunes the ghost row.
- **Play:** set the step to choose the multiples, − and + slide the row by a constant, then type the 50th term.
- **Right / Wrong:** right, both rows sound in unison. Wrong, gaps between rows are labelled.
- **Harder / 10:** T1 b positive | T2 b negative | T3 decreasing sequences (`20 − 3n`), 100th term.
- **Build:** seq/posRule; G6-ALG-10. a 2-9, b −4..9. No match glow before Check. Answer: `a;b;term`. id = a+b+n.

### 103. Nth Term Matchsticks · `nth-term-matchsticks`
- **Scene:** first three shapes of a matchstick fence; a crate with an exact number of sticks.
- **Friend:** Trilli delivers the crate.
- **Play:** dial `□n + □`, say which shape the crate builds (number, or "never fits"), type sticks for shape 50.
- **Right / Wrong:** right, the fence builds with a run of notes. Wrong, the rule is tested on shapes 1-3 then on the crate.
- **Harder / 10:** T1 crate fits, shape ≤ 10 | T2 ≤ 30 | T3 may not fit.
- **Build:** seq/posRule; G6-ALG-10. Families 2n+1, 3n+1, 4n+1, 5n+1, 3n+2; about one crate in three does not fit at T3. Answer: `a;b;shapeOrNever;s50`. id = family+crate.

---

## Check

### Maths and engine problems (fixed in the designs above, to confirm)

| Game | Problem in the plan or engine | Fix |
|---|---|---|
| 14, 15, 27, 38, 41 | A live tilting scale solves the task by trial. | Scale propped until Check. |
| 18, 29, 30, 43, 60, 83, 102 | A live count, total, bar comparison or snap solves the task. | Nothing compared before Check. |
| 3, 4 | Picking a whole strip is guessable. | Fill beat by beat. |
| 46 | Multiples of 9 only: one question. | 8 tables and shifted windows. |
| 47 | "Paint rows and columns that give only even products" is unclear: a column is all even only if its header is even. | Headers chosen, rule stated per row, then columns in T3. |
| 74 | With 0 allowed or not, the split list differs; ten beads give one question. | Each side at least 1; totals 6-15. |
| 75 | Sum 10 only. | Sums 4-12 and differences. |
| 76 | 4n + 1 alone is one question. | Five stick families, varied drawings. |
| 78 | A robot racing the child is a timer. | Robot moves only on a child tap. |
| 91 | Engine (checkX) is a yes/no check, the plan orders values. | Build from the formula ranges. |
| 97 | The window step could become a lucky guess. | Window not judged. |
| 100 | Plan uses pounds. | $ with French placement. |
| 51 | Falling numbers need speed and fail reduced motion. | Fruit sway and wait. |

### Can be won by guessing

- **Two or three choices:** 1, 38, 40, 50, 54, 58, 95. Fix: several spots (1), a showing step before the sign (38), sign plus reason (40), typed terms (50), turns plus winner (54), count as well as beetle (58), typed results and a fix (95).
- **Pick one of a few:** 45, 55, 59, 82, 100. Each also needs a typed number or a built bar, except 55 (one sentence in 4): three tries make a lucky finish possible; owner may want colouring judged too.
- **Keep trying until it fits:** 14, 17, 41, 65, 97. Trials are only seen after Check, or are limited (65: 4 inputs, 97: 3 feeds).

### Too alike

| Games | How they differ |
|---|---|
| 2, 3 | Beads by look / moves and sounds. |
| 4, 21 | Mend a two-car train / build from limited stock. |
| 14, 41 | Load crates freely / set one box in an equation. |
| 31, 32, 37 | Extend backwards / forwards / fill the middle. |
| 29, 30, 43 | Rows of seeds / hops on a line / press crates. |
| 48, 49, 63, 64, 65 | Fill outputs / find a rule / find a wrong row / middle column / choose inputs. |
| 57, 58, 76, 103 | Find a wrong count / judge two rules / dye groups / invert a rule. |
| 66, 67, 84, 85 | Build with bags / repair slips / chop into stages / sort phrases. |
| 72, 73, 96, 98, 99 | Deal counters / choose order / build return track / order lines / check ledger. |
| 77, 102 | Two windows / shift the multiples. |
| 78, 79 | Jump to a term by rule / estimate then compute. |

The closest pairs are 38/39 and 43/29. If fewer games are ever wanted, merge 39 into 38 first.

### Age fit

- **K:** instructions must be spoken and shown; 9 and 10 (invent and mark the repeating part) are the upper edge.
- **G1:** 25 asks a far figure with a 20-tile cap; 13 T3 uses three-term sums.
- **G2:** 26 uses × and ÷ keys (tables 2-5, 10 at T3); 34 T3 goes to 999.
- **G3:** 52 is reading heavy: word tiles with a speaker.
- **G5:** 80 and 83 T3 are the upper edge; 77 negative second part is light.
- **G6:** 92 and 93 rely on negative numbers; 93 never multiplies two negatives.

### Catalogue and competency points (report only, nothing changed)

- All 103 activities have a catalogue row; no addition is needed.
- 53 and 62 are G4 activities also reused by G3 skills (G3-ALG-4, G3-ALG-5); their ranges are G4 ranges.
- 26 is a G2 activity reused by G1-ALG-4; its × and ÷ forms are above G1.
- G6-ALG-3 to 6 and 2 use `writes-expressions-with-a-letter` for collecting, expanding and terms; G5-ALG-7 and 9 use it for far terms (78, 79) and relationships (82, 83).
- 72 and 73 (two-step equations) use `writes-expressions-with-a-letter`, not the equation competency.
- 57 (`growing-matchstick-patterns`, G4) and 58 use `generates-pattern-from-rule`.
- G1-ALG-1 to 3 and G3 games use `math.algebra.*` while many others use `math.mathematical-reasoning.*` for the same family.
- The plan lists Rule Ribbon and Rule Shelves under G3 headings; their `activity.json` grade is G4, which counts here.
- Game titles in `strings` follow the plan titles used above.
