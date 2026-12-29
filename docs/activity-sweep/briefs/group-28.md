# Group 28 (g5) briefs
Common: bank has only 2 items (one per level), so seeded variety is nil. Text-only, no scene, no teaching feedback. All strings need en+fr keys (no baked text; fr ~30% longer). Targets >=44px, reduced-motion = no animation, aria-label on every scene.

## syllabus-g5-reads-pie-chart-fractions-percentages (G5.DAT.3) REDESIGN
Objective: read a drawn pie chart and link sectors to fractions and percentages.
Scene: reuse the existing chart/fraction-circle scene type if present, else a generated SVG pie with seeded sector sizes (halves, quarters, tenths, fifths).
Ladder: L1 equal sectors to unit fraction; L2 shaded sectors to fraction and %; extension is "which chart is 30%?".
Misconception: counting sectors instead of sector size; 1/4 mistaken for 25 out of 100 (show the quarter overlaid on a 100 grid).
Keys: pie.prompt.fraction, pie.prompt.percent, pie.feedback.equalParts, pie.feedback.percentOfWhole, pie.aria.chart.
A11y: sector labels also given as text for screen readers; tap target per option >=44px.

## syllabus-g5-uses-language-of-chance (G5.PRB.1) REDESIGN
Objective: place events on a certain/likely/even/unlikely/impossible scale, then 0 to 1.
Scene: drag the event card onto a probability line (reuse the number-line scene), with spinner/dice/bag visuals.
Ladder: L1 impossible/even/certain; L2 likely/unlikely and a fraction label; seeded event pool of 12+.
Misconception: "unlikely" vs "impossible"; die < 7 shown by all six faces highlighted.
Keys: chance.event.*, chance.label.{impossible,unlikely,even,likely,certain}, chance.feedback.allOutcomes, chance.aria.line.
A11y: keyboard/button placement alternative to drag.

## syllabus-g5-spots-misleading-graph (G5.DAT.5) REDESIGN
Objective: spot truncated axis, missing scale, cherry-picked range by looking at a graph.
Scene: draw a bar/line chart; child taps the part that misleads (axis start) or toggles axis to 0 and sees the difference shrink.
Ladder: L1 truncated axis; L2 cherry-picked range and biased sample.
Misconception: judging by bar height ratio only; reveal the zero-based version beside it.
Keys: misleading.prompt.whatIsWrong, misleading.hint.axis, misleading.hint.range, misleading.feedback.*, misleading.aria.chart.
A11y: table alternative for the data; no motion on axis toggle under reduced motion.

## syllabus-g5-uses-letter-for-unknown-substitutes (G5.ALG.2, G5.ALG.1 partial) TWEAK
Current: two fixed numeric prompts. Make bank seeded (many n, forms 3n+2, n-4, 2x^2-3, P=2(l+w)); add a "machine" visual showing the value going in. Feedback shows step-by-step substitution. Distractors for wrong order of operations (2x^2 as (2x)^2). Add G5.ALG.1 item type: pick expression for a described situation (extend). Keys: letter.prompt.sub, letter.feedback.order, letter.feedback.steps.

## syllabus-g5-solves-one-step-equation-checks (G5.ALG.3) TWEAK
Current: two bare equations; no check step. Reuse balance scene or bar-model: show scale, child enters x, then confirms by substituting back. Seed all four operations and some two-step at L2. Misconception feedback: wrong inverse (x+14=23 giving 37). Keys: eq.prompt.solve, eq.prompt.check, eq.feedback.inverse, eq.feedback.checkFail, eq.aria.balance.

## syllabus-g5-expresses-general-rule-for-sequence (G5.ALG.4) TWEAK
Current: two fixed fill-ins with long sentence text. Add visual pattern (matchstick/tile growth) with position labels; seeded a*n+b with a 2..9, b -3..5. Feedback shows term table (position, term) and tests the rule at n=1. Misconception: giving common difference only, or b off by one. Keys: seqrule.prompt.fill, seqrule.feedback.testN1, seqrule.feedback.difference, seqrule.aria.pattern.
