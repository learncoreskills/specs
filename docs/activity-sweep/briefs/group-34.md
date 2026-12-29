# Group 34 briefs (g5)

## syllabus-g5-compares-observed-frequencies-with-prediction (REDESIGN, G5.PRB.2)
- Objective: child runs the experiment, sees observed vs predicted bars, and discovers more trials get closer. Today: 6 text MC, no experiment.
- Scene: reuse engine chart/bar scene + spinner/coin/die tokens; "Roll x10 / x100 / x1000" buttons (>=44px) fill a bar chart with a dashed prediction line.
- Ladder: L1 predict count (20 coins, 60 die, 40 spinner), drag prediction marker; L2 run 10 vs 1000 trials, tap which run is closer; unfair-looking small run.
- Seeded items: vary device, trial count, sides; distractors 20 (all), 5 (wrong fraction).
- Feedback: small runs wobble ("10 flips can stray; try 1000"); never "the die is unfair".
- Keys (en+fr): freq.prompt.predict, freq.prompt.compare, freq.btn.roll10/roll100/roll1000, freq.predicted, freq.observed, freq.hint.fewTrials, freq.hint.moreTrials, freq.device.coin/die/spinner.
- a11y: aria-live announces tallies; bars have text labels; reduced-motion = instant results, no tumbling animation.

## syllabus-g5-solves-multi-step-fraction-decimal-percent-problems (TWEAK, G5.PSR.2)
- Objective: keep numeric answer but make steps doable. Today: 6 text word problems, one flat answer box, no justification.
- Template: NumericAnswer + step scaffold (reuse bar/money scene: price tag, shelf, stickers) showing the intermediate value after step 1.
- Ladder: L1 two steps, friendly numbers; L2 three steps mixing fraction + percent + decimal; add more seeded items (>=12).
- Misconception feedback: forgot the 2nd step (answer is intermediate value, e.g. 12 or 30), % applied to wrong base, gave discount instead of price.
- Keys (en+fr): multi.step1.label, multi.step2.label, multi.hint.intermediate, multi.hint.base, multi.unit.euro; keep prompts short, French ~30% longer.
- a11y: numeric input with label, 44px targets, scene decorative aria-hidden with text equivalent.

## syllabus-g5-refutes-statements-with-counterexamples (REDESIGN, G5.PSR.6)
- Objective: child hunts a counterexample, not reads a choice. Today: 6 text MC; third L2 item is always/sometimes/never with fixed answer position.
- Scene: number tiles / hundreds grid; claim banner on top; child taps the tile that breaks the claim, then sees "always / sometimes / never" with example tiles lit.
- Ladder: L1 odd/prime, multiples, evens (tap from 6-8 tiles); L2 always/sometimes/never with try-it tiles; decimals x<1.
- Seeded items: generate claim templates (all X are Y) with randomized ranges; shuffle options.
- Feedback: tapped tile that fits claim -> "this one agrees with the claim; find one that does not"; 1 is not prime, 2 is the even prime.
- Keys (en+fr): cx.claim.*, cx.prompt.tap, cx.hint.agrees, cx.btn.always/sometimes/never, cx.found.
- a11y: tiles are buttons with number labels; reduced-motion = highlight only, no bounce.

## syllabus-g5-uses-bar-models-for-fractions-ratios-percentages (REDESIGN, G5.PSR.7)
- Objective: child builds and reads a bar model. Today: prompts mention a bar that is never drawn.
- Scene: reuse fraction-bar scene; draw the segmented bar with labelled known parts and "?" ; child taps parts to shade/label, then types the answer.
- Ladder: L1 equal parts (3 of 5 = 12; 4 x 7; 40/8); L2 ratio 2:3, 3:2 with 15 red, 10 parts = 100%; add comparison bars.
- Feedback: answered the part value instead of whole (12 vs 20) -> highlight the unit bar; divided by wrong count.
- Keys (en+fr): bar.prompt.whole, bar.prompt.unit, bar.prompt.ratio, bar.prompt.percent, bar.hint.unitFirst, bar.hint.countParts, bar.part.label.
- a11y: each segment a button with aria-label "part n of N, value"; reduced-motion = no sliding fill.
