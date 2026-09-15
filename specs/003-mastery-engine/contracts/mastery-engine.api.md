# Package Contract: `packages/core/mastery-engine`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, consumed by `apps/web` (mastery display) and eventually
`005-daily-practice` (weakness ranking).

## Types

```ts
export interface GradeMastery {
  competencyId: string;
  grade: number;
  percentage: number | "not-started";
  attemptsConsidered: number;
  mastered: boolean;
}

export interface CompetencyMastery {
  competencyId: string;
  percentage: number;
  grades: GradeMastery[];
}
```

## Functions

```ts
/**
 * Computes mastery for one competency+grade from the given signal log. Pure: same signals array
 * (any order) always yields the same result (FR-005, SC-001). Considers only the most recent
 * min(10, total) signals matching { competencyId, grade }, by timestamp.
 */
export function computeGradeMastery(
  signals: MasterySignal[],
  competencyId: string,
  grade: number
): GradeMastery;

/**
 * Computes overall mastery for a competency: the average of computeGradeMastery's percentage
 * across every grade 1..competency.gradeCount, treating a "not-started" grade as 0 (FR-008). Pure.
 */
export function computeCompetencyMastery(
  signals: MasterySignal[],
  competency: Competency
): CompetencyMastery;

/**
 * Returns the given CompetencyMastery array sorted ascending by percentage (weakest first).
 * Pure — does not mutate the input array.
 */
export function rankWeakestCompetencies(masteries: CompetencyMastery[]): CompetencyMastery[];
```

`MasterySignal` is imported from `@learncoreskills/plugin-engine` (spec 004); `Competency` from
`@learncoreskills/competency-model` (spec 001). Neither is re-exported — consumers import each
from its own owning package.

## Consumer guarantees

- **No storage, no I/O.** Every function is synchronous and side-effect-free; the caller owns
  reading the signal log from wherever it's persisted (spec 006's per-profile local storage) and
  passing it in.
- **No decay.** Calling these functions twice with the exact same `signals` array — regardless of
  how much real time has passed between calls — returns the exact same result (FR-010). Mastery
  only changes because the caller passed a different (larger) signal array.
- **Explicitly provisional formula.** FR-007 through FR-010 are the v1 placeholder (Constitution
  Principle II) — a future replacement formula is expected to keep these same function signatures
  and the same `MasterySignal`/`Competency` inputs, changing only the internals.
