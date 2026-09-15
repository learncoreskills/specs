# Contract: `packages/core/mastery-engine/src/topic-grade.ts` (new)

No network/process boundary — internal workspace package, exported from
`@learncoreskills/mastery-engine`'s `index.ts` for consumption by `apps/web`'s `GradePicker.tsx`
(session start) and `TopicMasteryTags.tsx` (home-screen display), plus its own test suite.

## Types

```ts
import type { Competency } from "@learncoreskills/competency-model";
import type { MasterySignal } from "@learncoreskills/plugin-engine";
```

## Constants

```ts
/** Re-exported from grade-mastery.ts (was module-private). ≥ this % at a grade is "strong". */
export { MASTERY_THRESHOLD } from "./grade-mastery.js"; // = 90

/** < this % at a grade is "weak". New in this feature. */
export const WEAK_THRESHOLD = 50;
```

## Functions

```ts
/**
 * Deterministic: same (signals, competency, schoolGradeFloor) always returns the same number.
 * Pure — no Date.now(), no randomness, no I/O.
 *
 * - If competency.gradeCount <= 1 (a baseline/single-level topic): always returns 1. There is
 *   nothing to adapt for a topic with only one grade.
 * - If no signal in `signals` has this competency.id (never attempted): returns
 *   schoolGradeFloor, clamped to [1, competency.gradeCount].
 * - Otherwise: takes lastGrade = the `grade` of the most-recent-by-timestamp signal for this
 *   competency.id, then:
 *     - computeGradeMastery(signals, competency.id, lastGrade).percentage === "not-started"
 *       (fewer than 5 qualifying attempts at lastGrade)  -> returns lastGrade unchanged.
 *     - >= MASTERY_THRESHOLD (90)                        -> returns min(lastGrade + 1, gradeCount).
 *     - <  WEAK_THRESHOLD (50)                            -> returns max(lastGrade - 1, 1).
 *     - otherwise (50-89)                                 -> returns lastGrade unchanged.
 *
 * `signals` is expected to be the child's FULL signal log (as returned by readMasterySignals) —
 * this function does its own filtering by competency.id; callers MUST NOT pre-filter it to a
 * single grade or a single competency before calling.
 */
export function deriveTopicGrade(
  signals: MasterySignal[],
  competency: Competency,
  schoolGradeFloor: number,
): number;
```

## Consumer guarantees

- `GradePicker.tsx` calls this once per checked topic, at "Start session" time only — never
  mid-session, and never re-evaluated for the duration of a session already in progress (spec.md
  FR-007). The caller is responsible for resolving the child's school grade (`"P" | 1-5 | null`)
  down to a plain `schoolGradeFloor: number` before calling (`"P"` or `null` → `1`, else the number
  as-is) — this function never sees or interprets the `"P"` literal itself.
- `TopicMasteryTags.tsx` calls this once per practiced topic on render, to label each tag with its
  current grade alongside its mastery score.
- Both call sites pass the child's full, unfiltered `readMasterySignals(childId)` result — never a
  pre-filtered subset — so this function's own competency-id filtering is the single source of
  truth for "which signals count toward this topic."
- This function MUST NOT be called with a `competency` whose `id` doesn't match any exercise the
  caller is resolving a grade for — behavior in that case is simply "never attempted" (returns
  `schoolGradeFloor`), which is safe but meaningless; callers always pass a competency they
  actually intend to resolve.
