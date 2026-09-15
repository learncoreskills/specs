# Package Contract: `packages/exercises/mental-division`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, primarily consumed by `apps/web` (the exercise screen, a later feature) and
by its own test suite.

## Types

```ts
import type { Question, MasterySignal } from "@learncoreskills/plugin-engine";

export interface DivisionQuestion extends Question {
  grade: 1 | 2 | 3 | 4 | 5;
  dividend: number;
  divisor: number;
  correctQuotient: number;
}

export interface DivisionSession {
  grade: 1 | 2 | 3 | 4 | 5;
  questions: DivisionQuestion[]; // always length 10
}
```

## Functions

```ts
/**
 * Deterministic: same (grade, seed) always returns a deep-equal DivisionQuestion. Constructs
 * divisor/quotient per FR-001's grade table directly, so dividend = divisor * correctQuotient
 * exactly and divisor is never 0 (FR-003) — never generates-then-filters. See data-model.md
 * "Grade Rules". Throws if grade is not an integer in 1..5.
 */
export function generateDivisionQuestion(grade: 1 | 2 | 3 | 4 | 5, seed: number): DivisionQuestion;

/**
 * Deterministic: same (grade, seed) always returns a deep-equal DivisionSession with exactly 10
 * questions, all at the given grade. Throws if grade is not an integer in 1..5.
 */
export function createSession(grade: 1 | 2 | 3 | 4 | 5, seed: number): DivisionSession;

/**
 * Pure. Produces exactly the shared MasterySignal shape from 004-exercise-plugin-engine, sourcing
 * competencyId ("math.division.mental") /grade/questionId from the given question.
 */
export function createMasterySignal(
  question: DivisionQuestion,
  correct: boolean,
  timeMs: number,
  timestamp: number
): MasterySignal;

/**
 * The Plugin implementation (004's contract) — id "mental-division", trains
 * ["math.division.mental"]. generateQuestion/validateAnswer delegate to the functions above.
 */
export const mentalDivisionPlugin: Plugin<DivisionQuestion, number>;
```

## Consumer guarantees

- **No UI, no timer, no storage.** This package computes numbers and shapes data only; measuring
  elapsed time and rendering feedback are `apps/web`'s job (spec's Out of Scope).
- **Single attempt, no retry state.** `validateAnswer` is a pure, one-shot check — this package
  holds no "has this question already been answered" state; enforcing single-attempt-then-reveal
  (FR-007) is a UI/session-flow concern.
- **`mentalDivisionPlugin` conforms to `004-exercise-plugin-engine`'s `Plugin` interface without
  redefining it** (FR-011) — `apps/web` (or a test) can pass it directly to
  `createRegistry`/`validatePluginRegistry` from `@learncoreskills/plugin-engine`.
- **`divisor` is never 0, by construction, for every grade** (FR-003) — this is asserted directly in
  `generateDivisionQuestion`, not filtered post hoc.
- **No dependency on `mental-multiplication`, `mental-subtraction`, or `mental-addition`.** The
  competency-level prerequisite (FR-012) lives in curriculum content (`001-competency-model`), not
  as a runtime import between packages.
