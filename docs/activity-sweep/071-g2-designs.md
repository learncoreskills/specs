# 071 G2 designs (batch G2, written 2026-10-17, for owner review)

**Counting rule.** The generated JSON lists 3 built activities for almost every G2 skill, but the extra ones are 2-item multiple-choice placeholders (`kind: "multiple-choice"` in `packages/syllabus-content-g2/src/topics/*.ts`, "to rewrite in the sweep"). A skill counts a PLAYABLE activity only when it is a scene-backed or competency plugin, not a placeholder. Result: 120 G2 skills; 11 with 0 playable, 93 with 1, 16 with 2+ (spec says 114 / 127: ~117 activities were needed here). Fix = redesign one placeholder per 1-playable skill (two for 0-playable skills) into a ludic scene activity under the SAME slug, so the syllabus JSON and `activityIds.ts` stay valid; the placeholder is removed from the topic file. Placeholders not converted stay as extra (non-counted) entries.

Ladder: L1 = grade 1, L2 and L3 = grade 2. Every wrong answer earns a hint under `<pluginId>.*` (en + fr). Scenes are the existing 051/072 ones: build-set, slot-order, shape-board, grid-moves, measure-compare, clock-face, number-chart, counters, count-path. No new scene is needed. Interaction vocabulary: "digits" = drag digit cards into the slots of a written answer (slot-order with fixed text slots); "fill" = drag cards into the gaps of a sequence; "bins" = drag cards into labelled groups; "split/deal" = move counters between plates.

Format: skill | slug | scene | interaction | L1 / L2 / L3 | en title / fr title.

## Operations (G2-OP) - built

- G2-OP-1 | bond-bubble-pop | build-set | share a heap of bubbles on two plates; the left plate holds its part, drag the rest to the right plate | L1 totals to 12, count shown; L2 to 16; L3 to 20 | "Left plate plus right plate make the total"; leaving the left plate as is, hint to count on | Bond Bubble Pop / Les bulles à partager
- G2-OP-4 | column-carry-machine | slot-order (digits) | a two-digit sum goes in the machine; drag digit cards into the carry box and the answer | L1 carry into tens; L2 bigger tens; L3 passes 100 | "10 or more ones: trade for a ten and write the carry"; carry written but not added | Carry Machine / La machine à retenue
- G2-OP-6 | shopping-list-total | slot-order (digits) | add a list of two-digit prices, drag digits into the total | L1 three prices, no trade; L2 three with a trade; L3 four prices | "Every 10 ones becomes one ten"; a price left out | Shopping List Total / Le total des courses
- G2-OP-7 | g2-add-within-1000-models | slot-order (digits) | flats, rods and cubes (🟥🟦🟨) show two numbers; drag digits to write the sum or difference | L1 add, no trade; L2 add with trades; L3 subtract | "Trade 10 cubes for a rod"; "trade a rod for 10 ones first" | Block Sums / Calculs en blocs
- G2-OP-8 | zero-trouble-columns | slot-order (digits) | subtract across a zero; drag digits into the answer | L1 40 - 17; L2 zero in the tens (305 - 168); L3 300 - 148 | "You cannot take more from less: trade from the next column"; check by adding | Zero Trouble / Attention au zéro
- G2-OP-9 | table-tennis-2-5-10 | slot-order (ladder) | drag each answer onto its rung 2x1, 2x2 ... | L1 the 2s and 10s; L2 the 5s (and 2s, 10s) up to 9 rungs; L3 mixed rungs and division rungs (20 ÷ 5) | "Each rung is one more group"; swapped rungs | Table Tennis / Match de tables
- G2-OP-10 | three-and-four-array-builder | build-set (deal) | put counters into equal rows to build an array | L1 3 rows of 2-5; L2 4 rows / 3 rows of 6; L3 rows of 5-8 | "Every row the same, none left over" | Array Builder / Le constructeur de tableaux
- G2-OP-12 | turn-the-array | slot-order (digits) | turn an array and write the swapped fact, x1 and x0 facts | L1 swap factors; L2 x1 and x0; L3 product after swapping | "Rows become columns, the total stays" | Turn the Array / Tourne le tableau
- G2-OP-16 | equal-groups-to-times | build-set (deal) | the repeated addition and times sentence are shown; put equal counters on each plate | L1 2-3 plates; L2 4 plates; L3 5 plates | "Equal groups are all the same size" | Equal Groups / Des groupes égaux
- G2-OP-16 | array-to-sentence | slot-order (digits) | an array of dots; write rows, in each row, in all | L1 2x3 style; L2 up to 5x3; L3 products over 20 | "Rows first, then how many in each row" | Array to Sentence / Du tableau au calcul

## Problem solving and reasoning (G2-PSR) - built

- G2-PSR-1 | story-to-number-sentence | slot-order (digits) | a short story is read; drag digit and sign cards to write the sentence | L1 to 20; L2 two-digit; L3 compare and missing-part stories | "Does the number grow (plus) or shrink (minus)?"; minus puts the big number first | Story to Number Sentence / De l'histoire au calcul
- G2-PSR-2 | equal-groups-stories | build-set (deal) | fill the bags (times story) or deal things out to friends (sharing story) so every group is equal | L1 times; L2 share into 2-4; L3 share into 4-5 | "Deal one at a time to each group" | Equal Groups Stories / Histoires de groupes égaux
- G2-PSR-3 | two-step-shop-story | slot-order (digits) | buy two things, pay with a note, write the change or money left | L1 to 20; L2 to 100; L3 "how much is left" | "That is only the first step"; check by adding back | Two-Step Shop / La boutique en deux étapes
- G2-PSR-4 | bar-model-builder | build-set (bar) + slot-order (digits) | build the missing part of a bar from cubes; bigger numbers are written with digit cards | L1 to 12; L2 to 20; L3 two-digit wholes | "Take the known part away from the whole" | Bar Model Builder / Construis la barre
- G2-PSR-5 | compare-bars-story | build-set (bars) | two bars side by side; build the gap with cubes from a pool that holds spare cubes, or build the longer bar from "N more than" | L1 bars to 10; L2 to 18; L3 build the longer bar | "The gap only shows what sticks out" | Compare Bars / Compare les barres
- G2-PSR-6 | outfit-maker | slot-order (list) | each top is fixed in a row of lines; drag a bottom next to each top so no outfit is missing or repeated | L1 2x2, 2x3; L2 3x2, 3x3; L3 3x3, 2x4 | "Do not use the same pair twice"; "an outfit is missing" | Outfit Maker / Le créateur de tenues
- G2-PSR-7 | list-it-in-order | slot-order (fill) | complete an organised list of pairs (1+2, 1+3, 2+3...) or two-digit numbers from given digits | L1 pairs of 3 numbers; L2 pairs of 4; L3 digit numbers | "Pair the first number with each of the others, then move on" | List It in Order / Liste en ordre
- G2-PSR-8 | always-sometimes-never-sort | slot-order (bins) | test statements with examples and drag them to always / sometimes / never | L1 two boxes; L2 three boxes; L3 more statements | "If one example works and one does not, it is sometimes" | Always, Sometimes, Never / Toujours, parfois, jamais

## Fluency (G2-FL) - built

- G2-FL-1 | bridge-the-ten-hops | slot-order (hop track) | the frog hops to the next ten, then the rest; drag the landing numbers onto the stones (stones show +2, +3) | L1 within 20; L2 from 2-digit; L3 bigger | "Hop to the next ten first" | Bridge the Ten / Passe la dizaine
- G2-FL-2 | back-through-ten-frog | slot-order (hop track) | same, hopping back (-4, -2) | L1 within 20; L2 2-digit; L3 across 100 | "Hop back to the ten first" | Back Through the Ten / Recule par la dizaine
- G2-FL-3 | tens-jump-line | slot-order (hop track) | hop in tens up or down; drop each landing number | L1 up from a tens number; L2 any start, up and down; L3 longer | "Each hop changes only the tens digit" | Tens Jump Line / La ligne des dizaines
- G2-FL-4 | mental-hundreds-hop | slot-order (hop track) | hop in hundreds or tens from a 3-digit number | L1 hundreds up; L2 hundreds up/down; L3 tens | "Each hop changes one digit" | Hundreds Hop / Sauts de centaines
- G2-FL-4 | which-digit-changes | slot-order (digits) | add or subtract 100/10/1 and write the new 3-digit number | L1 +100/+10; L2 +/-; L3 -200, -30, -5 | names the digit slip (hundreds / tens / ones) | Which Digit Changes? / Quel chiffre change ?
- G2-FL-5 | double-trouble-mirror | build-set (mirror) + digits | copy a pile across a mirror (L1); double and near double with digit cards (L2, L3) | to 8; to 25 and 50; near doubles | "Double the tens and double the ones" | Double Trouble Mirror / Le miroir des doubles
- G2-FL-6 | halving-machine | build-set (split) + digits | split a pile into two equal halves (L1); write half of an even number (L2 to 50, L3 to 100) | "Half the tens, then half the ones" | Halving Machine / La machine à moitiés
- G2-FL-7 | round-to-ten-hop | slot-order (bins) | drop numbers on the ten they hop to | L1 clear cases; L2 halfway 5s; L3 3-digit | "1-4 hops down, 5-9 hops up" | Round to the Nearest Ten / Arrondis à la dizaine
- G2-FL-7 | midpoint-five-rule | slot-order (digits) | write the number rounded to the nearest ten | L1 no 5; L2 a 5 in the ones; L3 3-digit | "A 5 is halfway, and halfway rounds up" | The Halfway Rule / La règle du milieu
- G2-FL-8 | estimate-then-add | slot-order (digits) | round both numbers then write the estimate | L1/L2 sums; L3 differences | "Round both to the nearest ten first"; the exact answer is refused | Estimate Then Add / Estime puis calcule
- G2-FL-9 | round-then-times | slot-order (digits) | round the big number then multiply | L1 x2; L2 x3 to x5; L3 bigger | "Round, then multiply" | Round Then Times / Arrondis puis multiplie
- G2-FL-10 | answer-detective | slot-order (bins) | check each answer with the inverse; drop it in "checks out" or "needs fixing" | L1 sums to 50; L2 mixed to 100; L3 with trades and over 100 | "Undo it with the inverse" | Answer Detective / Détective des réponses
- G2-FL-11 | fact-grows-tens | slot-order (digits) | a known fact becomes ten times bigger; write the answer | L1 +; L2 -; L3 x | "Use the fact you know, add a zero" | Fact Grows Tens / Le calcul grandit en dizaines
- G2-FL-11 | derived-fact-match | slot-order (match) | drop each answer on the tens fact it grows from | L1 +; L2 -; L3 x | same hint | Derived Fact Match / Associe les calculs dérivés

## Number sense (G2-NS) - built

- G2-NS-1 | hundreds-odometer-count | slot-order (hop track) | numbers on an odometer pass a hundred; drop the missing ones | L1 up through 99/100; L2 counting back; L3 longer runs | "After 99 comes a new hundred" | Odometer / Le compteur kilométrique
- G2-NS-2 | number-name-match | slot-order (match) | drop each number name on its numeral (names spoken in en or fr) | L1 round hundreds; L2 zeros and teens; L3 look-alikes (113/130/311) | "Hundreds first, then tens, then ones" | Number Name Match / Associe les noms de nombres
- G2-NS-4 | number-line-darts | slot-order (track) | marks 0, 500, 1000 (and 250, 750) are fixed; drop the dart numbers in place | L1 one either side of 500; L2 with quarter marks; L3 two in one stretch | "Smaller numbers sit nearer 0" | Number Line Darts / Fléchettes sur la droite
- G2-NS-5 | skip-count-rhythm-track | slot-order (hop track) | drop missing numbers in a skip-count run | L1 2/5/10 from 0; L2 3s and any start; L3 longer runs | "The gap between the first two numbers is the step" | Skip-Count Track / La piste des sauts
- G2-NS-6 | four-and-eight-train | slot-order (track) | wagons numbered in 4s or 8s; drop the missing numbers | L1 4s; L2 8s; L3 any start | "Double the 4s for the 8s" | The 4s and 8s Train / Le train des 4 et des 8
- G2-NS-7 | hundred-hop-rocket | slot-order (hop track) | the rocket hops in 50s or 100s across hundreds | L1 100s; L2 50s; L3 back | "A hop of 100 changes the hundreds digit" | Hundred Hop Rocket / La fusée des centaines
- G2-NS-8 | meet-ten-thousand | slot-order (digits on a labelled mat) | write a big number on thousands/hundreds/tens/ones places | L1 4-digit; L2 with zeros; L3 one more than 9,999 | "A place with nothing holds a 0" | Meet Ten Thousand / Découvre dix mille
- G2-NS-8 | big-number-slide-reader | slot-order (order) | order 4-digit numbers | L1 different thousands; L2 same thousands; L3 close, four cards | "Compare the thousands first" | Big Number Slide / Glisse les grands nombres
- G2-NS-9 | roman-clock-faces | slot-order (match) | drop clock numbers on their Roman numerals | L1 I-IV; L2 V-VIII; L3 IX-XII | "A small letter before a big one takes away" | Roman Clock / Cadran en chiffres romains
- G2-NS-9 | roman-numeral-builder | slot-order (letters) | build 1-12 with I, V, X | L1 1-3, 5-7; L2 4, 8, 9, 10; L3 11, 12 mixed | "Four and nine take away" | Roman Numeral Builder / Construis un chiffre romain
- G2-NS-10 | odd-even-pairing-party | build-set (pair) | split children into two equal teams; who waits? | L1 to 10; L2 to 20; L3 to 30 | "If one is left over the number is odd" | Pairing Party / La fête des équipes
- G2-NS-10 | last-digit-odd-even-sort | slot-order (bins) | drop numbers in even / odd by the last digit | L1 under 50; L2 under 100; L3 3-digit | "Only the last digit matters" | Last Digit Sort / Tri par dernier chiffre

## Number theory (G2-NT) - built

- G2-NT-1 | multiples-hundred-chart | number-chart (paint) | paint the multiples of n on the chart | L1 2s/5s/10s to 30; L2 3s and 4s to 40; L3 6s-9s to 100 | "Skip-count to check"; missing / extra multiple | Multiples Chart / Le tableau des multiples
- G2-NT-1 | multiple-or-not-bingo | slot-order (bins) | drop numbers in "a multiple of n" / "not a multiple of n" | same ladder | "If you land on it, it is a multiple" | Multiple or Not? / Multiple ou pas ?
- G2-NT-2 | table-pattern-hunt | slot-order (ladder) | drop the answers of a table on rungs 3x1, 3x2... and spot the pattern | L1 2s/5s/10s; L2 3s/4s; L3 9s | "tens up by one, ones down by one" | Table Pattern Hunt / Chasse aux régularités
- G2-NT-2 | even-or-odd-product-predict | slot-order (bins) | predict even / odd product of each fact | L1 x2/x10 vs odd x odd; L2 small; L3 bigger factors | "Only odd times odd gives odd" | Predict the Product / Devine le produit

## Fractions (G2-FR) - built

- G2-FR-1 | pizza-slice-names | slot-order (bins) | bars with one coloured part dropped in the box of their unit fraction (1/2, 1/3...) | L1 halves-quarters; L2 fifths-sixths; L3 eighths-tenths | "Count all the equal parts: that is the bottom number" | Slice Names / Le nom des parts
- G2-FR-2 | colour-the-fraction | build-set | move parts of a bar into "coloured" | L1 to quarters; L2 fifths-eighths; L3 tenths | "The top number says how many parts to colour" | Colour the Fraction / Colorie la fraction
- G2-FR-3 | fraction-ruler-slider | slot-order (track) | drop fractions on a 0-1 ruler | L1 halves/quarters; L2 thirds/fifths/sixths; L3 tenths, eighths | "Same bottom, bigger top is further along" | Fraction Ruler / La règle des fractions
- G2-FR-4 | whole-as-fraction-sort | slot-order (bins) | drop fractions in less than 1 / equal to 1 / more than 1 | L1 two boxes; L2 three; L3 two per box | "Same top and bottom: a whole" | Whole or More? / Entier ou plus ?
- G2-FR-5 | fold-and-match-halves | slot-order (match) | drop each equivalent fraction (2/4) on the bar showing the same amount (1/2) | L1 halves, quarters; L2 thirds; L3 fifths, tenths | "Same amount shaded, cut into more parts" | Same Amount / Même quantité
- G2-FR-6 | fraction-order-train | slot-order (track) | order fractions with the same bottom | L1 fourths-fifths; L2 eighths-tenths; L3 five wagons | "Bigger top number is the bigger fraction" | Fraction Order Train / Le train des fractions
- G2-FR-7 | which-pizza-more | slot-order (track) | order fractions with the same top | L1 unit fractions; L2 twos and threes on top; L3 four cards | "More slices means smaller slices" | Which Pizza Is More? / Quelle pizza est la plus grande ?
- G2-FR-8 | tenths-strip-count | slot-order (track) | count on in tenths, drop the missing ones | L1 from 0; L2 from any tenth; L3 across one whole | "Ten tenths make one whole" | Counting Tenths / Compter les dixièmes
- G2-FR-9 | fraction-strip-join | build-set + digits | slide the parts of two strips onto one strip (L1); write the top number of the sum (L2, L3) | "Add the top numbers, the bottom stays" | Join the Strips / Réunis les bandes
- G2-FR-10 | share-in-four-groups | build-set (deal) + digits | share a set into 4 equal groups (a quarter), 2 or 3 (L2); write 3/4 of 20 (L3) | "Find one group first, then take three" | Share in Groups / Partage en groupes
- G2-FR-11 | quarter-step-line-hop | slot-order (hop track) | hop a quarter at a time; drop landings (0, ¼, ½, ¾, 1, 1¼...) | L1 from 0; L2 other starts; L3 back | "Four quarters make one whole" | Quarter Step Hop / Sauts d'un quart
- G2-FR-11 | half-step-staircase | slot-order (strip) | climb in halves; drop numbers on steps | L1 from 0; L2 other starts; L3 down | "Two halves make one whole" | Half-Step Staircase / L'escalier des moitiés

## Algebra, measures, time, money, geometry, position, data, probability - built (summary)

Same pattern as above: each row replaces a placeholder under the same slug; ladder L1 = grade 1, L2/L3 = grade 2; en + fr strings under `<pluginId>.*`. Titles are in `packages/syllabus-content-g2/src/g2Meta.ts` (en / fr).
- ALG: ALG-1 hidden-weight-scale (build-set scale pans, then digits); ALG-2 times-mystery-box (deal, digits); ALG-3 sequence-train (fill gaps + drop the rule); ALG-4 hundred-stairs-sequence (hop track); ALG-5 sequence-rule-detective (fill gaps, decoys break the rule); ALG-6 greater-lesser-equal-flip (drop the sign between expressions); ALG-7 equal-sides-scale (digits).
- MEA: MEA-1 which-tool-sort (bins); MEA-2 ruler-snap-measure (ribbon art + digits, offset starts); MEA-3 guess-then-measure (match estimates); MEA-4 longer-by-how-much (two ribbons + digits); MEA-5 ruler-as-number-line (fill marks, then gap); MEA-6 kitchen-scale-reader (build-set bags); MEA-7 jug-fill-reader (vessel art + digits); MEA-8 unit-sort-kitchen (bins g/kg/ml/l); MEA-9 thermometer-weather-report (tower art + digits).
- TIM: TIM-1 set-the-clock-quarter and TIM-2 count-fives-clock (clock-face set); TIM-3 am-or-pm-day-sort (bins); TIM-4 time-unit-ladder (order); TIM-5 days-in-each-month (bins 30/31/Feb); TIM-6 how-long-timeline and TIM-7 half-hour-train-trip (clock emoji + digits).
- MON: MON-1 write-the-amount (match, "$3.40" / "3,40 $"); MON-2 coin-purse-fill and MON-3 fewest-coin-challenge (purse slots, any order of the right coins); MON-4 money-coin-shop-scene and MON-5 count-up-change-till (digits).
- GEO: GEO-1 polygon-name-match, GEO-2 mystery-shape-clues, GEO-3 solid-sticker-count (matches); GEO-4 sort-shapes-by-properties, GEO-7 corner-checker (bins); GEO-5 shape-recipe-draw, GEO-6 fold-and-mirror-butterfly, GEO-8 draw-segment-ruler (grid-moves place, one dot); GEO-9 connect-the-straight-dots (shape-board hunt); GEO-10 tile-the-rectangle (build-set rows). Note: grid-moves paint/place with a model shows the answer, so those rows place one dot.
- POS: POS-1 robot-turn-trainer, POS-2 spinner-turn-code (facing after a turn); POS-3 treasure-grid-find (place on B3); POS-4 map-landmark-refs (letter map + digits); POS-5 grid-token-route (route); POS-6 route-debug-robot (missing arrow).
- DAT: DAT-1 tally-the-playground (gates of five); DAT-2 pictogram-key-builder; DAT-3 label-the-bars; DAT-4 fill-the-survey-table; DAT-5 how-many-more-bars; DAT-6 pencil-length-plot; DAT-7 build-graph-from-data.
- PRB: PRB-1 certain-or-impossible-sort; PRB-2 chance-word-line; PRB-3 coin-and-dice-outcomes and all-the-outcomes-list (every ordering of the right outcomes accepted).
