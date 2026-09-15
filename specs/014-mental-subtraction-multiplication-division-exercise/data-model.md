# Data Model: Mental Subtraction, Multiplication & Division Exercises

## SubtractionQuestion (extends `Question` from `@learncoreskills/plugin-engine`)

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Inherited from `Question`. Format `mental-subtraction-<grade>-<seed>`, unique per `(grade, seed)` pair. |
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | The grade this question was generated at (FR-001a). |
| `minuend` | `number` | `subtrahend + correctDifference`, computed once at generation time. |
| `subtrahend` | `number` | Non-negative integer, digit-count per grade — identical range to `002-mental-addition-exercise`'s `operandB` (see Grade Rules below). |
| `correctDifference` | `number` | `minuend - subtrahend`, always a non-negative integer — identical range to `002`'s `operandA`. |

## SubtractionSession

| Field | Type | Notes |
|---|---|---|
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | Every question in the session is generated at this one grade (FR-004). |
| `questions` | `SubtractionQuestion[]` | Exactly 10 entries (FR-004), deterministic given `(grade, seed)`. |

## MultiplicationQuestion (extends `Question` from `@learncoreskills/plugin-engine`)

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Inherited from `Question`. Format `mental-multiplication-<grade>-<seed>`, unique per `(grade, seed)` pair. |
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | The grade this question was generated at (FR-001b). |
| `factorA` | `number` | First factor. Non-negative integer, range per grade (see Grade Rules below). |
| `factorB` | `number` | Second factor. Non-negative integer, range per grade. |
| `correctProduct` | `number` | `factorA * factorB`, computed once at generation time. |

## MultiplicationSession

| Field | Type | Notes |
|---|---|---|
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | Every question in the session is generated at this one grade (FR-004). |
| `questions` | `MultiplicationQuestion[]` | Exactly 10 entries (FR-004), deterministic given `(grade, seed)` (research.md #5, mirroring 002's #3). |

## DivisionQuestion (extends `Question` from `@learncoreskills/plugin-engine`)

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Inherited from `Question`. Format `mental-division-<grade>-<seed>`, unique per `(grade, seed)` pair. |
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | The grade this question was generated at (FR-001b). |
| `dividend` | `number` | `divisor * correctQuotient`, computed once at generation time. Always exactly divisible by `divisor` (FR-003). |
| `divisor` | `number` | Positive integer, never 0 (FR-003), range per grade (see Grade Rules below). |
| `correctQuotient` | `number` | `dividend / divisor`, always an exact non-negative integer. |

## DivisionSession

| Field | Type | Notes |
|---|---|---|
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | Every question in the session is generated at this one grade (FR-004). |
| `questions` | `DivisionQuestion[]` | Exactly 10 entries (FR-004), deterministic given `(grade, seed)`. |

Per-question mastery signals are **not** stored on any of the three session types — they are
produced one at a time, as each question is answered, via each package's own
`createMasterySignal`. This matches the spec's abandoned-session edge case, identical to 002's
precedent: a session with fewer than 10 signals recorded elsewhere is still fully valid; none of
the three packages ever require "completion" to exist.

## Grade Rules (FR-001a/FR-001b — enforced by construction in each package's `generate.ts`, never by post hoc filtering)

### Subtraction (reuses `002-mental-addition-exercise`'s Grade 1–5 operand construction unchanged, relabeled per research.md #6: `operandA → correctDifference`, `operandB → subtrahend`, `correctSum → minuend`)

| Grade | `subtrahend` construction (= addition's `operandB`) | `correctDifference` construction (= addition's `operandA`) | `minuend` | Invariant enforced |
|---|---|---|---|---|
| 1 | `0..(9 - correctDifference)` | `0..9` | `subtrahend + correctDifference` (`<= 9`) | No borrowing — `minuend <= 9` always, same construction as addition's Grade 1 sum-boundary guarantee |
| 2 | `max(1, 10 - correctDifference)..9` | `1..9` | `subtrahend + correctDifference` (`>= 10`) | Borrowing required — `minuend >= 10` always |
| 3 | `0..9` (one-digit) | two-digit (`10..99`), ones digit `<= 9 - subtrahend`, tens digit `1..9` | `subtrahend + correctDifference` (two-digit, no carry into tens) | No borrowing |
| 4 | two-digit (`10..99`), ones digit forces total ones-sum `>= 10` | two-digit (`10..99`), ones digit forces total ones-sum `>= 10` | `subtrahend + correctDifference` | Borrowing required (ones place) |
| 5 | two- or three-digit (`10..999`), ones digit forces total ones-sum `>= 10` | three-digit (`100..999`), ones digit forces total ones-sum `>= 10` | `subtrahend + correctDifference` | Borrowing required (ones place) |

`correctDifference` is always `>= 0` by construction (it is exactly addition's `operandA`, which is
always non-negative) — there is no separate non-negativity check to add.

### Multiplication

| Grade | `factorA` range | `factorB` range | Result range | Invariant enforced |
|---|---|---|---|---|
| 1 | `0..2` | `0..2` | `0..4` | Both factors drawn from `0..2` |
| 2 | `0..5` | `0..5` | `0..25` | Both factors drawn from `0..5` |
| 3 | `0..10` | `0..10` | `0..100` | Both factors drawn from `0..10` (core times tables) |
| 4 | `0..12` | `0..12` | `0..144` | Both factors drawn from `0..12` (extended times tables) |
| 5 | `11..20` | `0..9` | `0..180` | `factorA` always two-digit (11–20); `factorB` always single-digit (0–9); result MAY be up to three digits (research.md #4 / spec Clarifications) |

### Division (same fact families as the matching multiplication grade, per FR-001b/FR-003; `divisor` never 0, per research.md #3)

| Grade | `divisor` range | `correctQuotient` range | `dividend` range | Invariant enforced |
|---|---|---|---|---|
| 1 | `1..2` | `0..2` | `0..4` | `divisor` excludes 0; `dividend = divisor * correctQuotient` exactly |
| 2 | `1..5` | `0..5` | `0..25` | Same pattern |
| 3 | `1..10` | `0..10` | `0..100` | Same pattern |
| 4 | `1..12` | `0..12` | `0..144` | Same pattern |
| 5 | `1..9` | `11..20` | `0..180` | `divisor` always single-digit (1–9, matching multiplication's single-digit factor); `correctQuotient` always the two-digit factor (11–20) — asymmetric roles pinned per research.md #4 |

## MasterySignal (imported unchanged from `@learncoreskills/plugin-engine`, spec 004)

`createMasterySignal(question, correct: boolean, timeMs: number, timestamp: number): MasterySignal`
in each package produces:

```ts
// mental-subtraction
{
  competencyId: "math.subtraction.mental",
  grade: question.grade,
  correct,
  timeMs,
  timestamp,
  questionId: question.id,
}

// mental-multiplication
{
  competencyId: "math.multiplication.mental",
  grade: question.grade,
  correct,
  timeMs,
  timestamp,
  questionId: question.id,
}

// mental-division
{
  competencyId: "math.division.mental",
  grade: question.grade,
  correct,
  timeMs,
  timestamp,
  questionId: question.id,
}
```

Per FR-010: `timeMs` is captured and present on every signal but is not read by the v1 mastery
formula (`003-mastery-engine`) — each package's only obligation is to make sure the field exists
and is populated with whatever the caller measured.

## Relationships

- `SubtractionQuestion`, `MultiplicationQuestion`, and `DivisionQuestion` each structurally satisfy
  `Question` from `004-exercise-plugin-engine` (all have an `id`), so `mentalSubtractionPlugin:
  Plugin<SubtractionQuestion, number>`, `mentalMultiplicationPlugin:
  Plugin<MultiplicationQuestion, number>`, and `mentalDivisionPlugin: Plugin<DivisionQuestion,
  number>` type-check against that package's `Plugin` interface with no changes there (FR-011).
- `SubtractionSession.questions[*].grade` / `MultiplicationSession.questions[*].grade` /
  `DivisionSession.questions[*].grade` are always equal to their session's own `grade` — enforced by
  each `createSession` always calling its generator with its own `grade` argument, never a
  per-question override (mirrors 002's precedent).
- `math.division.mental` declares `math.multiplication.mental` as a soft prerequisite, and
  `math.subtraction.mental` declares `math.addition.mental` as a soft prerequisite (FR-012), in the
  competency model (`001-competency-model`) — this is curriculum content, not something any of the
  three TypeScript packages enforces at runtime; none of them import or call each other, or
  `mental-addition` (research.md #6).
- Each package's `createMasterySignal` output conforms exactly to `004`'s `MasterySignal` type —
  verified by reusing that exported type, not redefining an equivalent shape (FR-011's "without
  redefining it").
