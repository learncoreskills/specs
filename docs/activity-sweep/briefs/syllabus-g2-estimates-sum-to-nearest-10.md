# Brief: syllabus-g2-estimates-sum-to-nearest-10

Decision: REDESIGN. Ref G2.MM.5 (skill mathematics.G2.25). Coverage: PARTIAL (round-then-add and sensible-answer only; no checking of a stated answer, no rounding down/up judgement, no 2-digit-heavy range).

## Current state
- createMultipleChoicePlugin, 6 hand-written items (3 tagged grade 1, 3 grade 2), 3 text options, fixed order.
- Prompt is a sentence ("Round to the nearest 10 to estimate 28 + 31."), child reads and taps a number. No scene, no teaching feedback.
- Items are tiny: only 6 distinct, sums 46-93; grade-1 items are mislabelled for a G2 skill. Distractors are not misconceptions (e.g. 28 vs 80 vs 180 is fine, others arbitrary).
- No sibling covers estimating; G2.MM.2/MM.4 (multiples of 10) are different skills.

## Objective
Child rounds each addend to the nearest ten by moving it on a number line, adds the tens, and uses the estimate to accept or reject a stated answer.

## Target experience
- Scene: reuse NumberLineScene (0-100, ticks every 10). Equation shown as number tiles, e.g. 47 + 36.
- Step 1: drag/tap each addend tile onto the nearer tens mark (snap, 47 -> 50, 36 -> 40). Step 2: tens add via CountersScene-style bundles (50 + 40) and child taps/builds the estimate.
- Ladder: L1 both addends clearly near a ten (ones 1,2,8,9), sums to 100; L2 ones 3,4,6,7; L3 ones =5 (round up convention) and sums to 120; L4 "check it": a stated answer (e.g. 49+32 = 28 / 81 / 181), child marks sensible or not using the estimate.
- Seeded generator: a,b in 11..79, bank >= 40 distinct items per level; options shuffled by seed.
- Misconception feedback: rounding down both (47 -> 40), rounding to nearest 100 / ignoring tens, adding without rounding the second number, off-by-ten slip, 5 rounded down. Show the number line hop that fixes it ("47 is closer to 50").
- Correct: short celebration plus "50 + 40 = 90, about 90".

## String keys (en + fr; French ~30% longer, no baked text)
est10.prompt.roundBoth, est10.prompt.addTens, est10.prompt.check, est10.hint.closerTo, est10.hint.fiveRoundsUp, est10.hint.roundBoth, est10.hint.tensOnly, est10.feedback.correct, est10.feedback.about, est10.label.tile, est10.label.line, est10.label.sensible, est10.label.notSensible, est10.sr.roundedTo, est10.sr.estimate.

## Reduced motion / a11y
- Snap and hop animations replaced by instant jump plus highlight ring when prefers-reduced-motion.
- Targets >= 44px; tap-to-select alternative to dragging; aria-labels for tiles and ticks ("47, nearest ten 50"); live region announces rounded values and estimate; text short (<= 8 words per prompt).

## Acceptance
- Child performs rounding by manipulation, not by reading a sentence.
- Range 11-99 sums, 4 levels, seeded variety, grade tags G2 only.
- Each listed misconception produces targeted feedback; en and fr keys complete; unit tests for generator (rounding, ties), scene test, reduced-motion test.

## Repos touched
- mathematics (syllabus-content-g2 content.ts/index.ts, generator, i18n), app (activity-engine config; NumberLineScene extension for rounding snap if needed), specs (this brief).
