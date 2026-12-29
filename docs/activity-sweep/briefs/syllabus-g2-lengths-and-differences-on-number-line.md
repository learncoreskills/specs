# syllabus-g2-lengths-and-differences-on-number-line (G2, ref G2.MEA.6)

Decision: REDESIGN

## Current state
- Plugin built with createNumericAnswerPlugin (template-numeric-answer); source content.ts:2166.
- Bank is 6 fixed prompts (3 G1, 3 G2); no generator, so repeats show up fast. Range is 0-40.
- 5 of 6 are "a bar starts at A and ends at B, how long?"; 1 is two-bar difference from 0.
- Text-only: no number line is drawn, the child reads a sentence and types a number.
  The "number line" is only in the words, so the skill (read a length off a line) is not done.
- No misconception distractors (typed answer), no teaching feedback.

## Objective
G2.MEA.6: represent lengths and differences on a number-line diagram; read length as end minus start
(not the end number), and compare two bars as a difference.

## Target experience
- Reuse NumberLineScene (activity-engine/scenes) first. Draw a bar (or hop arc) from A to B on a
  marked line. Child taps the ticks / counts hops, or picks the length from 3 big buttons (>=44px).
- Prefer a touch-once flow (spec 050): child drags the bar's right end to B, or taps start then end.
- If the bar needs a new look, add a "bar" variant to NumberLineScene rather than a new scene type.
- Seeded generator, not fixed bank:
  L1 start 0, end <=10 (length = end); L2 start>0, end<=20, step 1;
  L3 start/end <=50, step 5 or 10 ticks; L4 two bars from 0 to A and B, difference <=30;
  L5 two bars with different starts, "how much longer is A?" Keep 8+ distinct items per level.
- Ladder: whole-line read -> offset start -> bigger scale -> compare two bars.

## Misconception feedback
- Answers the end number (start ignored): show hops from A to B counted, "count the jumps, not the end".
- Counts the tick marks including the start (off by one): highlight gaps vs marks.
- Adds instead of subtracting in two-bar compare: show the extra piece of bar A in colour.
- Distractors (if buttons): end value, end+start, length+-1.

## Strings (en + fr, keys only, no baked text)
activity.lengthsDiff.prompt.length, .prompt.compare, .hint.countJumps, .hint.notTheEnd,
.hint.offByOne, .feedback.correct, .feedback.compareExtra, .ariaScene (dynamic: "bar from {a} to {b}"),
.unit.cm (if units shown). French ~30% longer; prompts under 8 words for G2.

## Reduced motion / a11y
- Hop arcs draw instantly under reduced motion; frog hop replaced by a highlight.
- Scene svg needs a text alternative generated from A and B (current svg is aria-hidden; the prompt must
  carry the numbers, or add an sr-only label).
- Touch targets >=44px; drag has a tap alternative.

## Acceptance
- Child sees a drawn line and bar for every item; no item is text-only.
- Generator covers levels 1-5 with seeded variety and mastery signal preserved (same competency id).
- en + fr keys present; tests for the generator range, no negative lengths, difference > 0.
- Misconception hints fire for the three wrong-answer patterns.

## Repos touched
- subjects/mathematics (syllabus-content-g2 bank/plugin, maybe template-numeric-answer or a scene-numeric variant)
- app (NumberLineScene bar variant, CSS, tests); specs (spec note)
