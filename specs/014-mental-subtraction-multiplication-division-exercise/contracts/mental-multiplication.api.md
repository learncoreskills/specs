# Package Contract: `packages/exercises/mental-multiplication`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, primarily consumed by `apps/web` (the exercise screen, a later feature) and
by its own test suite.

## Types

```ts
import type { Question, MasterySignal } from "@learncoreskills/plugin-engine";

export interface MultiplicationQuestion extends Question {
  grade: 1 | 2 | 3 | 4 | 5;
  factorA: number;
  factorB: number;
  correctProduct: number;
}

export interface MultiplicationSession {
  grade: 1 | 2 | 3 | 4 | 5;
  questions: MultiplicationQuestion[]; // always length 10
}
```

## Functions

```ts
/**
 * Deterministic: same (grade, seed) always returns a deep-equal MultiplicationQuestion. Constructs
 * factors per FR-001's grade table directly (never generates-then-filters) — see data-model.md
 * "Grade Rules". Throws if grade is not an integer in 1..5.
 */
export function generateMultiplicationQuestion(grade: 1 | 2 | 3 | 4 | 5, seed: number): MultiplicationQuestion;

/**
 * Deterministic: same (grade, seed) always returns a deep-equal MultiplicationSession with exactly
 * 10 questions, all at the given grade. Throws if grade is not an integer in 1..5.
 */
export function createSession(grade: 1 | 2 | 3 | 4 | 5, seed: number): MultiplicationSession;

/**
 * Pure. Produces exactly the shared MasterySignal shape from 004-exercise-plugin-engine, sourcing
 * competencyId ("math.multiplication.mental") /grade/questionId from the given question.
 */
export function createMasterySignal(
  question: MultiplicationQuestion,
  correct: boolean,
  timeMs: number,
  timestamp: number
): MasterySignal;

/**
 * The Plugin implementation (004's contract) — id "mental-multiplication", trains
 * ["math.multiplication.mental"]. generateQuestion/validateAnswer delegate to the functions above.
 */
export const mentalMultiplicationPlugin: Plugin<MultiplicationQuestion, number>;
```

## Consumer guarantees

- **No UI, no timer, no storage.** This package computes numbers and shapes data only; measuring
  elapsed time and rendering feedback are `apps/web`'s job (spec's Out of Scope).
- **Single attempt, no retry state.** `validateAnswer` is a pure, one-shot check — this package
  holds no "has this question already been answered" state; enforcing single-attempt-then-reveal
  (FR-007) is a UI/session-flow concern.
- **`mentalMultiplicationPlugin` conforms to `004-exercise-plugin-engine`'s `Plugin` interface
  without redefining it** (FR-011) — `apps/web` (or a test) can pass it directly to
  `createRegistry`/`validatePluginRegistry` from `@learncoreskills/plugin-engine`.
- **No dependency on `mental-division`, `mental-subtraction`, or `mental-addition`.** This package
  and `mental-division` share a fact-family shape by convention (same grade ranges) but neither
  imports the other, and neither has any relationship to the subtraction/addition packages.
