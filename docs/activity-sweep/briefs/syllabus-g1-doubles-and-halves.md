# syllabus-g1-doubles-and-halves (G1, G1.MD.3)

Decision: REDESIGN (no NEW rows; G1.MM.2 near doubles is a sibling, G1.FR.2 half of a set is a sibling).

## Current state
- Plugin built with `createNumericAnswerPlugin` (content.ts:2309), bank of 10 fixed text prompts, session = 10 seeded draws from the bank.
- Prompts are "Double 3. What is 3 + 3?" / "What is half of 6?". Child reads and types/picks a number. Presentation is `{kind:"equation"}` text only.
- Range: doubles of 2-5 only (reference says doubles of numbers to 10); halves 4, 6 at G1 plus 12-20 at grade 2 items (halves 8, 10 missing, 16 missing). Doubles 6-10 uncovered.
- Few distinct items (about 10), repeats within a session. No distractor logic, no feedback beyond right/wrong. Rating: flat.

## Objective
Child doubles numbers to 10 (result up to 20) and halves even numbers to 20 by acting on objects, then links to the number fact.

## Target experience
- Template/scene: existing engine scene `CountersScene` (drag counters) plus `PickGroupScene` for the half task. No new scene type.
- Double: a mirror mat shows N counters on the left; child taps/drags to make the same on the right ("a copy"), then the total count is entered (number pad or 3-4 buttons). Doubles-fact line "3 + 3 = 6" appears after.
- Half: a row of 2N counters; child drags them into two equal groups (two plates), then picks how many on one plate.
- Ladder: L1 double 1-5 with counters visible; L2 doubles 6-10 with a ten-frame pair; L3 halve 2-10 with counters; L4 halve 12-20 and mixed, fewer visual aids; L5 mixed no counters (number only, still short).
- Generated range: double n in 1-10; half of even 2-20; seeded, avoids repeating within a session (about 10 doubles + 10 halves distinct).
- Variants: objects themed (apples/shoes/wings), swapped through seed.

## Misconception feedback
- Answer n+1 or n (not doubled): show the second group missing, "Two groups of 3, count them all".
- Half answered as n/2 + 1 or the double: "Share 6 between 2 plates: 3 each" with animated dealing, one at a time.
- Odd leftovers never offered (even numbers only).
- Distractors: n, n+1, 2n-1, 2n+1 for doubles; half-1, half+1, whole for halves.

## String keys (en + fr, no baked text; French ~30% longer)
- activity.doublesHalves.title, .double.prompt ("Make a copy. How many in all?"), .half.prompt ("Share fairly between 2 plates. How many on one plate?")
- .hint.double, .hint.half, .feedback.doubleOff, .feedback.halfAll, .feedback.halfPlusOne, .feedback.correct
- .fact.double ("{n} + {n} = {total}"), .fact.half ("Half of {total} is {n}")
- .a11y.counters ("{n} counters"), .a11y.plateLeft, .a11y.plateRight, .a11y.dragHint, .a11y.numberChoice

## Reduced motion / a11y
- Dealing/copy animation replaced by instant placement with a highlight; keep tap-to-place alternative to dragging.
- Targets >=44px; counters and answer buttons labelled for screen readers; group counts announced.

## Acceptance
- Items span doubles 1-10 and halves 2-20, at least 20 distinct seeded items; ladder levels L1-L5 selectable by grade/mastery.
- Child manipulates objects before answering at L1-L4; each misconception above has distinct feedback.
- en + fr strings present for all keys; reduced-motion path tested; plugin id and competency id unchanged.

## Repos touched
- subjects/mathematics (syllabus-content-g1 content.ts bank, possibly a new generator in template or banks), app (activity-engine scene config, i18n en/fr), specs (this brief).
