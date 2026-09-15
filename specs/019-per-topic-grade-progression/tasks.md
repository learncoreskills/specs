---

description: "Task list for 019-per-topic-grade-progression"
---

# Tasks: Automatic Per-Topic Grade Progression

**Input**: Design documents from `/specs/019-per-topic-grade-progression/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, quickstart.md (all present)

**Tests**: Included — this codebase's Constitution Principle VI and ADR-0004 mandate heavy unit
testing with hard coverage gates (95%+ `packages/core/*`, 70%+ `apps/web`), and every existing
feature in this repo ships tests alongside implementation.

**Organization**: Tasks are grouped by user story (spec.md) to enable independent implementation
and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1-US5)
- File paths are relative to `learncoreskills/app` (the sibling repo this feature's code lands in)

---

## Phase 1: Setup

**Purpose**: Confirm the workspace is ready — no new dependencies or scaffolding needed.

- [X] T001 Run `npm install` at the `app` workspace root and `npm run lint && npm run typecheck` to confirm a clean baseline before touching any file this feature lists.

**Checkpoint**: Baseline green. No new packages, configs, or dependencies are introduced by this feature (plan.md Technical Context).

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Small, shared prep that more than one user story's implementation depends on.

**⚠️ CRITICAL**: Complete before starting US2 or US1's implementation tasks.

- [X] T002 [P] In `packages/core/mastery-engine/src/grade-mastery.ts`, change `const MASTERY_THRESHOLD = 90` to `export const MASTERY_THRESHOLD = 90` (no other change) so `topic-grade.ts` (US2) can reuse the literal instead of duplicating it.
- [X] T003 [P] Move `apps/web/src/components/parent/GradeSelector.tsx` to `apps/web/src/components/GradeSelector.tsx` and `apps/web/src/components/parent/GradeSelector.test.tsx` to `apps/web/src/components/GradeSelector.test.tsx`, verbatim (no prop/behavior change — data-model.md §4) — this file becomes dual-purpose once US1 also renders it.
- [X] T004 [US1 prep] Update the import in `apps/web/src/components/parent/AdvancementReport.tsx` from `./GradeSelector.js` to `../GradeSelector.js` to match T003's move; run `apps/web`'s existing `AdvancementReport.test.tsx` to confirm no regression.

**Checkpoint**: `MASTERY_THRESHOLD` is exported; `GradeSelector` lives at its new shared location and every existing consumer/test still passes.

---

## Phase 3: User Story 1 - Parent sets the child's school grade once, not per topic (Priority: P1) 🎯 MVP

**Goal**: A parent can set/change a child's school grade from child profile management (not only
buried in the Advancement Report), and no per-topic grade control exists anywhere in profile
management.

**Independent Test**: Open profile management, set/change a child's school grade there, confirm it
persists and is shown pre-filled on reopen — independent of any topic ever being practiced.

### Tests for User Story 1

- [X] T005 [P] [US1] In `apps/web/src/components/ProfileManager.test.tsx`, add cases: (a) with an active child and no school grade set, the `GradeSelector` ("School grade") control is rendered and no grade is highlighted as selected; (b) selecting e.g. "G3" calls through to persist it (mock/spy `setChildGrade` or assert via `useChildGrade`'s read-after-write, matching `GradeSelector.test.tsx`'s existing assertion style); (c) re-rendering with that same `activeChildId` shows "G3" already selected; (d) no `<select>`/radio/etc. asking for a *per-topic* grade appears anywhere in the rendered output.

### Implementation for User Story 1

- [X] T006 [US1] In `apps/web/src/components/ProfileManager.tsx`, import `GradeSelector` from `./GradeSelector.js` and `useChildGrade` from `../hooks/useChildGrade.js`; when `activeChildId !== null`, render `<GradeSelector currentGrade={...} onSelect={...} />` wired to `useChildGrade(activeChildId)`, labeled distinctly as "School grade" (reusing `GradeSelector`'s existing copy — data-model.md §0 table) inside the existing profile-management `card`, below the child list.
- [X] T007 [US1] Run `npm test --workspace apps/web -- ProfileManager` and confirm T005's cases pass; run the full `apps/web` suite once to confirm `AdvancementReport`'s pre-existing use of the same `useChildGrade`/`GradeSelector` pairing is unaffected (same persisted field, two renderers).

**Checkpoint**: User Story 1 is fully functional and independently testable — a parent can set a child's school grade from the main profile flow.

---

## Phase 4: User Story 2 - Each topic starts at the school grade and adapts on its own (Priority: P1) 🎯 MVP

**Goal**: The core adaptation rule — `deriveTopicGrade` — exists, is pure/deterministic, and
implements spec.md FR-005/FR-006/FR-008/FR-015 exactly (contracts/derive-topic-grade.api.md,
data-model.md §1).

**Independent Test**: Call `deriveTopicGrade` directly with synthetic signal logs and confirm: a
never-attempted topic starts at the school-grade floor; a strong batch (≥90%) at the current grade
returns grade+1 (capped at `gradeCount`); a weak batch (<50%) returns grade-1 (floored at 1); an
average batch (50–89%) or a too-small batch (<5 qualifying signals) returns the unchanged grade;
two competencies fed through the same call site never influence each other's result; a
`gradeCount <= 1` competency always returns 1.

### Tests for User Story 2

- [X] T008 [P] [US2] Create `packages/core/mastery-engine/tests/topic-grade.test.ts` covering, per contracts/derive-topic-grade.api.md and quickstart.md Scenarios 1-7: never-attempted → school-grade floor (including `"P"`/null-mapped-to-1 floors, supplied by the caller as already-resolved integers per the contract); strong (≥90%, ≥5 qualifying signals) → grade+1; weak (<50%) → grade-1; average (50–89%) → unchanged; <5 qualifying signals at the last-used grade → unchanged ("not-started"); ceiling clamp at `gradeCount`; floor clamp at 1; `gradeCount <= 1` → always 1 regardless of signal content; two different `competency.id`s in one shared `signals` array resolve independently (no cross-contamination) when called once per competency.

### Implementation for User Story 2

- [X] T009 [US2] Create `packages/core/mastery-engine/src/topic-grade.ts` implementing `deriveTopicGrade(signals, competency, schoolGradeFloor)` and `export const WEAK_THRESHOLD = 50` exactly per contracts/derive-topic-grade.api.md and data-model.md §1 steps 1-8 (reuses `computeGradeMastery` from `./grade-mastery.js` and `MASTERY_THRESHOLD` from T002 — no new threshold logic duplicated).
- [X] T010 [US2] In `packages/core/mastery-engine/src/index.ts`, add `export { deriveTopicGrade, WEAK_THRESHOLD } from "./topic-grade.js";` and `export { MASTERY_THRESHOLD } from "./grade-mastery.js";`.
- [X] T011 [US2] Run `npm run coverage --workspace packages/core/mastery-engine` and confirm `topic-grade.ts` meets the package's existing 95%+ line/branch gate (ADR-0004); add any branch T008 missed.

**Checkpoint**: `deriveTopicGrade` is complete, pure, and exhaustively tested in isolation — ready for US3 to wire into the real session-start flow.

---

## Phase 5: User Story 3 - Practice-session picker only asks which topics, not which grade (Priority: P1) 🎯 MVP

**Goal**: `GradePicker` shows only topic checkboxes (no grade/level control of any kind) and
resolves each checked topic's grade via `deriveTopicGrade` (US2) once, at "Start session" time —
this is also where US2's adaptation rule becomes observable end-to-end through real session
generation (spec.md User Story 2's Acceptance Scenarios 1-5).

**Independent Test**: Open the picker, confirm no grade control exists; check one or more topics
and start a session; confirm each checked topic's questions were generated at that topic's own
`deriveTopicGrade` result (verified via `composeMixedSession`'s known output for the resolved
`PracticeSessionSelection[]`), with no manual override possible anywhere in this flow.

### Tests for User Story 3

- [X] T012 [P] [US3] In `apps/web/src/components/GradePicker.test.tsx`, replace/extend existing per-operation-`<select>` assertions with: (a) `screen.queryByLabelText(/grade/i)` (or equivalent) is `null` after checking any topic — no grade control of any kind is rendered (spec.md SC-007); (b) seeding `localStorage` so two checked topics derive to different grades (per quickstart.md Scenario 9's shape — e.g. addition → 3 via strong prior signals, multiplication → 1 via weak prior signals) and clicking "Start session" calls `onStart` with `[{ exerciseKey: "addition", grade: 3 }, { exerciseKey: "multiplication", grade: 1 }]`; (c) a never-attempted topic with no school grade set resolves to grade 1 (FR-005's null-floor edge case).
- [X] T013 [P] [US3] In `apps/web/src/App.test.tsx` (or wherever `PracticeApp`/`App` is covered today), confirm `GradePicker` receives the active child's id and that starting a session still reaches `PracticeSession` with a non-empty `selections` array, matching the existing session-start flow's coverage.

### Implementation for User Story 3

- [X] T014 [US3] In `apps/web/src/components/GradePicker.tsx`: replace `gradeByExerciseKey: Record<string, Grade>` local state with `checkedKeys: Set<string>` (checked-ness only); remove the per-operation "Grade" `<label>`/`<select>` block entirely (data-model.md §3); add a required `childId: string` prop; at `handleStart`, call `readMasterySignals(childId)` and `useChildGrade(childId).currentGrade` once, compute `schoolGradeFloor` (`"P"` or `null` → `1`, else the number as-is, per contracts/derive-topic-grade.api.md), and build `PracticeSessionSelection[]` via `exercises.filter(e => checkedKeys.has(e.key)).map(e => ({ exerciseKey: e.key, grade: deriveTopicGrade(signals, e.competency, schoolGradeFloor) }))`.
- [X] T015 [US3] In `apps/web/src/App.tsx`, pass `childId={activeChildId}` to `<GradePicker>` (only rendered when `activeChildId !== null`, already guaranteed by the surrounding conditional).
- [X] T016 [US3] Run `npm test --workspace apps/web -- GradePicker App` and confirm T012/T013 pass; run `npm run coverage --workspace apps/web` and confirm the package stays at/above its existing 70%+ gate (ADR-0004).

**Checkpoint**: User Stories 1, 2, and 3 (the full P1/MVP scope) are complete — a parent sets a school grade once, every topic starts there automatically, and each topic's grade adapts up/down/stays independently across sessions with zero manual grade selection anywhere.

---

## Phase 6: User Story 4 - Home screen shows topic + grade + score together (Priority: P2)

**Goal**: Replace the single hardcoded "Addition mastery 0%" display with one tag per practiced
topic, each showing that topic's name, current (derived) grade, and mastery score — and no tag for
an unpracticed topic.

**Independent Test**: Practice two or more different topics; confirm the main screen shows one tag
per practiced topic, each with its own name/grade/score, and nothing for topics never attempted.

### Tests for User Story 4

- [X] T017 [P] [US4] Create `apps/web/src/components/TopicMasteryTags.test.tsx` (replacing `MasteryDisplay.test.tsx`'s scope) covering: zero signals → zero tags rendered, no error/empty-state text (spec.md User Story 4 AS-3); signals for exactly one topic → exactly one tag showing that topic's label, derived grade, and rounded percentage; signals for two topics → two independently-labeled tags (spec.md AS-2); a topic with fewer than 5 qualifying attempts at its current grade → tag shows a clear "not enough attempts yet" state instead of a bare/misleading percentage (mirroring `computeGradeMastery`'s existing `"not-started"` convention); a multi-competency baseline exercise (e.g. `baseline-counting-quantities`) with signals for only one of its sub-competencies → one tag for that sub-competency's own `competencyLabels` entry, not one for the whole exercise or its other sub-skills.

### Implementation for User Story 4

- [X] T018 [US4] Replace `apps/web/src/components/MasteryDisplay.tsx` with `apps/web/src/components/TopicMasteryTags.tsx` (delete the old file, `git mv` if preferred to preserve history) per data-model.md §3: accept `childId: string`; read `readMasterySignals(childId)`; for every `(exercise, competency)` pair across `exercises`/`exercise.competencies` with at least one matching signal, render a tag with `exercise.competencyLabels?.[competency.id] ?? exercise.label`, `deriveTopicGrade(signals, competency, schoolGradeFloor)` (displayed as `"P"` when `competency.gradeCount <= 1`, else `` `G${grade}` ``), and `computeGradeMastery(signals, competency.id, grade).percentage` (or the not-enough-attempts state when `"not-started"`).
- [X] T019 [US4] In `apps/web/src/App.tsx`, replace the single `<MasteryDisplay mastery={mastery} label={selectedExercise.label} />` call (and its now-unused `selectedExerciseKey`/`mastery`/`allMastery` local state) with `<TopicMasteryTags childId={activeChildId} />`.
- [X] T020 [US4] Run `npm test --workspace apps/web -- TopicMasteryTags App` and confirm T017 passes; confirm no remaining import of the deleted `MasteryDisplay` anywhere (`grep -rn "MasteryDisplay" apps/web/src`).

**Checkpoint**: The home screen reflects real per-topic progress instead of one hardcoded line.

---

## Phase 7: User Story 5 - In-session question shows which skill and grade is being tested (Priority: P2)

**Goal**: Every question shown during a session — including a mixed one interleaving several
topics at different grades — visibly indicates its own topic name and grade.

**Independent Test**: Start a mixed session with topics at different current grades; confirm each
question, as shown, displays the correct topic name and grade for that specific question.

### Tests for User Story 5

- [X] T021 [P] [US5] In `apps/web/src/components/PracticeSession.test.tsx`, add cases: (a) a single-topic session shows that topic's name and grade alongside every question; (b) a mixed session (e.g. addition at grade 3, multiplication at grade 1, per quickstart.md Scenario 11) shows, for every question across the session, the topic name/grade matching that specific question's own `exercise`/`question.grade` — assert against the session's known composition (`composeMixedSession`'s deterministic output for the same `(selections, seed)`), not a spot check of one question.

### Implementation for User Story 5

- [X] T022 [US5] In `apps/web/src/components/PracticeSession.tsx`, add a small visible indicator near the question card (e.g. above `equation-card`/`choice-card`) rendering `` `${exercise.competencyLabels?.[...] ?? exercise.label} · Grade ${question.grade}` `` (or `"P"` when the resolved competency's `gradeCount <= 1`) — both `exercise` and `question` are already resolved locally in this component's render (used today only for mastery-signal routing); no new props or data plumbing needed (data-model.md §3).
- [X] T023 [US5] Run `npm test --workspace apps/web -- PracticeSession` and confirm T021 passes; run `npm run coverage --workspace apps/web` once more to confirm the 70%+ gate still holds across all of this feature's `apps/web` changes.

**Checkpoint**: All five user stories are complete and independently verifiable.

---

## Phase 8: Polish & Cross-Cutting Concerns

**Purpose**: Final consistency pass across the whole feature.

- [X] T024 [P] Run `npm run lint && npm run typecheck` at the `app` workspace root and fix any fallout across every file this feature touched.
- [X] T025 [P] Walk quickstart.md's 12 scenarios end-to-end once against the real app (`npm run dev` in `apps/web`) as a manual sanity pass — not a substitute for T008/T012/T013/T017/T021's automated coverage, just a final human check that the flows feel right (Product Constraints: playful child-facing UI, calm parent-facing profile/report UI).
- [X] T026 Confirm zero remaining references to the old `components/parent/GradeSelector` path or the deleted `MasteryDisplay` component anywhere in `apps/web/src` (`grep -rn "parent/GradeSelector\|MasteryDisplay" apps/web/src`).
- [X] T027 Run the full workspace test+coverage suite (`npm test --workspaces --if-present && npm run coverage --workspaces --if-present`) and confirm every touched package still meets its ADR-0004 gate (95%+ `packages/core/mastery-engine`, 70%+ `apps/web`).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies.
- **Foundational (Phase 2)**: Depends on Setup. T002 blocks US2 (T009). T003 blocks US1 (T006) and T004.
- **User Story 1 (Phase 3)**: Depends on Foundational (T003/T004). Independent of US2-US5.
- **User Story 2 (Phase 4)**: Depends on Foundational (T002). Independent of US1, US3-US5 — testable purely at the `mastery-engine` unit level.
- **User Story 3 (Phase 5)**: Depends on User Story 2 (T009/T010 — `deriveTopicGrade` must exist). Does not depend on US1 (a session can start with no school grade set at all, per FR-005's null-floor case), though US1 is normally done first since both are P1/MVP.
- **User Story 4 (Phase 6)**: Depends on User Story 2 (T009/T010 — `deriveTopicGrade` reused for tag display). Independent of US3/US5.
- **User Story 5 (Phase 7)**: Depends on User Story 3 (T014 — needs `PracticeSessionSelection[]`/mixed sessions with resolved per-topic grades to be meaningfully demonstrable, though the indicator itself only reads already-local `exercise`/`question.grade` data).
- **Polish (Phase 8)**: Depends on every user story being as complete as desired.

### User Story Dependency Graph

```text
Foundational (T002-T004)
  ├─> US1 (T005-T007)              [independent]
  ├─> US2 (T008-T011)              [independent, MVP-critical]
  │     ├─> US3 (T012-T016)        [MVP-critical]
  │     │     └─> US5 (T021-T023)
  │     └─> US4 (T017-T020)
  └─────────────────────────────────> Polish (T024-T027)
```

### Parallel Opportunities

- T002 and T003 (Phase 2) touch unrelated files — run in parallel.
- Once Foundational completes: US1 (Phase 3) and US2 (Phase 4) have no dependency on each other and can proceed in parallel.
- Within US2: T008 (tests) can be written in parallel with drafting T009 (implementation), though T008 should be run against T009 before considering the story done (tests-first is encouraged, not enforced by file dependency here since both land in the same package).
- Once US2 completes: US3 (Phase 5) and US4 (Phase 6) both depend only on US2, not on each other — can proceed in parallel.
- US5 (Phase 7) must wait for US3.

---

## Parallel Example: after Foundational completes

```bash
# Developer/agent A:
Task: "US1 — add GradeSelector to ProfileManager (T005-T007)"

# Developer/agent B:
Task: "US2 — implement and test deriveTopicGrade (T008-T011)"
```

---

## Implementation Strategy

### MVP First (User Stories 1-3)

1. Complete Phase 1 (Setup) and Phase 2 (Foundational).
2. Complete Phase 3 (US1) and Phase 4 (US2) — independent of each other, may be done in either order or in parallel.
3. Complete Phase 5 (US3) — depends on US2.
4. **STOP and VALIDATE**: at this point spec.md's full P1 scope is delivered — a parent sets a
   school grade once, every topic starts there automatically, adapts independently per topic, and
   the picker shows only topic checkboxes. This is a coherent, shippable increment even before
   US4/US5.

### Incremental Delivery

1. Setup + Foundational → ready.
2. US1 + US2 (parallel) → US3 → **MVP delivered** (P1 scope complete).
3. US4 → home screen clarity improvement, independently deployable.
4. US5 → in-session clarity improvement, independently deployable.
5. Polish.

---

## Notes

- [P] tasks touch different files with no dependency on an incomplete task.
- No new persisted data, no `child-export` schema bump, no migration task exists in this list —
  confirmed in plan.md/data-model.md §2 as a deliberate consequence of `deriveTopicGrade` being a
  pure derivation over already-persisted data.
- `mixedSession.ts` and `PracticeSession.tsx`'s answer-submission/mastery-signal-recording logic
  appear in no task above — plan.md's Structure Decision confirms they need no change, since
  `PracticeSessionSelection`'s shape is unchanged (only *who* computes its `grade` field changes).
