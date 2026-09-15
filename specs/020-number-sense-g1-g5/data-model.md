# Phase 1 Data Model: Number Sense Mastery Tracking (Grades 1-5)

## No widened types — every entity reuses existing shapes as-is

Unlike spec 017 (which widened `Competency.targetGrade`/`ChildProfile.currentGrade` to admit
`"P"` and added a `presentation` field to `NormalizedQuestion`), this feature needs **zero** type
changes anywhere in `packages/core/*` or `apps/web/src/exercises.ts`. Every new competency uses
`targetGrade: 1 | 4 | 5` (already valid) and `gradeCount: 4 | 5` (already valid, `>= 1`), and every
new question fits the existing `"equation" | "choice"` presentation union (research.md #3).

## New entities

### Number-Sense Competency (eight records in `apps/web/src/curriculum.ts`)

Same `Competency` shape every existing competency uses — no new fields.

| id | subjectId | targetGrade | gradeCount | prerequisiteIds |
|---|---|---|---|---|
| `math.number-sense.counting-range` | mathematics | `1` | `4` | `[]` |
| `math.number-sense.skip-counting` | mathematics | `1` | `5` | `[]` |
| `math.number-sense.odd-even` | mathematics | `1` | `5` | `[]` |
| `math.number-sense.ordinals` | mathematics | `1` | `5` | `[]` |
| `math.number-sense.negative-numbers` | mathematics | `4` | `5` | `[]` |
| `math.number-sense.primes-factors` | mathematics | `5` | `5` | `[]` |
| `math.number-sense.squares` | mathematics | `5` | `5` | `[]` |
| `math.number-sense.roman-numerals` | mathematics | `5` | `5` | `[]` |

### Number-Sense Exercise Module (eight `Plugin<TQuestion, TAnswer>` implementations, one per new package)

| Plugin id (`packages/exercises/<name>`) | `competencyIds` | Answer shape | Internal level (`grade` 1..gradeCount) ramps by |
|---|---|---|---|
| `number-sense-counting-range` | `math.number-sense.counting-range` | `number` | Number range: L1 ≤100, L2 ≤1,000, L3 ≤10,000, L4 ≤1,000,000. Question types mixed per level: next/previous number, and which-of-two-numbers-is-larger. |
| `number-sense-skip-counting` | `math.number-sense.skip-counting` | `number` | Step size and range: L1 count-by-2 within 20, L2 count-by-2 within 50, L3 count-by-5 within 100, L4 count-by-10 within 200, L5 mixed step within 500. |
| `number-sense-odd-even` | `math.number-sense.odd-even` | `string` (chosen option id: `"odd"` \| `"even"`) | Number size: L1 ≤20, L2 ≤100, L3 ≤1,000, L4 ≤10,000, L5 includes a "which of these is the odd one out" variant. |
| `number-sense-ordinals` | `math.number-sense.ordinals` | `string` (chosen option id) | Range and direction: L1 1st-5th, L2 1st-10th, L3 1st-20th (incl. reading position from a row), L4 1st-50th, L5 1st-100th plus converting a cardinal number to its ordinal word. |
| `number-sense-negative-numbers` | `math.number-sense.negative-numbers` | `number` for number-line questions, `string` (chosen option id) for comparison questions | Range and context: L1 -10..10 on a bare number line, L2 -20..20, L3 temperature contexts, L4 debt/temperature comparison, L5 mixed contexts with arithmetic-adjacent "how many degrees warmer" questions. |
| `number-sense-primes-factors` | `math.number-sense.primes-factors` | `string` (chosen option id) for prime-identification, `number` for factor/multiple-finding | Range and question-type mix: L1 primes below 20, L2 primes below 50, L3 factors of numbers below 50, L4 factors of numbers below 100, L5 common multiples of two small numbers mixed with L1-4 question types. |
| `number-sense-squares` | `math.number-sense.squares` | `string` (chosen option id) for recognition, `number` for recall | Range and task: L1 recognise squares to 5×5, L2 to 8×8, L3 to 12×12, L4 recall (`what is 9 squared?`) to 8×8, L5 recall to 12×12. |
| `number-sense-roman-numerals` | `math.number-sense.roman-numerals` | `string` (chosen option id) | Range and direction: L1 I-X (1-10) reading, L2 to L (1-50), L3 to C (1-100), L4 to D (1-500) plus writing (Roman→Arabic reversed as "pick the matching Roman numeral"), L5 to M (1-1,000). |

Each plugin's `TQuestion` carries whatever fields its own `generate.ts` needs (mirrors
`AdditionQuestion`'s `operandA`/`operandB`/`correctSum`), plus enough to build the corresponding
`NormalizedQuestion.presentation` in `apps/web/src/exercises.ts` (research.md #3): a prompt string
for `equation`, or an option list + correct option id for `choice`. `generateQuestion(grade,
seed)` for each plugin validates `grade` against its own `gradeCount` via the existing
`isValidGrade` helper (`packages/core/plugin-engine/src/grade.ts`), same as every existing plugin.

### Mastery Record (number sense)

No new type — `MasterySignal`, `GradeMastery`, `CompetencyMastery` are reused exactly as they
exist today. Each new competency's mastery is computed by `computeCompetencyMastery` averaging
`computeGradeMastery` across `1..gradeCount`, and its practiced level auto-adapts via
`deriveTopicGrade`, identically to the four existing arithmetic competencies.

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
`exercises.ts`'s exercise-definition list, `registry.ts`'s plugin list, and the eight new
`packages/exercises/*` members themselves.
