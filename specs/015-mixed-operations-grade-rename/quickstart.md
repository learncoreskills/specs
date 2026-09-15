# Quickstart: Mixed-Operation Practice Sessions & Grade Rename

Validates the mixed-session composer, the tier→grade rename's mastery-equivalence guarantee, and
the two data migrations, end-to-end against spec.md's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- All packages this feature touches already implemented and unchanged in behavior except for the
  rename: `competency-model` (001), `plugin-engine` (004), `mastery-engine` (003), `daily-practice`
  (005), the four `mental-*` packages (002/014), `child-export` (011).

## Setup

```bash
cd app
npm install
```

## Run every touched package's tests

```bash
npm test --workspace packages/core/competency-model
npm test --workspace packages/core/plugin-engine
npm test --workspace packages/core/mastery-engine
npm test --workspace packages/core/daily-practice
npm test --workspace packages/core/child-export
npm test --workspace packages/exercises/mental-addition
npm test --workspace packages/exercises/mental-subtraction
npm test --workspace packages/exercises/mental-multiplication
npm test --workspace packages/exercises/mental-division
npm test --workspace apps/web
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — mixed session totals exactly 10 questions across checked operations, interleaved (User Story 1, AS-1/AS-2)

```ts
import { composeMixedSession } from "../apps/web/src/mixedSession.js";

const session = composeMixedSession(
  [
    { exerciseKey: "addition", grade: 2 },
    { exerciseKey: "subtraction", grade: 1 },
  ],
  seed: 42,
);
// Expect: session.questions.length === 10
// Expect: session.questions includes at least one question from each selection
// Expect: the sequence of which-operation-per-question is NOT a rigid A,B,A,B,... block pattern
//         (i.e. not grouped) for at least some seeds — assert this statistically/structurally,
//         not for every single seed, since a shuffle can occasionally produce a blocky order.
```

### Scenario 2 — a single checked operation behaves exactly like today's single-operation session (User Story 2, AS-1, SC-002)

```ts
import { createSession } from "@learncoreskills/mental-multiplication";
import { composeMixedSession } from "../apps/web/src/mixedSession.js";

const direct = createSession(3, 42);
const mixed = composeMixedSession([{ exerciseKey: "multiplication", grade: 3 }], 42);
// Expect: mixed.questions.map(q => q.raw) deep-equals direct.questions, in the same order —
// checking exactly one operation MUST be indistinguishable from today's flow.
```

### Scenario 3 — zero operations checked cannot start a session (User Story 2, AS-2)

```ts
// GradePicker component test: render with no checkboxes checked, assert the "Start session"
// control is disabled (or otherwise cannot invoke onStart) — no PracticeSessionSelection[] is
// ever passed to composeMixedSession with length 0. composeMixedSession itself also throws if
// called directly with an empty array (contracts/mixed-session-composer.api.md), as a safety net.
```

### Scenario 4 — mastery percentages are unchanged by the rename (User Story 3, AS-2, SC-003)

```ts
import { computeGradeMastery, computeCompetencyMastery } from "@learncoreskills/mastery-engine";

// Build a signal log using the OLD field name (simulating pre-migration stored data)...
const legacySignals = [
  { competencyId: "math.addition.mental", tier: 1, correct: true, timeMs: 1000, timestamp: 1, questionId: "q1" },
  // ...at least 5, to cross MIN_ATTEMPTS_FOR_PERCENTAGE
];
// ...migrate it (see Scenario 5)...
const migrated = legacySignals.map(migrateStoredSignal);
// ...and confirm the computed percentage is identical to what the same accuracy pattern produced
// under the old field name before this change (cross-check against a snapshot taken pre-change,
// or equivalently: compute it once with `grade` directly authored and confirm the two computations
// agree bit-for-bit).
const mastery = computeGradeMastery(migrated, "math.addition.mental", 1);
// Expect: mastery.percentage matches the pre-rename computeTierMastery result for the same
// correct/incorrect pattern.
```

### Scenario 5 — live localStorage migration is automatic and idempotent (Edge Cases, FR-011/FR-012)

```ts
import { readMasterySignals, appendMasterySignal } from "../apps/web/src/storage/masterySignals.js";

// Seed localStorage directly with an old-shape (`tier`) record, bypassing appendMasterySignal:
window.localStorage.setItem(
  "learncoreskills.child.alex.mastery-signals",
  JSON.stringify([{ competencyId: "math.addition.mental", tier: 1, correct: true, timeMs: 1000, timestamp: 1, questionId: "q1" }]),
);

const first = readMasterySignals("alex");
// Expect: first[0].grade === 1, and first[0] has no `tier` property.

const second = readMasterySignals("alex");
// Expect: deepEqual(first, second) — idempotent, no further change on repeated reads.
```

### Scenario 6 — child-export file migrates v1/v2 → v3, preserving every signal (User Story 3, AS-2)

```ts
import { parseChildExport } from "@learncoreskills/child-export";
import v1Fixture from "../packages/core/child-export/tests/fixtures/v1.json" with { type: "json" };
import v2Fixture from "../packages/core/child-export/tests/fixtures/v2.json" with { type: "json" };

const fromV1 = parseChildExport(v1Fixture);
const fromV2 = parseChildExport(v2Fixture);
// Expect: both ok === true; every masterySignals[i] has `.grade` (not `.tier`), with the same
// numeric value the fixture's `tier` field had, same length/order as the fixture.
```

### Scenario 7 — `Competency.targetGrade` and practice `Grade` never appear as the same unlabeled field (User Story 3, AS-3, SC-005)

```ts
import { mentalAdditionCompetency } from "../apps/web/src/curriculum.js";

// Expect: mentalAdditionCompetency has a `targetGrade` property (not `level`).
// Expect: no `GradeMastery`/session-selection object anywhere shares a field literally named
// `targetGrade` — grep-level check, not just a type check, since this is a naming-hygiene
// guarantee as much as a type one.
```

## Expected outcome

All scenarios above pass as Vitest unit/component tests across the touched packages and `apps/web`,
maintaining each package's existing 95%+ line/branch coverage gate (ADR-0004). No pre-existing test
asserting mastery *values* (as opposed to field names) changes its expected numbers — only field
names and UI copy change; SC-003 is violated if any expected mastery percentage in an existing test
has to change to keep passing.
