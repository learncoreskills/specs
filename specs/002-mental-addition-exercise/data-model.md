# Data Model: Mental Addition Exercise

## AdditionQuestion (extends `Question` from `@learncoreskills/plugin-engine`)

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Inherited from `Question`. Format `mental-addition-<grade>-<seed>`, unique per `(grade, seed)` pair. |
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | The grade this question was generated at (FR-001). |
| `operandA` | `number` | First addend. Non-negative integer, digit-count per grade (see Grade Rules below). |
| `operandB` | `number` | Second addend. Non-negative integer, digit-count per grade. |
| `correctSum` | `number` | `operandA + operandB`, computed once at generation time. |

## AdditionSession

| Field | Type | Notes |
|---|---|---|
| `grade` | `1 \| 2 \| 3 \| 4 \| 5` | Every question in the session is generated at this one grade (FR-003). |
| `questions` | `AdditionQuestion[]` | Exactly 10 entries (FR-003), deterministic given `(grade, seed)` (research.md #3). |

Per-question mastery signals are **not** stored on `AdditionSession` — they are produced one at a
time, as each question is answered, via `createMasterySignal` (see below). This matches the spec's
abandoned-session edge case: an `AdditionSession` with fewer than 10 signals recorded elsewhere is
still fully valid; this package never requires "completion" to exist.

## Grade Rules (FR-001 — enforced by construction in `generate.ts`, never by post hoc filtering)

| Grade | `operandA` | `operandB` | Carrying | Invariant enforced |
|---|---|---|---|---|
| 1 | `0..9` | `0..(9 - operandA)` | None | `operandA + operandB <= 9` always (never exactly 10 — the sum boundary edge case cannot occur by construction) |
| 2 | `1..9` | `max(1, 10 - operandA)..9` | Required | `operandA + operandB >= 10` always |
| 3 | two-digit (`10..99`), constructed so its ones digit `<= 9 - operandB` | one-digit (`0..9`) | None | ones digit of `operandA` + `operandB <= 9` |
| 4 | two-digit (`10..99`) | two-digit (`10..99`) | Required (ones place) | ones digit of `operandA` + ones digit of `operandB >= 10` |
| 5 | three-digit (`100..999`) | two- or three-digit (`10..999`, chosen per-generation) | Required (ones place) | ones digit of `operandA` + ones digit of `operandB >= 10` |

## MasterySignal (imported unchanged from `@learncoreskills/plugin-engine`, spec 004)

`createMasterySignal(question: AdditionQuestion, correct: boolean, timeMs: number, timestamp:
number): MasterySignal` produces:

```ts
{
  competencyId: "math.addition.mental",
  grade: question.grade,
  correct,
  timeMs,
  timestamp,
  questionId: question.id,
}
```

Per FR-009: `timeMs` is captured and present on every signal but is not read by the v1 mastery
formula (`003-mastery-engine`) — this package's only obligation is to make sure the field exists
and is populated with whatever the caller measured.

## Relationships

- `AdditionQuestion` structurally satisfies `Question` from `004-exercise-plugin-engine` (has an
  `id`), so `mentalAdditionPlugin: Plugin<AdditionQuestion, number>` type-checks against that
  package's `Plugin` interface with no changes there (FR-010).
- `AdditionSession.questions[*].grade` is always equal to `AdditionSession.grade` — enforced by
  `createSession` always calling the generator with its own `grade` argument, never a per-question
  override.
- `createMasterySignal`'s output conforms exactly to `004`'s `MasterySignal` type — verified by
  reusing that exported type, not redefining an equivalent shape here (FR-010's "without redefining
  it").
