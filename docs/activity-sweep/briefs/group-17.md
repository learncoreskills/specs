# Group 17 (g4) briefs
Common: banks have 6 fixed items (3 per level), no seeded generation; replace with seeded generators (>=12 distinct per level). en+fr strings via keys; targets >=44px; reduced-motion = instant snap, no animation; every scene has aria-label and live-region feedback.

## syllabus-g4-calculates-tens-and-thousands-mentally (TWEAK, G4.MM.2)
Objective: 30x40, 2400/6 by using the basic fact then shifting place value. Reuse NumericAnswer plus a place-value chip strip (existing place-value scene) showing "3x4=12, then x100".
Ladder: L1 tens x 1-digit, hundreds / 1-digit; L2 tens x tens, thousands / 1-digit. Generator, not fixed list.
Misconception feedback: wrong zero count (30x40=120 or 12000) shows the fact 3x4 and counts zeros moved.
Keys: g4.mm.tens.prompt.mul, .prompt.div, .hint.basicFact, .hint.zeros, .aria.chips. a11y: chips are buttons labelled by value.

## syllabus-g4-uses-doubling-and-halving-to-simplify (TWEAK, G4.MM.3)
Objective: child does the halve/double step, then answers. Two-step NumericAnswer: tap "halve 16 / double 5" arrow chips, then type product.
Prompts currently give the worked answer (16x25 = 8x50 = ?), leaving only trivial arithmetic; hide the intermediate step.
Ladder: L1 double/half single numbers, x5 via half then x10; L2 x25, x50, x125 with 2 halving steps. Seeded from even multiplicands.
Feedback: halving only one factor (16x25 -> 8x25) shows both factors must change inversely.
Keys: g4.mm.dh.prompt, .step.halve, .step.double, .hint.inverse. a11y: step chips labelled with the operation.

## syllabus-g4-estimates-products-and-quotients (TWEAK, G4.MM.4)
Objective: child rounds first, then picks the estimate. Add a round-step (tap rounded factors 39->40) before options; show a number line/size bar.
Current: correct option is always "About ..." at index 0 with only power-of-ten distractors; shuffle and add near-miss distractors (rounded one factor only, 40x2 vs 30x2).
Ladder: L1 1-digit x 2-digit, L2 2-digit x 2-digit and 3-digit / 1-digit; accept a tolerance range.
Feedback: show 39 ~ 40 then 40x2=80, and why 800 is too big.
Keys: g4.mm.est.prompt, .step.round, .option.about, .hint.rounded. a11y: options as radio group.

## syllabus-g4-generates-equivalent-fractions-and-simplifies (REDESIGN, G4.FR.1)
Objective: see equivalence by splitting. Use fraction-strip scene: drag a slider/tap to cut each part into k pieces; strip below relabels (1/2 -> 4/8). Simplify = merge pieces by grouping.
Ladder: L1 build equivalent given denominator (strips cut x2,x3,x4); L2 simplify by merging groups (6/8 -> 3/4, 10/25), then numeric entry of the fraction.
Feedback: changing only the numerator (1/2 = 1/8) shows the shaded area differing.
Keys: g4.fr.equiv.prompt.make, .prompt.simplify, .cut.label, .merge.label, .hint.sameFactor. a11y: strip parts are buttons "part n of d"; fraction announced on change.

## syllabus-g4-adds-subtracts-related-denominator-fractions (REDESIGN, G4.FR.4)
Objective: add/subtract on fraction bars, converting to a common denominator when related (2/3+1/6). Reuse fraction-strip scene; child shades and re-cuts the 1/3 into 2/6, then types result.
Ladder: L1 like denominators (bars only); L2 related denominators (halves/fourths/eighths, thirds/sixths); L3 mixed numbers (1 1/2 + 1 1/4) - L3 is missing today, add it as the third tier.
Feedback: adding denominators (1/5+2/5=3/10) shows the bar still has fifths.
Keys: g4.fr.addsub.prompt.add, .prompt.sub, .step.recut, .hint.denominator, .hint.carry. a11y: bars described "3 of 6 shaded".

## syllabus-g4-decomposes-fraction-into-sum (REDESIGN, G4.FR.5)
Objective: split a fraction into unit-fraction parts by hand. Reuse fraction-strip scene: strip of 5/8 shaded, drag a divider to split into two coloured parts; sum equation fills itself; also "5/8 = 3/8 + ?" via the empty slot.
Ladder: L1 two parts, denominators 5-8; L2 three parts and any valid split (several correct answers, validate by sum); mixed-number split.
Feedback: unequal-denominator split (3/8 + 2/6) shows parts of different sizes cannot join.
Keys: g4.fr.decomp.prompt.split, .prompt.missing, .divider.label, .hint.samePieces. a11y: divider keyboard-movable with arrows; announce both parts.
