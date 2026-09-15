# Quickstart: Exercise Plugin Engine

Validates the package end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- `packages/core/competency-model` (spec 001) already implemented — this package depends on it.

## Setup

```bash
cd app
npm install
```

## Run the package's tests

```bash
npm test --workspace packages/core/plugin-engine
npm run coverage --workspace packages/core/plugin-engine   # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — a new plugin registers with zero core changes (User Story 1, AS-1 / SC-001)

```ts
import { createRegistry, isValidGrade, type Plugin } from "@learncoreskills/plugin-engine";

const competencies = [
  { id: "math.addition.mental", nameKey: "...", descriptionKey: "...", subjectId: "mathematics",
    targetGrade: 1, gradeCount: 5, prerequisiteIds: [] },
];

// A trivial no-op/echo plugin — proves US1 without depending on 002's real implementation.
const echoPlugin: Plugin<{ id: string; value: number }, number> = {
  id: "echo",
  competencyIds: ["math.addition.mental"],
  generateQuestion(grade, seed) {
    if (!isValidGrade(competencies[0], grade)) throw new Error("invalid grade");
    return { id: `echo-${grade}-${seed}`, value: seed };
  },
  validateAnswer(question, answer) {
    return { correct: answer === question.value };
  },
};

const registry = createRegistry([echoPlugin], competencies);
// Expect: registry.getPlugin("echo") === echoPlugin, registry.getPluginsForCompetency(
//   "math.addition.mental") === [echoPlugin] — registered with zero changes to any file outside
// this plugin's own module and the array passed to createRegistry.
```

### Scenario 2 — identical mastery signal shape regardless of plugin (User Story 1, AS-2)

```ts
import type { MasterySignal } from "@learncoreskills/plugin-engine";

function toMasterySignal(
  competencyId: string, grade: number, question: { id: string },
  correct: boolean, timeMs: number,
): MasterySignal {
  return { competencyId, grade, correct, timeMs, timestamp: Date.now(), questionId: question.id };
}
// Expect: the same toMasterySignal shape is produced whether the underlying plugin is `echoPlugin`
// above or `002-mental-addition-exercise`'s real plugin — the MasterySignal type itself is what
// guarantees this (SC-002), not any per-plugin code.
```

### Scenario 3 — deterministic question generation and answer validation (User Story 2, AS-1/AS-2)

```ts
const q1 = echoPlugin.generateQuestion(2, 42);
const q2 = echoPlugin.generateQuestion(2, 42);
// Expect: deepEqual(q1, q2) — same seed/grade always returns the same question (FR-003, SC-003).

const r1 = echoPlugin.validateAnswer(q1, 42);
const r2 = echoPlugin.validateAnswer(q1, 42);
// Expect: deepEqual(r1, r2) — same inputs always return the same correctness result.
```

### Edge case — duplicate plugin id fails loudly

```ts
const dup: Plugin = { ...echoPlugin, id: "echo" };
// Expect: createRegistry([echoPlugin, dup], competencies) throws (registration fails loudly,
// neither silently keeps one nor silently drops the other).
// Expect: validatePluginRegistry([echoPlugin, dup], competencies).errors to contain
// { kind: "duplicate-plugin-id", id: "echo" }.
```

### Edge case — a grade the competency doesn't define is rejected

```ts
// competencies[0].gradeCount === 5
isValidGrade(competencies[0], 6);   // false
isValidGrade(competencies[0], 0);   // false
isValidGrade(competencies[0], 1.5); // false
isValidGrade(competencies[0], 3);   // true
```

### Edge case — unknown competency reference fails validation

```ts
const badPlugin: Plugin = { ...echoPlugin, id: "bad", competencyIds: ["does.not.exist"] };
// Expect: validatePluginRegistry([badPlugin], competencies).errors to contain
// { kind: "unknown-competency-reference", pluginId: "bad", competencyId: "does.not.exist" }.
// Expect: createRegistry([badPlugin], competencies) throws.
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/core/plugin-engine/tests/`, with 95%+
line/branch coverage on `src/grade.ts`, `src/registry.ts`, and `src/index.ts` (ADR-0004 hard gate).
