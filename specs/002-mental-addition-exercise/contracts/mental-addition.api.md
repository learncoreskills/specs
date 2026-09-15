# Package Contract: `packages/exercises/mental-addition`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, primarily consumed by `apps/web` (the exercise screen, a later feature) and
by its own test suite.

## Types

```ts
import type { Question, MasterySignal } from "@learncoreskills/plugin-engine";

export interface AdditionQuestion extends Question {
  grade: 1 | 2 | 3 | 4 | 5;
  operandA: number;
  operandB: number;
  correctSum: number;
}

export interface AdditionSession {
  grade: 1 | 2 | 3 | 4 | 5;
  questions: AdditionQuestion[]; // always length 10
}
```

## Functions

```ts
/**
 * Deterministic: same (grade, seed) always returns a deep-equal AdditionQuestion. Constructs
 * operands per FR-001's grade table directly (never generates-then-filters) — see data-model.md
 * "Grade Rules". Throws if grade is not an integer in 1..5.
 */
export function generateAdditionQuestion(grade: 1 | 2 | 3 | 4 | 5, seed: number): AdditionQuestion;

/**
 * Deterministic: same (grade, seed) always returns a deep-equal AdditionSession with exactly 10
 * questions, all at the given grade. Throws if grade is not an integer in 1..5.
 */
export function createSession(grade: 1 | 2 | 3 | 4 | 5, seed: number): AdditionSession;

/**
 * Pure. Produces exactly the shared MasterySignal shape from 004-exercise-plugin-engine, sourcing
 * competencyId/grade/questionId from the given question.
 */
export function createMasterySignal(
  question: AdditionQuestion,
  correct: boolean,
  timeMs: number,
  timestamp: number
): MasterySignal;

/**
 * The Plugin implementation (004's contract) — id "mental-addition", trains
 * ["math.addition.mental"]. generateQuestion/validateAnswer delegate to the functions above.
 */
export const mentalAdditionPlugin: Plugin<AdditionQuestion, number>;
```

## Consumer guarantees

- **No UI, no timer, no storage.** This package computes numbers and shapes data only; measuring
  elapsed time and rendering feedback are `apps/web`'s job (spec's Out of Scope).
- **Single attempt, no retry state.** `validateAnswer` is a pure, one-shot check — this package
  holds no "has this question already been answered" state; enforcing single-attempt-then-reveal
  (FR-006) is a UI/session-flow concern.
- **`mentalAdditionPlugin` conforms to `004-exercise-plugin-engine`'s `Plugin` interface without
  redefining it** (FR-010) — `apps/web` (or a test) can pass it directly to
  `createRegistry`/`validatePluginRegistry` from `@learncoreskills/plugin-engine`.
