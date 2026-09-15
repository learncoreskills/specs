---

description: "Task list template for feature implementation"
---

# Tasks: Place Value Mastery Tracking (Grades 1-5)

**Input**: Design documents from `/specs/021-place-value-g1-g5/` (spec.md, plan.md, research.md,
data-model.md, contracts/place-value-plugin.contract.md, quickstart.md)

**Tests**: Included. Every `packages/exercises/*` package carries its own Vitest suite by existing
convention, and Constitution Principle VI (NON-NEGOTIABLE) requires question generation and answer
validation be deterministic and heavily unit-tested; `apps/web` carries its established Vitest +
React Testing Library convention.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1 practice a
place-value skill and see progress, User Story 2 = P2 every topic ramps and auto-adapts, User
Story 3 = P3 parent sees progress in existing reports). All paths are relative to the
`learncoreskills/app` repo (not this `specs` repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Four new `packages/exercises/place-value-*` members, each following
`packages/exercises/number-sense-odd-even`'s (choice-only) or `packages/exercises/mental-addition`'s
(equation-only) existing internal layout (`src/{types,rng,generate,plugin,index}.ts`, `tests/`).
All other changes are edits to existing `apps/web/src` files already designed to be data-driven
over `allCompetencies`/`exercises` arrays — no `packages/core/*` changes.

---

## Phase 1: Setup (Shared Infrastructure)

- [X] T001 Run `npm test --workspaces --if-present` and `npm run typecheck --workspaces
  --if-present` from the `app` repo root to confirm a clean baseline before starting. — Green:
  242 `apps/web` tests + all exercise-package tests pass.

**Checkpoint**: Baseline green.

---

## Phase 2: Foundational (Blocking Prerequisites)

- [X] T002 Verify (no code change expected) that `GradePicker.tsx`, `PracticeSession.tsx`,
  `AdvancementReport.tsx`, `mathematicsRadar.ts`, and `GradeSelector.tsx` require no edits for a
  competency with `targetGrade` in `1 | 3 | 4 | 5` and `gradeCount: 5` — already confirmed generic
  for this exact shape during spec 020's Phase 2; re-verified unchanged here (a concurrent session
  has been editing some of these files for unrelated work, so re-grepped rather than assumed).

**Checkpoint**: Confirmed no blocking foundational work exists.

---

## Phase 3: User Story 1 - Child practices a place-value skill and sees progress (Priority: P1) 🎯 MVP

**Goal**: A child can select any of four new place-value exercise modules, complete a session
with right/wrong feedback, and have a real, sustained-performance mastery score computed and
persisted per competency.

**Independent Test**: Select a single place-value module (e.g. Rounding), complete a session, and
confirm a mastery percentage for its underlying competency is computed and persists across
sessions.

### Implementation for User Story 1

- [X] T003 [P] [US1] Implement `packages/exercises/place-value-understanding`
  (`src/{types,rng,generate,plugin,index}.ts`, mirroring `number-sense-odd-even`'s choice-only
  layout): `competencyIds: ["math.place-value.understanding"]`. `generateQuestion(grade, seed)`
  MUST accept only an integer in `1..5` and throw otherwise. Five levels ramping place-value scope
  per data-model.md (tens/units → hundreds/thousands → millions → decimals); two question kinds,
  `"digit-value"` and `"compose"`, both `"choice"`-style with plausible numeric distractors.
- [X] T004 [P] [US1] Add `packages/exercises/place-value-understanding/tests/*`: determinism,
  invalid-grade throws, grade-1-vs-5 scope ramp, id prefix `place-value-understanding-`,
  `validateAnswer` totality, both question kinds' correctness over many seeds. (depends on T003) —
  Green: 39 tests.
- [X] T005 [P] [US1] Implement `packages/exercises/place-value-powers-of-ten`
  (`src/{types,rng,generate,plugin,index}.ts`, mirroring `mental-addition`'s equation-only
  layout): `competencyIds: ["math.place-value.powers-of-ten"]`. Five levels ramping power of ten
  and number size per data-model.md; `"equation"`-style questions (e.g. `"437 + 100"`), numeric
  `correctAnswer`.
- [X] T006 [P] [US1] Add `packages/exercises/place-value-powers-of-ten/tests/*`: determinism,
  invalid-grade throws, grade-1-vs-5 ramp, id prefix, `validateAnswer` totality, correctness over
  many seeds. (depends on T005) — Green: 48 tests.
- [X] T007 [P] [US1] Implement `packages/exercises/place-value-rounding`
  (`src/{types,rng,generate,plugin,index}.ts`, choice-only layout):
  `competencyIds: ["math.place-value.rounding"]`. Five levels ramping rounding target/precision
  per data-model.md (nearest 10 → 100 → 1,000 → 1 d.p. → 2 d.p.); `"choice"`-style questions with
  plausible rounded-value distractors; MUST apply a fixed round-half-up tie-break for exact-halfway
  values (contract rule 7 / spec.md FR-010).
- [X] T008 [P] [US1] Add `packages/exercises/place-value-rounding/tests/*`: determinism,
  invalid-grade throws, grade-1-vs-5 ramp, id prefix, `validateAnswer` totality, correctness over
  many seeds, and a direct test of the round-half-up tie-break for at least one exact-halfway
  value per level. (depends on T007) — Green: 40 tests.
- [X] T009 [P] [US1] Implement `packages/exercises/place-value-multiply-divide-ten`
  (`src/{types,rng,generate,plugin,index}.ts`, equation-only layout):
  `competencyIds: ["math.place-value.multiply-divide-ten"]`. Five levels ramping operation/power
  of ten per data-model.md; `"equation"`-style questions, numeric `correctAnswer`.
- [X] T010 [P] [US1] Add `packages/exercises/place-value-multiply-divide-ten/tests/*`:
  determinism, invalid-grade throws, grade-1-vs-5 ramp, id prefix, `validateAnswer` totality,
  correctness over many seeds. (depends on T009) — Green: 44 tests.
- [X] T011 [P] [US1] Add the four new `Competency` records to `apps/web/src/curriculum.ts` per
  data-model.md's table, and add them all to `allCompetencies`. Update any test hardcoding
  `allCompetencies.length` (`apps/web/src/hooks/useMastery.test.ts`) to the new total.
- [X] T012 [US1] Add four new `ExerciseDefinition`s to `apps/web/src/exercises.ts` (one per new
  package), each wiring `createSession`/`createMasterySignal`. Unlike spec 020, no per-question-
  kind branching is needed within any single exercise's `createSession` — each of the four is
  either entirely `"choice"` or entirely `"equation"` (research.md). Add the four new workspace
  dependencies to `apps/web/package.json`. (depends on T003, T005, T007, T009, T011) — the
  `exercises.ts`/`registry.ts` wiring and curriculum entries were already in place; the
  `apps/web/package.json` dependency entries and `package-lock.json` were the one gap found and
  fixed while resuming this task.
- [X] T013 [P] [US1] Register the four new plugins in `apps/web/src/registry.ts`'s
  `createRegistry(...)` call. (depends on T003, T005, T007, T009, T011)
- [X] T014 [US1] Update `apps/web/src/components/GradePicker.test.tsx` to confirm the four new
  place-value checkboxes appear. (depends on T012)
- [X] T015 [US1] Add `apps/web/src/components/PracticeSession.test.tsx` cases covering one
  `"choice"`-kind place-value question end to end (e.g. rounding) and one `"equation"`-kind
  place-value question end to end (e.g. powers-of-ten). (depends on T012)
- [X] T016 [US1] Add `apps/web/src/exercises.test.ts` cases directly exercising all four new
  `ExerciseDefinition`s' `createSession`/`createMasterySignal` wiring. (depends on T012)

**Checkpoint**: All four place-value modules are practicable, produce right/wrong feedback, and
persist mastery signals via the existing, unmodified mastery pipeline.

---

## Phase 4: User Story 2 - Every new topic ramps in difficulty and adapts automatically (Priority: P2)

### Implementation for User Story 2

- [X] T017 [P] [US2] Add a `packages/core/mastery-engine/tests/topic-grade.test.ts` case
  parametrized over the four new competencies, asserting `deriveTopicGrade` moves each one up one
  level on a strong simulated signal history and down one level on a weak one, floored/capped at
  1/5. (depends on T011)
- [X] T018 [US2] Add an integration test (in `apps/web/src/components/GradePicker.test.tsx`)
  confirming that starting a place-value topic for the first time generates its first question at
  the child's school-grade floor. (depends on T012) — covered by the same case pattern as spec
  020's equivalent test.

**Checkpoint**: The four new competencies behave exactly like existing Grade 1-5 competencies
under the automatic per-topic progression system.

---

## Phase 5: User Story 3 - Parent sees real place-value progress in existing reports (Priority: P3)

### Implementation for User Story 3

- [X] T019 [P] [US3] Add `apps/web/src/radar/mathematicsRadar.test.ts` cases asserting that
  selecting `currentGrade: 1` includes `math.place-value.understanding` in the "place-value" area;
  `currentGrade: 3` includes `math.place-value.powers-of-ten`; `currentGrade: 4` includes
  `math.place-value.rounding`; `currentGrade: 5` includes
  `math.place-value.multiply-divide-ten` — and that an unattempted competency at the selected
  grade shows `0`, not `"not-applicable-at-grade"`. (depends on T011)
- [X] T020 [US3] Add a case to `apps/web/src/components/parent/AdvancementReport.test.tsx`
  confirming the skill mastery table shows a row for an attempted place-value competency, labeled
  at its correct grade. (depends on T012)

**Checkpoint**: A parent can view place-value mastery through the same radar chart and skill table
used for every other mathematics competency.

---

## Phase 6: Polish & Cross-Cutting Concerns

- [X] T021 [P] Update the reference text/doc comment in `apps/web/src/skillsFrameworkSkills.ts`'s
  mathematics section so it stays textually consistent with the four newly tracked place-value
  competencies (spec.md FR-013). (depends on T011)
- [X] T022 Run `npm run typecheck --workspaces --if-present`, `npm run lint`, and `npm test
  --workspaces --if-present` from the `app` repo root as the final gate. (depends on all
  preceding tasks) — Green: typecheck clean across all 24 workspaces, lint clean, 261 `apps/web`
  tests + all exercise-package tests (including the four new place-value packages) pass.
- [X] T023 Run through `quickstart.md` manually (dev-server smoke test) to confirm the end-to-end
  scenarios behave as documented. — Verified via headless-Chromium walkthrough: activity picker
  shows all four new place-value checkboxes; a Rounding session renders `"choice"`-style tappable
  options at the child's grade; an Add/Subtract Powers of Ten session renders an `"equation"`-style
  numeric input; zero console errors in either session.

---

## Dependencies & Execution Order

```
Phase 1 → Phase 2 → Phase 3 (US1, MVP) → Phase 4 (US2) → Phase 6
                                       ↘ Phase 5 (US3) ↗
```

### Parallel execution examples

- Within Phase 3, T003, T005, T007, T009, T011 (four package implementations + the
  competency-data task) touch entirely disjoint files and can all run in parallel; each package's
  paired test task can start as soon as its own implementation task lands.
- T013 (registry wiring) can run in parallel with T012 (exercises.ts wiring).

## Implementation Strategy

**MVP = Phase 1 + Phase 2 + Phase 3 (User Story 1)**.

---

