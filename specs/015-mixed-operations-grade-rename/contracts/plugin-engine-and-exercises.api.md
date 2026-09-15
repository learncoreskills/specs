# Contract change: `@learncoreskills/plugin-engine` and the four exercise packages

No network/process boundary — this documents the renamed TypeScript surface every exercise
package and `apps/web` depends on. This is a rename of an already-shipped, stable contract
(specs 002/004/014); its normative rules (determinism, tier/grade range, single competency per
signal) are unchanged — see data-model.md §1 for the full field-by-field map.

## `@learncoreskills/plugin-engine` (was tier-named, now grade-named)

```ts
export interface MasterySignal {
  competencyId: string;
  grade: number;        // was `tier` — the grade (1..competency.gradeCount) the question was generated at
  correct: boolean;
  timeMs: number;
  timestamp: number;
  questionId: string;
}

export interface Plugin<TQuestion extends Question = Question, TAnswer = unknown> {
  id: string;
  competencyIds: string[];
  /**
   * MUST be deterministic: same (grade, seed) always returns a deep-equal TQuestion. MUST
   * reject/throw for a grade outside the trained competency's own 1..gradeCount scale — use
   * isValidGrade.
   */
  generateQuestion(grade: number, seed: number): TQuestion;
  validateAnswer(question: TQuestion, answer: TAnswer): { correct: boolean };
  toPrintable?(question: TQuestion): PrintableQuestion;
}

/** True iff grade is an integer within the competency's own 1..gradeCount scale. */
export function isValidGrade(competency: Competency, grade: number): boolean;
```

## Each exercise package (`mental-addition`, `mental-subtraction`, `mental-multiplication`,
`mental-division`) — identical shape, shown once for `mental-addition`

```ts
export type Grade = 1 | 2 | 3 | 4 | 5;   // was `Tier`

export interface AdditionQuestion extends Question {
  grade: Grade;          // was `tier`
  operandA: number;
  operandB: number;
  correctSum: number;
}

export interface AdditionSession {
  grade: Grade;           // was `tier`
  questions: AdditionQuestion[]; // always length 10
}

/** Deterministic: same (grade, seed) always returns a deep-equal AdditionQuestion. Throws if grade is not an integer in 1..5. */
export function generateAdditionQuestion(grade: number, seed: number): AdditionQuestion;

/** Deterministic: same (grade, seed) always returns a deep-equal AdditionSession with exactly 10 questions, all at the given grade. */
export function createSession(grade: Grade, seed: number): AdditionSession;

/** Pure. Produces the shared MasterySignal shape, sourcing competencyId/grade/questionId from the given question. */
export function createMasterySignal(
  question: AdditionQuestion,
  correct: boolean,
  timeMs: number,
  timestamp: number,
): MasterySignal;

export const mentalAdditionPlugin: Plugin<AdditionQuestion, number>;
```

## Consumer guarantees

- Same guarantees as specs 002/004/014 (determinism, exact fact-family construction, exactly-10-
  question sessions) — this feature changes no generation logic, only names.
- `apps/web` (and any future consumer) MUST treat `grade` exactly as it treated `tier`: an integer
  1..5, never inferred/derived from anything but explicit selection or a recorded signal.
