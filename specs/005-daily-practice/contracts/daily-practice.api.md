# Package Contract: `packages/core/daily-practice`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`. It will be consumed by a future UI-wiring feature in `apps/web` (the daily
plan screen), which is explicitly Out of Scope for `005-daily-practice` itself.

## Types

```ts
export interface DailySessionBlock {
  competencyId: string;
  grade: number; // 1..competency.gradeCount
  questionCount: 10;
}

export interface DailySession {
  blocks: DailySessionBlock[]; // always exactly 5 entries (50 questions total)
}
```

## Functions

```ts
export interface GenerateDailySessionOptions {
  /**
   * Parent/user-supplied override for the current grade (FR-006). When provided, it is used as
   * the current grade instead of deriving one from `mastery` — the same 3-current/2-swing
   * allocation and floor/ceiling handling then run around it unchanged. Must be an integer in
   * `1..mastery.grades.length`; out-of-range values throw the same as an invalid derived grade
   * would (defensive — `mastery.grades.length` is the caller's own `competency.gradeCount`).
   */
  forcedGrade?: number;
}

/**
 * Generates one child's daily practice plan for a single competency: 5 fixed 10-question blocks
 * (50 questions total). 3 blocks are always at the current grade. The current grade is either
 * `options.forcedGrade` (FR-006), or — when no override is supplied — the lowest grade in
 * `mastery.grades` that isn't yet `mastered`, capped at the highest grade if all are mastered
 * (defaulting to Grade 1 for a child with no mastery data at all). The other 2 ("swing") blocks
 * are chosen from the current grade's own GradeMastery:
 *   - not-started (< 5 attempts)              -> both swing blocks at the previous grade
 *   - attempted, not mastered (< 90%)          -> 1 swing block next grade, 1 previous grade
 *   - mastered (>= 90%)                        -> both swing blocks at the next grade
 * Any swing block that would fall below grade 1 is redirected to the current grade instead; any
 * that would rise above the highest grade is redirected to the previous grade instead.
 *
 * Pure: the exact same `(mastery, options)` input always yields the exact same `DailySession`
 * (Constitution VI). Has no notion of "today," "child," or persistence — the caller owns
 * keying/regenerating this per local calendar date and child (FR-005), and owns remembering any
 * `forcedGrade` across calls if desired (this package doesn't persist it).
 *
 * Throws if `mastery.grades.length === 0`, or if `options.forcedGrade` is outside
 * `1..mastery.grades.length`.
 */
export function generateDailySession(
  competencyId: string,
  mastery: CompetencyMastery,
  options?: GenerateDailySessionOptions
): DailySession;
```

`CompetencyMastery` / `GradeMastery` are imported from `@learncoreskills/mastery-engine` (spec
`003`) and not re-exported — consumers import mastery types from their own owning package, same
convention `003`'s own contract doc uses for `MasterySignal`/`Competency`.

## Consumer guarantees

- **No storage, no I/O.** Synchronous and side-effect-free; the caller owns computing/reading the
  `CompetencyMastery` it passes in (typically via `003-mastery-engine`'s
  `computeCompetencyMastery`) and deciding when to call this (FR-005: on every app load, keyed by
  local calendar date — this package itself has no clock dependency).
- **No question generation.** Blocks are `(competencyId, grade, questionCount)` only — never
  concrete `Question`/`AdditionSession` instances. Instantiating an actual session from a block
  remains the caller's job via the relevant plugin (e.g. `mental-addition`'s `createSession`),
  keeping this package decoupled from any specific exercise plugin (Constitution V).
- **Fixed shape.** `blocks.length` is always `5`; total `questionCount` across blocks is always
  `50`. Not configurable in V1 (Out of Scope: "the final adaptive algorithm (V2+)").
- **Override is call-scoped, not persisted.** Passing `forcedGrade` affects only that call's
  result; this package does not remember it for the next call or the next day (FR-006 /
  Assumptions) — a future UI-wiring feature owns storing a parent's choice if it should stick.
