---

description: "Task list for Web App Domain/GUI Separation"
---

# Tasks: Web App Domain/GUI Separation

**Input**: Design documents from `/specs/026-web-domain-separation/` (in the `specs` repo)

**Implementation target**: sibling `app` repo/checkout, branch `026-web-domain-separation`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/,
quickstart.md (all present)

**Tests**: Not explicitly requested as new TDD scope beyond what FR-006/FR-011/research.md #4
mandate (moved tests keep unmodified assertions; each of the 22 exercise packages gets one new
per-package equivalence test). Tasks below include those required tests; no additional test
suites are added.

**Organization**: Tasks are grouped by user story (P1–P4) per spec.md, in priority order. Each
story is independently testable per its spec.md "Independent Test" section.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3, US4)
- File paths below are relative to the `app` repo root unless stated otherwise

## Path Conventions

Existing monorepo layout (see plan.md Project Structure): `apps/web/src/` (React SPA),
`packages/core/*` (framework-free engine packages), `packages/exercises/*` (framework-free
plugin packages, 22 total). This feature adds `apps/web/src/domain/{session,curriculum}/` and
`apps/web/src/hooks/usePracticeSession.ts`; no new top-level package.

---

## Phase 1: Setup

**Purpose**: Create the new domain-layer directory skeleton before any file moves begin.

- [ ] T001 Create empty directories `apps/web/src/domain/session/` and
  `apps/web/src/domain/curriculum/` (no files yet — placeholders for Phase 2/3 moves)

**Checkpoint**: Directory skeleton exists; no behavior touched yet.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Relocate the curriculum/syllabus data layer (User Story 3's subject matter) first,
since `exercises.ts`/`registry.ts` (User Stories 1 and 2) import from `curriculum.ts` — moving
curriculum first avoids double-editing import paths. This phase is organizational only (FR-006:
no assertion changes), and every user story after it depends on these import paths being final.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete — Stories 1 and 2 both
import from `apps/web/src/curriculum.ts`, which this phase relocates.

- [ ] T002 [P] Move `apps/web/src/curriculum.ts` → `apps/web/src/domain/curriculum/curriculum.ts`
  and `apps/web/src/curriculum.test.ts` → `apps/web/src/domain/curriculum/curriculum.test.ts`
  (FR-001, FR-006), updating the test file's own import path; content/assertions unchanged
- [ ] T003 [P] Move `apps/web/src/syllabus.ts` → `apps/web/src/domain/curriculum/syllabus.ts` and
  `apps/web/src/syllabus.test.ts` → `apps/web/src/domain/curriculum/syllabus.test.ts` (FR-001,
  FR-006), updating internal imports (e.g. from `./curriculum.js`, now a sibling in the same
  directory) and the test file's own import path; content/assertions unchanged
- [ ] T004 [P] Move `apps/web/src/subjectSyllabus.ts` →
  `apps/web/src/domain/curriculum/subjectSyllabus.ts` and
  `apps/web/src/subjectSyllabus.test.ts` →
  `apps/web/src/domain/curriculum/subjectSyllabus.test.ts` (FR-001, FR-006), updating internal
  imports and the test file's own import path; content/assertions unchanged
- [ ] T005 [P] Move `apps/web/src/skillsFramework.ts` →
  `apps/web/src/domain/curriculum/skillsFramework.ts` (FR-001), updating internal imports
  (no separate test file exists for this one today — confirm during move and leave that way)
- [ ] T006 [P] Move `apps/web/src/skillsFrameworkSkills.ts` →
  `apps/web/src/domain/curriculum/skillsFrameworkSkills.ts` and
  `apps/web/src/skillsFrameworkSkills.test.ts` →
  `apps/web/src/domain/curriculum/skillsFrameworkSkills.test.ts` (FR-001, FR-006), updating
  internal imports and the test file's own import path; content/assertions unchanged
- [ ] T007 Update every remaining importer of the five files moved in T002–T006 (grep the
  pre-move paths `../curriculum.js`, `../syllabus.js`, `../subjectSyllabus.js`,
  `../skillsFramework.js`, `../skillsFrameworkSkills.js` — and `./curriculum.js` etc. from
  `apps/web/src/exercises.ts` and `apps/web/src/registry.ts` specifically, since T009/T012 depend
  on these paths already being correct) across `apps/web/src/` to the new
  `domain/curriculum/*.js` paths; run `npm run typecheck --workspace=apps/web` to confirm no
  broken import resolves (FR-006)
- [ ] T008 Add the new optional `toPresentation?(question: TQuestion): QuestionPresentationResult`
  member (with the exported `QuestionPresentationResult` type, exactly as specified in
  data-model.md §4 and contracts/plugin-presentation.contract.md) to the `Plugin` interface in
  `packages/core/plugin-engine/src/types.ts`, alongside the existing `toPrintable?` member;
  MUST NOT change `generateQuestion`, `validateAnswer`, or `toPrintable`'s existing signatures
  (FR-005)

**Checkpoint**: Curriculum/syllabus domain area is in place and every import site resolves; the
`Plugin` contract has the new optional capability. User Stories 1, 2, and 3 can now proceed (in
parallel, if staffed, since they touch disjoint file sets after this phase).

---

## Phase 3: User Story 1 - A practice session's rules live in one place, not in the component (Priority: P1) 🎯 MVP

**Goal**: All practice-session decision logic (session composition, timing, validation,
mastery-signal recording, advance/completion) lives outside `PracticeSession.tsx`, behind one
`usePracticeSession` hook; the component only renders.

**Independent Test**: Run the existing `PracticeSession` test suite unmodified in behavior
against the refactored component; manually complete a full 10-question mixed session (equation
and choice questions, a correct answer, a wrong answer, a timeout) and observe identical timer
countdown, feedback text, and mastery recording (spec.md User Story 1 Independent Test).

### Implementation for User Story 1

- [ ] T009 [P] [US1] Move `apps/web/src/mixedSession.ts` →
  `apps/web/src/domain/session/mixedSession.ts` and `apps/web/src/mixedSession.test.ts` →
  `apps/web/src/domain/session/mixedSession.test.ts` (FR-001, FR-006), updating internal imports
  (e.g. from `./exercises.js`, which after T010 is a sibling `exerciseRegistry.js`) and the test
  file's own import path; content/assertions unchanged
- [ ] T010 [US1] Move+rename `apps/web/src/exercises.ts` →
  `apps/web/src/domain/session/exerciseRegistry.ts` and `apps/web/src/exercises.test.ts` →
  `apps/web/src/domain/session/exerciseRegistry.test.ts` (research.md #3, FR-001, FR-006),
  updating internal imports (from `./curriculum.js` to the T002 path) and the test file's own
  import path; content/assertions unchanged in this task — the per-exercise presentation
  branches inside `createSession` are NOT touched here (that happens in Phase 4/US2, T024)
- [ ] T011 [US1] Move+rename `apps/web/src/registry.ts` →
  `apps/web/src/domain/session/pluginRegistry.ts` (research.md #3, FR-001), updating internal
  imports (from `./curriculum.js` to the T002 path); no separate test file exists for this one
  today — confirm during move and leave that way
- [ ] T012 [US1] Update every importer of `mixedSession`, `exercises`/`exerciseRegistry`, and
  `registry`/`pluginRegistry` across `apps/web/src/` (notably `PracticeSession.tsx`,
  `SubjectPracticePage.tsx`, `GradePicker.tsx`) to the new `domain/session/*.js` paths and
  renamed exports; run `npm run typecheck --workspace=apps/web` to confirm no broken import
  resolves
- [ ] T013 [US1] Create `apps/web/src/domain/session/practiceSession.ts` (framework-free, no
  `react` import — FR-007): extract the pure decision logic from
  `apps/web/src/components/PracticeSession.tsx` (contracts/use-practice-session.hook.md
  behavioral rules 3–6) — given a `NormalizedSession`, current index, and elapsed time, decide:
  (a) on submit, call the originating plugin's `validateAnswer` and build the
  `"correct"`/`"wrong-answer"` mastery signal via `exercise.createMasterySignal`; (b) on timeout
  (30000ms elapsed with no submission), build the `"timeout"` mastery signal the same way; (c)
  resolve which exercise/plugin a question belongs to by matching the question id's
  `${pluginId}-` prefix against `selections` (parity with today's `PracticeSession.tsx:44-46`
  `selections.find(...)` logic, contract rule 6) — falling back to `selections[0]` only when no
  match is found, exactly as today; (d) compute the next state: `currentIndex + 1` with a fresh
  30s countdown and `questionStartedAt`, or session completion if `currentIndex + 1 >=
  SESSION_LENGTH` (contract rule 5). This module calls `appendMasterySignal` (from
  `storage/masterySignals.ts`) itself — it is the domain layer, the one caller storage boundary
  permits (FR-003)
- [ ] T014 [US1] Create `apps/web/src/domain/session/practiceSession.test.ts`: move the assertions
  from `apps/web/src/components/PracticeSession.test.tsx` that exercise the extracted decision
  logic (submit-correct, submit-wrong, timeout, session-advance, session-complete,
  mixed-session exercise-attribution-by-id-prefix) into plain Vitest tests (fake timers, no
  React rendering) against `practiceSession.ts` directly, per research.md #2's separation
  rationale; assertions must remain behavior-unchanged (FR-006)
- [ ] T015 [US1] Create `apps/web/src/hooks/usePracticeSession.ts`: the thin React adapter per
  contracts/use-practice-session.hook.md — signature
  `usePracticeSession(props: { childId: string; selections: PracticeSessionSelection[];
  onComplete: () => void; feedbackDelayMs?: number }): UsePracticeSessionResult`, owning only
  `useState`/`useEffect`/`setInterval` wiring (the 100ms countdown tick, `feedbackDelayMs`
  timeout) and delegating all decisions to `domain/session/practiceSession.ts` (T013); returns
  exactly the `UsePracticeSessionResult` shape from data-model.md §5 / the hook contract
  (`question`, `exerciseLabel`, `currentIndex`, `sessionLength`, `secondsRemaining`, `feedback`,
  `correctAnswerDisplay`, `submitAnswer`) — no new field, no dropped field (FR-004); MUST NOT
  import from `apps/web/src/storage/*` directly (FR-003, hook contract "Non-goals")
- [ ] T016 [US1] Create `apps/web/src/hooks/usePracticeSession.test.tsx`: React-wiring tests
  (timer ticks advance `secondsRemaining`, `submitAnswer` triggers feedback then advances,
  `onComplete` fires on the last question) using `@testing-library/react`, per research.md #2
- [ ] T017 [US1] Rewrite `apps/web/src/components/PracticeSession.tsx` to call
  `usePracticeSession(...)` only and render markup from its returned state — remove all inline
  `useState`/`useEffect`/`setInterval`/`appendMasterySignal`/`validateAnswer`/session-advance
  logic (FR-002); keep the existing JSX structure and CSS classes unchanged (FR-004/FR-008 — no
  new UI states, wording, or styling)
- [ ] T018 [US1] Update `apps/web/src/components/PracticeSession.test.tsx`: keep every existing
  assertion behavior-unchanged (FR-006) against the now-hook-backed component; remove only the
  assertions relocated to T014/T016, if any were duplicated rather than moved
- [ ] T019 [US1] Run `npm run typecheck --workspace=apps/web` and
  `npm run test --workspace=apps/web` to confirm User Story 1's independent test passes: full
  existing `PracticeSession` suite green, no assertion changes attributable to this story

**Checkpoint**: `PracticeSession.tsx` contains no `setInterval`, no `appendMasterySignal` call,
no `validateAnswer` call — only `usePracticeSession(...)` and JSX (quickstart.md §2). User Story
1 is independently functional and testable.

---

## Phase 4: User Story 2 - An exercise plugin declares its own on-screen shape (Priority: P2)

**Goal**: Each of the 22 exercise packages implements `toPresentation(question)`, producing the
exact shape `apps/web`'s central switch produces today; the central switch is deleted.

**Independent Test**: Each exercise package's existing unit test suite passes unmodified, plus a
new per-package equivalence test asserting `toPresentation` matches today's central-switch output
for the same generated question; a manual full practice session across a sample of equation- and
choice-kind exercises shows identical on-screen questions (spec.md User Story 2 Independent
Test).

**Depends on**: Phase 2 (T008, the `Plugin.toPresentation` contract member) and Phase 3 (T010,
`exerciseRegistry.ts` existing at its final path) being complete.

### Implementation for User Story 2

> Each of the following 22 tasks is independent (different package, different file) and
> parallelizable — marked [P]. Every task ports the *exact* branch body for that exercise out of
> `apps/web/src/domain/session/exerciseRegistry.ts`'s `createSession` (pre-deletion, see T010's
> per-exercise bodies) into that package's own `src/plugin.ts`, per
> contracts/plugin-presentation.contract.md's migration checklist steps 1–3 — write the
> equivalence test *before* the corresponding branch is deleted from `exerciseRegistry.ts`
> (research.md #4), which happens once, generically, in T042.

- [ ] T020 [P] [US2] Implement `toPresentation` in
  `packages/exercises/mental-addition/src/plugin.ts`: `{ kind: "equation", equation:
  \`${q.operandA} + ${q.operandB}\` }`, `correctAnswer: q.correctSum` (ported from
  `additionExercise.createSession` in exerciseRegistry.ts); add equivalence test in
  `packages/exercises/mental-addition/src/plugin.test.ts` asserting deep-equality against a
  generated question's central-switch output before deletion (FR-009, FR-011, contract AC1)
- [ ] T021 [P] [US2] Implement `toPresentation` in
  `packages/exercises/mental-subtraction/src/plugin.ts`: `{ kind: "equation", equation:
  \`${q.minuend} - ${q.subtrahend}\` }`, `correctAnswer: q.correctDifference`; add equivalence
  test in `packages/exercises/mental-subtraction/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T022 [P] [US2] Implement `toPresentation` in
  `packages/exercises/mental-multiplication/src/plugin.ts`: `{ kind: "equation", equation:
  \`${q.factorA} × ${q.factorB}\` }`, `correctAnswer: q.correctProduct`; add equivalence test in
  `packages/exercises/mental-multiplication/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T023 [P] [US2] Implement `toPresentation` in
  `packages/exercises/mental-division/src/plugin.ts`: `{ kind: "equation", equation:
  \`${q.dividend} ÷ ${q.divisor}\` }`, `correctAnswer: q.correctQuotient`; add equivalence test
  in `packages/exercises/mental-division/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T024 [P] [US2] Implement `toPresentation` in
  `packages/exercises/baseline-counting-quantities/src/plugin.ts`: branch on `q.kind` —
  `"counting"`/`"subitizing"` → `{ kind: "equation", equation: q.emoji.repeat(q.count) }`,
  `correctAnswer: q.correctAnswer`; `"digit"` → `{ kind: "choice", prompt:
  \`${q.emoji.repeat(q.count)} — which number is this?\`, options: q.options }`,
  `correctAnswer: q.correctOptionId`; else (comparison) → `{ kind: "choice", prompt:
  \`${q.leftEmoji.repeat(q.leftCount)}   vs   ${q.rightEmoji.repeat(q.rightCount)} — which side
  has more?\`, options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/baseline-counting-quantities/src/plugin.test.ts` covering all three `kind`
  branches (FR-009, FR-011)
- [ ] T025 [P] [US2] Implement `toPresentation` in
  `packages/exercises/baseline-concrete-addition-subtraction/src/plugin.ts`: `{ kind: "equation",
  equation: \`${q.emoji.repeat(q.leftCount)} ${q.operator} ${q.emoji.repeat(q.rightCount)}\` }`,
  `correctAnswer: q.correctAnswer`; add equivalence test in
  `packages/exercises/baseline-concrete-addition-subtraction/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T026 [P] [US2] Implement `toPresentation` in
  `packages/exercises/baseline-direct-comparison/src/plugin.ts`: `{ kind: "choice", prompt:
  q.prompt, options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/baseline-direct-comparison/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T027 [P] [US2] Implement `toPresentation` in
  `packages/exercises/baseline-calendar-time-basics/src/plugin.ts`: `{ kind: "choice", prompt:
  q.prompt, options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/baseline-calendar-time-basics/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T028 [P] [US2] Implement `toPresentation` in
  `packages/exercises/baseline-shape-recognition/src/plugin.ts`: `{ kind: "choice", prompt:
  \`${q.emoji} — what shape is this?\`, options: q.options }`, `correctAnswer:
  q.correctOptionId`; add equivalence test in
  `packages/exercises/baseline-shape-recognition/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T029 [P] [US2] Implement `toPresentation` in
  `packages/exercises/baseline-positional-language/src/plugin.ts`: `{ kind: "choice", prompt:
  \`${q.scene}\nWhere is ${q.subjectLabel}?\`, options: q.options }`, `correctAnswer:
  q.correctOptionId`; add equivalence test in
  `packages/exercises/baseline-positional-language/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T030 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-counting-range/src/plugin.ts`: branch on `q.kind` —
  `"compare"` → `{ kind: "choice", prompt: q.prompt, options: q.options! }`, `correctAnswer:
  q.correctOptionId!`; else (`"next"`/`"previous"`) → compute `n = q.kind === "next" ?
  q.numericAnswer! - 1 : q.numericAnswer! + 1` and `equation = q.kind === "next" ? \`${n} + 1\` :
  \`${n} - 1\`` → `{ kind: "equation", equation }`, `correctAnswer: q.numericAnswer!`; add
  equivalence test in `packages/exercises/number-sense-counting-range/src/plugin.test.ts`
  covering both branches (FR-009, FR-011)
- [ ] T031 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-skip-counting/src/plugin.ts`: `{ kind: "equation", equation:
  \`${q.sequence[0]}, ${q.sequence[1]}, ${q.sequence[2]}\` }`, `correctAnswer: q.correctAnswer`;
  add equivalence test in `packages/exercises/number-sense-skip-counting/src/plugin.test.ts`
  (FR-009, FR-011)
- [ ] T032 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-odd-even/src/plugin.ts`: `{ kind: "choice", prompt: q.prompt,
  options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/number-sense-odd-even/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T033 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-ordinals/src/plugin.ts`: `{ kind: "choice", prompt: q.prompt,
  options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/number-sense-ordinals/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T034 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-negative-numbers/src/plugin.ts`: branch on `q.kind` —
  `"compare"` → `{ kind: "choice", prompt: q.prompt, options: q.options! }`, `correctAnswer:
  q.correctOptionId!`; else (`"position"`) → `n = q.numericAnswer! - 1`, `{ kind: "equation",
  equation: \`${n} + 1\` }`, `correctAnswer: q.numericAnswer!`; add equivalence test in
  `packages/exercises/number-sense-negative-numbers/src/plugin.test.ts` covering both branches
  (FR-009, FR-011)
- [ ] T035 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-primes-factors/src/plugin.ts`: branch on `q.kind` —
  `"common-multiple"` → match `/of (\d+) and (\d+)/` against `q.prompt`, `equation = match ?
  \`LCM(${match[1]}, ${match[2]})\` : q.prompt`, `{ kind: "equation", equation }`,
  `correctAnswer: q.numericAnswer!`; else → `{ kind: "choice", prompt: q.prompt, options:
  q.options! }`, `correctAnswer: q.correctOptionId!`; add equivalence test in
  `packages/exercises/number-sense-primes-factors/src/plugin.test.ts` covering both branches
  (FR-009, FR-011)
- [ ] T036 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-squares/src/plugin.ts`: branch on `q.kind` — `"recall"` → `n =
  Math.sqrt(q.numericAnswer!)`, `{ kind: "equation", equation: \`${n} × ${n}\` }`,
  `correctAnswer: q.numericAnswer!`; else → `{ kind: "choice", prompt: q.prompt, options:
  q.options! }`, `correctAnswer: q.correctOptionId!`; add equivalence test in
  `packages/exercises/number-sense-squares/src/plugin.test.ts` covering both branches (FR-009,
  FR-011)
- [ ] T037 [P] [US2] Implement `toPresentation` in
  `packages/exercises/number-sense-roman-numerals/src/plugin.ts`: `{ kind: "choice", prompt:
  q.prompt, options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/number-sense-roman-numerals/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T038 [P] [US2] Implement `toPresentation` in
  `packages/exercises/place-value-understanding/src/plugin.ts`: `{ kind: "choice", prompt:
  q.prompt, options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/place-value-understanding/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T039 [P] [US2] Implement `toPresentation` in
  `packages/exercises/place-value-powers-of-ten/src/plugin.ts`: `{ kind: "equation", equation:
  q.equation }`, `correctAnswer: q.correctAnswer`; add equivalence test in
  `packages/exercises/place-value-powers-of-ten/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T040 [P] [US2] Implement `toPresentation` in
  `packages/exercises/place-value-rounding/src/plugin.ts`: `{ kind: "choice", prompt: q.prompt,
  options: q.options }`, `correctAnswer: q.correctOptionId`; add equivalence test in
  `packages/exercises/place-value-rounding/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T041 [P] [US2] Implement `toPresentation` in
  `packages/exercises/place-value-multiply-divide-ten/src/plugin.ts`: `{ kind: "equation",
  equation: q.equation }`, `correctAnswer: q.correctAnswer`; add equivalence test in
  `packages/exercises/place-value-multiply-divide-ten/src/plugin.test.ts` (FR-009, FR-011)
- [ ] T042 [US2] Once T020–T041 all pass, update
  `apps/web/src/domain/session/exerciseRegistry.ts`: replace every `createSession`'s per-question
  `.map((q) => ({ raw: q, id: q.id, grade: q.grade, presentation: ..., correctAnswer: ... }))`
  body with a generic call `pluginRegistry.getPlugin(pluginId)!.toPresentation!(q)` (or
  equivalent generic lookup) that reads `presentation`/`correctAnswer` off the plugin's returned
  `QuestionPresentationResult` — delete every per-exercise branch (by key, id, or kind); zero
  `kind: "equation"`/`kind: "choice"` literals may remain in this file afterward (FR-010,
  contract AC3, quickstart.md §4)
- [ ] T043 [US2] Run
  `grep -rL "toPresentation" packages/exercises/*/src/plugin.ts` (expect no output) and
  `grep -n "kind: \"equation\"\|kind: \"choice\"" apps/web/src/domain/session/exerciseRegistry.ts`
  (expect no output), per quickstart.md §4 (SC-005)
- [ ] T044 [US2] Run `npm run test --workspaces --if-present` to confirm every exercise package's
  suite (including the 22 new equivalence tests) and `apps/web`'s suite (using the now-generic
  `exerciseRegistry.ts`) pass with no behavior change

**Checkpoint**: All 22 exercise packages implement `toPresentation`; `exerciseRegistry.ts` has
zero per-exercise presentation branches. User Stories 1 AND 2 both work independently.

---

## Phase 5: User Story 3 - Curriculum/syllabus data has one home (Priority: P3)

**Goal**: Curriculum, syllabus, subject-syllabus, and skills-framework logic is grouped under
`domain/curriculum/` (already moved in Phase 2, T002–T007) with no duplicated/forked copy left
behind anywhere.

**Independent Test**: Existing curriculum/syllabus test suites pass unmodified after the move;
manually browse syllabus views for at least two subjects and confirm identical displayed content
(spec.md User Story 3 Independent Test).

> Note: the file moves themselves (T002–T007) were placed in Phase 2 (Foundational) because
> Stories 1 and 2 depend on their final import paths before those stories' own moves can be
> verified by typecheck. This phase's remaining task is the verification/no-duplicate-copy check
> specific to Story 3's acceptance scenarios.

### Implementation for User Story 3

- [ ] T045 [US3] Repo-wide search (`grep -rn "from \"\.\./curriculum\|from \"\.\./syllabus\|from
  \"\.\./subjectSyllabus\|from \"\.\./skillsFramework" apps/web/src/`) confirming zero remaining
  importers of the old top-level paths and zero duplicated/forked copies of
  curriculum/syllabus/subjectSyllabus/skillsFramework logic anywhere outside
  `domain/curriculum/` (spec.md User Story 3 Acceptance Scenario 2)
- [ ] T046 [US3] Run `npm run test --workspace=apps/web` scoped to
  `domain/curriculum/*.test.ts` to confirm the curriculum/syllabus suites pass unmodified in
  behavior (FR-006)
- [ ] T047 [US3] Manual: run `npm run dev --workspace=apps/web`, open the syllabus view for at
  least two subjects, and confirm displayed topics, grades, and mastery tags are identical to
  before the move (spec.md User Story 3 Acceptance Scenario 1, quickstart.md §6 step 5)

**Checkpoint**: Curriculum/syllabus logic has exactly one home with no forked copies. User
Stories 1, 2, AND 3 all work independently.

---

## Phase 6: User Story 4 - Persistence stays behind the existing storage boundary (Priority: P4)

**Goal**: Every hook/service introduced by Stories 1–2 reads/writes progress data only through
`apps/web/src/storage/*`; no component under `apps/web/src/components/` imports storage
directly.

**Independent Test**: Repo-wide search confirms no component under `apps/web/src/components/`
imports from `apps/web/src/storage/` directly; all storage-layer tests pass unmodified
(spec.md User Story 4 Independent Test).

**Depends on**: Phase 3 (US1) complete — `PracticeSession.tsx`'s direct `storage` import is
removed there (T017). This phase audits/fixes the remaining components research.md #5 already
identified as storage importers: `TopicMasteryTags.tsx`, `GradePicker.tsx`,
`SubjectPracticePage.tsx`, `parent/AdvancementReport.tsx`.

### Implementation for User Story 4

- [ ] T048 [US4] Audit `apps/web/src/components/GradePicker.tsx`'s
  `readMasterySignals` import against FR-003: if it already reads only via an existing hook
  wrapping `readMasterySignals` (e.g. `useMastery`), no change needed (research.md #5 — confirm
  and document, do not blanket-replace); otherwise, introduce a thin hook in
  `apps/web/src/hooks/` (mirroring `usePracticeSession`'s pattern) that wraps the
  `readMasterySignals` call, and update `GradePicker.tsx` to use it instead of importing
  `storage/masterySignals.js` directly
- [ ] T049 [US4] Audit `apps/web/src/components/TopicMasteryTags.tsx`'s `readMasterySignals`
  import against FR-003 following the same audit-then-fix approach as T048 — reuse a hook
  introduced in T048 if the same data need applies, or introduce a new thin hook only if
  genuinely distinct
- [ ] T050 [US4] Audit `apps/web/src/components/SubjectPracticePage.tsx`'s `readMasterySignals`
  import against FR-003 following the same audit-then-fix approach as T048
- [ ] T051 [US4] Audit `apps/web/src/components/parent/AdvancementReport.tsx`'s
  `readMasterySignals` import against FR-003 following the same audit-then-fix approach as T048
- [ ] T052 [US4] Repo-wide search: `grep -rl "storage/masterySignals" apps/web/src/components/`
  MUST return no output — every remaining importer is a domain hook/service, not a component
  (spec.md User Story 4 Acceptance Scenario 1, SC-004, quickstart.md §3)
- [ ] T053 [US4] Run `npm run test --workspace=apps/web` scoped to `storage/masterySignals.test.ts`
  to confirm the storage-layer tests pass unmodified

**Checkpoint**: SC-004 holds — zero direct component imports of `apps/web/src/storage/*`. All
four user stories are independently functional.

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: FR-012/SC-006 component boundary audit (spans all stories), plus final repo-wide
validation.

- [ ] T054 [P] Per FR-012/SC-006, audit every file under `apps/web/src/components/` (run `grep
  -rl "subjectKey\|exerciseKey" apps/web/src/components/ --include=*.tsx | grep -v test`, per
  quickstart.md §5) and confirm each match other than `components/parent/MathematicsRadar.tsx`
  receives `subjectKey`/`exerciseKey` as a prop/argument rather than branching on it internally;
  refactor any violation found to take that data as input instead (FR-012). Document the audit
  result (the confirmed single exception, `MathematicsRadar.tsx`) in the PR description
- [ ] T055 [P] Confirm `apps/web/src/components/PracticeSession.tsx` contains no `setInterval`,
  no `appendMasterySignal` call, and no `validateAnswer` call (quickstart.md §2, SC-001)
- [ ] T056 Run the full quickstart.md validation suite from the `app` repo root: `npm run test
  --workspaces --if-present`, `npm run coverage --workspaces --if-present`, `npm run typecheck
  --workspaces --if-present`, `npm run lint` — confirm coverage remains ≥ 70%
  lines/branches/functions/statements and no assertion changes attributable to this feature
  (SC-002)
- [ ] T057 Manual run-through (quickstart.md §6, SC-003): start `npm run dev --workspace=apps/web`,
  complete a full 10-question mixed practice session (≥2 operations, ≥2 grades) with one correct
  answer, one wrong answer, and one timeout; confirm identical timer countdown, feedback text,
  and mastery signal recorded (via the parent area's advancement report) versus pre-refactor
  behavior
- [ ] T058 Per the project's Development Workflow (specs/CLAUDE.md), write or extend today's
  `blog/YYYY-MM-DD-<slug>.md` post with a short, story-style paragraph covering this feature once
  implementation lands — required before this feature is reported complete

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — can start immediately
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS all user stories (curriculum move +
  `Plugin.toPresentation` contract member must land first)
- **User Story 1 (Phase 3)**: Depends on Foundational
- **User Story 2 (Phase 4)**: Depends on Foundational AND on Phase 3's T010 (`exerciseRegistry.ts`
  at its final path) — the 22 per-package tasks (T020–T041) themselves only depend on Foundational
  (T008) and can start as soon as that lands, but T042 (deleting the central switch) needs
  `exerciseRegistry.ts` already moved
- **User Story 3 (Phase 5)**: File moves already done in Phase 2; this phase's verification tasks
  have no further code dependency beyond Phase 2
- **User Story 4 (Phase 6)**: Depends on Phase 3 (US1) — `PracticeSession.tsx`'s storage import is
  removed there first
- **Polish (Phase 7)**: Depends on all four user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Depends on Foundational only — no dependency on Stories 2/3/4
- **User Story 2 (P2)**: Depends on Foundational + Story 1's `exerciseRegistry.ts` relocation
  (T010) for its final integration task (T042), though the 22 package-level tasks can proceed in
  parallel with Story 1
- **User Story 3 (P3)**: Depends on Foundational only (its file moves already happened there)
- **User Story 4 (P4)**: Depends on Story 1 (T017 removes `PracticeSession.tsx`'s direct storage
  import, which Story 4's repo-wide check in T052 requires)

### Within Each User Story

- Moves/renames before behavior extraction
- Domain logic (`practiceSession.ts`) before the adapter hook (`usePracticeSession.ts`)
- Hook before component rewrite
- Per-package `toPresentation` + equivalence test before the corresponding central-switch branch
  is deleted (research.md #4)
- Implementation before verification/grep checks

### Parallel Opportunities

- T002–T006 (five curriculum-area file moves) can run in parallel — different files
- T020–T041 (22 exercise-package `toPresentation` implementations) can all run in parallel —
  different packages, no shared files, each depends only on T008
- T054–T055 (Polish audits) can run in parallel with each other

---

## Parallel Example: User Story 2

```bash
# Launch all 22 per-package toPresentation implementations together (after T008 + T010 land):
Task: "Implement toPresentation in packages/exercises/mental-addition/src/plugin.ts"
Task: "Implement toPresentation in packages/exercises/mental-subtraction/src/plugin.ts"
Task: "Implement toPresentation in packages/exercises/baseline-counting-quantities/src/plugin.ts"
# ...(all 22 packages, T020–T041)
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational (curriculum move + `Plugin.toPresentation` contract member)
3. Complete Phase 3: User Story 1 (`usePracticeSession` extraction)
4. **STOP and VALIDATE**: Run the full `PracticeSession` suite + manual session run-through
5. This alone satisfies spec.md's highest-priority story and de-risks every later story, per the
   spec's own "Why this priority" rationale

### Incremental Delivery

1. Setup + Foundational → curriculum relocated, contract extended
2. User Story 1 → `PracticeSession.tsx` reduced to hook + JSX → validate independently
3. User Story 2 → 22 packages self-describe presentation, central switch deleted → validate
   independently
4. User Story 3 → verification that curriculum/syllabus has one home, no forks → validate
5. User Story 4 → storage-boundary audit/fix across remaining components → validate
6. Polish → FR-012 component audit, full validation suite, manual run-through, blog write-up

### Parallel Team Strategy

With multiple developers, after Foundational (Phase 2) completes:

- Developer A: User Story 1 (Phase 3)
- Developer B: User Story 2's 22 package tasks (Phase 4, T020–T041), holding T042 until Developer
  A's T010 lands
- Developer C: User Story 3's verification (Phase 5) and User Story 4's audit (Phase 6, after
  Developer A's T017 lands)

---

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- This is a pure refactor (FR-004/FR-008): every task's "done" condition includes "no observable
  behavior change," not just "code compiles"
- Verify moved tests still pass with unmodified assertions before considering a move task done
  (FR-006)
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- Avoid: vague tasks, same-file conflicts, cross-story dependencies that break independence
- T058 (blog write-up) is process-mandatory per specs/CLAUDE.md, not optional polish — do not
  report this feature complete without it
