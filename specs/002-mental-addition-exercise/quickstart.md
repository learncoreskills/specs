# Quickstart: Mental Addition Exercise

Validates the package end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- `packages/core/plugin-engine` (spec 004) already implemented — this package depends on it.

## Setup

```bash
cd app
npm install
```

## Run the package's tests

```bash
npm test --workspace packages/exercises/mental-addition
npm run coverage --workspace packages/exercises/mental-addition   # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — a 10-question session at a fixed grade, immediate feedback (User Story 1, AS-1/AS-2/AS-3)

```ts
import { createSession, mentalAdditionPlugin, createMasterySignal } from "@learncoreskills/mental-addition";

const session = createSession(1, 123);
// Expect: session.grade === 1, session.questions.length === 10

for (const question of session.questions) {
  const { correct } = mentalAdditionPlugin.validateAnswer(question, question.correctSum);
  const signal = createMasterySignal(question, correct, 1500, Date.now());
  // Expect: correct === true when answering with question.correctSum (AS-1);
  // validateAnswer(question, question.correctSum - 1).correct === false, and the correct answer
  // (question.correctSum) is available to reveal (AS-2).
  // Expect: signal.questionId === question.id, signal.grade === 1 — available to the mastery
  // engine as soon as each question is answered, not only at session end (AS-3).
}
```

### Scenario 2 — grade definitions match FR-001 (User Story 2, AS-1/AS-2)

```ts
import { generateAdditionQuestion } from "@learncoreskills/mental-addition";

const grade2 = generateAdditionQuestion(2, 7);
// Expect: grade2.operandA <= 9 && grade2.operandB <= 9 (both single-digit)
//         grade2.operandA + grade2.operandB >= 10 (carrying required, e.g. 7+8)

const grade5 = generateAdditionQuestion(5, 7);
// Expect: grade5.operandA is three-digit (100-999); grade5.operandB is two- or three-digit
//         (10-999); the ones digits sum to >= 10 (carrying required, e.g. 486+257)
```

### Edge case — abandoned session still produces usable signals

```ts
const session = createSession(3, 42);
const firstThree = session.questions.slice(0, 3);
// Expect: createMasterySignal can be called for each of these 3 answered questions with no
// dependency on the remaining 7 ever being answered — no "session complete" state is required
// anywhere in this package.
```

### Edge case — Grade 1 never produces a sum of exactly 10

```ts
for (let seed = 0; seed < 1000; seed++) {
  const q = generateAdditionQuestion(1, seed);
  // Expect: q.correctSum <= 9 for every seed tried — constructed this way, not filtered.
}
```

### Edge case — determinism (FR-005, SC-003)

```ts
const a = generateAdditionQuestion(4, 99);
const b = generateAdditionQuestion(4, 99);
// Expect: deepEqual(a, b)

const session1 = createSession(4, 99);
const session2 = createSession(4, 99);
// Expect: deepEqual(session1, session2)
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/exercises/mental-addition/tests/`, with
95%+ line/branch coverage on `src/rng.ts`, `src/generate.ts`, and `src/plugin.ts` (ADR-0004 hard
gate).
