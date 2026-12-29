# syllabus-g2-odd-even-numbers-and-doubles (G2, ref G2.NUM.6)

Decision: REDESIGN (reading-and-picking text quiz -> pairing manipulation).

## Current state
- `createMultipleChoicePlugin` in syllabus-content-g2/src/content.ts:817, static bank of 6 items (4 are G1-level, 2 G2).
- Fixed 3 text options, no seeds, no scene, no feedback. Range 12-562; only 3 distinct "double" items. Repeats fast.
- Covers G2.NUM.6 partly: parity of small numbers and "last digit" hint, double of 14 and 36.
  Missing: pairing evidence (why a number is odd), even number written as a double for the child to build, 3-digit parity.
- Sibling `number-sense-odd-even` (G1-5, generated, 0..max by grade) covers identify-only, also no pairing; not a substitute.
- Related rows: G2.MM.3 (doubles to 50) covered by `doubles-halves-to-50`; G2.PSR.6 (odd+odd) handled elsewhere.

## Objective
Child decides odd/even by pairing counters and by last digit, and writes an even number as a double.

## Target experience
- Reuse existing engine scene (counters/pairs scene used by preschool-pairs; see app/apps/web/src/activity-engine/scenes/).
- Level 1 (n 2-20): n counters on the mat; child drags them into twin pairs; a leftover counter pops "1 left = odd". Then taps Odd/Even.
- Level 2 (n 20-99): tens-frame style counters; child taps Odd/Even, then the last-digit highlight reveals why.
- Level 3 (n 100-999): number card only; child taps the last digit then Odd/Even.
- Doubles variant (n even <= 100): two equal groups drawn, child types/picks "N + N" or fills the double (build the mirror by dragging counters to the second group).
- Seeded generator: parity, n, and variant derived from seed; no repeated item in a 10-item session.
- Targets >= 44px; Odd/Even buttons large with icon (one dot vs pair).

## Misconception feedback
- Says "even" because the number is big or "has 2 in it": show pairing, leftover highlighted.
- Judges by the first digit (e.g. 497 as even because of 4): highlight the last digit.
- 7+7 vs 6+8: "a double has the same number twice" with twin groups side by side.
- Treats 0/10/20 ends as odd: show all pairs complete.

## String keys (en + fr, no baked text; fr ~30% longer)
oddEvenDoubles.prompt.pairUp, .prompt.oddOrEven, .prompt.lastDigit, .prompt.writeDouble,
.button.odd, .button.even, .feedback.leftover, .feedback.allPaired, .feedback.lastDigit,
.feedback.doubleSame, .feedback.tryAgain, .a11y.counterGroup ({n} counters), .a11y.pairedCounters, .a11y.leftoverCounter

## Reduced motion / a11y
- Pairing via tap-select-then-tap as an alternative to drag; snap without animation; leftover shown by outline, not wobble.
- aria-label announces count and "n pairs, 1 left over"; Odd/Even buttons labelled with text, not color only.
- Short text (<= 8 words) in prompts.

## Acceptance
- >= 30 distinct seeded items across 3 levels; deterministic by seed.
- Parity never inferred only from reading text; pairing used for n <= 20 at least.
- Misconception feedback above wired; en+fr keys complete; unit tests for generator and answer check.
- Keep the plugin id and competency (`math.number-sense.odd-even-numbers-and-doubles`).

## Repos touched
subjects/mathematics (syllabus-content-g2, generator + tests), app (scene config/strings en+fr), specs (this brief).
