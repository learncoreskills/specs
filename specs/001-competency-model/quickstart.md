# Quickstart: Competency Model

Validates the package end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.

## Setup

```bash
cd app
npm install
```

## Run the package's tests

```bash
npm test --workspace packages/core/competency-model
npm run coverage --workspace packages/core/competency-model   # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — stable competency+grade addressing (User Story 1, AS-1)

```ts
import { validateCompetencyModel, findCompetency } from "@learncoreskills/competency-model";

const subjects = [{ id: "mathematics", nameKey: "subject.mathematics.name" }];
const competencies = [{
  id: "math.addition.mental",
  nameKey: "competency.math.addition.mental.name",
  descriptionKey: "competency.math.addition.mental.description",
  subjectId: "mathematics",
  targetGrade: 1,
  gradeCount: 5,
  prerequisiteIds: [],
}];

const result = validateCompetencyModel(subjects, competencies);
// Expect: result.valid === true, result.errors.length === 0
// A mastery signal recorded against { competencyId: "math.addition.mental", grade: 3 } (spec 003's
// concern, not this package's) unambiguously identifies this exact competency+grade pair.
```

### Scenario 2 — prerequisites are a hint, never a block (User Story 1, AS-2)

```ts
const withPrereq = [
  ...competencies,
  {
    id: "math.addition.mental.advanced",
    nameKey: "...", descriptionKey: "...",
    subjectId: "mathematics", targetGrade: 2, gradeCount: 3,
    prerequisiteIds: ["math.addition.mental"],
  },
];
// This package exposes prerequisiteIds as data only. Confirm no exported function filters,
// blocks, or requires prerequisite completion — recommendation logic (spec 005) reads the field
// directly and decides on its own how to use it.
```

### Scenario 3 — new subject and new language require no schema change (User Story 2, AS-1/AS-2)

```ts
const subjectsWithScience = [
  ...subjects,
  { id: "science", nameKey: "subject.science.name" },
];
const competenciesWithScience = [
  ...competencies,
  {
    id: "science.states-of-matter",
    nameKey: "competency.science.states-of-matter.name",
    descriptionKey: "competency.science.states-of-matter.description",
    subjectId: "science", targetGrade: 1, gradeCount: 3, prerequisiteIds: [],
  },
];
// Expect: validateCompetencyModel(subjectsWithScience, competenciesWithScience).valid === true,
// with zero changes to types.ts/validate.ts. nameKey/descriptionKey resolve to a different
// string per active i18next locale in apps/web — no change here either.
```

### Edge case — circular prerequisites are rejected

```ts
const circular = [
  { id: "a", ...common, prerequisiteIds: ["b"] },
  { id: "b", ...common, prerequisiteIds: ["a"] },
];
// Expect: validateCompetencyModel(subjects, circular).valid === false, with a
// "prerequisite-cycle" error naming ["a", "b"].
```

### Edge case — a 1-grade competency is valid, zero prerequisites needs no placeholder

```ts
const minimal = { id: "x", ...common, gradeCount: 1, prerequisiteIds: [] };
// Expect: validateCompetencyModel(subjects, [minimal]).valid === true.
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/core/competency-model/tests/`, with
95%+ line/branch coverage on `src/validate.ts` and `src/index.ts` (ADR-0004 hard gate).
