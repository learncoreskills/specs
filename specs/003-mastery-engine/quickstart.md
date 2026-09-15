# Quickstart: Mastery Engine

Validates the package end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- `packages/core/plugin-engine` (spec 004) and `packages/core/competency-model` (spec 001)
  already implemented — this package depends on both.

## Setup

```bash
cd app
npm install
```

## Run the package's tests

```bash
npm test --workspace packages/core/mastery-engine
npm run coverage --workspace packages/core/mastery-engine   # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — fewer than 5 attempts reports "not started" (User Story 1, AS-1)

```ts
import { computeGradeMastery } from "@learncoreskills/mastery-engine";

const signals = makeSignals({ competencyId: "math.addition.mental", grade: 1, count: 4, correct: 4 });
const result = computeGradeMastery(signals, "math.addition.mental", 1);
// Expect: result.percentage === "not-started", result.attemptsConsidered === 4, result.mastered === false
```

### Scenario 2 — 10 attempts, 9 correct → 90%, mastered (User Story 1, AS-2)

```ts
const signals = makeSignals({ competencyId: "math.addition.mental", grade: 1, count: 10, correct: 9 });
const result = computeGradeMastery(signals, "math.addition.mental", 1);
// Expect: result.percentage === 90, result.attemptsConsidered === 10, result.mastered === true
```

### Scenario 3 — unattempted grades count as 0%, not excluded (User Story 1, AS-3)

```ts
import { computeCompetencyMastery } from "@learncoreskills/mastery-engine";

const competency = { id: "math.addition.mental", gradeCount: 5, /* ...other fields */ };
const signals = [
  ...makeSignals({ competencyId: competency.id, grade: 1, count: 10, correct: 10 }), // 100%
  ...makeSignals({ competencyId: competency.id, grade: 2, count: 10, correct: 10 }), // 100%
  // grades 3, 4, 5: zero signals
];
const result = computeCompetencyMastery(signals, competency);
// Expect: result.percentage === 40  // (100 + 100 + 0 + 0 + 0) / 5, not (100 + 100) / 2
```

### Scenario 4 — weakest competencies ranked lowest-to-highest (User Story 2, AS-1)

```ts
import { rankWeakestCompetencies } from "@learncoreskills/mastery-engine";

const ranked = rankWeakestCompetencies([
  { competencyId: "a", percentage: 80, grades: [] },
  { competencyId: "b", percentage: 20, grades: [] },
  { competencyId: "c", percentage: 50, grades: [] },
]);
// Expect: ranked.map(m => m.competencyId) toEqual ["b", "c", "a"]
```

### Edge case — zero attempts at all

```ts
const result = computeCompetencyMastery([], competency);
// Expect: result.percentage === 0 (not NaN/undefined); every entry in result.grades has
// percentage === "not-started"
```

### Edge case — more than 10 attempts, only the most recent 10 count

```ts
const older = makeSignals({ competencyId: "x", grade: 1, count: 10, correct: 0, startTimestamp: 0 });
const recent = makeSignals({ competencyId: "x", grade: 1, count: 10, correct: 10, startTimestamp: 100000 });
const result = computeGradeMastery([...older, ...recent], "x", 1);
// Expect: result.percentage === 100 — the 10 older, all-wrong signals are outside the window
```

### Edge case — determinism (FR-005, SC-001)

```ts
const a = computeCompetencyMastery(signals, competency);
const b = computeCompetencyMastery(signals, competency);
// Expect: deepEqual(a, b), run any number of times
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/core/mastery-engine/tests/`, with 95%+
line/branch coverage on `src/grade-mastery.ts`, `src/competency-mastery.ts`, and `src/rank.ts`
(ADR-0004 hard gate).
