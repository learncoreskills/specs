# Quickstart: Daily Practice

Validates the package end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- `packages/core/mastery-engine` (spec 003) already implemented — this package depends on it.

## Setup

```bash
cd app
npm install
```

## Run the package's tests

```bash
npm test --workspace packages/core/daily-practice
npm run coverage --workspace packages/core/daily-practice   # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — mastered current grade sends the swing blocks forward (User Story 1, AS-1)

```ts
import { generateDailySession } from "@learncoreskills/daily-practice";

// Natural derivation always skips PAST a mastered grade (it picks the lowest grade that ISN'T
// mastered), so "current grade is mastered" only occurs naturally at the Grade 5 ceiling (see the
// ceiling edge case below) — everywhere else it requires a forced override (User Story 3) to
// pin the current grade onto one that happens to be mastered, e.g. because a parent is
// deliberately revisiting it. Grade 1 is left "not-started" here; it's irrelevant since forcedGrade
// bypasses derivation entirely.
const mastery = makeMastery({ mastered: [2], notStarted: [1, 3, 4, 5] });
const session = generateDailySession("math.addition.mental", mastery, { forcedGrade: 2 });

// Expect: 5 blocks, 3 at grade 2 (forced current grade), 2 at grade 3 (next)
const byGrade = countBy(session.blocks, (b) => b.grade);
// byGrade === { 2: 3, 3: 2 }
```

### Scenario 2 — not-yet-mastered current grade sends the swing blocks back (User Story 1, AS-2)

```ts
// grade 1 has < 5 attempts ("not-started") -> currentGrade = 1
const mastery = makeMastery({ notStarted: [1, 2, 3, 4, 5] });
const session = generateDailySession("math.addition.mental", mastery);

// Expect: 3 blocks at grade 1 (current); the 2 swing blocks would target grade 0 (invalid) so they
// redirect to grade 1 too -> all 5 blocks at grade 1 (floor case, Decision 4)
const byGrade = countBy(session.blocks, (b) => b.grade);
// byGrade === { 1: 5 }
```

### Scenario 3 — fixed shape: exactly 5 blocks, 50 questions (User Story 1, AS-3 / SC-001)

```ts
const session = generateDailySession("math.addition.mental", anyMastery);
// Expect: session.blocks.length === 5
// Expect: session.blocks.reduce((n, b) => n + b.questionCount, 0) === 50
// Expect: session.blocks.every((b) => b.competencyId === "math.addition.mental")
```

### Scenario 4 — attempted-but-not-mastered current grade reviews AND stretches (User Story 2, AS-2)

```ts
// grade 2 has 10 attempts, 6 correct (60%, attempted but not mastered); grade 1 mastered
const mastery = makeMastery({ mastered: [1], attempted: [{ grade: 2, percentage: 60 }] });
const session = generateDailySession("math.addition.mental", mastery);

// Expect: 3 blocks at grade 2 (current), 1 at grade 3 (next), 1 at grade 1 (previous, review)
const byGrade = countBy(session.blocks, (b) => b.grade);
// byGrade === { 1: 1, 2: 3, 3: 1 }
```

### Scenario 5 — parent-supplied grade override wins over derivation (User Story 3, AS-1/AS-2)

```ts
// Mastery would derive currentGrade = 1 (no attempts yet), but the parent forces Grade 3.
const mastery = makeMastery({ notStarted: [1, 2, 3, 4, 5] });
const session = generateDailySession("math.addition.mental", mastery, { forcedGrade: 3 });

// Expect: 3 blocks at grade 3 (forced current grade), not grade 1. Grade 3 is "not-started" too
// (no mastery signal for it either), so the swing rule (Decision 3) still applies around it:
// both swing blocks go to the previous grade (grade 2).
const byGrade = countBy(session.blocks, (b) => b.grade);
// byGrade === { 2: 2, 3: 3 }
```

### Edge case — Grade 5 ceiling, mastered: swing blocks fall back to review, not off the top

```ts
// Every grade mastered -> derivation falls back to the last grade (5), which is itself mastered;
// no grade 6 exists for the swing blocks to progress to.
const mastery = makeMastery({ mastered: [1, 2, 3, 4, 5] });
const session = generateDailySession("math.addition.mental", mastery);

// Expect: 3 blocks at grade 5 (current); the 2 swing blocks would target grade 6 (invalid) so they
// redirect to grade 4 (previous) instead -> byGrade === { 4: 2, 5: 3 }
```

### Edge case — zero mastery data at all (first-ever session)

```ts
const mastery = makeMastery({ notStarted: [1, 2, 3, 4, 5] });
const session = generateDailySession("math.addition.mental", mastery);
// Expect: same as Scenario 2 — all 5 blocks at Grade 1, not an empty/failed plan
```

### Edge case — determinism (Constitution VI)

```ts
const a = generateDailySession("math.addition.mental", mastery);
const b = generateDailySession("math.addition.mental", mastery);
// Expect: deepEqual(a, b), run any number of times — same input, same output
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/core/daily-practice/tests/`, with 95%+
line/branch coverage on `src/daily-session.ts` (ADR-0004 hard gate). No `apps/web` changes are
exercised by this quickstart — UI wiring is a later feature.
