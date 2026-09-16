# Data Model: Web App Domain/GUI Separation

This feature moves and reshapes code organization; it does not add, remove, or change any
persisted data shape (FR-008). The "entities" below are code-level structures/contracts, not
persistence records — documented here because the spec's Key Entities section calls them out and
because Phase 1 contracts reference them.

## 1. Domain layer (`apps/web/src/domain/`)

Not a data entity but the organizing structure the entities below live in. Two sub-areas per the
spec's Key Entities section and this plan's Project Structure:

- **`domain/session/`** — session composition, plugin/exercise registry glue, and the extracted
  practice-session orchestration (timer/countdown, submit/timeout decisions, mastery-signal
  construction, session-advance/completion).
- **`domain/curriculum/`** — curriculum, syllabus, subject-syllabus, and skills-framework data and
  derivation logic (framework-free; purely reorganized, not extractive — see spec User Story 3).

Constraint: no file under `domain/` imports `react`, except none — the hooks that adapt `domain/`
to components live in `apps/web/src/hooks/`, outside this tree (FR-007).

## 2. `NormalizedQuestion` / `QuestionPresentation` (existing shape, relocated + extended path)

Unchanged shape, relocated ownership:

```ts
export type Grade = "P" | 1 | 2 | 3 | 4 | 5;

export interface QuestionOption {
  id: string;
  label: string;
}

export type QuestionPresentation =
  | { kind: "equation"; equation: string }
  | { kind: "choice"; prompt: string; options: QuestionOption[] };

export interface NormalizedQuestion {
  raw: unknown;
  id: string;
  grade: Grade;
  presentation: QuestionPresentation;
  correctAnswer: number | string;
}

export interface NormalizedSession {
  grade: Grade;
  questions: NormalizedQuestion[];
}
```

- **Fields**: unchanged from today's `apps/web/src/exercises.ts`.
- **Relationships**: `NormalizedQuestion.raw` is the exercise package's own question object (e.g.
  `AdditionQuestion`), preserved so `createMasterySignal`/`validateAnswer` still receive the shape
  they expect.
- **Validation rules**: none new. `presentation.kind` remains exactly `"equation" | "choice"`
  (FR-011 — no new kind introduced).
- **Change**: after User Story 2, `NormalizedQuestion.presentation` + `.correctAnswer` for a given
  exercise are produced by calling that exercise's plugin's own `toPresentation(question)` (see
  §4) instead of a per-exercise branch in `apps/web`'s normalization step (`exerciseRegistry.ts`,
  the renamed `exercises.ts`).

## 3. `ExerciseDefinition` (existing shape, relocated, `createSession` body simplified)

```ts
export interface ExerciseDefinition {
  key: string;
  label: string;
  icon: string;
  pluginId: string;
  competency: Competency;
  competencies: Competency[];
  competencyLabels?: Record<string, string>;
  createSession: (grade: Grade, seed: number) => NormalizedSession;
  createMasterySignal: (
    raw: unknown,
    correct: boolean,
    timeMs: number,
    timestamp: number,
    endReason?: "correct" | "wrong-answer" | "timeout",
  ) => MasterySignal;
}
```

- **Fields/relationships**: unchanged.
- **Change**: each `ExerciseDefinition.createSession` body currently maps `session.questions` to
  `NormalizedQuestion` by hand-writing `presentation`/`correctAnswer` per exercise (see
  `apps/web/src/exercises.ts:200-500+`). After User Story 2, this mapping calls the originating
  plugin's `toPresentation(q)` generically (FR-010) — the per-exercise branch bodies are deleted,
  not just relocated.
- **State transitions**: N/A, this is a static definition object, not stateful.

## 4. `Plugin.toPresentation` (new, additive contract member)

Added to `packages/core/plugin-engine/src/types.ts`:

```ts
export interface QuestionPresentationResult {
  presentation:
    | { kind: "equation"; equation: string }
    | { kind: "choice"; prompt: string; options: { id: string; label: string }[] };
  correctAnswer: number | string;
}

export interface Plugin<TQuestion extends Question = Question, TAnswer = unknown> {
  id: string;
  competencyIds: string[];
  generateQuestion(grade: number, seed: number): TQuestion;
  validateAnswer(question: TQuestion, answer: TAnswer): { correct: boolean };
  toPrintable?(question: TQuestion): PrintableQuestion;
  /** Optional — feeds apps/web's generic question-normalization step (026). A plugin without it
   *  simply lacks the capability, mirroring `toPrintable`. */
  toPresentation?(question: TQuestion): QuestionPresentationResult;
}
```

- **Fields**: `presentation` — exactly today's `QuestionPresentation` union (§2), scoped to this
  one plugin's own question type `TQuestion` rather than `apps/web`'s central union of all
  exercises' fields. `correctAnswer` — same numeric-or-option-id value `apps/web` derives today.
- **Relationships**: implemented by every exercise package's `plugin.ts` (22 packages, see
  research.md #1 and #4), consumed generically by `apps/web/src/domain/session/
  exerciseRegistry.ts`.
- **Validation rules**: MUST be pure/deterministic given `question` (same expectation as
  `generateQuestion`/`validateAnswer`, FR-005/Principle VI), MUST reproduce exactly the shape the
  old central switch produced for that exercise (FR-011, spec User Story 2 edge case — verified by
  the per-package equivalence test in research.md #4).
- **State transitions**: N/A.
- **Migration note**: declared optional (`toPresentation?`) only to avoid a forced big-bang cutover
  during implementation (spec Edge Cases); by feature completion every one of the 22 packages MUST
  implement it (FR-009, SC-005) and `apps/web`'s call site treats it as required in practice.

## 5. `usePracticeSession` hook return shape (new)

Not a persisted entity — the component-facing adapter shape `PracticeSession.tsx` renders from
(FR-002). Full contract in `contracts/use-practice-session.hook.md`; summarized here for
completeness:

```ts
interface UsePracticeSessionResult {
  question: NormalizedQuestion | undefined;
  exerciseLabel: string;
  currentIndex: number;
  sessionLength: number;
  secondsRemaining: number;
  feedback: { correct: boolean; reason: "submission" | "timeout" } | null;
  correctAnswerDisplay: string;
  submitAnswer: (rawAnswer: number | string) => void;
}
```

- **Fields**: mirror exactly the state `PracticeSession.tsx` reads/derives today (see
  `apps/web/src/components/PracticeSession.tsx:28-141`), renamed/grouped for a clean hook API
  surface — no new field, no dropped field, since FR-004 forbids new UI states.
- **Relationships**: internally composes `domain/session/practiceSession.ts` (decision logic) +
  `domain/session/mixedSession.ts` (session composition) + `domain/session/pluginRegistry.ts`
  (plugin lookup) + `storage/masterySignals.ts` (via the domain layer only, never directly —
  FR-003).
- **State transitions** (unchanged from today's component, now inside the hook/domain module):
  `question[currentIndex]` → (submit or timeout) → `feedback` set → after `feedbackDelayMs` →
  `feedback` cleared, `currentIndex` advances or `onComplete()` fires if it was the last question.
