# 071 K designs (approved by owner 2026-10-10: implement; update later)

Each row promotes a planned slug on the skill to a built activity. Format: skill | slug | scene | interaction | ladder L1/L2/L3 | wrong-answer feedback | en / fr title. All strings ship en + fr keys under `<pluginId>.*`. Scene names come from spec 051 (data-model.md); confirm the scene mapping and that each slug is unbuilt before coding.

## Measurement (K-MEA, K-TIM, K-MON)
- K-MEA-4 | pour-and-see | jug fill (preschool-holds-more) | drag a jug to pour into the other; drag a "more" marker onto the bigger | L1 big jug vs tiny cup; L2 similar sizes, different shapes; L3 tall-thin vs short-wide, pick most | pour shows result; "Tall is not always more, pour and see!" | Pour and See / Verse et regarde
- K-MEA-5 | tool-match | measuring tools | drag the tool (ruler, scale, cup) onto the object and run it | L1 ruler vs scale; L2 three tools incl. cup; L3 "how heavy?" with a distractor | wrong tool visibly fails; correct tool highlighted | Pick the Tool / Choisis l'outil
- K-TIM-4 | calendar-corner | yesterday-today-tomorrow | drag event pictures onto yesterday / today / tomorrow | L1 2 slots; L2 3 slots with sun/moon cues; L3 sentence with no picture hint | picture slides back; "Tomorrow has not happened yet" | Calendar Corner / Coin calendrier
- K-TIM-5 | race-the-timer | how-long | start two runs, tap the one that finished first or last | L1 blink vs bath; L2 teeth vs lunch; L3 rank 3 activities | replay with slower one still going; "Still running, so it takes longer" | Race the Timer / Course contre le sablier
- K-TIM-6 | week-song | days-in-order | tap or drag day cards in rhythm with a sung line | L1 Mon-Sun with ghost card; L2 no ghosts; L3 start from a given day | wrong card bounces back; line replays; "After Tuesday comes Wednesday" | Week Song / La chanson de la semaine
- K-MON-1 | what-can-i-buy | money-play (shop) | drag item onto matching stall | L1 2 stalls; L2 3 stalls; L3 odd item with a "keep" bin | item hops back; "We don't sell that here" | What Can I Buy? / Que puis-je acheter ?
- K-MON-2a | coin-match-shop | money-play | drag coin/note onto its picture slot, then pay for a toy priced as one coin | L1 match 2 coins; L2 local coins plus notes; L3 pay with the right coin among 3 | till refuses wrong coin; show price tag | Coin Shop / La boutique des pièces
- K-MON-2b | coin-memory | matching (flip grid) | flip cards to pair coin face and value | L1 3 pairs; L2 5 pairs; L3 6 pairs incl. notes | non-matches flip back; matched pair read aloud | Coin Memory / Mémoire des pièces

## Fractions (K-FR), number sense (K-NT), algebra (K-ALG)
- K-FR-1 | fair-cut-or-not (redesign of pick-one) | sort | drag each cut shape into "Fair" or "Uneven" | L1 clearly lopsided; L2 slight skew; L3 odd-shaped fair halves | parts overlay; bigger one sticks out | Fair or not? / Juste ou pas ?
- K-FR-2a | fold-the-half | sort/place | drag a fold line onto the shape; edges must overlap | L1 square; L2 circle/rectangle; L3 triangle/rotated | overhang shown; "the edges do not meet" | Fold it in half / Plie en deux
- K-FR-2b | half-or-not (redesign) | sort | sort shapes into "Halves" / "Not halves" | L1 clear halves vs 3 parts; L2 uneven parts; L3 equal parts, odd orientation | overlay; "2 parts, but not equal" | Half or not? / Moitié ou pas ?
- K-FR-3a | fold-halves-quarters | place | place two fold lines for 4 equal parts | L1 square; L2 circle; L3 rectangle cross cut | overhang; "4 parts, but not the same size" | Fold into quarters / Plie en quarts
- K-FR-3b | pizza-quarters | place | cut lines so 4 friends each get a slice | L1 square; L2 round; L3 halve the halves | "not fair for X" | Pizza for four / Pizza pour quatre
- K-FR-4a | half-the-set | split (BuildSet) | move snacks to two plates | L1 4; L2 6-8; L3 10 plus odd 5 | counts side by side; "one plate has more" | Share the snacks / Partage les gouters
- K-FR-4b | half-of-my-toys | sort | sort toys onto two mats, then tap the count on one | L1 2-6 evens; L2 up to 10; L3 mixed toys | mats in pairs; leftover highlighted | Half of my toys / La moitie de mes jouets
- K-NT-1 | pair-up-partners | split | drag dancers into pairs; tap who is left out | L1 4-6; L2 up to 10 incl. odd; L3 "is anyone left out?" first | pairs drawn; lone dancer waves | Dance partners / Les partenaires de danse
- K-NT-2a | left-over-sock | sort | drag socks into pairs; tap the leftover | L1 to 6; L2 to 10; L3 numeral, predict then pair | sock pulses; "7 leaves one" | The lonely sock / La chaussette seule
- K-NT-2b | even-odd-sort | sort | drag number tiles to "pairs up" / "one left over" | L1 2-6 with dots; L2 to 10; L3 numerals only | dots paired up; lone dot shown | Pairs or left over? / Par deux ou un reste ?
- K-ALG-2 | fix-the-pattern | slot-order | tap wrong tile, swap from tray | L1 AB, 1 wrong; L2 longer strip; L3 name the unit | wrong tile wobbles; unit highlighted | Fix the pattern / Repare le motif
- K-ALG-3a | abc-parade | slot-order | drag costumes into the line to continue ABC | L1 1 gap; L2 2 gaps; L3 4+ steps | repeated unit bracketed | ABC parade / Defile ABC
- K-ALG-3b | abb-clap-stomp | slot-order (clap/stomp cards) | hear, then place cards to continue ABB | L1 show cards; L2 sound 1 cycle; L3 sound only, 2 gaps | unit replayed aloud | Clap and stomp / Frappe et tape
- K-ALG-4a | pattern-maker | slot-order | choose a unit, build the strip; any valid repeat accepted | L1 AB; L2 ABB/ABC; L3 name the unit | "it must repeat" | Make a pattern / Cree un motif
- K-ALG-4b | pattern-gallery | slot-order | build 3 tiles for a friend-bot, which continues it | L1 AB; L2 ABB; L3 ABC | bot fails if no clear unit | Pattern for a friend / Un motif pour un ami
- K-ALG-5 | sound-to-colour | slot-order | hear a rhythm, place red/blue tiles | L1 AB; L2 ABB; L3 ABC | sound replays beside each tile | Sound to colour / Du son a la couleur

## Geometry (K-GEO), position (K-POS), data (K-DAT), problem-solving (K-PSR)
- K-GEO-2 | tilted-shapes | shape-sort | sort rotated shapes into rectangle / hexagon / other; rotation slider live | L1 upright and 45 degrees; L2 long rectangles, hexagon vs pentagon; L3 any angle with distractors | "it still has 4 square corners"; shape snaps upright | Spin the Shape / Tourne la forme
- K-GEO-4 | side-tapper | shape-tap | tap every side once, then Done | L1 triangle, square; L2 rectangle, pentagon, hexagon; L3 irregular and rotated | missed sides blink; double tap "already counted!" | Side Tapper / Compte les côtés
- K-GEO-7 | shadow-guess | shape-sort + shadow | drag object to "flat" or "solid" shelf by its shadow | L1 coin vs ball; L2 paper vs box; L3 plate, dice, leaf, cone | replay the shadow as light tilts | Shadow Guess / Devine par l'ombre
- K-POS-2a | hide-the-teddy | build-set | drag teddy to the spot named in a clue | L1 beside/above; L2 below/behind; L3 between/in front, two clues | teddy bounces; clue words highlight | Hide the Teddy / Cache l'ours
- K-POS-2b | behind-or-in-front | slot-order (layers) | drag a layer in front of or behind the box to match the clue | L1 one object; L2 two; L3 three with "between" | preview layered result | Front or Behind? / Devant ou derrière ?
- K-POS-3 | copy-my-layout | build-set (grid) | model grid shown (or hidden with peek); rebuild it | L1 2x2 two colours; L2 3x3 three colours; L3 model hidden | wrong cells shake; peek button | Copy My Layout / Copie mon motif
- K-POS-6a | tell-the-robot | grid-moves | pick arrow cards; robot runs them to the star | L1 2 straight steps; L2 3-4 steps, one turn; L3 obstacle, 5 steps | robot stops where stuck; retry | Tell the Robot / Dis au robot
- K-POS-6b | treasure-map-route | grid-moves (map skin) | order "forward 2, turn, forward 1" cards | L1 forward xN; L2 one turn; L3 two turns | route walked; gap to treasure shown | Treasure Route / Route du trésor
- K-DAT-2 | guess-my-rule | shape-sort + rule picker | drag a rule tag ("round", "red", "big") onto the bins | L1 colour; L2 shape or size; L3 two near-identical rules | re-run sort; show the item that breaks it | Guess My Rule / Devine ma règle
- K-DAT-4 | real-object-graph | measure-compare / tap-count | stack cubes into columns per category; tap tallest | L1 2 columns, up to 5; L2 3 columns; L3 4 columns, "how many more?" | columns aligned side by side | Cube Graph / Graphique de cubes
- K-PSR-2 | show-me-how | build-set | solve a count; drag proof cards (I counted / I matched / I saw) | L1 count 5; L2 compare two sets; L3 two valid explanations | hint shows item-by-item evidence | Show Me How / Montre-moi comment  (no voice recording: out of scope, privacy)
- K-PSR-3 | party-table | build-set | place one cup per guest; declare "enough" or "x short" | L1 3-4 guests exact; L2 one short/extra; L3 6-8 guests | unmatched guests wave; empty plate highlighted | Party Table / Table de fête

## Fluency (K-FL), operations (K-OP)
- K-FL-1 | jar-guess | counters (jar) | drag a guess, then count beans out | L1 within ±3 for 5 or fewer; L2 up to 10; L3 up to 20 scattered | count together: "close! 8 vs 10" | Guess the Jar / Devine le bocal
- K-FL-2 | mirror-doubles | build-set (two wings) | tap dots onto the right wing to mirror the left; enter total | L1 3+3; L2 4+4; L3 5+5 with hidden dots | "wings must match"; "count both wings" | Butterfly Doubles / Les doubles du papillon
- K-FL-3a | mirror-halves | build-set (wing zones) | cover hides a wing; build its count | L1 halves of 2, 4, 6; L2 up to 12; L3 up to 20 | "that is the whole, the half is one wing" | Half a Butterfly / La moitié du papillon
- K-FL-3b | two-plates-halves | build-set (share zones) | drag cookies onto two plates until equal | L1 4 or 6; L2 up to 12; L3 up to 20 uneven start | highlight larger plate: "move one over" | Two Plates / Deux assiettes
- K-FL-4a | quick-twenty | count-path (race) | answer on a keypad as runner advances; gentle timer, never penalises | L1 sums to 5; L2 within 10; L3 mixed + and − | ten-frame model, replay calmly | Quick Race / Course rapide
- K-FL-4b | fact-flash-cards | slot-order | flip card; drag answer tile into slot | L1 +0, +1, doubles; L2 sums to 10; L3 differences within 10 | show dots, card returns later | Flash Cards / Cartes éclair
- K-OP-4 | draw-the-story | build-set (draw zones) | stamp one mark per object (4, then 3 more); count all | L1 join to 5; L2 take away to 10; L3 both with distractor | "you left out the 3 more" | Draw the Story / Dessine l'histoire
- K-OP-5 | sentence-builder | slot-order (tiles) | drag number and sign tiles to match the picture story | L1 `_ + _ = _` to 5; L2 to 10; L3 mixed + and − | wrong sign replays the story | Build the Sentence / Construis la phrase
- K-OP-7 | five-fact-fishing | counters (fish) | tap fish whose sum equals the pond target | L1 sums to 3; L2 to 5; L3 includes − | fish swims back: "2 + 2 is 4, not 5" | Fact Fishing / Pêche aux faits
- K-OP-8a | bridge-to-twenty | ten-frame + number-line | fill ten-frame, hop the leftover on the number line | L1 9+2; L2 8+5; L3 mixed bridge facts | "keep hopping, 3 more" | Bridge Hops / Sauts vers vingt
- K-OP-8b | teen-train | build-set (carriages) | add carriages past 10; enter the teen number | L1 10+n; L2 to 15; L3 to 20 | reversed digits (31): place-value reminder | Teen Train / Le train des nombres
- K-OP-9 | fair-or-not-plates | build-set (sort) | redistribute items until plates are fair, or tap "not fair" | L1 6 on 2 plates; L2 up to 12; L3 3 plates uneven | highlight larger plate | Fair Plates / Assiettes équitables
- K-OP-10a | equal-groups-bags | build-set (bags) | fill every bag with the same number; state bag count and per-bag count | L1 2x2; L2 3 bags up to 4; L3 4+ bags with distractor total | flag the mismatched bag | Party Bags / Sacs de fête
- K-OP-10b | groups-of-snap | pick-group | tap every row whose groups all hold the same number (multi-select) | L1 two rows; L2 three; L3 four with near-miss group | highlight odd group | Groups Snap! / Groupes identiques !

Total: 50 designs covering all 37 K skills that lacked two playable activities.
