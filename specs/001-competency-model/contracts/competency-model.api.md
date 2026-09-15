# Package Contract: `packages/core/competency-model`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, which every consumer (`004-exercise-plugin-engine`, `003-mastery-engine`,
`apps/web`) imports directly and must be able to rely on without reading the implementation.

## Types

```ts
export interface Subject {
  id: string;
  nameKey: string;
}

export interface Competency {
  id: string;
  nameKey: string;
  descriptionKey: string;
  subjectId: string;
  targetGrade: 1 | 2 | 3 | 4 | 5;
  gradeCount: number;
  prerequisiteIds: string[];
}
```

## Functions

```ts
/**
 * Validates a loaded set of subjects and competencies against every rule in data-model.md
 * (uniqueness, dangling subjectId/prerequisiteIds references, gradeCount/targetGrade bounds, cycles).
 * Pure function: same input set always yields the same result (Constitution Principle VI).
 */
export function validateCompetencyModel(
  subjects: Subject[],
  competencies: Competency[]
): ValidationResult;

export interface ValidationResult {
  valid: boolean;
  errors: ValidationError[];
}

export type ValidationError =
  | { kind: "duplicate-subject-id"; id: string }
  | { kind: "duplicate-competency-id"; id: string }
  | { kind: "unknown-subject-reference"; competencyId: string; subjectId: string }
  | { kind: "unknown-prerequisite-reference"; competencyId: string; prerequisiteId: string }
  | { kind: "invalid-grade-count"; competencyId: string; gradeCount: number }
  | { kind: "invalid-target-grade"; competencyId: string; targetGrade: number }
  | { kind: "prerequisite-cycle"; competencyIds: string[] };

/**
 * Returns the competency IDs participating in one or more prerequisite cycles, or an empty
 * array if the prerequisite graph over the given competencies is acyclic. Called internally by
 * validateCompetencyModel, and exported directly so consumers/tests can exercise cycle
 * detection in isolation.
 */
export function detectPrerequisiteCycles(competencies: Competency[]): string[];

/**
 * Convenience lookup: returns the Competency with the given id from the set, or undefined.
 * Never throws — callers decide how to handle a missing id.
 */
export function findCompetency(
  competencies: Competency[],
  id: string
): Competency | undefined;
```

## Consumer guarantees

- **Prerequisites are advisory only.** No function in this package blocks, filters, or gates
  access to a `Competency` based on `prerequisiteIds` — that would violate FR-005/Constitution
  Principle III. Consumers (e.g. `005-daily-practice`'s recommendation logic) read
  `prerequisiteIds` as a hint; this package never enforces it.
- **No I/O.** Every exported function is synchronous and side-effect-free — no fetch, no file
  read, no storage access. Callers supply the loaded `Subject[]`/`Competency[]` data (sourced from
  `docs/product/CURRICULUM.md`-derived content, loaded by whichever app/package owns that content).
- **No translation resolution.** `nameKey`/`descriptionKey` are opaque i18next key strings from
  this package's point of view; resolving them to display text is `apps/web`'s job.
