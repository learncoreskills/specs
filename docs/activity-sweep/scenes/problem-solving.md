# Puzzleton: scene designs for the 104 games

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Where a game had a maths or
design problem, the design below already contains the fix and the [Check](#check) section says what changed.

## The island in one page

Puzzleton is a grey-blue detective town. Nouk always has a case open and needs a partner who can read it, act it out,
build it, test it and prove it.

| Grade | Place | Where Nouk is | How the town grows |
|---|---|---|---|
| K (10) | Clue Corner | on the rug in the clue den | toy baskets, party table, a stream |
| G1 (13) | Story Street | behind a puppet theatre | little stages, a number-sentence printer |
| G2 (22) | Bar Model Boulevard | at the workshop bench | bar blocks, shop counters, combination shelves |
| G3 (15) | Evidence Avenue | at the evidence board | string and pins, fact strips, method tracks |
| G4 (14) | Counterexample Court | by the witness stand | locks, scales, claim signs |
| G5 (18) | Mistake Mews | in the repair lane | rewind machines, calculators, red pens |
| G6 (12) | Proof Plaza | on the courthouse steps | dot tables, letter lenses, museum |

Nouk is the only friend on the island.

## Shared by all games

- **Screen (390x700):** case card (goal) with speaker button at the top, one evidence table in the middle where the maths
  happens, controls under it, large "Check". No scrolling.
- **K and G1:** playable without reading: the goal is read aloud (speaker, and automatically when sound is on), choices
  are pictures with a spoken label on tap. No written answer words needed to succeed.
- **Controls:** real `<button>` elements: tap a thing then its place; dials and bar ends have minus and plus. Dragging is
  optional. `answer()` is non-null as soon as anything is chosen.
- **Nouk:** brings the case, never points at the answer.
- **Right:** puzzle pieces click together, Nouk hops. **Wrong:** one piece stays loose, the table shows why, try again.
- **No live readout of the judged quantity or verdict.** Bars, scales, lights and machines show results after Check,
  except where the test itself is the action (claim machines, test tokens), where the child still has to decide.
- **Rounds:** 10 per game, all different, no time limit, 3 tries. Chance never decides right or wrong.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **Notation:** English `3.45`, `$3.45`, `25%`, `2.5 kg`; French `3,45`, `3,45 $`, `25 %`, `2,5 kg`, thousands with a
  space. `−`, `×`, `÷` in both. Judged strings are language-neutral (point decimal, no sign or unit; ASCII `-` `+` `x` `/`).
- **Frame:** `worlds/puzzleton/` does not exist yet (see implementation.md).

### Build conventions

- `Fair.play({competency: <first competencyIds entry>, make(tier, roundIndex)})`. Tier 1 to 3 (written T1 | T2 | T3).
  Rounds 1-3 use the simplest sub-case, later rounds add the listed twists.
- **id** = game key plus every number, template and object index of the question.
- **Answer strings:** one value `12`; fields `a;b`; list `a,b,c`; card sorting `F.sorter` format `card:bin,...`
  (card ids are positions `c0..`, never content).
- "Engine" is the old `psr` generator family/kind in `shared/world-games/puzzleton.ts` (K families in their own files
  next to it): a source of ideas and ranges only. `index.ts` is deleted.
- **Story bank (all story games):** names Mia, Leo, Ana, Sam (French Léa, Léo, Ana, Sam; give each a gender and write
  French sentences that agree: "il"/"elle"); things apples, marbles, stickers, coins, cookies, balloons, shells, cards,
  pencils, stamps, with drawn icons. Templates take numbers and objects from the seeded rng. Text banks of claims,
  contexts and errors are written in both strings files with number slots.

## Keepsakes: one puzzle piece per skill

Each piece carries its skill's little picture.

| Grade | Skill number: picture |
|---|---|
| K | 1 speech bubble, 2 pointing paw, 3 cup, 4 bridge |
| G1 | 1 switch, 2 magnifier, 3 cup with a lid, 4 cube, 5 equals sign, 6 puppet, 7 loop arrow |
| G2 | 1 frog, 2 bag, 3 stepping stone, 4 bar, 5 bracket, 6 cone, 7 numbered list, 8 test tube, 9 stamp |
| G3 | 1 tiles, 2 pipe, 3 two bars, 4 dial, 5 flag, 6 missing piece, 7 eraser, 8 cards, 9 running shoe, 10 purse, 11 grid |
| G4 | 1 scale, 2 divider, 3 slices, 4 lock, 5 arrow label, 6 gavel |
| G5 | 1 rewind, 2 tile pattern, 3 flowchart, 4 red pen, 5 three boxes, 6 receipt, 7 shaded bar, 8 decimal point, 9 calculator |
| G6 | 1 dots, 2 lens, 3 witness, 4 tokens, 5 bug, 6 coach whistle |

---

## K: Clue Corner

K games keep the mechanics of the current world games (`wordbaskets` style files next to the engine), which are already
hands-on. Big targets, pictures only.

### 1. Bigger Smaller Basket · `bigger-smaller-basket`
- **Scene:** two baskets of puzzle pieces, Nouk's and Fox's.
- **Friend:** Nouk asks you to label the two baskets.
- **Play:** tap a word card (picture of a tall pile, small pile, twin piles; spoken on tap), then a basket; both get one.
- **Right / Wrong:** right, baskets click shut. Wrong, pieces line up in two rows, partners joined, extras stick out.
- **Harder / 10:** T1 1-6 in rows | T2 3-8 scattered | T3 4-10, one apart or equal, big pieces in one basket.
- **Build:** baskets; K-PSR-1. Kinds left-more, right-more, equal (word "same" or "equal", other one unused). Answer `more,fewer` / `same,same` (left,right). id = counts+word+sizes.

### 2. Even Up the Pieces · `make-it-fair`
- **Scene:** my pile and Fox's pile of pieces, a spare box.
- **Friend:** Nouk wants it fair.
- **Play:** tap a word card (more, fewer, same), then move pieces: tap a piece to send it to the box or across; + adds one.
- **Right / Wrong:** right, the piles click level. Wrong, pieces pair off and the lonely ones wobble.
- **Harder / 10:** T1 rows of 3-5, box only, off by 1-2 | T2 give across, half 3-6, off 1-2 | T3 scattered big and small, half 4-7, off 1-3.
- **Build:** evenUp; K-PSR-1. Answer `word;mine,theirs`; judge word against the start and both piles equal (T1 = Fox's count). id = mine+theirs+mode.

### 3. Say It with Words · `preschool-quantity-words`
- **Scene:** Fox's keys on a board, a speech bubble, my empty bag.
- **Friend:** Nouk reads the bubble aloud.
- **Play:** + and − keys into the bag until the words are true, then Check.
- **Right / Wrong:** right, the bag jingles. Wrong, keys pair off and the bubble is read again.
- **Harder / 10:** T1 I say it about my bag, friend 2-5 | T2 the friend speaks ("I have more than you" means you need fewer), 3-7, scattered | T3 two friends, more than one and fewer than the other.
- **Build:** sayTray; K-PSR-1. Bag 1-10. Answer: count; any count that makes all bubbles true. id = word+friend counts+speaker.

### 4. How Do You Know? · `preschool-explain-answer`
- **Scene:** Fox says "5!"; a table with the things; three little replay windows.
- **Friend:** Nouk asks "how did Fox know?"
- **Play:** first watch Fox do it (one short animation: counts by touching, lines up in pairs, or looks at a dice pattern), then tap the replay picture showing the same way. Replays can be replayed.
- **Right / Wrong:** right, the replay joins the scrapbook. Wrong, the real action and the chosen one play side by side.
- **Harder / 10:** T1 counted vs looked | T2 counted, matched pairs, dice look | T3 the wrong options include "counted but skipped one" and "counted one twice".
- **Build:** early/explain (replaced); K-PSR-2. n 2-6 | 3-9 | 4-10; method counted, matched (n per side), looked (n ≤ 6); window order shuffled. Answer: method key. id = method+n+thing+layout.

### 5. Show Me How · `show-me-how`
- **Scene:** Fox claims a number; things lie on the rug; Owl listens.
- **Friend:** Nouk asks you to prove Fox right or wrong.
- **Play:** touch each thing once (Owl counts aloud), tap "I counted" on the number, then thumbs up or down for Fox.
- **Right / Wrong:** right, Owl claps. Wrong, the things hop into a row and are counted slowly.
- **Harder / 10:** T1 3-5 in a row, numbers stay | T2 5-8 scattered, only paw marks | T3 6-9 of one kind among 3-4 others.
- **Build:** showHow; K-PSR-2. Claim = n or n±1 (half each, seeded). Answer `yes;5` / `no;5`; wrong if a thing missed, touched twice or other kind (encode `;missed`). id = n+claim+kind+layout.

### 6. Enough for Everyone? · `preschool-enough-for-all`
- **Scene:** a card of children and a card of hats, magnifiers, notebooks or torches.
- **Friend:** Nouk is packing the detective kits.
- **Play:** tap the dial position: pictures of empty hands (short), a tick (just right), spare things (extra). Nothing is handed out.
- **Right / Wrong:** right, the team marches off. Wrong, lines pair children and things, the leftovers glow.
- **Harder / 10:** T1 2-5, off by 0-1 | T2 4-7, off 0-2 | T3 7-10, uneven scatter.
- **Build:** kitCheck; K-PSR-3. Kinds same, short, extra equally. Answer `same` / `short:2` / `extra:1`. id = children+things+object.

### 7. Party Table · `party-table`
- **Scene:** children round a table, a tray of cups.
- **Friend:** Nouk hosts the case-closed party.
- **Play:** tap a cup then a child (one each), then tap "just enough", "some left" or "not enough", with how many from T2.
- **Right / Wrong:** right, everyone drinks. Wrong, a child with no cup waves, or a double cup slides back.
- **Harder / 10:** T1 3-4 in a row, off 0-1 | T2 5-6 round, off 0-2 | T3 7-8, 2-3 already hold a cup.
- **Build:** partyCups; K-PSR-3. Answer `same` / `left:2` / `short:1` (T1 without number); `double`/`unmatched` are wrong. id = n+holding+cups+faces.

### 8. Bridge Builder · `bridge-builder`
- **Scene:** a stream with squares, planks in a tray, stick and block posts, mud and rock spots. A fallen bridge is shown first.
- **Friend:** Nouk must cross.
- **Play:** tap planks to lay them left to right, tap a spot to place a post (tap again to change or remove), then Test (Check).
- **Right / Wrong:** right, Nouk hops across. Wrong, it falls at the exact weak place: too short, join in the air, stick sinking.
- **Harder / 10:** T1 plank too short / join with no post | T2 planks in the other order / wide block | T3 swap the posts / order and post.
- **Build:** bridge; K-PSR-4. Cases and layouts from `bridge.ts` ROUNDS. Answer `3-2/3b` (planks, posts); judge by `fallOf` = none, any valid bridge. id = case+width+tray+spots.

### 9. Not That Way Again · `build-it-again`
- **Scene:** a little block tower that topples in the town square, and three new plans as pictures.
- **Friend:** Nouk says "it fell, let's try another way".
- **Play:** tap the plan that changes what made it fall, watch it being tested, then Check.
- **Right / Wrong:** right, the tower stands. Wrong, the plan is built and topples the same way, the cause circled.
- **Harder / 10:** causes: narrow base, big block on top, off-centre stack, gap under a block, round piece at the bottom. T1 one plan is identical to the failed one and one only changes colour | T2 changes the wrong thing | T3 two causes, the plan must fix both.
- **Build:** early/tryAgain (replaced); K-PSR-4. Stability by a rule: each block's centre lies over the one below, widths never increase, no round base. Answer: plan index `p1`. id = tower+cause+plans.

### 10. Puzzle Try Again · `puzzle-try-again`
- **Scene:** a jigsaw piece and one to four holes; the first try did not fit.
- **Friend:** Nouk holds the last piece.
- **Play:** turn, flip, then tap a hole; misses bounce back and leave a small mark.
- **Right / Wrong:** right, it clicks in. Wrong, the piece outline lies over the hole, the poking squares red with crosses.
- **Harder / 10:** T1 another hole / turn it | T2 turn, then same or another hole (mirror decoys) | T3 flip too, look-alike holes.
- **Build:** wontFit; K-PSR-4. Shapes and cases from `wontfit.ts`. Answer `hole:shapeKey`; judge: shape fits that hole. Repeating a failed way does not cost a try; only Check does. id = case+piece+holes.

---

## G1: Story Street

All numbers stay within 20. Stories are read aloud.

### 11. Plus or Minus Sort · `plus-or-minus-story-sort`
- **Scene:** short story strips with a tiny picture strip each, a "+" chute and a "−" chute.
- **Friend:** Nouk's postbag of stories spilled.
- **Play:** tap a story, tap a chute; 4 stories a round.
- **Right / Wrong:** right, chutes ring. Wrong, the strip acts itself out: things arrive or leave.
- **Harder / 10:** T1 gets more / gives away | T2 joins and leaves in other words (finds, eats, flies off) | T3 includes "had some left" wording that does not name an operation.
- **Build:** story/sortWords (now whole stories, not single words); G1-PSR-1. 24 templates (12 each); numbers 1-9. Answer sorter `c0:plus,...`. id = template ids.

### 12. Sign Lock · `syllabus-g1-choose-addition-or-subtraction`
- **Scene:** a treasure lock with a + / − switch beside a story and its start amount.
- **Friend:** Nouk can't open the story box.
- **Play:** flip the switch, choose the answer on the dial (0-20), Check.
- **Right / Wrong:** right, the lock opens. Wrong, the story acts out beside the child's sum so grow or shrink can be compared.
- **Harder / 10:** T1 within 10 | T2 within 20 | T3 wording with "more" that needs − ("Mia has 9. 3 are new. How many are old?").
- **Build:** story/chooseOp; G1-PSR-1. a, b 1-9 (T2-T3 to 19, total ≤ 20). Answer `+;12`. id = template+a+b.

### 13. Act It Out Stories · `act-it-out-stories`
- **Scene:** a little stage (pond, shelf, bus) with tokens in the wings.
- **Friend:** Nouk is the director.
- **Play:** as the story is read line by line, tap tokens on or off stage; then type how many are there (or how many more).
- **Right / Wrong:** right, the curtain bows. Wrong, the story replays with correct moves, counted.
- **Harder / 10:** T1 join, separate | T2 part-whole (two colours) | T3 compare (two rows).
- **Build:** story/join, separate, partWhole, compare; G1-PSR-2. Totals ≤ 10 | ≤ 15 | ≤ 20. Answer: number. id = type+a+b+scene.

### 14. Story Detective · `story-type-detective`
- **Scene:** a case file with a story in big words and four badges: joining (two arrows in), leaving (arrow out), two parts (split circle), comparing (two rows).
- **Friend:** Nouk stamps case files.
- **Play:** tap the phrase that tells what happens, tap a badge.
- **Right / Wrong:** right, the file is stamped. Wrong, the story acts out and the badge's picture is laid over it.
- **Harder / 10:** T1 join, leave | T2 all four | T3 wording that fools keywords ("altogether she had 9 after giving 3" style).
- **Build:** story/sentence (replaced); G1-PSR-2. Story split into 3 phrases, one marked as the clue. Answer `phrase;type` (`2;compare`). id = template+numbers.

### 15. Hidden Number Stories · `hidden-number-stories`
- **Scene:** before and after pictures; a cup hides the start or the change.
- **Friend:** Nouk peeked and forgot.
- **Play:** + and − tokens into the cup, then Check (the machine only plays on Check).
- **Right / Wrong:** right, the after picture matches and the cup lifts. Wrong, the played result sits next to the real after picture.
- **Harder / 10:** T1 hidden change, join | T2 hidden start | T3 hidden start or change, leaving stories.
- **Build:** story/unknownStart and unknownChange; G1-PSR-3. a, b 1-9, total ≤ 10 | ≤ 15 | ≤ 20. Answer: number. id = which+join+a+b.

### 16. Missing Part · `syllabus-g1-unknown-start-change-or-result`
- **Scene:** a three-box film strip: start, change (with + or −), result; one box covered.
- **Friend:** Nouk's film lost a frame.
- **Play:** type the missing number on the pad.
- **Right / Wrong:** right, the film rolls. Wrong, it rolls with the typed number and the last frame disagrees.
- **Harder / 10:** T1 result covered | T2 change | T3 start; minus changes.
- **Build:** story/unknownChange; G1-PSR-3. Totals ≤ 10 | ≤ 15 | ≤ 20. Answer: number. id = box+sign+a+b.

### 17. Cube Bar Story · `cube-bar-story`
- **Scene:** a tray of snap cubes under a short story.
- **Friend:** Nouk draws what happened with cubes.
- **Play:** + adds a cube to the bar, a second colour (with dot or square mark) for joiners; tap a cube to cross it out for leavers.
- **Right / Wrong:** right, the bar becomes a picture in the case book. Wrong, cubes and story things pair up one by one.
- **Harder / 10:** T1 join | T2 leave | T3 join then count, or compare two bars.
- **Build:** story/represent; G1-PSR-4. a 2-8, b 1-5, total ≤ 10 (T3 ≤ 15). Answer `solid;second;crossed`. id = type+a+b+thing.

### 18. Which Story Fits? · `story-to-sentence-match`
- **Scene:** a number sentence card; three small stages each playing a story.
- **Friend:** Nouk has three suspects for one sum.
- **Play:** watch (tap to replay), tap the one that matches.
- **Right / Wrong:** right, curtain falls on the match. Wrong, the chosen story builds its own sentence under the card.
- **Harder / 10:** T1 + or − | T2 decoys with the same numbers and other sign | T3 decoys with the result in the wrong place.
- **Build:** story/sentence; G1-PSR-5. a 3-12, b 1-9. Answer: stage number `2`. id = sentence+scenes.

### 19. Sentence Printer · `syllabus-g1-represents-problem-as-number-sentence`
- **Scene:** an animated scene (frogs jump in, balloons float off) and an empty printer strip ☐ ○ ☐ = ☐.
- **Friend:** Nouk's printer needs filling.
- **Play:** tap a box, tap a number or sign tile; the matching things light up.
- **Right / Wrong:** right, the printer prints a ticket. Wrong, each filled part lights its objects and the mismatch blinks with a cross.
- **Harder / 10:** T1 addition | T2 subtraction | T3 missing part in the middle (6 + ☐ = 9).
- **Build:** story/sentence; G1-PSR-5. Totals ≤ 20; tiles = 3 story numbers + 2 decoys, signs + −. Answer `6+3=9`; accept swapped addends and `9=6+3`. id = sign+a+b+scene.

### 20. Explain It to the Puppet · `explain-it-to-the-puppet`
- **Scene:** a solved picture and a puppet with a question mark; picture word chips.
- **Friend:** Nouk works the puppet.
- **Play:** build "I counted on / counted back / took away / put together | from N | N more" from chips (icons and audio).
- **Right / Wrong:** right, the puppet copies the method and gets it. Wrong, the puppet does exactly what was said and lands elsewhere.
- **Harder / 10:** T1 put together / take away | T2 count on, count back | T3 make ten.
- **Build:** check/explain (replaced); G1-PSR-6. a 3-12, b 1-6, total ≤ 18. Answer `verb;from;by`; accept every true route (count on from either addend). id = a+b+op.

### 21. Tell How You Know · `tell-how-you-know`
- **Scene:** a speaker character and three short replays on number tracks or counters.
- **Friend:** Nouk heard an explanation through the wall.
- **Play:** play the explanation (and reread), watch the replays, tap the one that matches.
- **Right / Wrong:** right, the track lights. Wrong, the chosen replay is narrated so the difference is heard.
- **Harder / 10:** T1 count on vs count all | T2 count on from first vs from bigger | T3 make ten vs double plus one.
- **Build:** check/explain (replaced); G1-PSR-6. a, b 2-9. All three replays give the same total, only the method differs. Answer: replay `2`. id = method+a+b.

### 22. Spot the Wrong Answer · `spot-the-wrong-answer`
- **Scene:** four sums on a shelf, each with a jar of counters that can be opened.
- **Friend:** Nouk says one label lies.
- **Play:** tap a jar to lay its counters out (optional), then tap the wrong sum.
- **Right / Wrong:** right, the label is rewritten. Wrong, the chosen sum is checked by adding back and gets a tick.
- **Harder / 10:** T1 within 10, off by 1 | T2 within 20, + and − | T3 wrong by 10 or a swapped sign.
- **Build:** check/spotWrong; G1-PSR-7. Four different sums, one wrong (seeded position), results 0-20. Answer: the sum text `7+5=13`. id = four sums.

### 23. Add-Back Machine · `syllabus-g1-checks-an-answer-another-way`
- **Scene:** a machine with two slots; a subtraction with a claimed answer.
- **Friend:** Nouk wants every answer double-checked.
- **Play:** choose which two numbers go in and the sign, type what comes out, then stamp "right" or "not right".
- **Right / Wrong:** right, the machine hums the start number. Wrong, counters show the add-back.
- **Harder / 10:** T1 within 10 | T2 within 20 | T3 addition checked by subtracting; half of the claims wrong.
- **Build:** check/inverse; G1-PSR-7. a 6-18, b 2-9, claim = true or ±1, ±2. Answer `x+y;total;yes|no`; either order of addends. id = a+b+claim.

---

## G2: Bar Model Boulevard

Numbers within 100. Bar ends and dividers move in whole units.

### 24. Frog Hop · `choose-the-operation`
- **Scene:** a number line over a pond, a frog on the start number, a story card.
- **Friend:** Nouk's frog follows the story.
- **Play:** hop buttons +1, +10, −1, −10; Check where it lands.
- **Right / Wrong:** right, the frog splashes on a lily pad. Wrong, the story replays beside the hops and shows the direction.
- **Harder / 10:** T1 within 20 | T2 within 50 | T3 within 100, unknown change.
- **Build:** story/chooseOp; G2-PSR-1. a 5-60, b 2-30, within tier limit. Answer: landing number. id = template+a+b.

### 25. Story Ticket · `story-to-number-sentence`
- **Scene:** a story with three numbers, one not needed; a ticket ☐ ○ ☐.
- **Friend:** Nouk prints only what matters.
- **Play:** tap numbers in the text into the slots, pick + or −, type the result.
- **Right / Wrong:** right, the ticket is punched. Wrong, the unused or wrongly used number is shown on its own picture.
- **Harder / 10:** T1 extra number is clearly off-topic (age) | T2 about the same kind of thing (other colour last week) | T3 extra is between the two needed.
- **Build:** story/sentence; G2-PSR-1. a 12-60, b 3-30, extra 2-40 different. Answer `34+12;46`; + either order. id = template+a+b+extra.

### 26. Missing Question · `syllabus-g2-solves-one-step-word-problem`
- **Scene:** a story with a torn-off last line, three question slips.
- **Friend:** Nouk's page is torn.
- **Play:** tap the question these numbers can answer, then solve on the pad.
- **Right / Wrong:** right, the page is mended. Wrong, each slip shows which facts it would need.
- **Harder / 10:** T1 join, separate | T2 compare | T3 equal groups and sharing.
- **Build:** story/mixed; G2-PSR-1 (reused by G1-PSR-2, G2-PSR-2). One answerable slip, two needing unstated facts (price, age, time). Answer `slip;value`. id = type+numbers+slips.

### 27. Fill the Bags · `equal-groups-stories`
- **Scene:** empty bags on a counter, a basket of things.
- **Friend:** Nouk packs party bags.
- **Play:** + and − put items in each bag (or add bags), then type the total.
- **Right / Wrong:** right, bags tie up. Wrong, bags empty into rows of equal length.
- **Harder / 10:** T1 2-4 bags of 2-5 | T2 to 5×6 | T3 sharing: "24 into 4 bags", or unknown bag count.
- **Build:** story/groups and share; G2-PSR-2. k 2-6, n 2-9. Answer `k;n;total` built; judge k groups of n and total. id = type+k+n.

### 28. Which Story Is It? · `times-or-divide-pick`
- **Scene:** a picture of items in equal groups; two story cards, one × and one ÷.
- **Friend:** Nouk found a photo and two reports.
- **Play:** tap the report that the photo could tell, then type its answer.
- **Right / Wrong:** right, the photo is filed. Wrong, the chosen story is drawn and compared with the photo.
- **Harder / 10:** T1 groups vs share | T2 decoy uses numbers swapped | T3 division asking the number of groups.
- **Build:** story/share; G2-PSR-2. k 2-6, n 2-9. Each report is read with a picture-independent question; only one matches counts and unknown. Answer `card;value`. id = k+n+cards.

### 29. Stepping Stones · `step-by-step-split`
- **Scene:** two stones across a brook, a two-part story.
- **Friend:** Nouk won't jump without the middle number.
- **Play:** place each story part on stone 1 or 2, type the middle number, then the end.
- **Right / Wrong:** right, Nouk crosses. Wrong, the stone with the slip wobbles.
- **Harder / 10:** T1 within 20 | T2 within 50 | T3 within 100, the parts told out of order ("before that...").
- **Build:** story/twoStep; G2-PSR-3. a 5-60, b 2-20, c 1..a+b−1, all ≤ 100. Answer `middle;end`. id = a+b+c+template.

### 30. Above or Below? · `syllabus-g2-solves-two-step-addition-subtraction-problems`
- **Scene:** a start jar with a chalk line and two story events.
- **Friend:** Nouk bets a biscuit, you decide first.
- **Play:** tap "ends above start" (▲), "same" (●) or "below" (▼), then type both steps.
- **Right / Wrong:** right, the jar fills to the line shown. Wrong, the two events move the level one at a time.
- **Harder / 10:** T1 one obvious direction | T2 opposite changes close in size | T3 "same" cases and within 100.
- **Build:** story/twoStep; G2-PSR-3. a 10-60, b, c 2-30. Answer `dir;mid;end`; dir judged with the end. id = a+b+c.

### 31. Shop Purse · `two-step-shop-story`
- **Scene:** a purse with coins of 1, 2, 5, 10, 20 (toy money, shown in $), the shopkeeper's two lines.
- **Friend:** Nouk minds the shop.
- **Play:** tap coins into or out of the purse after each line; Check the final purse.
- **Right / Wrong:** right, the till rings. Wrong, the purse replays line by line.
- **Harder / 10:** T1 within 20 | T2 within 50 | T3 within 100, a line with "earned, then spent twice as ... " is not used: keep two changes.
- **Build:** story/twoStep; G2-PSR-3. start 10-60, +2-30, −1..sum−1. Purse total is not written. Answer: total `37`; any coins. id = a+b+c.

### 32. Bar Snapper · `bar-model-builder`
- **Scene:** equal unit blocks and an empty bar with one labelled piece.
- **Friend:** Nouk builds with blocks.
- **Play:** + and − snap units to the bar, then type the unit value or the whole.
- **Right / Wrong:** right, the blocks lock. Wrong, the known amount spreads over its units and the leftover shows.
- **Harder / 10:** T1 find whole from units | T2 find unit from known part | T3 find unit from whole, then another part.
- **Build:** story/barModel; G2-PSR-4 (reused G4-PSR-2, 3). units 2-6 (T3 8), unit value 2-10. Answer `units;value`. id = mode+units+value.

### 33. Draw the Bars · `syllabus-g2-uses-part-whole-and-comparison-bar-models`
- **Scene:** squared paper with a story and one or two empty bars.
- **Friend:** Nouk asks for a drawing, not a sum.
- **Play:** stretch each bar end with − / + (±1, ±10), tap which part is unknown, type it.
- **Right / Wrong:** right, the drawing is pinned up. Wrong, a measuring tape shows each bar's length against the story.
- **Harder / 10:** T1 part-whole within 20 | T2 comparison | T3 within 100.
- **Build:** story/barModel; G2-PSR-4 (reused G2-PSR-5). a, b 3-45. Lengths are not written while stretching; grid squares are countable in T1 only, tens marks after. Answer `len1;len2;unknown`; tolerance none (step snap). id = type+a+b.

### 34. Bar Line-up · `which-bar-fits`
- **Scene:** a story and three labelled bar pictures on an identity-parade wall.
- **Friend:** Nouk asks which one did it.
- **Play:** tap the bar that fits, then tap where the "?" goes on a blank copy.
- **Right / Wrong:** right, the suspect is confirmed. Wrong, story numbers drop into the chosen bar and visibly clash.
- **Harder / 10:** T1 part-whole | T2 comparison | T3 decoys that put the right numbers in wrong places.
- **Build:** story/barModel; G2-PSR-4. a, b 4-45. Answer `bar;slot`. id = type+a+b+order.

### 35. Longer Bar · `compare-bars-story`
- **Scene:** a fixed ribbon bar and a second stretchable one below.
- **Friend:** Nouk compares two footprints.
- **Play:** stretch with − / + until it is "k more" (or fewer), then type its value.
- **Right / Wrong:** right, footprints match. Wrong, the gap is counted out against k.
- **Harder / 10:** T1 more, within 20 | T2 fewer | T3 "Mia has k fewer than Sam" told from the other side.
- **Build:** story/compare; G2-PSR-5. base 5-60, k 2-20. Answer: value. Number hidden while stretching. id = base+k+dir+wording.

### 36. Gap Bracket · `difference-bracket`
- **Scene:** two stacked bars with numbers.
- **Friend:** Nouk brackets the clue.
- **Play:** set the left and right ends of a bracket with − / +, then type what it measures.
- **Right / Wrong:** right, the bracket clamps. Wrong, the bars slide over each other and the sticking-out part flashes.
- **Harder / 10:** T1 within 20 | T2 within 50 | T3 within 100, three bars, a named pair.
- **Build:** story/compare; G2-PSR-5. big 8-90, small 3..big−2. Answer `from;to;diff`. id = bars+pair.

### 37. Scoop Shelf · `ice-cream-scoop-combos`
- **Scene:** cones (bases) and flavour tubs (tops), an empty display shelf.
- **Friend:** Nouk wants one of every kind on show.
- **Play:** tap a cone, tap a flavour, add to shelf; tap a shelf item to remove it; Check when complete.
- **Right / Wrong:** right, the shelf sparkles. Wrong, duplicates hop out and a gap stays (the missing one not named until try 3).
- **Harder / 10:** T1 2×2 | T2 2×3, 3×3 | T3 3×4, or "two different flavours, order does not matter" from 4 flavours.
- **Build:** combo/count; G2-PSR-6. Sizes above, 5 cone styles × 6 flavours chosen per round. Answer: sorted pairs `a1,a2,b1,b2`; duplicates fail. id = chosen sets.

### 38. Outfit Maker · `outfit-maker`
- **Scene:** a puppet, hats, tops and scarves on pegs.
- **Friend:** Nouk goes undercover in a new outfit each time.
- **Play:** first guess the number (pad), then dress and save outfits to the rail, then Check.
- **Right / Wrong:** right, the rail matches. Wrong, the rail sorts itself by top and shows the empty hooks.
- **Harder / 10:** T1 2×2 | T2 2×3, 3×3 | T3 2×2×2.
- **Build:** combo/list; G2-PSR-6. Judge the saved set only (the guess is not scored). Answer: sorted outfit codes. id = items+sizes.

### 39. Branch Lines · `syllabus-g2-finds-all-combinations-in-small-problems`
- **Scene:** tops on the left, bottoms on the right, pegs and string.
- **Friend:** Nouk links suspects to places.
- **Play:** tap a left item then a right item to tie a string (tap again to cut), type the count.
- **Right / Wrong:** right, strings glow. Wrong, one left item at a time shows its strings.
- **Harder / 10:** T1 2×2 | T2 2×3, 3×2, 3×3 | T3 3×4 and "4×3".
- **Build:** combo/count; G2-PSR-6. Six item families (clothes, pets/toys, drinks/snacks, flags, keys/doors, hats/coats). Answer `links;count` (links sorted). id = family+sizes+items.

### 40. List It in Order · `list-it-in-order`
- **Scene:** numbered slots in a notebook, pairs on loose tags.
- **Friend:** Nouk's rule: finish one first item before starting the next.
- **Play:** tap a tag, tap a slot.
- **Right / Wrong:** right, the list zips. Wrong, the colour-and-shape run of first items breaks visibly.
- **Harder / 10:** T1 2×2 | T2 2×3 | T3 3×3.
- **Build:** combo/list; G2-PSR-7. First items given in a stated order shown as icons above the list; any order of seconds inside a block, as long as each block is complete and blocks follow the stated order. Answer: list `a1,a2,b2,b1`. id = items+stated order.

### 41. Missing Combo Finder · `missing-combo-finder`
- **Scene:** an ordered list with 1-3 blank cards.
- **Friend:** Nouk's list has holes.
- **Play:** tap a blank, tap the two parts from the parts tray.
- **Right / Wrong:** right, the holes close. Wrong, a duplicate is paired with its twin, a gap stays.
- **Harder / 10:** T1 2×3, one missing | T2 3×3, two | T3 3×4, three, list not in order.
- **Build:** combo/missing; G2-PSR-7. Answer: sorted added pairs. id = sets+missing.

### 42. Odd Pairs Test Lab · `syllabus-g2-notices-and-tests-general-statements`
- **Scene:** cube towers, a sliding tray, a claim sign with a picture ("odd + odd is even").
- **Friend:** Nouk wants to see it five times.
- **Play:** build two odd (or as the claim says) towers with + / −, slide them together, mark "partners for all" or "one alone"; after 3 pairs stamp "worked every time" or "broke".
- **Right / Wrong:** right, the stamp. Wrong, the unpaired cube is circled.
- **Harder / 10:** T1 even+even, odd+odd | T2 even+odd claimed even (breaks) | T3 claims about ±2, doubles. Stamp says "worked in my tests", never "always".
- **Build:** claim/ast (replaced); G2-PSR-8. 12 parity claims (even+even, odd+odd, even+odd, double, odd+1, even+2, each claimed even or odd); cubes 1-12. Three pairs, not five (keeps it short). Answer `a+b,c+d,e+f;yes|no`; the three pairs must differ and satisfy the condition. id = claim+claimed parity.

### 43. Rule Boxes · `always-sometimes-never-sort`
- **Scene:** rule cards with a picture, three boxes: always (● full), sometimes (◐), never (○ empty).
- **Friend:** Nouk files rumours.
- **Play:** tap a card to flip two examples (optional), tap a box; 4 cards a round.
- **Right / Wrong:** right, boxes lock. Wrong, the card shows an example that fits and one that breaks.
- **Harder / 10:** T1 parity of sums | T2 bigger/smaller, ends in 0 or 5 | T3 shapes and tens ("a two-digit number plus 10 has two digits": sometimes).
- **Build:** claim/astSort; G2-PSR-8. Bank of 30 G2 claims (no primes, no squares, no negatives), balanced. Answer sorter. id = sorted card keys.

### 44. Rule Breaker Machine · `find-a-counter-example`
- **Scene:** a test machine with a lamp, a claim on top, a number dial.
- **Friend:** Nouk doubts the sign.
- **Play:** set a number, press Test (lamp shows obeys ✓ or breaks ✗ for that number), then "hand in" the breaker and Check.
- **Right / Wrong:** right, the sign falls. Wrong, the handed number is shown obeying the rule.
- **Harder / 10:** T1 "every number under 10 is under 8" style | T2 parity and ends-in rules | T3 two-condition claims ("every even number over 4 ends in 6 or 8"), few breakers.
- **Build:** claim/counter; G2-PSR-8. 24 rule shapes with a parameter, numbers 0-50, at least one breaker. Answer: the number; any breaker accepted. id = rule+parameter.

### 45. Two-Way Checker · `answer-checker-two-ways`
- **Scene:** a claimed sum, an estimate slider pair, an add-back arm, two stamps.
- **Friend:** Nouk checks everything twice.
- **Play:** round both numbers to the nearest ten on sliders, choose the inverse calculation and type it, stamp "right" or "wrong".
- **Right / Wrong:** right, both lamps agree. Wrong, the failed check is redone with base-ten blocks.
- **Harder / 10:** T1 + within 50 | T2 − | T3 within 100, errors of 1 or 10 (estimate alone misses an error of 1).
- **Build:** check/reasonable; G2-PSR-9. a 23-68, b 12-31, no ones digit 5 (rounding rule), claim true or ±1, ±10. Answer `r1;r2;inverseResult;yes|no`. id = a+b+op+claim.

---

## G3: Evidence Avenue

### 46. Card Order · `syllabus-g3-solves-two-step-word-problem`
- **Scene:** a story pinned to the board, three calculation cards (one does not belong).
- **Friend:** Nouk's notes fell out of order.
- **Play:** tap two cards into slots 1 and 2, type the answer.
- **Right / Wrong:** right, string links the steps. Wrong, the slot shows what that card computes in story words.
- **Harder / 10:** T1 + then − | T2 × then + or − | T3 − or + then ÷.
- **Build:** story/twoStep; G3-PSR-1. products to 10×10, totals ≤ 200, divisions exact. Cards use `?` for results. Answer `c1,c2;value`; accept either order when truly commutative. id = template+numbers.

### 47. Equation Tiles · `two-step-story-equation`
- **Scene:** number and sign tiles, a strip ending "= ☐".
- **Friend:** Nouk writes the case as one line.
- **Play:** tap tiles into the strip, then type the value.
- **Right / Wrong:** right, the line is inked. Wrong, the typed line is worked out step by step beside the story.
- **Harder / 10:** T1 a + b − c | T2 a − b × c | T3 (a − b) ÷ c with bracket tiles.
- **Build:** story/sentence; G3-PSR-1. a 20-90, b 2-9, c 2-9, non-negative, exact. Judge by parsing the expression: uses exactly the story numbers and equals the story value with the right structure (accept commuted forms). Answer `28-3x6;10`. id = template+numbers.

### 48. Operation Pipeline · `which-operation-sorter`
- **Scene:** a pipe with two machine sockets and operation chips.
- **Friend:** Nouk's pipe must deliver the answer.
- **Play:** place two chips (+ − × ÷) with their numbers, tap the reason card for step 1.
- **Right / Wrong:** right, the marble rolls out. Wrong, it stops at the socket whose step does not match the story.
- **Harder / 10:** T1 ×then+ | T2 ÷ then − | T3 the order of the story text is not the order of work.
- **Build:** story/sortWords (replaced); G3-PSR-2. Reasons: "equal groups", "put together", "take away", "share out", "compare". Answer `x6,+4;reason`. id = template+numbers.

### 49. Bar Plan Picker · `bar-model-match`
- **Scene:** a story and three blank bar templates (two stacked, one split, one with bracket).
- **Friend:** Nouk needs the right blueprint.
- **Play:** tap a template, tap a slot then a story number or "?".
- **Right / Wrong:** right, the plan is pinned. Wrong, the numbers grow the bars to scale and the mismatch shows.
- **Harder / 10:** T1 part-whole | T2 comparison difference | T3 "times as many".
- **Build:** story/barModel; G3-PSR-3 (reused G4-PSR-3). numbers 4-200; k 2-6. Answer `template;s1,s2,s3`; equal parts interchangeable. id = type+numbers.

### 50. Bar Fixer · `syllabus-g3-draws-bar-model-to-represent-problem`
- **Scene:** a comparison drawing where one bar is wrong.
- **Friend:** Nouk's sketch artist was careless.
- **Play:** tap the wrong bar, fix its end with − / + (±1, ±5), then type the difference.
- **Right / Wrong:** right, the sketch is signed. Wrong, unit ticks appear along both bars.
- **Harder / 10:** T1 bars to 20, clearly off | T2 to 60 | T3 to 100, the given is the difference, not the second bar.
- **Build:** story/barModel; G3-PSR-3. a 8-90, gap 3-30. No number on the moving end. Answer `bar;len;diff`. id = a+gap+wrong.

### 51. Stretch-o-Matic · `g3-bar-model-comparison-times-as-many`
- **Scene:** a short bar and a long bar, a copier dial.
- **Friend:** Nouk's copier lays the short bar end to end.
- **Play:** dial 1-10 copies (copies appear, each marked with the short value, no total), then type the asked value.
- **Right / Wrong:** right, the copies fit and click. Wrong, the overhang or gap flashes.
- **Harder / 10:** T1 find the long bar | T2 find "how many times" | T3 find the short bar from the long one.
- **Build:** story/timesAs; G3-PSR-4. k 2-6 (T3 9), n 2-12. Answer `k;value`. id = ask+k+n.

### 52. Bracket the Sum · `sensible-or-silly`
- **Scene:** a sum with a covered answer on a number line with flags.
- **Friend:** Nouk bets the answer is between two flags.
- **Play:** set the low and high flag on tens with − / +.
- **Right / Wrong:** right, the cover lifts and the answer sits between. Wrong, each number's lower and upper ten are shown.
- **Harder / 10:** T1 2-digit + | T2 3-digit (hundreds flags) | T3 subtraction: low = down(a) − up(b), high = up(a) − down(b).
- **Build:** check/sense; G3-PSR-5. a 21-89 (T2 120-880), b smaller, no multiples of 10. Required flags are exactly the rounded-down and rounded-up results. Answer `low;high`. id = op+a+b.

### 53. Landing Zone · `syllabus-g3-judges-whether-an-answer-makes-sense`
- **Scene:** a number line and three parachutes carrying claimed answers.
- **Friend:** Nouk catches only answers that make sense.
- **Play:** place two flags for the zone, then tap the parachute to catch.
- **Right / Wrong:** right, it lands on the mat. Wrong, the estimate is drawn as two jumps.
- **Harder / 10:** T1 addition | T2 subtraction | T3 story with a silly size (a door 20 m tall) and × by one digit.
- **Build:** check/sense; G3-PSR-5. operands 21-98 (× 2-9); distractors off by ≥ 30. Judge: chosen is the true value and zone contains it and is no wider than 30 (×: 100). Answer `low;high;value`. id = op+a+b+options.

### 54. Fact Piece · `missing-piece-problems`
- **Scene:** a story with a hole shaped like a puzzle piece, a tray of four fact pieces.
- **Friend:** Nouk can't answer yet.
- **Play:** tap the piece that makes the question answerable, then answer.
- **Right / Wrong:** right, the piece clicks. Wrong, the question is shown still unanswerable with that fact.
- **Harder / 10:** T1 one-step | T2 two-step | T3 a tempting related fact (the bag's colour, the price of another item).
- **Build:** check/missingInfo; G3-PSR-6. 18 contexts (bags, tickets, pages, laps, rows, boxes...), numbers 2-12. Answer `piece;value`. id = context+numbers.

### 55. Three Chutes · `syllabus-g3-spots-missing-or-unneeded-information`
- **Scene:** story cards on a belt, chutes "just right" (✓), "something missing" (?), "too much" (✂).
- **Friend:** Nouk sorts case files.
- **Play:** tap a card, tap a chute; 3 cards a round.
- **Right / Wrong:** right, chutes whoosh. Wrong, facts light in turn: used, unused, or an empty slot.
- **Harder / 10:** T1 obvious | T2 extra number of the same unit | T3 missing fact hidden among extras.
- **Build:** check/missingInfo; G3-PSR-6 (reused G3-PSR-7). 24 templates × 3 variants; numbers 2-40; a card both missing and too much counts as "missing" only in T3 and is avoided. Answer sorter. id = template variants.

### 56. Rub Out the Extras · `extra-facts-eraser`
- **Scene:** a story as fact strips on a blackboard with an eraser.
- **Friend:** Nouk's board is too full.
- **Play:** tap strips to rub out (tap again to bring back), Check; the lamp lights only then; finally answer.
- **Right / Wrong:** right, only the needed facts remain. Wrong, a needed strip flies back or an extra one blinks.
- **Harder / 10:** T1 1 extra | T2 2 extras | T3 3 extras, two-step question.
- **Build:** check/surplusInfo; G3-PSR-7. 16 contexts, 3-6 strips. Answer `keptStrips;value`. id = context+numbers+extras.

### 57. Method Mix-Up · `syllabus-g3-explains-a-method-and-compares-methods`
- **Scene:** step cards of a worked multiplication, shuffled, with array pictures.
- **Friend:** Nouk's witness told it out of order.
- **Play:** tap cards into order; tap the sentence saying why the first step is allowed.
- **Right / Wrong:** right, the array splits and rejoins in order. Wrong, the first card that uses a number not yet found lights up.
- **Harder / 10:** T1 split tens and ones (24 × 3) | T2 doubling (6 × 14) | T3 compensate (29 × 4 = 30 × 4 − 4).
- **Build:** check/explain; G3-PSR-8 (reused G3-PSR-9). a 12-49, b 2-6. Accept any order that respects dependencies. Answer `steps;why`. id = method+a+b.

### 58. Method Race · `two-ways-compare`
- **Scene:** two runners, each with a trail of hops on a number line.
- **Friend:** Nouk times neither: count the hops.
- **Play:** type each runner's answer at the finish, tap the method with fewer hops (or "same"), tap a reason.
- **Right / Wrong:** right, the shorter route is flagged. Wrong, the hops are numbered one by one.
- **Harder / 10:** T1 tens then ones vs ones | T2 jump to 100 then back one (99 + 36) | T3 subtraction, count up vs take away.
- **Build:** check/explain (replaced); G3-PSR-9. a from 19-99 near or far from tens, b 12-48. Judged "fewer hops", not "better". Answer `sum;who;reason`. id = a+b+methods.

### 59. Organised Pairs · `syllabus-g3-uses-organised-lists-to-find-all-solutions`
- **Scene:** a two-column ledger "first + second = total".
- **Friend:** Nouk lists every way the loot was split.
- **Play:** tap a row, set the first number with − / +, the partner is typed; add rows; Check.
- **Right / Wrong:** right, a neat staircase appears. Wrong, rows sort by first number and the gap or double shows.
- **Harder / 10:** T1 totals 5-10 | T2 11-15 with "first not bigger" | T3 three-item form: coins 1 and 2 (or 5) making N.
- **Build:** combo/list; G3-PSR-10 (primary; reused G2-PSR-7, G3-PSR-11). T1-T2 pairs from 0, first ≤ second; T3 count pairs. Answer: sorted `0+10,1+9,...`; order of rows free. id = form+total.

### 60. Dress-Up Grid · `all-the-outfits-table`
- **Scene:** a grid with tops down the side, skirts or trousers along the top, a deck of outfit cards.
- **Friend:** Nouk files disguises.
- **Play:** tap the top card, tap its cell; some cells pre-filled; then type how many outfits.
- **Right / Wrong:** right, the wardrobe closes. Wrong, the row and column of the wrong card light.
- **Harder / 10:** T1 2×3 | T2 3×4 | T3 4×5, only some cards dealt, the rest counted.
- **Build:** combo/count; G3-PSR-11. Item sets as in 39. Answer `cells;total`. id = sizes+items.

---

## G4: Counterexample Court

### 61. Balance the Packs · `convert-then-solve`
- **Scene:** a balance scale: target weight in kg on one pan, a fixed weight and packs in grams on the other.
- **Friend:** Nouk must ship the evidence.
- **Play:** + / − packs (the needle is locked until Check), then type the total in grams.
- **Right / Wrong:** right, the pans level. Wrong, the needle shows over or under, packs grouped into kilograms.
- **Harder / 10:** T1 500 g packs | T2 250 g, 200 g | T3 L and mL, or m and cm.
- **Build:** story/convertSolve; G4-PSR-1. pack 100,200,250,500; fixed 0.5-2.5 in halves; count 2-8. Answer `packs;grams`. id = unit+pack+fixed+count.

### 62. Name the Middle · `two-step-story-chain`
- **Scene:** stepping stones of calculations with blank result bubbles.
- **Friend:** Nouk asks "what is that number?"
- **Play:** type each result, tap its label chip (e.g. "apples in all", "apples left", "bags") and unit.
- **Right / Wrong:** right, stones firm up. Wrong, the bubble with the wrong label sinks.
- **Harder / 10:** T1 two steps | T2 three | T3 mixed units (min and h).
- **Build:** story/twoStep; G4-PSR-1. × 2-9, values to 500. Answer `v1:l1;v2:l2;v3:l3`. id = context+numbers.

### 63. Units First · `syllabus-g4-solves-multi-step-mixed-operations-units`
- **Scene:** ribbons, jugs or parcels and a converter dial.
- **Friend:** Nouk's clues are in different units.
- **Play:** turn the dial to one unit, type each converted amount, choose two operations, type the result.
- **Right / Wrong:** right, parcel sealed. Wrong, everything is redrawn on one ruler.
- **Harder / 10:** T1 m and cm | T2 kg and g, h and min | T3 decimal inputs (1.5 L) and a division.
- **Build:** story/convertSolve; G4-PSR-1 (reused G3-PSR-2). cm lengths, pieces 20,25,50; totals exact. Answer `converted;result` in base unit. id = context+numbers.

### 64. Share the Pieces · `syllabus-g4-uses-bar-models-for-multiplicative-comparison-and-fractions`
- **Scene:** a long bar of pieces and two name tags.
- **Friend:** Nouk divides the reward: one gets k times as much.
- **Play:** choose the number of equal blocks with − / +, assign blocks to each, type both amounts.
- **Right / Wrong:** right, two tidy stacks. Wrong, the stacks are compared by laying the small one end to end.
- **Harder / 10:** T1 k 2-3 | T2 k 4-6 | T3 "has N more, which is k times" (difference given).
- **Build:** story/timesAs; G4-PSR-2 (reused G3-PSR-4). unit 3-30, total = unit×(k+1) ≤ 200. Answer `blocks;small;big`. id = mode+k+unit.

### 65. Whole from Part · `fraction-bar-story`
- **Scene:** a bar in d parts, k lit with their total written.
- **Friend:** Nouk found only part of the map.
- **Play:** type one part's value, then fill the other parts and type the whole.
- **Right / Wrong:** right, the map completes. Wrong, the known total splits into the lit parts.
- **Harder / 10:** T1 unit fraction | T2 k of d | T3 ask the unlit amount.
- **Build:** story/fractionBar; G4-PSR-3. d 3-8, unit 2-12, k 2..d−1 (T1 k=1). Answer `unit;whole` (T3 `unit;rest`). id = d+k+unit+ask.

### 66. Coin Locks · `all-the-outfits-lister`
- **Scene:** a wall of locks showing totals; coins 1, 2, 5, 10 (two of the same allowed).
- **Friend:** Nouk's locks take exactly two coins.
- **Play:** tap a lock, tap two coins; or mark it "no pair" (✗); 5 locks a round.
- **Right / Wrong:** right, locks spring. Wrong, that lock shows the near totals each coin can reach.
- **Harder / 10:** T1 coins 1,2,5 | T2 1,2,5,10 | T3 coins 1,3,4,10, or three coins.
- **Build:** combo/list; G4-PSR-4. Totals from the coin set's sums plus 1-2 impossible per round. Answer `3:1+2,8:none,...`; any pair with the right sum. id = coins+locks.

### 67. Partner Tally · `missing-solution-hunt`
- **Scene:** coins or suspects in a ring, each with a number of partners met so far, a list of pairs found.
- **Friend:** Nouk: everyone must meet everyone once.
- **Play:** tap two items to add a missing pair; Check when no one is missing.
- **Right / Wrong:** right, the ring completes. Wrong, the item with fewer partners blinks.
- **Harder / 10:** T1 4 items, 2 missing | T2 5 items, 3 missing | T3 6 items, 4 missing, list unordered.
- **Build:** combo/missing; G4-PSR-4. Partner counts shown are of the start list only. Answer: sorted added pairs `AC,BD`. id = items+missing.

### 68. Every Arrangement · `syllabus-g4-works-systematically-all-solutions`
- **Scene:** a purse and a tray of pairs; a sorting rail.
- **Friend:** Nouk wants every different total, no twins.
- **Play:** build pairs from two taps, drag-free "merge" button removes a swap twin, type the number of different pairs.
- **Right / Wrong:** right, the rail fills. Wrong, twins face each other or a hole shows in the pattern.
- **Harder / 10:** T1 3 coin kinds | T2 4 kinds, same coin allowed | T3 4-5 kinds, different coins only, or three-digit codes from 3 cards.
- **Build:** combo/list; G4-PSR-4 (reused G3-PSR-10). Kinds from {1,2,5,10,20}. Answer: sorted unordered pairs `1+1,1+2;n`. id = kinds+rule.

### 69. Label the Method · `explain-it-to-a-friend`
- **Scene:** an array of dots cut in two, empty labels and arrows.
- **Friend:** Nouk's friend must follow from the picture alone.
- **Play:** tap a label slot, tap a chip (30, 6, × 5, 150, 30, 180 and traps), Check.
- **Right / Wrong:** right, the friend redoes it and arrives. Wrong, the friend follows the labels and counts a different array.
- **Harder / 10:** T1 tens and ones | T2 halve and double | T3 take away (49 × 5 = 50 × 5 − 5).
- **Build:** check/explain; G4-PSR-5. a 14-89, b 3-9. Either order of the two parts. Answer: chips by slot. id = split+a+b.

### 70. Robot Follows Me · `syllabus-g4-explains-method-aloud`
- **Scene:** a robot on a number path and instruction tiles.
- **Friend:** Nouk's robot does exactly what it is told.
- **Play:** line up tiles (tap to add, tap to remove), press Check to make it walk.
- **Right / Wrong:** right, it reaches the flag. Wrong, it walks and stops where the steps lead.
- **Harder / 10:** T1 36 × 5 by tens and ones | T2 ×4 by doubling twice, ×5 as ×10 then halve | T3 two-part problem with a minus.
- **Build:** check/explain; G4-PSR-5 (reused G3-PSR-8). a 12-99, b 4,5,6,8,9,11. Judge: run the tiles; accept any sequence reaching the product using only the offered tiles (max 5), excluding a single "a × b" tile (not offered). Answer: tile ids. id = a+b+tile set.

### 71. Test the Trick · `spot-the-flawed-method`
- **Scene:** a shortcut poster and its steps, a small test number dial.
- **Friend:** Nouk smells a fishy trick.
- **Play:** choose a small number, run it, then tap the step that breaks and type the right result.
- **Right / Wrong:** right, the poster is torn down. Wrong, step by step with blocks next to each line.
- **Harder / 10:** tricks: "add a zero to multiply by 10" on decimals, "times makes bigger", "subtract smaller digit from bigger", "× 5 is × 10 then double", "add the same to one, keep the difference". T1 one step | T3 the trick works for some numbers.
- **Build:** check/flawed; G4-PSR-5. 12 tricks × test numbers 2-30. Answer `step;value`. id = trick+number.

### 72. Mend the Claim · `always-sometimes-never-cards`
- **Scene:** a claim sign ("every number ...") with a crack; condition tiles.
- **Friend:** Nouk won't throw the sign away: fix it.
- **Play:** add one or two condition tiles ("even", "bigger than 1", "ends in 0"), Check: test numbers are thrown at it.
- **Right / Wrong:** right, the crack seals. Wrong, a surviving counterexample sticks to the sign.
- **Harder / 10:** T1 one tile | T2 one of two valid | T3 two tiles needed.
- **Build:** claim/astSort (replaced); G4-PSR-6 (reused G5-PSR-5). 18 claims over 0-200, tiles checked by computing every number: accept any tile set under which the claim holds and is not empty. Answer: tile keys. id = claim+tiles.

### 73. Counterexample Stairs · `counterexample-challenge`
- **Scene:** a staircase of numbers 1, 2, 3... with a lamp per step.
- **Friend:** Nouk climbs carefully from the bottom.
- **Play:** for the next number up, tap "holds" or "breaks" after working it out; stop at the first break and hand it in.
- **Right / Wrong:** right, the lamp glows red on the breaker. Wrong, that step's working is shown.
- **Harder / 10:** T1 breaks within 6 | T2 within 10 | T3 within 20, two-operation claims ("n × n is bigger than 5 × n" read from the other side).
- **Build:** claim/counter; G4-PSR-6. 20 claims with parameter, first breaker 2-20 computed in code. Answer: the first breaker. id = claim+parameter.

### 74. Guess the Rule · `syllabus-g4-makes-conjectures-and-finds-counterexamples`
- **Scene:** a number machine with an in/out table and three rule cards.
- **Friend:** Nouk has a hunch; you test it.
- **Play:** pick a rule, feed up to 3 test numbers, keep or change the rule, Check.
- **Right / Wrong:** right, the gears engage. Wrong, one input where your rule and the machine differ.
- **Harder / 10:** T1 +k, ×k | T2 ×k+m | T3 "double then −m" vs "add n" that agree on the first examples.
- **Build:** claim/counter; G4-PSR-6. inputs 1-20, k 2-5, m 1-9; all three rules fit the shown rows, only one is the machine. Answer: rule key; also require at least one test. id = rule+rows.

---

## G5: Mistake Mews

### 75. Puzzle Toolbox · `syllabus-g5-tackles-unfamiliar-problem`
- **Scene:** a puzzle on the bench, a toolbox: work backwards, guess and improve, draw it, smaller case.
- **Friend:** Nouk has never seen this one either.
- **Play:** pick a tool; its own panel opens with the first move to make (fill one cell, one guess, one line); then the answer.
- **Right / Wrong:** right, the tool is hung back with a tick. Wrong, the first move is replayed with the values.
- **Harder / 10:** T1 puzzle clearly suits one tool | T2-T3 several tools allowed.
- **Build:** heuristic/backwards; G5-PSR-1. 4 families: number trick (x×m−a), legs and heads (guess), handshakes (smaller case), path or fence posts (draw). Any tool is accepted; only the answer is judged. Answer: number. id = family+numbers.

### 76. Rewind the Machine · `work-backwards-puzzles`
- **Scene:** a tape machine: unknown start, steps ×, +, −, ÷, final result.
- **Friend:** Nouk rewinds the tape.
- **Play:** from the end, choose each inverse step card, type the value after each, down to the start.
- **Right / Wrong:** right, the tape spools home. Wrong, the typed start is run forward and misses the result.
- **Harder / 10:** T1 two steps | T2 three | T3 four, a halving, a decimal.
- **Build:** heuristic/backwards; G5-PSR-1. start 2-20, m 2-6, a 1-19; keep every value ≥ 0 and exact. Answer: values back to the start `v3,v2,x`. id = steps+start.

### 77. Grow the Pattern · `look-for-a-pattern-puzzles`
- **Scene:** tile figures for stages 1-4, a table.
- **Friend:** Nouk needs stage 20 without building it.
- **Play:** fill the table for stages 4 and 5, pick the rule card, type stage 20.
- **Right / Wrong:** right, the big figure unfolds. Wrong, each new ring is coloured to show what is added.
- **Harder / 10:** T1 +k each time | T2 L, frame, double row (2n+m) | T3 squares n×n + m, triangle rows.
- **Build:** heuristic/pattern; G5-PSR-2. k 2-6, m 0-9, stage 10-30. Answer `s4,s5;ruleKey;value`. id = shape+k+m+stage.

### 78. Shrink the Puzzle · `try-a-simpler-case`
- **Scene:** a big problem poster and three small versions.
- **Friend:** Nouk shrinks cases to pocket size.
- **Play:** pick the small version with the same structure, solve it, then the big one.
- **Right / Wrong:** right, the small one inflates into the big one. Wrong, the structure difference is drawn.
- **Harder / 10:** families: handshakes, fence posts, diagonal cuts, tiles round a pool, pages numbered. T3 numbers to 30.
- **Build:** heuristic/simpler; G5-PSR-2. n 8-30, small 3-4. Answer `choice;small;big`. id = family+n.

### 79. Fact Flowchart · `syllabus-g5-solves-problem-missing-surplus-info`
- **Scene:** calculation boxes wired to a question, fact cards in a hand.
- **Friend:** Nouk wires the case.
- **Play:** tap card then socket; a spare goes to the bin; an unfillable socket gets the "?" tag; answer or "can't know".
- **Right / Wrong:** right, current reaches the lamp. Wrong, the socket with a wrong unit sparks.
- **Harder / 10:** T1 one extra | T2 one missing | T3 both.
- **Build:** check/missingInfo; G5-PSR-3. 16 two-step contexts, numbers to 100 with decimals (2.5) in T3. Answer `s1,s2,s3;value|unknown`. id = context+numbers+variant.

### 80. Wiggle the Facts · `what-do-we-need-to-know`
- **Scene:** fact dials round a covered answer meter.
- **Friend:** Nouk asks which clues matter.
- **Play:** first mark each fact "matters" or "doesn't"; Check; then the dials turn and the meter shows it; ask for the covered fact if needed.
- **Right / Wrong:** right, unused dials drop off. Wrong, the disputed dial turns and the meter moves or stays.
- **Harder / 10:** T1 3 facts | T2 4 | T3 one essential fact is covered.
- **Build:** heuristic/whatNeed; G5-PSR-3. 14 contexts. Answer `1,0,1,0;need`. id = context+facts.

### 81. First Wrong Line · `spot-the-slip-worked-solution`
- **Scene:** a lined worksheet, a red pen.
- **Friend:** Nouk marks a rookie's report.
- **Play:** tap the first wrong line, type its correct value.
- **Right / Wrong:** right, red pen circles and fixes. Wrong, the tapped line is re-computed and ticked.
- **Harder / 10:** T1 3 lines, fact slip | T2 place value | T3 5 lines, order of operations; every line can be the wrong one; later lines follow the error consistently.
- **Build:** check/flawed; G5-PSR-4. multi-digit ×, +, decimals to 2 places. Answer `line;value`. id = numbers+line+slip.

### 82. Name the Mistake · `syllabus-g5-finds-own-mistake-in-wrong-answer`
- **Scene:** a wrong answer with working and the question, four bins: misread (eye), wrong operation (sign), place value (columns), slip (pencil).
- **Friend:** Nouk made this one and wants to learn why.
- **Play:** tap a bin, type the fixed answer.
- **Right / Wrong:** right, the card is repaired. Wrong, the question words and the working are aligned side by side.
- **Harder / 10:** T1 slip or operation | T2 all four | T3 two-step items.
- **Build:** check/flawed; G5-PSR-4. 20 templates, numbers generated; each error type is computed by rule so only one bin explains the wrong value (reject collisions). Answer `type;value`. id = template+numbers+type.

### 83. Where to Look · `syllabus-g5-refutes-statements-with-counterexamples`
- **Scene:** a claim and three boxes of number cards: whole numbers, fractions and decimals, zero and one.
- **Friend:** Nouk asks which box hides the culprit.
- **Play:** open a box, tap a card as counterexample, the child also types the result it gives.
- **Right / Wrong:** right, the claim splits. Wrong, the card is run through the claim and survives.
- **Harder / 10:** claims: "multiplying makes bigger", "dividing makes smaller", "more digits means larger", "a × a > a"; T3 two-number claims.
- **Build:** claim/counter; G5-PSR-5. 14 claims, cards generated per box; no negatives. Judge computes the claim on the card. Answer `card;result`. id = claim+cards.

### 84. Shop Trip Receipt · `shop-trip-puzzles`
- **Scene:** a till roll, three shop steps.
- **Friend:** Nouk kept the receipt, not the reasons.
- **Play:** per step pick the reason card, type the running amount; Check at the end.
- **Right / Wrong:** right, receipt tears off. Wrong, the first bad line is stamped and drawn with notes and coins.
- **Harder / 10:** T1 buy, total, change | T2 a discount of 1/4 or 10% | T3 then split among friends.
- **Build:** story/shopTrip; G5-PSR-6. prices 0.75-12.50 in 0.25; qty 2-6; divisions exact to cents. Money localised. Answer `r1:v1;r2:v2;r3:v3`. id = prices+qty+steps.

### 85. Which Order? · `syllabus-g5-solves-multi-step-fraction-decimal-percent-problems`
- **Scene:** two shoppers, the same two coupons in opposite order.
- **Friend:** Nouk wants to know if the order matters.
- **Play:** type both final prices, tap "same" or "different".
- **Right / Wrong:** right, both receipts are pinned. Wrong, the bars for each step are drawn under each shopper.
- **Harder / 10:** coupons: fraction off, percent off (order never matters), and "$ off" (order matters); mix half and half.
- **Build:** story/shopTrip; G5-PSR-6. price 20-200 multiple of 20; 10,20,25,50 %; 1/4, 1/5, 1/2; $5-$20; results exact cents. Answer `p1;p2;same|diff`. id = price+coupons.

### 86. Draw First · `draw-the-bar-first`
- **Scene:** a story, a blank bar.
- **Friend:** Nouk won't let you calculate before drawing.
- **Play:** choose the number of equal parts, tap to shade, place the known value on the right part; the question then unlocks on the pad.
- **Right / Wrong:** right, bar and answer are framed. Wrong, the story sentence is read against the bar.
- **Harder / 10:** T1 find a part of a whole | T2 find the whole from a part | T3 "of the rest".
- **Build:** story/barModel; G5-PSR-7. d 3-8, unit 3-25. The unlock only needs some bar; the bar is judged at Check. Answer `d;shaded;label;value`; accept equivalent partitions. id = type+d+k+unit.

### 87. Three Ways to Read · `syllabus-g5-uses-bar-models-for-fractions-ratios-percentages`
- **Scene:** a shaded bar with three tags: fraction shaded, shaded : unshaded, percent shaded.
- **Friend:** Nouk wants three statements from one witness.
- **Play:** fill each tag on the pad.
- **Right / Wrong:** right, tags clip on. Wrong, the part counted for that tag is outlined.
- **Harder / 10:** T1 d 2,4,5 | T2 10, 20 | T3 given one tag, shade the bar and fill the others.
- **Build:** story/fractionBar; G5-PSR-7. d in {2,4,5,10,20,25}, k 1..d−1. Accept equivalent fraction and ratio. Answer `n/d;a:b;pct`. id = d+k+mode.

### 88. Stamp or Scrap · `sense-check-stamp`
- **Scene:** a story and four answer stamps.
- **Friend:** Nouk bins nonsense.
- **Play:** tap the unreasonable ones, tap a reason badge for each: too big, too small, impossible here; keep the rest.
- **Right / Wrong:** right, only sensible stamps remain. Wrong, an estimate strip shows where the stamp falls.
- **Harder / 10:** T1 sizes | T2 half a person, leftover buses | T3 decimals and fractions of quantities.
- **Build:** check/reasonable; G5-PSR-8. 18 contexts; exactly one kept answer, three rejects each with one clear reason (far enough: ×10, ÷10, fractional count). Answer `s1:big,s2:small,s4:no`. id = context+numbers.

### 89. Slide the Point · `syllabus-g5-judges-whether-answer-reasonable`
- **Scene:** a calculator showing digits with no point.
- **Friend:** Nouk's screen lost its dot.
- **Play:** first type an estimate (rounded factors), then move the point with ◀ ▶.
- **Right / Wrong:** right, the screen beeps. Wrong, the answer is compared with the estimate on a number line.
- **Harder / 10:** T1 1-place × whole | T2 1-place × 1-place (4.8 × 6.2) | T3 2 places, division.
- **Build:** check/reasonable; G5-PSR-8. factors with no trailing zero in the product digits. Judge: point position; estimate accepted within factor 1.5 of the true value. Answer: value `29.76`. id = factors+op.

### 90. Keystroke Detective · `calculator-keystroke-detective`
- **Scene:** a key log tape, a drawn calculator.
- **Friend:** Nouk dusts the keys for prints.
- **Play:** tap the wrong key in the log, tap the right key on the calculator.
- **Right / Wrong:** right, the display shows the real answer. Wrong, both logs are run key by key.
- **Harder / 10:** causes: wrong operation key, doubled or missing digit, point in the wrong place; T3 missing brackets.
- **Build:** check/calcKeys; G5-PSR-9. intended expression 2-3 operands to 999; calculator evaluates left to right and says so. Answer `position;key`; any single fix giving the intended result. id = expr+slip.

### 91. Guess Then Press · `syllabus-g5-uses-calculator-correctly-checks-estimate`
- **Scene:** an estimate gauge with bands and a locked calculator.
- **Friend:** Nouk locks the keys until you guess.
- **Play:** pick a band, key in the calculation, then tap "believe it" or "keyed wrong" and re-key if needed.
- **Right / Wrong:** right, the needle sits in the band. Wrong, the rounded sum is shown next to the display.
- **Harder / 10:** T1 2-digit × | T2 decimals | T3 one round in three the calculator has a sticky key (seeded, announced by no one) so the display is off by ×10.
- **Build:** check/calcKeys; G5-PSR-9. factors 12-98 and 1.1-9.9. Judge: band contains exact value and final display correct. Answer `band;result`. id = factors.

### 92. Pick a Tool · `when-not-to-use-calculator`
- **Scene:** a workshop wall with hooks: head, paper, calculator.
- **Friend:** Nouk hates wasting batteries.
- **Play:** tap a job card, tap a hook; 4 cards; then solve one "head" card.
- **Right / Wrong:** right, tools hang neatly. Wrong, the head card shows its shortcut, the big one shows its long working.
- **Harder / 10:** head: round tens, ×25×4, halves; paper: 2-digit × 1-digit with carrying; calculator: 4-digit × 2-digit, many decimals.
- **Build:** check/whenCalc; G5-PSR-9. Clear cases only; head cards accept "paper" never, paper cards accept "head" too. Answer sorter `;value`. id = cards.

---

## G6: Proof Plaza

### 93. Which Picture Proves It · `picture-proof-match`
- **Scene:** a claim on a banner, three dot diagrams, one general (with "..." bands), two single examples or wrong.
- **Friend:** Nouk asks for proof for every number.
- **Play:** tap a diagram, then tap the part that stands for "any number".
- **Right / Wrong:** right, the diagram grows to several sizes and still works. Wrong, the picked one is grown and fails or does not grow.
- **Harder / 10:** claims: even+even, odd+odd, even+odd, 1+3+5... = square, sum of 3 consecutive, double of odd, rectangle n(n+1) even.
- **Build:** claim/proofPicture; G6-PSR-1. 10 claims × 3 layouts. Answer `diagram;part`. id = claim+layout+order.

### 94. Dot Proof Builder · `prove-it-with-dots`
- **Scene:** two groups of dots drawn as pair columns with a band "as many pairs as you like".
- **Friend:** Nouk wants to see it built.
- **Play:** move leftover dots: tap a dot then a place; choose the conclusion card (all pairs / one left over).
- **Right / Wrong:** right, the bands stretch and it still holds. Wrong, the band stretches and an unpaired dot shows.
- **Harder / 10:** T1 odd+odd, even+even | T2 even+odd, odd+odd+odd | T3 differences and three or four terms.
- **Build:** claim/proofPicture; G6-PSR-1. all parity combinations of 2-4 terms with + (14) and −. Answer `pairs|left;moves`. Judge final picture. id = terms.

### 95. Balance the Stacks · `consecutive-sum-lab`
- **Scene:** stacks labelled n, n+1, n+2 (n drawn as a closed bag).
- **Friend:** Nouk wants them equal without opening the bag.
- **Play:** move single cubes between stacks, then choose "the sum is 3 × ( ... )".
- **Right / Wrong:** right, three identical stacks. Wrong, the bag is opened on 5 and the stacks disagree.
- **Harder / 10:** T1 3 numbers | T2 5 numbers | T3 consecutive evens or "4 numbers: 4 × n + 6".
- **Build:** claim/consecutive; G6-PSR-2. run length 3,5,7 (and 4), step 1 or 2, shown value n 4-40 for the closing numeric check. Answer `heights;expr;value`. id = length+step+n.

### 96. Pull Out the Two · `letters-prove-it`
- **Scene:** an expression in letter tiles under a factor lens.
- **Friend:** Nouk looks for the hidden 2.
- **Play:** tap terms to group, pick the common factor, choose what is left in brackets, then the conclusion (even, odd, multiple of 3).
- **Right / Wrong:** right, the bracket glows. Wrong, the typed form is expanded and compared tile by tile.
- **Harder / 10:** T1 2a+2b | T2 (2a+1)+(2b+1) | T3 3n+3, (2a+1)+2b, difference of odds.
- **Build:** claim/proofLetters; G6-PSR-2. 16 expression shapes with constants 1-9. Judge equality by coefficients. Answer `factor;inside;verdict`. id = shape+constants.

### 97. Witness Lineup · `counterexample-court`
- **Scene:** a courtroom, a claim "if ... then ...", five witnesses with numbers.
- **Friend:** Nouk is the judge's clerk.
- **Play:** for each witness mark "meets the condition" and "result true"; send true counterexamples to the stand.
- **Right / Wrong:** right, gavel. Wrong, that witness's two checks are shown.
- **Harder / 10:** claims about primes, multiples, squares, fractions; T3 witnesses who fail the condition (not counterexamples).
- **Build:** claim/counter; G6-PSR-3. 20 claims computed in code, numbers 0-100, 0-2 real breakers (at least one). Answer: sorted breakers. id = claim+witnesses.

### 98. Twin Claims · `true-or-find-a-counter`
- **Scene:** two similar claim posters.
- **Friend:** Nouk: one twin lies.
- **Play:** tap the false twin, type a counterexample.
- **Right / Wrong:** right, its mask falls. Wrong, the number is run through both posters.
- **Harder / 10:** e.g. multiple of 6 → multiple of 3 / reverse; square of odd is odd / square of prime is odd; T3 breaker only 0, 1, 2 or a fraction.
- **Build:** claim/ast; G6-PSR-3. 20 twin pairs. Any valid breaker accepted. Answer `poster;number`. id = pair.

### 99. Proof Sorting · `enough-evidence-sort`
- **Scene:** case files each with a claim and its evidence, three trays: disproved (✗), not enough yet (?), proved by reason (▣).
- **Friend:** Nouk won't close a case on examples alone.
- **Play:** open a file, tap a tray; 4 files.
- **Right / Wrong:** right, trays shut. Wrong, for "many tests" files a later number is shown that could still break it.
- **Harder / 10:** evidence: 1 test, 3 tests, 100 tests, one failing case, a friend's say-so, a picture or letter argument. Tests alone never give "proved".
- **Build:** claim/evidence; G6-PSR-4. 24 claim-evidence files, includes a claim true up to a point (n² − n + 41 is prime: fails at 41). Answer sorter. id = sorted files.

### 100. Test Budget Lab · `pattern-claim-lab`
- **Scene:** five test tokens, a number tray (small, large, odd, even, zero), a claim.
- **Friend:** Nouk has only five tokens.
- **Play:** spend tokens (results appear), then verdict: false (with the breaker), or not broken yet; if a proof picture is offered, "proved".
- **Right / Wrong:** right, case note filed. Wrong, the kind of number never tried is highlighted.
- **Harder / 10:** T1 breaker is common | T2 only odds or only large | T3 only zero, one or a multiple of 7 breaks it.
- **Build:** claim/evidence; G6-PSR-4. 18 claims (false ones with breaker class). Judge: false needs a tested breaker; "not broken yet" right only for claims with no breaker and at least 3 kinds tested. Answer `verdict;tests`. id = claim+parameter.

### 101. Error Belt · `error-type-sort`
- **Scene:** worked answers on a conveyor, four bins: sign (±), place value (columns), carry (small 1), unit (ruler).
- **Friend:** Nouk inspects the belt.
- **Play:** tap the wrong step of the card, tap a bin; 3 cards.
- **Right / Wrong:** right, cards are boxed. Wrong, the step is redone correctly beside it.
- **Harder / 10:** T1 2-digit | T2 decimals and negatives in temperatures | T3 mixed units.
- **Build:** check/errorSort; G6-PSR-5. computed errors with collision rejection. Answer `c0:2:sign,...`. id = numbers+types.

### 102. Bug Machine Museum · `mistake-museum`
- **Scene:** an exhibit (problem, right answer, wrong answer) and four bug machines.
- **Friend:** Nouk is the curator.
- **Play:** run machines (each shows its own output), hang the label of the one that reproduces the wrong answer, then type what another bug would give on one item.
- **Right / Wrong:** right, the label hangs. Wrong, the chosen machine's output sits beside the exhibit.
- **Harder / 10:** T1 2 machines differ clearly | T3 the typed prediction must be worked by hand (that machine locked).
- **Build:** check/errorSort; G6-PSR-5. rules: sign flipped, point shifted, carry dropped, unit not converted; the four outputs must differ. Answer `bug;predicted`. id = problem+bugs.

### 103. Patch the Working · `fix-the-student`
- **Scene:** step cards of a student's solution with a gap.
- **Friend:** Nouk's trainee skipped a step.
- **Play:** choose the missing step from the tray, then type the new result and pick the note on what was forgotten.
- **Right / Wrong:** right, the chain closes. Wrong, the final value is recalculated and fails a check.
- **Harder / 10:** forgotten: convert units, add the fixed cost, share, round up, brackets.
- **Build:** check/flawed; G6-PSR-6. 15 contexts, values to 500, decimals to 2 places. Answer `step;value;note`. id = context+numbers.

### 104. Teach It Back · `teach-it-back`
- **Scene:** a puppet with a mixed-unit problem and hint pieces.
- **Friend:** Nouk's puppet is lost.
- **Play:** build a hint in 3 pieces (what to convert, which operation, what to check), press Check: the puppet follows it.
- **Right / Wrong:** right, the puppet gets it and bows. Wrong, the puppet does exactly what you said and shows where it lands.
- **Harder / 10:** speed, price per kg, recipe litres, map scale; T3 two conversions.
- **Build:** check/explain; G6-PSR-6. 14 contexts; judge by simulating the hint, accept any hint giving the right value and unit. Answer: piece ids. id = context+numbers.

---

## Check

### Maths problems in the plan or engine, and the fix applied

| Game | Problem | Fix above |
|---|---|---|
| 99 (and 100) | Engine counts "many different tests" and "varied tests, no counterexample" as enough to be sure. Wrong. | Only a reason proves; tests give "not broken yet". |
| 85 | Fraction and percent reductions commute, so "does order matter?" is always no. | Fixed-amount coupons in half the rounds. |
| 43 | Engine gives primes and squares to G2; "doubling makes bigger" needs zero. | G2 claim bank without them. |
| 42 | Five examples then "holds" suggests proof. | "Worked in my tests". |
| 83 | Plan's third box has negatives, multiplied, at G5. | Zero and one box. |
| 90 | Engine's answer is always "brackets left out". | Several causes; fix the key. |
| 81 | Engine's wrong line is only 2 or 3 of 3. | Any line. |
| 76 | Engine can produce a negative result (m × x − a). | Values kept ≥ 0. |
| 89 | Engine marks the rounded estimate as "the answer" among exact distractors. | Plan's point-sliding; estimate judged separately. |
| 45 | Rounding check cannot catch an error of 1. | Both checks required. |
| 20, 21, 57, 58 | Engine "best explanation" is always the same option. | Act on the method. |
| 9, 4, 14 | Engine K and G1 items are quizzes with silly options ("shout at the puzzle"). | Replaced by actions. |
| 14 | Keyword clues mislead. | Story acts out; keyword traps in T3. |

### Live readouts removed
12 (lock moves only on Check), 15, 31, 35, 50, 51, 56, 61, 80: the plan showed the result while adjusting.

### Can be won by guessing
- Few choices: 12, 28, 30, 83, 85, 98. Each also asks for a typed value or a second choice.
- Feed-until-it-works: 8, 10, 44, 66, 72. A try costs only at Check and the mark stays visible; 72 has at most 2 tiles from 6.
- 73 asks the child to judge each step, so it cannot be clicked through.

### Too alike (same engine family)
| Games | How they differ |
|---|---|
| 2, 3 | Even two piles / match a spoken sentence. |
| 6, 7 | Judge from pictures / hand out cups. |
| 20, 21 | Build an explanation / recognise one. |
| 32, 33, 34, 49, 50 | Units / draw to scale / pick a picture / label a plan / repair. |
| 35, 36 | Make a gap / measure a gap. |
| 37, 38, 39 | Fill a shelf / predict then dress / string links. |
| 40, 41, 59, 66, 67, 68 | Order, fill holes, pairs to a total, coin locks, meet everyone, unordered pairs. |
| 51, 64 | Copy a bar / share a total. |
| 54, 55, 56, 79, 80 | Add a fact / classify / erase / wire / test influence. |
| 72, 73, 74 | Repair a claim / find the first breaker / find a rule. |
| 81, 82, 101, 102, 103 | Locate / name / sort on a belt / reproduce / fill a gap. |
If fewer games are ever wanted: 40 and 41 are closest, then 101 and 102.

### Age fit
- K: all picture and speech; 4 and 9 are the most abstract, keep to short animations.
- G1: reading-heavy items (14, 20) need audio per phrase.
- G2: 45 (two checks) and 42 are the upper edge.
- G4: 71's tricks on decimals only in T3.
- G6: 99 (prime example) read as a story, no calculation needed.

### Catalogue and competency points (report only, nothing changed)
- All 104 folders have a catalogue row. G1-PSR-4, G2-PSR-9 and G4-PSR-2 also reuse activities of other islands.
- G1-PSR-2 reuses the G2 game `syllabus-g2-solves-one-step-word-problem` (two-digit and ×/÷ content for G1).
- 17 `cube-bar-story` (G1-PSR-4) carries `choose-addition-or-subtraction`; 20 and 21 (explain) too.
- 101-104 and G6-PSR-5/6 use `explains-method-aloud`; G6 proof games use the G4 conjectures competency.
- 95 sits under "proving with letters" but works with cube bags.
- 59 is a G3 activity reused by G2-PSR-7; 26 reused by G1 and G2-PSR-2: a single activity cannot change its range per skill.
- The plan drops "guess first" scoring in 30 and 38: the guess is shown, the made result is judged.
