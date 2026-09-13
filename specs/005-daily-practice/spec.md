# Spec 005 — Daily Practice

## Status
Draft

## Summary
Defines the "Today's Practice" experience — a ~30-minute daily session that
prioritizes a child's weaknesses and reviews previously learned skills.

## Background
Per `docs/product/vision.md`:

```text
Today's Practice — 30 min

10 min  Mental multiplication
10 min  Subtraction
 5 min  Fractions
 5 min  Review
```

> The exact exercise selection should eventually be adaptive.

## Requirements

* Generate a daily session targeting approximately 30 minutes total.
* Prioritize competencies with lower mastery (weaknesses) per
  `specs/003-mastery-engine/spec.md`.
* Include a review component for previously learned skills.
* Selection logic should start simple (e.g. static allocation rules) with a
  clear path to becoming adaptive later — this spec should not block MVP on
  full adaptivity.

## Out of scope
* The final adaptive algorithm (V2+).
* UI for displaying the daily plan.

## Related
* `specs/003-mastery-engine/spec.md`
* `specs/004-exercise-plugin-engine/spec.md`
