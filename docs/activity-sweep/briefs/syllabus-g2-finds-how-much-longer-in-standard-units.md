# Brief: syllabus-g2-finds-how-much-longer-in-standard-units

Decision: REDESIGN (G2.MEA.3). No NEW rows.

## Current state
- createNumericAnswerPlugin (template-numeric-answer), hand-written bank of 6 items (3 tagged grade 1, 3 grade 2), content.ts:2080.
- Items are word problems with a typed number answer. No visual, no manipulation, no teaching feedback.
- Range: cm up to 245, m up to 48. Only "plain subtraction" items. No mixed units (m vs cm), no "how much shorter", no comparing a drawn pair.
- Grade-1 items (15-10, 12-4, 9-6) are below G2 range. Fixed bank means little variety over repeated play.

## Objective
Child finds the difference between two lengths in cm or m by seeing both objects against a shared ruler and
working out the gap (G2.MEA.3), not by reading a sentence and typing.

## Target experience
- Reuse existing scene type NumberLineScene (ruler = number line) in the activity engine; no new scene needed. Check specs 049/050 for the touch-once pattern.
- Two bars (ribbon, pencil, rope, jump marks) stacked on a ruler, drawn to scale with end labels. Child drags/taps a marker along the ruler from the shorter end to the longer end (hop counting by 1/5/10), the gap highlights, then child confirms the difference with a number pad.
- Ladder, seeded generation (not a fixed bank):
  1. Lengths within 20 cm, ruler ticks labelled, gap shown by hops.
  2. Within 100 cm, tens boundary, ticks every 5/10.
  3. Within 200 cm or 100 m, crossing hundreds, "how much shorter" variant.
  4. Story variant with no ruler hints, child may still use the ruler tool.
- Variants: longer / shorter / "how far to reach", objects from a themed set (ribbon, pencil, rope, path, jump).
- Distractors and wrong-answer feedback: sum instead of difference (a+b), smaller number subtracted wrong way (digit-wise 120-85 giving 45 or 25), off-by-ten from regrouping. Feedback animates the gap on the ruler and says which operation it was.
- Text: one short line per item (under 10 words in en for the prompt, labels as numbers+unit).

## en+fr string keys
activity.g2.lengthDiff.prompt.longer, .prompt.shorter, .prompt.reach, .hint.hop, .hint.gap, .feedback.correct,
.feedback.sum ("You added. Look at the gap."), .feedback.regroup, .object.ribbon/pencil/rope/path/jump, .unit.cm, .unit.m, .aria.scene, .aria.marker, .cta.check.
French ~30% longer: allow wrapping, no fixed-width labels.

## Reduced motion and a11y
- prefers-reduced-motion: hops shown as static highlighted gap with tick count, no animation.
- Targets >=44px (marker, number pad, check button). Keyboard: arrow keys move marker.
- Screen-reader label describes both lengths and the gap once solved; live region for feedback.

## Acceptance
- Seeded generator yields >=20 distinct items per level, answers in range for each level, G1-range items removed.
- Wrong-answer distractor logic covered by unit tests; en and fr keys present for all strings.
- Child must interact with the ruler before the check step is enabled.
- validate.ps1 passes for app and mathematics.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content.ts/index.ts, plugin or template config, i18n)
- app (activity-engine scene config only if NumberLineScene needs a two-bar mode)
