# Group 15 (g4) briefs

## syllabus-g4-solves-multi-step-mixed-operations-units (TWEAK)
Objective: G4.PSR.1. Today 2 items, both one-step unit-convert-then-divide. Add 8+ seeded items with 2-3 steps mixing x, +, -, / and m/cm, kg/g, h/min.
Scene: reuse a strip/bar scene (rope cut into pieces, bag poured into batches); show a two-step "working box" the child fills. Ladder: L1 convert then one op; L2 two ops plus remainder ("whole pieces").
Misconception feedback: forgot to convert units (answer 5/40=0.125), ignored remainder (rounded up). Show the unit step highlighted.
Keys: ps.multistep.prompt.{rope,flour,...}, ps.multistep.step1, ps.multistep.step2, ps.multistep.hint.convert, ps.multistep.hint.remainder (en+fr).
a11y: numeric input labelled with unit; reduced-motion = no strip animation.

## syllabus-g4-works-systematically-all-solutions (REDESIGN)
Objective: G4.PSR.3 (and G2.PSR.5/G3.PSR.6 lead-in). Replace true/false statements with building every combination.
Scene: reuse drag/drop tiles (outfits, coin combos to 15p/20p). Child fills an organised table/tree; counter shows "found 3 of ?"; a "I have them all" button ends it.
Ladder: L1 2x3 combinations; L2 coin totals with 3 coin types, child must say when finished.
Feedback: duplicate found = gentle shake and "already have it"; stopping early shows the missing row; random order hint suggests going in order.
Keys: ps.systematic.title, .found, .allDone, .duplicate, .missing, .hint.order, item names (en+fr). Text under 8 words.
a11y: tiles 48px, live-region count, reduced-motion = no shake, colour flash only.

## syllabus-g4-explains-method-aloud (REDESIGN)
Objective: G4.PSR.4 explain so others can follow. Current items are meta-statements about explaining; the child does not explain.
Scene: reuse card-ordering; scrambled step cards of a worked problem go into order, then pick the clearer of two explanations (one skips steps). Optional record button (aloud) with no scoring.
Ladder: L1 order 3 steps; L2 order 4-5 steps with a missing-step spot, then critique a classmate's explanation.
Feedback: "Step 2 needs to come before 3 because ..." per ordering error; for the shortcut explanation show the lost step.
Keys: ps.explain.order.title, .steps.<id>.{n}, .check, .critique.prompt, .skipsStep, .record (en+fr).
a11y: cards keyboard-reorderable with up/down buttons, speech via TTS, reduced-motion = no slide.

## syllabus-g4-finds-factor-pairs-recognizes-multiples (REDESIGN)
Objective: G4.NUM.3 "all factor pairs to 100". Current: 6 MC items, only 12-36, no "find all".
Scene: reuse array/grid builder; child sizes rectangles of N tiles, each valid array is collected as a pair; multiples via skip-count number strip tap.
Ladder: L1 N<=20, find 1 pair; L2 N<=100, find all pairs (counter "3 of 4"), then tap multiples on a strip.
Feedback: 3 x 7 for 20 shows leftover tiles; common slip of missing 1 x N pair or listing 9 as factor of 24.
Keys: num.factors.title, .build, .found, .missing, .multiples.tap, .leftover (en+fr).
a11y: grid cells 44px, announce rows x columns, reduced-motion = no tile fly-in.

## syllabus-g4-decides-prime-or-composite-to-100 (REDESIGN)
Objective: G4.NUM.4. Six true/false statements; guessable and no reasoning.
Scene: same array builder: child tries to arrange N counters in rows; only 1xN works = prime, otherwise composite, then sorts. L2 sieve-grid of 1-100 tapping composites with divisor hint.
Ladder: L1 N<=30; L2 N 50-100 (51, 91, 57, 87 traps), include 1 as neither.
Feedback: show the discovered pair (51 = 3 x 17, 91 = 7 x 13); odd is not prime.
Keys: num.prime.title, .arrange, .prime, .composite, .reveal.pair, .neither (en+fr).
a11y: counters 44px, text alternative "N counters in R rows", reduced-motion = instant rearrange.

## syllabus-g4-reads-roman-numerals-to-1000 (TWEAK)
Objective: G4.NUM.5. Format fine (numeral is the stimulus) but only 6 items, no D/M/CM/CD subtraction build, no year context beyond one item.
Scene: reuse tile builder: assemble numeral from tiles (I V X L C D M) for a number, plus read-the-plaque (clock/book year) MC; seed 12+ items.
Ladder: L1 to 39 additive; L2 subtractive IV/IX/XL/XC; L3 to 1000 incl. CM, CD, years.
Feedback: IIII/VX not allowed shown; XIV read as 16 shows X+(V-I); CD = 500-100.
Keys: num.roman.read.prompt, .build.prompt, .tile.<sym>, .hint.subtract, .hint.add (en+fr).
a11y: tiles 48px with aria-label of value; reduced-motion = no tile animation.
