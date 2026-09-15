# Phase 1 Data Model: Place Value Mastery Tracking (Grades 1-5)

## No widened types — every entity reuses existing shapes as-is

Zero type changes anywhere in `packages/core/*` or `apps/web/src/exercises.ts`. Every new
competency uses `targetGrade: 1 | 3 | 4 | 5` (already valid) and `gradeCount: 5` (already valid),
and every new question fits the existing `"equation" | "choice"` presentation union.

## New entities

### Place-Value Competency (four records in `apps/web/src/curriculum.ts`)

| id | subjectId | targetGrade | gradeCount | prerequisiteIds |
|---|---|---|---|---|
| `math.place-value.understanding` | mathematics | `1` | `5` | `[]` |
| `math.place-value.powers-of-ten` | mathematics | `3` | `5` | `[]` |
| `math.place-value.rounding` | mathematics | `4` | `5` | `[]` |
| `math.place-value.multiply-divide-ten` | mathematics | `5` | `5` | `[]` |

### Place-Value Exercise Module (four `Plugin<TQuestion, TAnswer>` implementations, one per new package)

| Plugin id (`packages/exercises/<name>`) | `competencyIds` | Answer shape | Internal level (`grade` 1..5) ramps by |
|---|---|---|---|
| `place-value-understanding` | `math.place-value.understanding` | `string` (chosen option id) | Place-value scope: L1 tens/units in a 2-digit number, L2 hundreds/tens/units + per-digit value in a 3-digit number, L3 thousands in a 4-digit number, L4 millions in up to a 7-digit number, L5 decimal place value (tenths/hundredths/thousandths). Two question kinds mixed at every level: `"digit-value"` ("what is the value of the digit 5 in 4,528?", options are candidate values) and `"compose"` ("which number has 3 thousands, 4 hundreds, 7 tens, 2 units?", options are candidate numbers). |
| `place-value-powers-of-ten` | `math.place-value.powers-of-ten` | `number` | Power of ten and number size: L1 +/-1 to numbers <100, L2 +/-10 to numbers <1,000, L3 +/-100 to numbers <10,000, L4 +/-1,000 to numbers <100,000, L5 mixed power (1/10/100/1,000, randomly chosen) to numbers <1,000,000. |
| `place-value-rounding` | `math.place-value.rounding` | `string` (chosen option id) | Rounding target and precision: L1 round to nearest 10 (numbers <1,000), L2 round to nearest 100 (numbers <10,000), L3 round to nearest 1,000 (numbers <100,000), L4 round a decimal to 1 decimal place, L5 round a decimal to 2 decimal places. Every question uses a fixed round-half-up tie-break for exact-halfway values. |
| `place-value-multiply-divide-ten` | `math.place-value.multiply-divide-ten` | `number` | Operation and power of ten: L1 multiply by 10, L2 multiply by 100, L3 multiply by 1,000, L4 divide by 10 or 100 (evenly, no remainder), L5 divide by 1,000 or multiply/divide a decimal by 10/100 (mixed). |

Each plugin's `TQuestion` carries whatever fields its own `generate.ts` needs, plus enough to
build the corresponding `NormalizedQuestion.presentation` in `apps/web/src/exercises.ts`: an
option list + correct option id for `"choice"` questions (`place-value-understanding`,
`place-value-rounding`), or a prompt/expression string + numeric answer for `"equation"`
questions (`place-value-powers-of-ten`, `place-value-multiply-divide-ten`).
`generateQuestion(grade, seed)` for each plugin validates `grade` against `1..5` via the existing
`isValidGrade` pattern, same as every existing plugin.

### Mastery Record (place value)

No new type — `MasterySignal`, `GradeMastery`, `CompetencyMastery` are reused exactly as they
exist today. Each new competency's mastery is computed by `computeCompetencyMastery` averaging
`computeGradeMastery` across `1..5`, and its practiced level auto-adapts via `deriveTopicGrade`,
identically to every existing Grade 1-5 competency.

## State/derivation flow (no new state machine — reuses existing flow end to end)

```
child checks a topic in GradePicker → handleStart()
  → deriveTopicGrade(signals, competency, schoolGradeFloor)   // unchanged, already generic
  → plugin.generateQuestion(level, seed) → PracticeSession
  → plugin.validateAnswer(question.raw, answer)   // answer: number | string, per presentation.kind
  → appendMasterySignal(childId, exercise.createMasterySignal(...))   // unchanged
  → readMasterySignals(childId) → computeCompetencyMastery(signals, competency)   // unchanged
  → useMastery() → { AdvancementReport, MathematicsRadar, WholeChildRadar, SkillMasteryTable }
```

No new branch anywhere in this flow — every step is already generic over `Competency`/`Plugin`/
`NormalizedQuestion`, which is why this feature requires zero changes outside `curriculum.ts`,
`exercises.ts`'s exercise-definition list, `registry.ts`'s plugin list, and the four new
`packages/exercises/*` members themselves.
