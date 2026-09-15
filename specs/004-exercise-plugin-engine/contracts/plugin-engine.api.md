# Package Contract: `packages/core/plugin-engine`

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, which every consumer (individual exercise plugins such as
`002-mental-addition-exercise`, `apps/web`, and eventually `003-mastery-engine` for the
`MasterySignal` shape) imports directly and must be able to rely on without reading the
implementation.

## Types

```ts
export interface Question {
  id: string;
}

export interface PrintableQuestion {
  questionId: string;
}

export interface MasterySignal {
  competencyId: string;
  grade: number;
  correct: boolean;
  timeMs: number;
  timestamp: number;
  questionId: string;
}

export interface Plugin<TQuestion extends Question = Question, TAnswer = unknown> {
  id: string;
  competencyIds: string[];
  generateQuestion(grade: number, seed: number): TQuestion;
  validateAnswer(question: TQuestion, answer: TAnswer): { correct: boolean };
  toPrintable?(question: TQuestion): PrintableQuestion;
}
```

## Functions

```ts
/**
 * True iff grade is an integer within the competency's own 1..gradeCount scale (FR-002).
 * Pure, never throws. Plugins call this as the first line of generateQuestion to reject a
 * grade their competency doesn't define (spec edge case), rather than inventing their own scale.
 */
export function isValidGrade(competency: Competency, grade: number): boolean;

/**
 * Validates a set of plugins against a set of competencies: unique plugin ids, and every
 * competencyId a plugin declares must exist in `competencies`. Pure function: same input always
 * yields the same result (Constitution Principle VI).
 */
export function validatePluginRegistry(
  plugins: Plugin[],
  competencies: Competency[]
): ValidationResult;

export interface ValidationResult {
  valid: boolean;
  errors: PluginRegistryError[];
}

export type PluginRegistryError =
  | { kind: "duplicate-plugin-id"; id: string }
  | { kind: "unknown-competency-reference"; pluginId: string; competencyId: string };

/**
 * Validates via validatePluginRegistry and throws a single Error (message lists every problem
 * found) if invalid — the "fail loudly at startup" behavior the spec's duplicate-id edge case
 * requires. Returns a ready-to-use PluginRegistry otherwise.
 */
export function createRegistry(
  plugins: Plugin[],
  competencies: Competency[]
): PluginRegistry;

export interface PluginRegistry {
  getPlugin(id: string): Plugin | undefined;
  getPluginsForCompetency(competencyId: string): Plugin[];
  all(): Plugin[];
}
```

`Competency` above is imported from `@learncoreskills/competency-model` (spec 001) — this package
re-exports nothing from it beyond using the type in its own signatures.

## Consumer guarantees

- **No prerequisite/mastery gating here.** This package only validates that a plugin's declared
  competency ids exist — it never reads `prerequisiteIds` or any mastery data. Session
  orchestration (which plugin to show next) belongs to a later feature (`005-daily-practice`).
- **`generateQuestion`/`validateAnswer` purity is a plugin obligation, not something this package
  can enforce at compile time.** The package's own test suite tests its own functions
  (`isValidGrade`, `validatePluginRegistry`, `createRegistry`) for determinism; each plugin's test
  suite is responsible for proving its own `generateQuestion`/`validateAnswer` are deterministic
  (FR-003, SC-003) using the same same-input-same-output pattern.
- **No I/O.** Every exported function is synchronous and side-effect-free except `createRegistry`,
  which throws (never rejects a Promise, never logs) on invalid input — still no fetch, no file
  read, no storage access.
- **`toPrintable` is optional.** A plugin without it simply does not support the printable-
  worksheets feature (007); the engine never requires it.
