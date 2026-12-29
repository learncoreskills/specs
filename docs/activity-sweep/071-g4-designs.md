# 071 G4 designs (batch 5, written while implementing 2026-10-17; owner reviews afterwards)

**Counting rule used for the gap.** `npm run syllabus:gap` reports 0 because the G6 regeneration (933e826) marked every planned slug `built`, including the two-item multiple-choice placeholders in `packages/syllabus-content-g4/src/topics/*.ts`. A skill counts a slug as playable only if it was `built` in `syllabus.generated.json` before that flip (git `933e826~1`: the competency-based `syllabus-g4-*` exercises, plus G4-PV done in spec 067) or is a scene-backed activity from this batch. Real G4 gap: 123 skills, 121 under 2 playable, 154 activities (the spec figure). Placeholders are replaced, not counted. G4-PV is already done.

Format: skill | slug | scene | interaction | ladder L1/L2/L3 (L1 = grade 1 of the competency, L2 and L3 = grade 2) | wrong-answer feedback | en / fr title. Every activity: seeded layout (`layoutSeed`), en + fr strings shipped together under `<pluginId>.*` (package `*Strings.ts`, mirrored to the app by `scripts/mirrorG4Strings.ts`), a wrong answer shows its hint and can be replayed, no penalty. No new scene is needed unless a row says NEW SCENE NEEDED.

## Number sense (G4-NS)
- G4-NS-1 | number-word-match | slot-order (compose) | read the number in words, drag digit cards into place-grouped boxes | L1 5-6 digits no inner zero; L2 6 digits with zero groups; L3 to 7 digits (millions) | groups named millions / thousands / ones; "Say each group of three, then write it" | Words to Digits / Des mots aux chiffres
- G4-NS-2 | bigger-number-duel | slot-order (compose) | drag digit cards into boxes to make the biggest (or smallest) number | L1 5 digits; L2 6 digits with a 0; L3 7 digits, repeated digits | "Biggest digits go in the biggest places"; zero not first | Biggest Number Duel / Duel du plus grand nombre
- G4-NS-2 | population-lineup | slot-order (strip) | drag town populations into order | L1 4 numbers of different length; L2 same length 5-6 digits; L3 5 numbers to millions, descending | "Compare from the left, the first different digit decides" | Population Lineup / File des populations
- G4-NS-3 | group-by-three-reader | slot-order (compose) | drag the group names (billion, million, thousand) beside each group of three digits | L1 one name; L2 two; L3 three with an empty group | "Name each group of three after the digits it holds" | Group Reader / Lecteur de tranches
- G4-NS-3 | how-big-is-a-billion | slot-order (strip) | fill the missing rungs of a "1 000 times bigger" ladder | L1 1 000 to 1 000 000 000, one gap; L2 two gaps, other starts; L3 climb down | "Each rung has three more zeros" | Billion Ladder / L'échelle du milliard
- G4-NS-4 | big-number-zoom-line | slot-order (track) | drop the missing marks onto a line from 0 to 1 000 000 | L1 jump 100 000; L2 jump 250 000 or 200 000; L3 zoomed window with small jumps | "Add the same jump each time" | Zoom Line / La droite qui zoome
- G4-NS-4 | halfway-hunt | slot-order (track) | drop the halfway (and quarter) marks between two big numbers | L1 one gap, round ends; L2 three gaps; L3 non-round ends | "Halfway is the sum of both, shared in two" | Halfway Hunt / Chasse au milieu
- G4-NS-5 | roman-clock-tower | slot-order (compose) | drag Roman letters to spell a number, or digits for a Roman numeral | L1 to 39; L2 to 399; L3 to 1999 (CM, XC, IV) | "I before V or X takes away"; letters left to right big to small | Roman Clock Tower / La tour aux chiffres romains
- G4-NS-6 | lakh-crore-reader | slot-order (compose) | drag digits into a place chart named in ones ... lakh, ten lakh, crore | L1 lakh only; L2 ten lakh; L3 crore | "After thousands comes the lakh: 1,00,000" | Lakh and Crore Chart / Tableau lakh et crore
- G4-NS-6 | comma-style-compare | slot-order (match) | match each lakh-style number to the same number in international style | L1 six digits; L2 seven digits; L3 crores with decoys | "Same digits, different commas" | Comma Match / Les virgules jumelles
- G4-NS-7 | below-zero-lift | grid-moves (move) | ride a lift down through ground floor to a basement floor | L1 2 floors; L2 across zero up to 5; L3 start below zero, go up | lift bumps the end / "Zero is the ground floor, below it the numbers get a minus" | Basement Lift / L'ascenseur du sous-sol
- G4-NS-7 | zero-crossing-count | slot-order (strip) | fill the gaps of a count that goes through zero | L1 step 1; L2 step 2 and 3; L3 steps 5 and 10 | "Keep subtracting the same step; below zero it gets a minus" | Count Through Zero / Compter à travers zéro
- G4-NS-8 | thermometer-walk | grid-moves (move) | climb a thermometer from a cold to a warm temperature, one degree a step | L1 gap to 6; L2 to 9; L3 to 12 | stops short / passes the goal, "count the steps from below zero to zero, then above" | Thermometer Climb / Grimpe le thermomètre
- G4-NS-8 | temperature-swing-cards | slot-order (compose) | split a swing at zero: drag the two parts and the total | L1 gap under 10; L2 under 15; L3 under 30 | "Count to zero first, then the rest" | Swing Through Zero / Passer par zéro

## Operations (G4-OP)
Shared look: the written sentence or column sum is a grid of fixed cells and boxes (slot-order with `columns`); the child drags digit or number cards into the boxes. Decimals are never drawn with a separator inside a scene (a shared scene cannot localise "." / ","): the prompt shows the decimal in the language's style and the answer boxes carry place names (tenths, hundredths).
- G4-OP-1 | column-regroup-blocks | slot-order (column grid) | write the carry (or borrow) flags above each column, then the answer digits under the line | L1 3 digits; L2 4 digits; L3 5 digits and borrowing across zeros | wrong carries earn "when a column makes 10 or more, carry 1" / "borrow 1 from the next column" | Column Regroup / Colonnes et retenues
- G4-OP-2 | inverse-check-detective | slot-order (bins) | undo each worked calculation and sort it into "Checks out" / "Mistake" | L1 4-digit additions; L2 subtractions; L3 5-digit, mixed | "undo an addition with a subtraction" | Inverse Detective / Détective de l'inverse
- G4-OP-3 | line-up-the-point | slot-order (column grid) | same column grid with decimals, place names over the columns | L1 tenths; L2 hundredths; L3 hundredths with borrowing | "tenths under tenths" | Line Up the Point / Aligne la virgule
- G4-OP-4/5/14 | area-model-builder | slot-order (grid) | fill every box of an area grid with side part x top part | L1 3-digit x 1-digit; L2 2 x 2 digits; L3 3-4 digit x 2 digit | zero slips ("20 x 4 is 80, not 8") | Area Model / Le modèle de l'aire
- G4-OP-6 | decimal-times-whole-grid | slot-order (sentence) | multiply or divide as whole numbers, then place the answer digits under place names | L1 tenths x whole; L2 hundredths, tenths / whole; L3 bigger | "same number of decimal places" | Decimal Times Whole / Décimal fois entier
- G4-OP-7 | share-out-long-division | slot-order (long-division grid) | quotient digits above the dividend, then the remainder | L1 3-digit exact; L2 with remainder; L3 4-digit | "share one place at a time" | Share Out / Le grand partage
- G4-OP-8 | remainder-sort-stories | slot-order (bins) | drop each story in "round up", "drop the rest" or "the rest is the answer" | L1 two bins; L2-L3 three | one hint per bin | Remainder Stories / Histoires de restes
- G4-OP-9 | chunking-by-tens | slot-order (sentence) | take a big chunk of groups, then the rest, then the total | L1 divisors 15-25; L2 12-18; L3 21-32 | "take big chunks first" | Chunking / Division par morceaux
- G4-OP-10 | times-or-more-sort | slot-order (match) | match each arrow "4 -> 12" to x3 or +8 | L1 to 20; L2 to 100; L3 to 300 | "times as many multiplies, more than adds" | Times or More? / Fois ou de plus ?
- G4-OP-11 | regroup-factors-race | slot-order (sentence) | pair the friendly factors first, then finish | L1 2x5; L2 25x4; L3 125x8 | "any order gives the same product" | Regroup the Factors / Regroupe les facteurs
- G4-OP-12 | order-of-operations-error-hunt | slot-order (bins) | sort worked lines into correct and mistaken | L1 + and x; L2 - and /; L3 larger | "multiply and divide first" | Order Error Hunt / Chasse aux erreurs d'ordre
- G4-OP-12 | operation-order-race | slot-order (sentence) | write the part done first, then the answer | L1-L3 as above | same | Order of Operations Race / Course des priorités
- G4-OP-13 | bracket-bonanza | slot-order (sentence) | work out the brackets first, then finish | L1 (a+b)xc; L2 larger; L3 two brackets | "brackets first" | Bracket Bonanza / Fête des parenthèses
- G4-OP-13 | bracket-or-not-match | slot-order (match) | match expressions with and without brackets to values | L1-L3 | "brackets change the order" | Bracket or Not? / Avec ou sans parenthèses ?
- G4-OP-14 | two-by-two-box-method | slot-order (sentence) | four partial products then the total | L1 12 x 13; L2 23 x 14; L3 47 x 36 | zero slips, sum slips | Box Method / La méthode des cases

## Fluency (G4-FL)
- G4-FL-1 | zero-count-sprint | slot-order (sentence) | do the basic fact, then drag the full answer with its zeros | L1 tens; L2 hundreds and thousands, first divisions; L3 zeros in both factors, divisions | "cover the zeros, do the fact, put them back" | Zero Count Sprint / Sprint des zéros
- G4-FL-2 | near-ten-jump | slot-order (sentence) | jump to the round number and drag the adjustment | L1 to the ten; L2 hundred; L3 thousand | "how far from the round number?" | Near-Round Jump / Saut vers le nombre rond
- G4-FL-3 | double-half-machine | slot-order (sentence) | half one factor, double the other, then the product | L1 x5; L2 x25 / x15; L3 bigger | "halve one, double the other" | Double-Half Machine / Machine double-moitié
- G4-FL-4 | round-then-multiply-bet | slot-order (sentence) | round the factor, drag the estimate digits | L1 to ten; L2 hundred; L3 thousand | wrong place of rounding, wrong zeros | Round and Bet / Arrondis et parie
- G4-FL-5 | compatible-numbers-match | slot-order (match) | match each division to the estimate from friendly numbers | L1 2-digit; L2 3-digit; L3 4-digit | "swap for a friendly number" | Friendly Numbers / Les nombres amis
- G4-FL-6 | strategy-picker | slot-order (match) | match each calculation to a strategy token | L1 three strategies; L2-L3 four | "near round, double-half, zeros or splitting?" | Strategy Picker / Choisis ta stratégie
- G4-FL-6 | mental-or-paper-sort | slot-order (bins) | sort calculations into "In my head" / "On paper" | L1-L3 split sizes vary | friendly numbers vs many digits | Head or Paper? / Tête ou papier ?
- G4-FL-7 | times-table-fact-sprint | slot-order (match) | match facts (and divisions at L3) to answers, no timer | L1 to 9 x 9; L2 to 12 x 12; L3 mixed with divisions | "think of the table" | Fact Sprint / Sprint des tables
- G4-FL-7 | fact-family-match | slot-order (grid) | fill the missing number of each fact of a family | L1 x; L2 up to 12; L3 starts from a division | "three numbers make four facts" | Fact Families / Familles de faits

## Number theory (G4-NT)
- G4-NT-1 | factor-rainbow | slot-order (grid) | one box per row of a factor-pair list, complete every pair of a number | L1 to 30; L2 to 60; L3 to 100 | "divide by one factor to find its partner" | Factor Rainbow / L'arc-en-ciel des facteurs
- G4-NT-2 | multiple-hopper | number-chart (paint) | paint every multiple of a number | L1 2, 3, 4, 5, 10 to 30; L2 3, 4, 5, 6, 8 to 60; L3 6, 7, 8, 9, 11, 12 to 100 | extra / missing multiple hints | Multiple Hopper / Le sauteur de multiples
- G4-NT-3 | common-factor-venn-sort | slot-order (bins) | sort the factors of two numbers into only A / both / only B | L1 pairs up to 16; L2 to 30; L3 to 48 | "a factor of both goes in the middle" | Factor Venn / Venn des facteurs
- G4-NT-3 | shared-factor-match | slot-order (match) | match number pairs to their greatest common factor | L1-L3 growing | "biggest number that divides both" | Shared Factor / Le facteur partagé
- G4-NT-4 | sieve-sweep | number-chart (paint) | paint only the primes | L1 to 30; L2 to 50; L3 to 100 | 1 is not prime; extra composite; missing prime | Sieve Sweep / Le crible
- G4-NT-5 | divisible-sort-chutes | slot-order (bins) | slide numbers down the chute for 2 only / 5 only / both / neither | L1 2-digit; L2 3-digit; L3 4-digit | "look at the last digit" | Divisibility Chutes / Toboggans de divisibilité
- G4-NT-6/7 | square-and-cube-builder | grid-moves (paint) + build-set | paint an n by n square from the corner; stack cubes into n square layers | L1 squares 2-5; L2 squares 3-6 and a 2-cube; L3 squares 5-8 and a 3-cube | non-square rectangle, uneven layers | Square and Cube Builder / Bâtisseur de carrés et cubes
- G4-NT-6 | square-number-spotter | number-chart (paint) | paint the squares | L1 to 50; L2 to 100; L3 to 144 | extra / missing square | Square Spotter / Le chasseur de carrés
- G4-NT-7 | cube-stack-counter | slot-order (sentence) | write n cubed as three equal factors and its value | L1 1-3; L2 4-5, 10; L3 6-10 | "n cubed is n x n x n" | Cube Stack / La pile de cubes
- G4-NT-8 | common-multiple-hopper | number-chart (paint) | two hoppers: paint where both land | L1 2-5 to 45; L2 to 72; L3 to 100 | only-one-hopper numbers | Two Hoppers / Deux sauteurs
- G4-NT-8 | shared-multiple-grid | slot-order (match) | match pairs to their lowest common multiple | L1-L3 growing | "smallest number both divide into" | Lowest Common Multiple / Plus petit multiple commun

## Fractions (G4-FR)
- G4-FR-1 | fraction-wall-match | slot-order (match) | match each shaded bar (emoji bar + fraction) to the simplest equal fraction | L1 halves to quarters; L2 tenths and twelfths; L3 harder reductions | "count shaded and all parts, find the simplest equal" | Fraction Wall Match / Mur des fractions
- G4-FR-2 | factor-peel-simplifier | slot-order (sentence) | drag the common factor to divide by, then the reduced fraction | L1 factors up to 7; L2 to 15; L3 to 32 | dividing by a smaller factor ("you can still divide") | Factor Peel / Épluche les facteurs
- G4-FR-3 | half-or-more-sort | slot-order (bins) | sort fractions into less than, exactly, more than one half | L1 to eighths; L2 to twelfths; L3 to thirtieths | "half of the bottom is the benchmark" | Half or More / Moitié ou plus
- G4-FR-3 | fraction-duel-cards | slot-order (strip) | place four fractions around a fixed 1/2 on a line, smallest first | L1 wide gaps; L2 close; L3 very close | "compare each with 1/2 first" | Fraction Line / La file des fractions
- G4-FR-4 | common-denominator-lineup | slot-order (strip) | order fractions with different bottoms, up or down | L1 halves-eighths; L2 thirds-twelfths; L3 five fractions | "rename with a common denominator" | Common Denominator Lineup / File à dénominateur commun
- G4-FR-5 | mixed-number-stack | slot-order (sentence) | improper to mixed, and back | L1 improper to mixed; L2-L3 both ways | divide / multiply-and-add hints | Mixed Number Stack / Pile de nombres mixtes
- G4-FR-6 | fraction-strip-add | slot-order (sentence) | top and bottom boxes of a sum or difference | L1 within 1; L2 to twelfths; L3 improper results | bottom stays the same | Fraction Strip Add / Bandes de fractions
- G4-FR-6 | wholes-and-parts-puzzle | slot-order (match) | match each fraction to the partner that makes a whole (two at L3) | L1-L3 | "a whole is all the parts" | Make a Whole / Fais un entier
- G4-FR-7 | denominator-match-builder | slot-order (sentence) | rename one fraction then add or subtract | L1 halves/quarters/eighths; L2 subtraction; L3 twelfths | "rename so both have the same bottom" | Rename and Add / Renomme et additionne
- G4-FR-8 | recipe-mixed-totals | slot-order (sentence) | wholes, parts, then the trade | L1 same bottom; L2 totals over one whole; L3 subtraction | "trade parts for a whole" | Recipe Totals / Totaux de recette
- G4-FR-9 | fraction-split-puzzle | slot-order (sentence) | find the missing part of a decomposition | L1 two parts; L2 three; L3 whole plus part | "take away what you have" | Fraction Split / Fractions en morceaux
- G4-FR-10 | fraction-groups-builder | slot-order (sentence) | k groups of a fraction, top x k, bottom kept; mixed form at L3 | L1 3-4 groups with the repeated sum shown; L2 plain; L3 improper to mixed | "multiply the top, keep the bottom" | Fraction Groups / Groupes de fractions
- G4-FR-11 | fraction-of-a-set-shop | build-set | move items from the shelf to the bag | L1 unit fractions; L2 3/4, 2/3, 3/5; L3 5/6, 7/10 | "one group is not enough: take as many as the top says" | Fraction Shop / La boutique des fractions

## Rational numbers (G4-RP)
Scene numerals use the decimal point in both languages (a shared scene cannot localise the separator); prompts and hints use the comma in French. Owner decision: a localisable `text` on scene cards would remove this.
- G4-RP-1 | decimal-duel-cards | slot-order (strip) | order four decimals, up or down | L1 tenths and hundredths; L2 whole parts and zeros; L3 three places and traps | "compare place by place; more digits is not bigger" | Decimal Duel / Duel de décimaux
- G4-RP-2 | decimal-number-line-pins | slot-order (track) | pin missing marks on a decimal line | L1 steps of 0.1; L2 0.25, 0.05, 0.5; L3 0.01, 0.02, 0.005 | "find the step first" | Decimal Pins / Repères décimaux
- G4-RP-2 | decimal-between-hunt | slot-order (track) | put the decimals between two others in order, with decoys | L1 one; L2 two; L3 three | "bigger than the first, smaller than the second" | Between Hunt / Chasse entre deux
- G4-RP-3 | round-the-price-tag | slot-order (match) | match tags to the nearest whole number | L1 tenths; L2 hundredths; L3 carries (9.7 to 10) | "5 or more rounds up" | Round the Tag / Arrondis l'étiquette
- G4-RP-4 | measure-sum-lab | slot-order (place chart) | add or subtract decimal measures into place-named boxes | L1 tenths; L2 hundredths; L3 unequal lengths and borrowing | "line up by place" | Measure Sum Lab / Labo des mesures
- G4-RP-5/6 | hundred-grid-painter | number-chart (slide) | slide a token on the hundred grid to a percent or a fraction | L1 tens; L2 quarters and fives; L3 fractions and odd percents | "percent means out of 100" | Hundred Grid Slider / Le curseur de la grille (the planned name said "painter": painting 40+ squares by tapping was judged too long)
- G4-RP-6 | percent-fraction-decimal-match | slot-order (match) | match fractions and decimals to percents | L1 benchmarks; L2 decimals and twentieths; L3 eighths and halves of a percent | "write it out of 100" | Same Amount / Même quantité

## Algebra and patterns (G4-ALG)
- G4-ALG-1 | pattern-machine-builder | slot-order (strip) | fill the next terms of a pattern from its rule (decoy cards) | L1 add/subtract small; L2 bigger steps; L3 multiply | "apply the rule to the last number" | Pattern Machine / Machine à suites
- G4-ALG-2 | pattern-feature-hunt | number-chart (paint) | paint every number of "start, add k" up to the chart's end | L1 steps 2, 5, 10; L2 4-9; L3 to 100 | extra / missing number | Pattern Hunt / Chasse aux suites
- G4-ALG-2 | rule-or-not-sort | slot-order (bins) | sort number lists into "follows the rule" and "breaks the rule" | L1-L3 as the machine | "check every step" | Rule or Not? / Règle ou pas ?
- G4-ALG-3 | growing-matchstick-patterns | build-set + slot-order | build shape n from sticks (triangles 2n+1, squares 3n+1); L3 predicts shape 8-20 in digit boxes | L1 shapes 4-6; L2 5-7; L3 far shapes | "how many sticks each new shape adds" | Growing Matchsticks / Bâtonnets qui grandissent
- G4-ALG-3 | shape-pattern-predictor | slot-order (table) | table of shape numbers and tiles; fill the next three | L1 +2..+5; L2 +3..+8; L3 | "see what each shape adds" | Shape Predictor / Prévois la forme
- G4-ALG-4/5 | balance-the-mystery-box | build-set | move counters into one mystery box so both sides are equal | L1 box + a = b; L2 take away forms; L3 two-step (2 x box + 3 = 11) | "what goes in the box plus the other part makes the total" | Mystery Box Balance / Équilibre la boîte mystère
- G4-ALG-5 | undo-the-steps-solver | slot-order (sentence) | undo a two-step sentence from the end | L1 box x m + a; L2 minus and brackets; L3 division | "undo the last step first" | Undo the Steps / Défais les étapes
- G4-ALG-6 | function-machine-tables | slot-order (table) | fill two missing outputs and write the one-step rule | L1 +k, x2, x3; L2 x4..x6, -k; L3 x7..x12 | "same change for every pair" | Function Machine / Machine à fonction
- G4-ALG-7 | two-step-machine | slot-order (table) | fill two outputs, write the multiplier and the adjustment | L1 x2+1..; L2 x3+5, x5-2; L3 x7-4.. | "multiply, then add or subtract" | Two-Step Machine / Machine à deux étapes

## Measurement (G4-MEA)
- G4-MEA-1 | length-ladder-converter | slot-order (sentence) | drag the power of ten, then the converted digits | L1 up to 1 000 (m to cm, km to m); L2 dividing; L3 m and mm | multiply to a smaller unit, divide to a bigger one | Length Ladder / L'échelle des longueurs
- G4-MEA-2 | kg-g-l-ml-matchup | slot-order (match) | match equal amounts in kg/g and L/mL | L1 whole units; L2 mixed ("2 kg 300 g"); L3 halves and quarters | "1 kg is 1 000 g" | Units Match-Up / Association d'unités
- G4-MEA-3 | estimate-then-measure-lab | slot-order (bins) | sort everyday things (emoji) by the unit you would measure them in | L1 cm/m/km; L2 g/kg and mL/L; L3 three units mixed | benchmarks ("a door about 2 m") | Which Unit? / Quelle unité ?
- G4-MEA-4 | scale-reader-dials | slot-order (track) | work out the division size and fill the unlabelled readings | L1 steps 1-10; L2 steps 10-25; L3 steps 25-250 | "difference between labelled marks shared by the divisions" | Scale Reader / Lecteur de graduations
- G4-MEA-5 | recipe-and-ribbon-problems | slot-order (sentence) | convert, multiply the pieces, find what is left | L1 one conversion; L2-L3 bigger | "same unit before subtracting" | Recipe and Ribbon / Recette et ruban
- G4-MEA-6 | area-formula-tiles | grid-moves (paint) + slot-order | paint a w by h rectangle of tiles; then length x width; then a missing side | L1 paint; L2 area; L3 missing side | "length times width", "divide the area by the known side" | Area Tiles / Carreaux d'aire
- G4-MEA-6 | square-metres-floor-plan | slot-order (match) | match each room to its area in m2 (perimeter as a decoy) | L1 to 20; L2 to 60; L3 to 70 | "that number goes around, not across" | Floor Plan / Plan de sol
- G4-MEA-7 | split-the-l-shape | slot-order (sentence) | two rectangle areas then their sum (L3: a big rectangle minus a corner) | L1 small; L2 bigger; L3 subtraction | "split the L, or cut a corner" | Split the L / Découpe le L
- G4-MEA-8 | rectilinear-perimeter-trace | slot-order (sentence) | two missing sides then the perimeter of an L-shaped garden | L1 to 20 m; L2 to 40; L3 to 80 | "the missing sides are differences" | Trace the Perimeter / Fais le tour
- G4-MEA-9 | missing-side-detective | slot-order (sentence) | area / side, or half the perimeter minus the side | L1 area; L2 perimeter; L3 bigger | "half the perimeter is length plus width" | Missing Side / Le côté manquant
- G4-MEA-10 | same-area-different-fence | slot-order (table) | perimeters of rectangles that share an area | L1-L3 areas 12 to 72 | "double length plus width" | Same Area, New Fence / Même aire, autre clôture
- G4-MEA-10 | fence-budget-puzzle | slot-order (sentence) | use all the fence: pick width and length for the biggest area (both orders accepted) | L1 16-24 m; L2 18-28; L3 30-42 | "more square means more room" | Fence Budget / Budget clôture
- Not built here: fence-the-garden (G4-MEA-8) is built by the G3 batch under the same slug (G3-MEA-8) and counts for G4-MEA-8 by reuse.

## Time (G4-TIM)
- G4-TIM-1 | clock-twins-match | slot-order (match) | match 12-hour times (sunrise = morning, sunset = afternoon/evening) to 24-hour twins | L1 hours and halves; L2 5-minute marks; L3 around noon and midnight | "from 1 pm add 12" / "12 at noon stays 12" | Clock Twins / Horloges jumelles
- G4-TIM-2 | timetable-lookup-cards | slot-order (table) | read a stop-icon timetable, drop the arrival time in the answer row | L1 3 trips, 5-minute rows; L2-L3 odd minutes | "find your row, then slide to the stop" | Timetable Lookup / Lecture d'horaire
- G4-TIM-3 | plan-my-trip | slot-order (strip) | order the legs of a journey; a spare leg that does not connect | L1 3 legs; L2-L3 spare leg, odd minutes | "leave after you arrive" | Plan My Trip / Planifie mon trajet
- G4-TIM-4 | elapsed-time-number-line | slot-order (sentence) | hop to the next hour, hop to the end, add | L1 within an hour boundary; L2 across an hour; L3 several hours | "next whole hour first" | Elapsed Time Hops / Les bonds du temps
- G4-TIM-4 | finish-time-finder | clock-face (set) | set both hands to the finish time | L1 20-35 min; L2 50-95; L3 100-170 | "minutes past 60 make a new hour" | Finish Time / Heure de fin
- G4-TIM-5 | night-train-duration | slot-order (table) | split at midnight in hours and minutes, then total | L1 whole hours; L2 minutes; L3 carries | "split at midnight; trade 60 minutes for an hour" | Night Train / Le train de nuit
- G4-TIM-6 | calendar-jump | slot-order (sentence) | weeks x 7 days, then past the month end or back before day 1 | L1 inside the month; L2 across the end; L3 backwards | "weeks x 7", "take away the days of the month" | Calendar Jump / Saut de calendrier

## Money (G4-MON)
Amounts inside a scene are whole cents ("365c") or dollars/cents place-named boxes; prompts show $3.65 / 3,65 $.
- G4-MON-1 | cashier-counter | slot-order (column grid) | total a bill or find change in columns with carry/borrow flags | L1 within $10; L2 to $60; L3 change from $20-$100 | carry 1 dollar from 100 cents | Cashier Counter / Le comptoir de caisse
- G4-MON-1 | change-count-back | slot-order (sentence) | hop price to next 10c, next dollar, amount paid, then the change | L1 pay $5; L2 pay $20; L3 pay $50 | "count up in hops" | Count Up the Change / Compte la monnaie
- G4-MON-2 | price-times-quantity-shop | slot-order (sentence) | multiply dollars and cents apart, then add | L1 x2-5 simple prices; L2 x3-7; L3 x8-15 | cents are the last two digits | Price Times Quantity / Prix fois quantité
- G4-MON-2 | split-the-bill | slot-order (place boxes) | each person's share in dollar and cent boxes | L1 to $31; L2 to $73; L3 to $315 | share dollars first, leftover becomes cents | Split the Bill / Partage l'addition
- G4-MON-3 | party-shopping-list | slot-order (sentence) | two item totals, the bill, and at L3 the change | L1-L3 | "one item at a time" | Party Shopping / Courses de fête
- G4-MON-4 | change-detective | slot-order (bins) | sort bill estimates into good and way off | L1 two prices; L2 three; L3 hundreds | "round each price first" | Estimate Detective / Détective d'estimation

## Geometry (G4-GEO)
No angle, line or protractor art exists in the scene art module, so drawings are text cards (box-drawing characters, degrees); a protractor or compass scene would be a NEW SCENE (not built, owner decision).
- G4-GEO-1 | line-family-sort | slot-order (bins) | sort drawn point / segment / ray / line cards | L1 three kinds; L2 + points; L3 more cards | "segment two ends, ray one, line none" | Line Family / La famille des droites
- G4-GEO-2 | parallel-perpendicular-hunt | slot-order (bins) | sort line-pair drawings | L1-L3 more cards | parallel never meet, perpendicular meet at a right angle | Parallel or Perpendicular? / Parallèles ou perpendiculaires ?
- G4-GEO-3 | angle-type-sort | slot-order (bins) | sort angle measures by type | L1 acute/right/obtuse; L2 + straight; L3 + reflex | "compare with 90 degrees" | Angle Types / Types d'angles
- G4-GEO-4 | protractor-reader | number-chart (slide) | slide the arm along a 1-180 scale to open the asked angle | L1 tens; L2 fives and obtuse; L3 any | "tens first, then ones" | Protractor Arm / Le bras du rapporteur
- G4-GEO-5 | straight-line-missing-angle | slot-order (sentence) | 180 or 360 minus the known angles | L1 straight line; L2 around a point; L3 two or three known | "angles on a line total 180" | Missing Angle / L'angle manquant
- G4-GEO-6 | triangle-sides-sort | slot-order (bins) | sort side-length cards into equilateral / isosceles / scalene | L1-L3 more cards | count equal sides | Triangles by Sides / Triangles par côtés
- G4-GEO-7 | triangle-angle-sort | slot-order (bins) | sort angle-triple cards into acute / right / obtuse | L1-L3 | look at the biggest angle | Triangles by Angles / Triangles par angles
- G4-GEO-8 | regular-or-not-checker | slot-order (bins) | sort art polygons into regular and irregular | L1-L3 | regular = all sides and angles equal | Regular or Not? / Régulier ou pas ?
- G4-GEO-9 | fold-and-find-mirrors | slot-order (bins) | sort art shapes by number of lines of symmetry | L1-L3 | "every fold that matches is a line" | Find the Mirrors / Cherche les miroirs
- G4-GEO-10 | symmetric-completion | grid-moves (paint) | paint the mirror image across a vertical mirror line | L1 4x3; L2 6x4; L3 8x5 | twins at equal distance | Complete the Picture / Complète le dessin
- G4-GEO-10 | diagonal-mirror-puzzle | grid-moves (paint) | paint the mirror image across a diagonal | L1 4x4; L2 5x5; L3 6x6 | row/column swap | Diagonal Mirror / Miroir en diagonale
- G4-GEO-11 | compass-circle | slot-order (match, sentence) | L1 match letters O r d C to part names; L2-L3 radius and diameter | n/a | twice / half | Compass and Circle / Compas et cercle (drawing with a compass is NOT covered: would need a new scene)
- G4-GEO-12 | solid-sorter | slot-order (sentence) | count faces / edges / vertices of an art solid by icon | L1 faces; L2 two counts; L3 all three | "faces flat, edges meet, vertices corners" | Solid Counter / Compte les solides

## Position (G4-POS)
Coordinates name grid squares, counted from the bottom-left square marked with a diamond (first number across, second up, from 0): a point-and-axes scene would be a NEW SCENE (not built, owner decision).
- G4-POS-1 | treasure-map-coordinates | grid-moves (place) | place the star at (x, y) | L1 5x5; L2 7x7; L3 9x9 | swapped numbers earn "across first, then up" | Treasure Map / La carte au trésor
- G4-POS-2 | connect-the-vertices | grid-moves (paint) | paint polygon corners from coordinates; L3 finds the missing rectangle corner | L1 5x5; L2 7x7; L3 missing corner | "across first, then up" | Mark the Corners / Marque les coins
- G4-POS-3 | compass-rose-navigator | grid-moves (route) | build a route from compass legs (diagonals at L3) and go | L1 N/E; L2 four directions; L3 NE/SE | "north is up, east is right" | Compass Walk / Marche à la boussole
- G4-POS-4 | robot-turn-routes | slide-order (sentence) | drop the arrow the robot faces after a 90/180/270 turn, clockwise or anticlockwise | L1 90-180; L2 270; L3 anticlockwise | way of the turn | Robot Turns / Les virages du robot
- G4-POS-5 | slide-the-shape | grid-moves (paint) | paint the translated shape | L1 3 squares; L2 4; L3 5 | "same distance, no turning" | Slide the Shape / Glisse la forme
- G4-POS-6 | mirror-point-hop | grid-moves (place) | put the image of a point across a marked mirror line (vertical or horizontal) | L1 7x5; L2 9x7; L3 11x9 | equal distance | Mirror Hop / Le saut du miroir
- G4-POS-7 | mirror-grid-shapes | grid-moves (paint) | reflect a shape across a vertical or horizontal mirror line | L1 3 squares; L2 4; L3 5 | "same distance, other side" | Mirror Shapes / Formes en miroir

## Data (G4-DAT)
- G4-DAT-1 | bar-chart-scale-builder | grid-moves (paint) | paint bars where one square is worth 1, 2, 5 or 10 | L1 scale 1; L2 scale 2; L3 scale 5-10 | divide the value by the scale | Bar Chart Builder / Bâtisseur de diagrammes
- G4-DAT-2 | compare-two-groups-double-bars | slot-order (table) | difference or total of each pair of bars | L1 under 10; L2 two digits; L3 totals and 3 digits | "take the smaller from the bigger" | Two Groups / Deux groupes
- G4-DAT-3 | temperature-line-drawer | grid-moves (paint) | paint one point per day at its temperature | L1 scale 1; L2 scale 2; L3 scale 5, 6 days | find the day, go up to the value | Line Graph Drawer / Dessine le graphique
- G4-DAT-4 | trend-story-match | slot-order (match) | match sparkline shapes to trends (up, down, flat, peak, valley) | L1 three; L2 four; L3 five | "follow the line left to right" | Trend Match / Associe la tendance
- G4-DAT-5 | fill-the-two-way-table | slot-order (table) | fill 3-5 missing cells of a two-way table with totals | L1 3 gaps; L2 4; L3 5 | "row and column totals" | Two-Way Table / Tableau à double entrée
- G4-DAT-6 | ruler-measure-line-plot | grid-moves (paint) | stack crosses above the quarter-unit marks | L1 halves; L2 quarters; L3 8 measurements | "one cross per measurement" | Ruler Line Plot / Diagramme à points
- G4-DAT-7 | question-sharpener | slot-order (bins) | sort survey questions into good and needs sharpening | L1-L3 different questions | clear, fair, countable | Question Sharpener / Aiguise la question
- G4-DAT-8 | survey-to-graph-studio | slot-order (match) | match each data story (icon + sentence) to the best graph | L1 bar/line; L2 + table; L3 + line plot | what each graph shows best | Graph Studio / Studio de graphiques

## Probability (G4-PRB)
- G4-PRB-1 | outcome-lister | not built here: built by the G3 batch under the same slug (G3-PRB-1) and counts for G4-PRB-1 by reuse.
- G4-PRB-2 | spinner-fairness-lab | slot-order (bins) | sort coloured-sector spinners into fair and unfair | L1 two colours; L2 three; L3 four | "each colour the same number of equal sectors" | Fairness Lab / Labo d'équité
- G4-PRB-3 | build-an-unfair-game | build-set (sort) | colour all sectors to match "twice as likely" etc. | L1 2 colours; L2 3x and 4x; L3 three colours | "more sectors, more likely" | Unfair Spinner / La roulette truquée
- G4-PRB-3 | fair-share-spinner-builder | build-set (sort) | share sectors so each colour is equally likely | L1 2 colours; L2 3; L3 4 | "fair means the same number each" | Fair Spinner / La roulette équitable

## Problem solving and reasoning (G4-PSR)
- G4-PSR-1 | two-step-story-chain | slot-order (sentence) | write each step of a buy-then-give story | L1 small; L2 two-digit; L3 three-digit | "first step first" | Story Chain / Chaîne d'histoire
- G4-PSR-3 | bar-model-builder | not built here: built by the G2 batch under the same slug (G2-PSR-4); counts for G4-PSR-3 by reuse.
- G4-PSR-3 | fraction-bar-story | slot-order (sentence) | split a bar into parts, take n parts | L1 to 20 cm; L2 to 42; L3 to 120 | "divide by the bottom, take the top" | Fraction Bar Story / Histoire de barre
- G4-PSR-4 | all-the-outfits-lister | slot-order (strip) | order every top x bottom combination systematically | L1 2x2; L2 2x3, 3x2; L3 3x3 | "keep the first choice, go through every second choice" | All the Outfits / Toutes les tenues
- G4-PSR-5 | explain-it-to-a-friend | slot-order (strip) | order the steps of a method | L1 three steps; L2-L3 four steps | "what first, next, last" | Explain It / Explique-le
- G4-PSR-6 | always-sometimes-never-cards | slot-order (bins) | sort statements into always / sometimes / never true | L1 one per bin; L2-L3 more | "one failing example means not always" | Always, Sometimes, Never / Toujours, parfois, jamais

## Shared slugs not built in this batch (another level owns the plugin)
Plugin ids are global, so a slug that a G2 or G3 skill lists as primary is built once, by that batch; the G4 skill counts it by reuse. Rows above that were designed and then dropped for this reason: NS `below-zero-lift`, `zero-crossing-count` (G3-NS-9, built by G3), FR `fraction-wall-match` (G3-FR-3, built by G3), FR `fraction-of-a-set-shop` (G2-FR-10, G2 batch). Never designed here: MEA `fence-the-garden` (G3), PRB `outcome-lister` (G3), PSR `bar-model-builder` (G2). G4 skills that depend on them: G4-NS-7, G4-FR-1, G4-FR-11, G4-MEA-8, G4-PRB-1, G4-PSR-3.
