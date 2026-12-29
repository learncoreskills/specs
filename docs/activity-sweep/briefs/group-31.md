# Group 31 briefs (g5). All six are read-and-pick text quizzes, 6 fixed items, no seeding, 3 options, English/French both present but no visual and no teaching feedback.

## syllabus-g5-compares-orders-fractions-mixed-numbers (REDESIGN)
- Objective: compare/order fractions and mixed numbers >1 (G5.FR.6) by acting on bars/number line.
- Reuse: existing sort/order or number-line scene; fraction bar per card; drag cards into order.
- Ladder: L1 same denominator or benchmark 1/2; L2 unlike denominators; L3 mixed numbers and improper, order 3-4 cards. Seed generator with distinct pairs.
- Misconceptions: bigger denominator = bigger; ignoring whole part. Feedback overlays both bars at same length.
- Keys: fracOrder.prompt.largest, .smallest, .order, .hint.denominator, .hint.whole, .ok. a11y: aria-label "3 quarters", 48px cards, reduced motion = no drag animation, tap-to-swap.

## syllabus-g5-compares-orders-decimals-three-places (REDESIGN)
- Objective: compare, order and place decimals to 3 places (G5.DEC.1).
- Reuse: number-line scene with zoom; child drags marker, or orders place-value cards.
- Ladder: 2 places, then 3 places with the same leading digits (0.307 vs 0.37), then insert between 0.37 and 0.38.
- Misconceptions: longer decimal is larger (0.099 vs 0.1); feedback shows place-value chart with aligned digits.
- Keys: decOrder.prompt.greater, .order, .place, .hint.alignDigits, .hint.longer. a11y: read value aloud as "zero point three seven", tap fallback, reduced motion = instant zoom.

## syllabus-g5-understands-percent-out-of-100 (REDESIGN)
- Objective: percent as out of 100, with fraction and decimal forms (G5.DEC.3).
- Reuse: grid/array scene as a 10x10 grid; child taps to shade N squares, then picks matching fraction/decimal chip.
- Ladder: shade given percent (multiples of 10); any percent; match to fraction and decimal, include 7% vs 0.7 trap.
- Misconceptions: 7% = 0.7, 25% = 2.5; feedback re-shades grid in tens and shows 7/100 = 0.07.
- Keys: pct.prompt.shade, .toFraction, .toDecimal, .hint.perHundred, .hint.twoPlaces. a11y: grid cells 44px, count announced, reduced motion = no fill animation.

## syllabus-g5-writes-expressions-with-a-letter (TWEAK)
- Keep MC; add picture (bag of n items + loose items) and seed varied contexts; add two-step (4n+2, 3n-1) and subtraction order trap.
- Misconceptions: 3-n vs n-3, 4(n+2) vs 4n+2; feedback tries n=5 in each option against the picture.
- Keys: expr.hint.tryNumber, .hint.order, .hint.groups, .ok; contexts as keyed templates (names via params). a11y: option buttons >=44px, alt text for the scene.

## syllabus-g5-finds-pairs-two-unknowns (REDESIGN)
- Objective: pairs satisfying a+b=N with constraint a>b (G5.ALG.5); list several pairs, not pick one.
- Reuse: balance or two-bucket scene; child splits N counters with a slider and collects all valid pairs.
- Ladder: a+b=N; add a>b; add a-b=k or 2a+b=N. Seed N 6-20.
- Misconceptions: swap order ignoring constraint; sum off by one; feedback shows counters total.
- Keys: pairs.prompt.find, .collect, .hint.sum, .hint.greater, .found. a11y: slider with keyboard steps and value readout; reduced motion = no counter animation.

## syllabus-g5-generates-two-patterns-pairs-terms (REDESIGN)
- Objective: generate two patterns, pair terms, graph points (G5.ALG.6).
- Reuse: table-fill plus graph scene; child fills the A/B table then taps points on a grid; keep NumericAnswer for single value.
- Ladder: both start at 0; different starts; graph and spot relation (B = 2 x A). Seed rules and starts.
- Misconceptions: adds rule A step to B; uses wrong start. Feedback highlights the rule rows.
- Keys: pat2.prompt.table, .graph, .hint.rule, .hint.start, .relation. Prompt text short, rules shown as chips. a11y: table is real table with labels, reduced motion = no point animation.
