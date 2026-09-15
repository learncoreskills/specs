# Phase 1 Data Model: Baseline (Pre-School) Tracked Mastery Tier

## Widened types (existing entities, no new fields beyond the union widening)

### `Competency.targetGrade` (`packages/core/competency-model/src/types.ts`)

```ts
targetGrade: "P" | 1 | 2 | 3 | 4 | 5;
```

Was `1 | 2 | 3 | 4 | 5`. `"P"` reuses the label already public in
`skillsFrameworkTierLabels.P` ("Pre-school baseline", `apps/web/src/skillsFrameworkSkills.ts`).
`gradeCount` is unaffected — it remains "number of internal difficulty levels this competency
exposes" (research.md #1), which is `1` for every new baseline competency.

### `ChildProfile.currentGrade` (`packages/core/profiles/src/types.ts`)

```ts
currentGrade?: "P" | 1 | 2 | 3 | 4 | 5 | null;
```

Same widening, threaded through `useChildGrade`'s `currentGrade`/`setGrade`, `GradeSelector`'s
props, and `computeMathematicsAreaProgress`'s `currentGrade` parameter
(`apps/web/src/radar/mathematicsRadar.ts`). No other field or function signature in any of these
changes.

### `NormalizedQuestion` (`apps/web/src/exercises.ts`)

```ts
export type QuestionPresentation =
  | { kind: "equation"; equation: string }
  | { kind: "choice"; prompt: string; options: QuestionOption[] };

export interface QuestionOption {
  /** Stable within one question; this is what gets submitted as the answer for a "choice" question. */
  id: string;
  label: string;
}

export interface NormalizedQuestion {
  raw: unknown;
  id: string;
  grade: Grade;
  presentation: QuestionPresentation;
  /** Numeric for "equation" presentations, the correct option's `id` for "choice" presentations. */
  correctAnswer: number | string;
}
```

`equation` (the pre-existing field) is removed in favor of `presentation`; every existing call site
that read `question.equation` reads `question.presentation` (narrowed to `kind: "equation"`)
instead — the four existing exercises are unaffected in behavior, only in this one field's shape.

## New entities

### Baseline Competency (ten records in `apps/web/src/curriculum.ts`)

Same `Competency` shape every existing competency uses — no new fields. All ten:

| id | subjectId | targetGrade | gradeCount | prerequisiteIds |
|---|---|---|---|---|
| `math.number-sense.baseline-counting` | mathematics | `"P"` | 1 | `[]` |
| `math.number-sense.baseline-subitizing` | mathematics | `"P"` | 1 | `[]` |
| `math.number-sense.baseline-digits` | mathematics | `"P"` | 1 | `[]` |
| `math.comparing-ordering.baseline-groups` | mathematics | `"P"` | 1 | `[]` |
| `math.addition.baseline-concrete` | mathematics | `"P"` | 1 | `[]` |
| `math.measurement.baseline-comparison` | mathematics | `"P"` | 1 | `[]` |
| `math.time.baseline-day-order` | mathematics | `"P"` | 1 | `[]` |
| `math.time.baseline-days-of-week` | mathematics | `"P"` | 1 | `[]` |
| `math.geometry.baseline-shapes` | mathematics | `"P"` | 1 | `[]` |
| `math.geometry.baseline-position` | mathematics | `"P"` | 1 | `[]` |

Two existing Grade 1 competencies gain a soft prerequisite (research.md's prerequisite decision):

- `mentalAdditionCompetency.prerequisiteIds`: `[]` → `["math.addition.baseline-concrete"]`
- `mentalSubtractionCompetency.prerequisiteIds`: `["math.addition.mental"]` →
  `["math.addition.mental", "math.addition.baseline-concrete"]`

### Baseline Exercise Module (six `Plugin<TQuestion, TAnswer>` implementations, one per new package)

| Plugin id (`packages/exercises/<name>`) | `competencyIds` | Answer shape |
|---|---|---|
| `baseline-counting-quantities` | `math.number-sense.baseline-counting`, `math.number-sense.baseline-subitizing`, `math.number-sense.baseline-digits`, `math.comparing-ordering.baseline-groups` | `number` for counting/subitizing questions, `string` (chosen option id) for digit-recognition and group-comparison questions |
| `baseline-concrete-addition-subtraction` | `math.addition.baseline-concrete` | `number` |
| `baseline-direct-comparison` | `math.measurement.baseline-comparison` | `string` (chosen option id) |
| `baseline-calendar-time-basics` | `math.time.baseline-day-order`, `math.time.baseline-days-of-week` | `string` (chosen option id) |
| `baseline-shape-recognition` | `math.geometry.baseline-shapes` | `string` (chosen option id) |
| `baseline-positional-language` | `math.geometry.baseline-position` | `string` (chosen option id) |

Each plugin's `TQuestion` carries whatever fields its own `generate.ts` needs (mirrors
`AdditionQuestion`'s `operandA`/`operandB`/`correctSum`), plus enough to build the
`NormalizedQuestion.presentation` the corresponding `ExerciseDefinition.createSession` in
`apps/web/src/exercises.ts` produces (research.md #3): an emoji/glyph set and, for `choice`
questions, the option list and correct option id. `generateQuestion(grade, seed)` for every one of
these six plugins only ever receives `grade === 1` (their `gradeCount` is 1) and must still validate
that input the same way `isValidGrade` does elsewhere, rejecting anything else.

### Mastery Record (baseline)

No new type — `MasterySignal`, `GradeMastery`, `CompetencyMastery` are reused exactly as they exist
today. A baseline competency's `CompetencyMastery.grades` array has exactly one `GradeMastery`
entry (`grade: 1`), and `.percentage` is that single entry's percentage (or `0` while
`"not-started"`, per `computeCompetencyMastery`'s existing averaging).

## State/derivation flow (no new state machine — reuses existing flow end to end)

```
child answers → PracticeSession.handleSubmit
  → plugin.validateAnswer(question.raw, answer)   // answer: number | string, per presentation.kind
  → appendMasterySignal(childId, exercise.createMasterySignal(...))   // unchanged
  → readMasterySignals(childId) → computeCompetencyMastery(signals, competency)   // unchanged
  → useMastery() → { AdvancementReport, MathematicsRadar, WholeChildRadar, SkillMasteryTable }
```

The only new branch is inside `PracticeSession`'s render/submit path, on `presentation.kind`
(`"equation"` → existing numeric input; `"choice"` → tap one of `presentation.options`, submit its
`id`). Every step after `validateAnswer` is identical regardless of which kind produced the answer.
