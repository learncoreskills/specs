# Package Contract: `packages/exercises/mental-subtraction`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, primarily consumed by `apps/web` (the exercise screen, a later feature) and
by its own test suite.

## Types

```ts
import type { Question, MasterySignal } from "@learncoreskills/plugin-engine";

export interface SubtractionQuestion extends Question {
  grade: 1 | 2 | 3 | 4 | 5;
  minuend: number;
  subtrahend: number;
  correctDifference: number;
}

export interface SubtractionSession {
  grade: 1 | 2 | 3 | 4 | 5;
  questions: SubtractionQuestion[]; // always length 10
}
```

## Functions

```ts
/**
 * Deterministic: same (grade, seed) always returns a deep-equal SubtractionQuestion. Reuses
 * 002-mental-addition-exercise's Grade 1-5 operand construction unchanged, relabeled (research.md
 * #6): minuend = subtrahend + correctDifference, so correctDifference is never negative — never
 * generates-then-filters. See data-model.md "Grade Rules". Throws if grade is not an integer in 1..5.
 */
export function generateSubtractionQuestion(grade: 1 | 2 | 3 | 4 | 5, seed: number): SubtractionQuestion;

/**
 * Deterministic: same (grade, seed) always returns a deep-equal SubtractionSession with exactly 10
 * questions, all at the given grade. Throws if grade is not an integer in 1..5.
 */
export function createSession(grade: 1 | 2 | 3 | 4 | 5, seed: number): SubtractionSession;

/**
 * Pure. Produces exactly the shared MasterySignal shape from 004-exercise-plugin-engine, sourcing
 * competencyId ("math.subtraction.mental") /grade/questionId from the given question.
 */
export function createMasterySignal(
  question: SubtractionQuestion,
  correct: boolean,
  timeMs: number,
  timestamp: number
): MasterySignal;

/**
 * The Plugin implementation (004's contract) — id "mental-subtraction", trains
 * ["math.subtraction.mental"]. generateQuestion/validateAnswer delegate to the functions above.
 */
export const mentalSubtractionPlugin: Plugin<SubtractionQuestion, number>;
```

## Consumer guarantees

- **No UI, no timer, no storage.** This package computes numbers and shapes data only; measuring
  elapsed time and rendering feedback are `apps/web`'s job (spec's Out of Scope).
- **Single attempt, no retry state.** `validateAnswer` is a pure, one-shot check — this package
  holds no "has this question already been answered" state; enforcing single-attempt-then-reveal
  (FR-007) is a UI/session-flow concern.
- **`mentalSubtractionPlugin` conforms to `004-exercise-plugin-engine`'s `Plugin` interface without
  redefining it** (FR-011) — `apps/web` (or a test) can pass it directly to
  `createRegistry`/`validatePluginRegistry` from `@learncoreskills/plugin-engine`.
- **`correctDifference` is never negative, by construction, for every grade** — this follows
  directly from reusing addition's proven-non-negative `operandA` construction (research.md #6), not
  a separate runtime check.
- **No dependency on `@learncoreskills/mental-addition`, `mental-multiplication`, or
  `mental-division`.** This package reimplements addition's Grade 1–5 operand construction locally
  rather than importing `002`'s package (research.md #6).
