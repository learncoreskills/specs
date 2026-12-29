# Brief: syllabus-g2-addition-commutative-subtraction-not (G2)

Decision: REDESIGN (+ NEW:g2-check-subtraction-with-addition)
Refs: G2.AS.6 (also G1.AS.3 seen at G1 item). Skill id mathematics.G2.15.

## Current state
- createTrueFalsePlugin (template-true-false), bank of 2 hand-written text items (one G1 true, one G2 false).
- Child reads a sentence ("9 - 3 gives the same answer as 3 - 9.") and taps True/False. No scene, no manipulation,
  no seeded variety (2 items = guessing + memorising), no teaching feedback. Inverse-check half of G2.AS.6 uncovered.

## Objective
Child discovers by acting that swapping addends keeps the total but swapping subtraction numbers does not.

## Target experience
- Reuse an existing engine scene (ten-frame / counters / balance style scene in app/apps/web/src/activity-engine/scenes/).
- Round A (addition): two groups of counters (a red, b blue). Child taps "swap sides"; groups animate; total stays.
  Then taps "Same" / "Different" (large icon buttons, equal sign vs not-equal sign).
- Round B (subtraction): "9 take away 3" vs "3 take away 9": child drags counters out of a tray; with 3 counters
  cannot take 9 (tray shakes/empty), shows "can't" or negative-free message.
- Ladder: L1 sums within 10 (swap, same), L2 within 20 mixed add/sub, L3 within 100 with equal-pair trap
  (a - a, 0 cases, e.g. 5 - 5 vs 5 - 5 is symmetric: exclude), pick the commutative pair among 3 expressions.
- Seeded generator: a,b with a != b, a>b for sub; 12+ distinct items per level; mix true/false ~50/50.
- NEW follow-up: inverse check (see below).

## Misconception feedback
- "Order never matters": show 9-3=6 vs 3-9 impossible/different, counters visual.
- "Order always matters": show 8+5 and 5+8 both land on 13 in the swap animation.
- Wrong guess shows the two totals side by side, not just "incorrect".

## String keys (en + fr, no baked text; fr ~30% longer)
activity.g2.comm.prompt.swap, .prompt.sameOrDiff, .btn.same, .btn.different, .btn.swap, .feedback.addSame,
.feedback.subDiff, .feedback.cantTake, .feedback.correct, .feedback.tryAgain, .aria.groupA, .aria.groupB,
.aria.swapButton, .aria.totalLabel. Max ~8 words per prompt.

## Reduced motion / a11y
- Swap animation replaced by instant reposition with highlight outline; no shake, use static icon + text.
- Targets >=44px (aim 64px); aria-labels with counts ("5 red counters, 8 blue counters"); numeric text kept as live region.

## NEW:g2-check-subtraction-with-addition
Child builds a subtraction answer, then checks by adding back on a number-line/bar scene (82-47=35, 35+47=82).
Ladder: within 20, within 100 no regroup, with regroup. Distractor: add the wrong direction (47-35).
Strings: activity.g2.check.* (en+fr).

## Acceptance
- No plain text true/false for this competency; >=12 seeded distinct items per level; en+fr keys complete;
  reduced-motion test; scene tests; coverage gate passes.

## Repos touched
subjects/mathematics (syllabus-content-g2 content/index, i18n keys), app (scene reuse/config only if needed).
