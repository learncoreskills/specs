# Group 16 (g4) briefs
Shared: en+fr keys under `activity.<pluginId>.*`; no baked text; targets >=44px; reduced-motion = instant state change, no slide/fly; every scene has aria-label key. Numbers use locale formatting (fr thin space).

## syllabus-g4-multiplies-divides-by-10-100-1000 (G4.PV.3) TWEAK
Objective: see digits shift places, not just type an answer. Reuse an existing place-value chart scene if present, else NumericAnswer with a chart hint after a miss.
Ladder: x10/÷10 (2-3 digits) -> x100/÷100 -> x1000 and ÷ with trailing zeros, 407x100 style zero-in-middle. Seed 12+ items.
Misconception: "add a zero" on ÷; feedback shows digits sliding left/right on chart. Keys: .hint.shiftLeft, .hint.shiftRight, .scene.label.
a11y: chart read as "digit moves one place left".

## syllabus-g4-checks-results-rounding-inverse (G4.AS.2) TWEAK
Objective: choose a check and apply it. Keep MultipleChoice but make options be equations only (short text), add a "does it check out?" step with a number-line/estimate bar.
Ladder: inverse of + / - / x / ÷ -> round-and-estimate -> spot a wrong answer using estimate. Expand to 12 items, vary numbers by seed.
Distractors: same-op (65+29), wrong-direction (36-29), 10x estimate errors (9,000). Feedback names the inverse pair. Keys: .fb.inverse, .fb.estimateMagnitude.
fr: shorten prompts; Sam word problem to icon.

## syllabus-g4-decides-what-to-do-with-remainder (G4.MD.4) REDESIGN
Objective: model the division visually and decide round up/down/keep. Reuse grouping/array scene: drag people into cars/boxes; leftover group is shown, child taps what to do with leftovers (new car / leave out / share as part).
Ladder: full boxes (round down) -> vehicles needed (round up) -> mixed contexts, 2-digit divisors by level 2. 4 context icons (cars, eggs, ribbon, pages).
Misconception: always reporting "7 r2"; feedback replays leftover group ("these 2 still need a car").
Keys: .prompt.cars/.eggs/.rope/.pages (templated), .opt.roundUp/.roundDown/.keepRemainder, .fb.leftover. a11y: leftover announced by count.

## syllabus-g4-tells-times-as-many-from-more-than (G4.MD.5) REDESIGN
Objective: build a bar model showing x vs +. Reuse bar/tape-diagram scene: child drags unit bars (x times as many) or adds a block (+n more) then answers.
Ladder: find larger (x), find larger (+), identify type from sentence, find smaller (divide), find the multiplier (24 vs 8).
Misconception: adding the factor (4+3); feedback shows 3 copies of Ann's bar versus 1 extra block. Keys: .label.timesAsMany, .label.moreThan, .fb.copies, .fb.extra.
Distractors: sum, product when "more than", difference.

## syllabus-g4-uses-distributive-associative-properties (G4.MD.6) TWEAK
Objective: regroup to a friendly product. Keep NumericAnswer but add a regroup step: child taps the pair to multiply first (25x4) before answering; hint shows 100x3.
Ladder: friendly-pair (25x4x3) -> 50x2x9, 5x8x2 -> distributive (6x98, 7x99, 12x25 = 12x20+12x5). Add more distributive items (only 1 now). 12 seeded items.
Keys: .hint.pairFirst, .hint.splitRound, .fb.regroup.

## syllabus-g4-uses-divisibility-rules-2-5-10 (G4.MD.7) TWEAK
Objective: apply last-digit rules by sorting. Replace statement TF with sort-into-bins (div by 2 / 5 / 10 / none) using existing sort scene; keep TF as level-1 warm-up.
Ladder: last-digit rule, one rule -> two rules (3,470) -> 4-digit trap numbers (1,255, 2,019). 12 seeded items, balanced true/false.
Misconception: "5 means ends in 5 only" and "even means divisible by 10"; feedback highlights last digit. Keys: .bin.by2/.by5/.by10/.none, .fb.lastDigit.
