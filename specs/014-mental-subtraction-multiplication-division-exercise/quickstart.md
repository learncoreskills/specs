# Quickstart: Mental Subtraction, Multiplication & Division Exercises

Validates all three packages end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- `packages/core/plugin-engine` (spec 004) already implemented — all three packages depend on it.

## Setup

```bash
cd app
npm install
```

## Run each package's tests

```bash
npm test --workspace packages/exercises/mental-subtraction
npm run coverage --workspace packages/exercises/mental-subtraction   # must be >= 95% lines/branches (ADR-0004)

npm test --workspace packages/exercises/mental-multiplication
npm run coverage --workspace packages/exercises/mental-multiplication   # must be >= 95% lines/branches (ADR-0004)

npm test --workspace packages/exercises/mental-division
npm run coverage --workspace packages/exercises/mental-division         # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — a 10-question subtraction session at a fixed grade, immediate feedback (User Story 1, AS-1/AS-2/AS-3)

```ts
import { createSession, mentalSubtractionPlugin, createMasterySignal } from "@learncoreskills/mental-subtraction";

const session = createSession(1, 123);
// Expect: session.grade === 1, session.questions.length === 10

for (const question of session.questions) {
  const { correct } = mentalSubtractionPlugin.validateAnswer(question, question.correctDifference);
  const signal = createMasterySignal(question, correct, 1500, Date.now());
  // Expect: correct === true when answering with question.correctDifference (AS-1);
  // validateAnswer(question, question.correctDifference + 1).correct === false, and the correct
  // answer is available to reveal (AS-2).
  // Expect: signal.competencyId === "math.subtraction.mental" — available to the mastery engine as
  // soon as each question is answered (AS-3).
}
```

### Scenario 2 — a 10-question multiplication session at a fixed grade, immediate feedback (User Story 2, AS-1/AS-2/AS-3)

```ts
import { createSession, mentalMultiplicationPlugin, createMasterySignal } from "@learncoreskills/mental-multiplication";

const session = createSession(1, 123);
// Expect: session.grade === 1, session.questions.length === 10

for (const question of session.questions) {
  const { correct } = mentalMultiplicationPlugin.validateAnswer(question, question.correctProduct);
  const signal = createMasterySignal(question, correct, 1500, Date.now());
  // Expect: correct === true when answering with question.correctProduct (AS-1);
  // validateAnswer(question, question.correctProduct + 1).correct === false, and the correct
  // answer (question.correctProduct) is available to reveal (AS-2).
  // Expect: signal.questionId === question.id, signal.competencyId === "math.multiplication.mental"
  // — available to the mastery engine as soon as each question is answered (AS-3).
}
```

### Scenario 3 — a 10-question division session at a fixed grade, immediate feedback (User Story 3, AS-1/AS-2/AS-3)

```ts
import { createSession, mentalDivisionPlugin, createMasterySignal } from "@learncoreskills/mental-division";

const session = createSession(1, 123);
// Expect: session.grade === 1, session.questions.length === 10, every question.divisor !== 0

for (const question of session.questions) {
  const { correct } = mentalDivisionPlugin.validateAnswer(question, question.correctQuotient);
  const signal = createMasterySignal(question, correct, 1500, Date.now());
  // Expect: correct === true when answering with question.correctQuotient (AS-1);
  // validateAnswer(question, question.correctQuotient + 1).correct === false, and the correct
  // answer is available to reveal (AS-2).
  // Expect: signal.competencyId === "math.division.mental" — available to the mastery engine as
  // soon as each question is answered (AS-3).
}
```

### Scenario 4 — grade definitions match FR-001b for multiplication and division together (User Story 4, AS-1/AS-2)

```ts
import { generateMultiplicationQuestion } from "@learncoreskills/mental-multiplication";
import { generateDivisionQuestion } from "@learncoreskills/mental-division";

const mult3 = generateMultiplicationQuestion(3, 7);
// Expect: mult3.factorA <= 10 && mult3.factorB <= 10 (0-10 times-table range)

const div3 = generateDivisionQuestion(3, 7);
// Expect: div3.divisor >= 1 && div3.divisor <= 10, div3.correctQuotient <= 10,
//         div3.dividend === div3.divisor * div3.correctQuotient (exact, no remainder)
```

### Edge case — subtraction never generates a negative difference

```ts
import { generateSubtractionQuestion } from "@learncoreskills/mental-subtraction";

for (let seed = 0; seed < 1000; seed++) {
  for (const grade of [1, 2, 3, 4, 5] as const) {
    const q = generateSubtractionQuestion(grade, seed);
    // Expect: q.correctDifference >= 0 for every (grade, seed) tried — constructed this way
    // (reusing addition's proven-non-negative operandA), not filtered.
    // Expect: q.minuend === q.subtrahend + q.correctDifference.
  }
}
```

### Edge case — division never generates a divisor of 0

```ts
for (let seed = 0; seed < 1000; seed++) {
  for (const grade of [1, 2, 3, 4, 5] as const) {
    const q = generateDivisionQuestion(grade, seed);
    // Expect: q.divisor !== 0 for every (grade, seed) tried — constructed this way, not filtered.
    // Expect: q.dividend % q.divisor === 0 (exact quotient, no remainder).
  }
}
```

### Edge case — grade 5 allows three-digit multiplication/division results without overflowing the defined range

```ts
for (let seed = 0; seed < 1000; seed++) {
  const mult5 = generateMultiplicationQuestion(5, seed);
  // Expect: mult5.factorA is two-digit (11-20); mult5.factorB is single-digit (0-9);
  //         mult5.correctProduct <= 180 (e.g. 18×9=162)

  const div5 = generateDivisionQuestion(5, seed);
  // Expect: div5.divisor is single-digit (1-9); div5.correctQuotient is two-digit (11-20);
  //         div5.dividend <= 180
}
```

### Edge case — abandoned session still produces usable signals (all three operations)

```ts
const session = createSession(3, 42); // from any of the three packages
const firstThree = session.questions.slice(0, 3);
// Expect: createMasterySignal can be called for each of these 3 answered questions with no
// dependency on the remaining 7 ever being answered — no "session complete" state is required
// anywhere in any of the three packages.
```

### Edge case — determinism (all three operations)

```ts
const a = generateSubtractionQuestion(4, 99);
const b = generateSubtractionQuestion(4, 99);
// Expect: deepEqual(a, b)

const c = generateMultiplicationQuestion(4, 99);
const d = generateMultiplicationQuestion(4, 99);
// Expect: deepEqual(c, d)

const e = generateDivisionQuestion(4, 99);
const f = generateDivisionQuestion(4, 99);
// Expect: deepEqual(e, f)
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/exercises/mental-subtraction/tests/`,
`packages/exercises/mental-multiplication/tests/`, and `packages/exercises/mental-division/tests/`,
with 95%+ line/branch coverage on each package's `src/rng.ts`, `src/generate.ts`, and
`src/plugin.ts` (ADR-0004 hard gate).
