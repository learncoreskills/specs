# Contract: `apps/web/src/mixedSession.ts` (new)

No network/process boundary — internal `apps/web` module, consumed by `PracticeSession.tsx`
(replacing its direct single-exercise `createSession(tier, seed)` call) and its own test suite.

## Types

```ts
import type { Grade, NormalizedSession } from "./exercises.js";

export interface PracticeSessionSelection {
  exerciseKey: string; // one of exercises.ts's ExerciseDefinition.key values; unique within the array
  grade: Grade;          // 1-5, chosen per operation in GradePicker
}
```

## Functions

```ts
/**
 * Deterministic: same (selections, seed) always returns a deep-equal NormalizedSession with
 * exactly 10 questions total.
 *
 * - Allocates 10 questions round-robin across `selections`, in the fixed order
 *   ["addition","subtraction","multiplication","division"] filtered to the given selections —
 *   cycling one question at a time until 10 are allocated. No selection is ever allocated 0.
 * - For each selection, calls that exercise's own createSession(grade, seed) and takes the first
 *   `k` questions (k = that selection's allocation).
 * - Concatenates all selections' slices (fixed order) and applies one seeded Fisher-Yates shuffle
 *   to interleave them.
 * - When selections.length === 1, the result MUST be behaviorally identical (same 10 questions,
 *   same order) to calling that exercise's createSession(grade, seed) directly — the simplest
 *   correct implementation is to skip the shuffle step entirely when there is only one selection,
 *   since there is nothing to interleave. This parity is the actual contract (data-model.md §3
 *   step 4, spec.md SC-002), not any particular shuffle mechanic.
 * - Throws if `selections` is empty or contains a duplicate exerciseKey.
 */
export function composeMixedSession(
  selections: PracticeSessionSelection[],
  seed: number,
): NormalizedSession;
```

## Consumer guarantees

- `PracticeSession.tsx` calls this once per session (in place of its old single
  `exercise.createSession(tier, Date.now())` call) and otherwise treats the result exactly as it
  treats today's single-operation `NormalizedSession` — per-question submission, feedback, and
  `createMasterySignal` routing are unchanged (data-model.md §3).
- Every `NormalizedQuestion` in the result still carries enough information (via `raw`) to route
  back to its own exercise's `createMasterySignal` — mixing operations in one session MUST NOT
  lose or blur which operation a question belongs to (spec.md FR-007).
