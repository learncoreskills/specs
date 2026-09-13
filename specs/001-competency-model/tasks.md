---

description: "Task list template for feature implementation"
---

# Tasks: Competency Model

**Input**: Design documents from `/specs/001-competency-model/` (spec.md, plan.md, research.md,
data-model.md, contracts/competency-model.api.md, quickstart.md)

**Tests**: Included. ADR-0004 sets a hard 95%+ line/branch coverage gate for every
`packages/core/*` package, and Constitution Principle VI (Determinism & Testability,
NON-NEGOTIABLE) requires validation logic to be heavily unit-tested — this is a project-wide
standard, not an ad hoc choice for this feature.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1, User Story 2 = P2)
so each can be implemented and tested independently. All paths are relative to the
`learncoreskills/app` repo (not this `specs` repo).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)

## Path Conventions

Single npm workspace package, per plan.md's Project Structure:
`packages/core/competency-model/{src,tests}` inside the `learncoreskills/app` repo.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the new workspace package.

- [x] T001 Create `packages/core/competency-model/package.json` (name
  `@learncoreskills/competency-model`, `private: true`, zero runtime dependencies, `vitest` +
  `@vitest/coverage-v8` as devDependencies, `test`/`coverage` npm scripts) and
  `packages/core/competency-model/tsconfig.json` extending the workspace root's strict TS config
  (`strict: true`, no implicit `any`, per ADR-0001/0004)
- [x] T002 Add `packages/core/competency-model` to the `workspaces` array in the repo root
  `package.json` (create the root `package.json`/npm workspace if it does not exist yet)
- [x] T003 [P] Add a `vitest.config.ts` in `packages/core/competency-model/` with a coverage
  threshold of 95% lines/branches (`coverage.thresholds.lines = 95`, `branches = 95`), per
  ADR-0004's hard gate for core packages

**Checkpoint**: `npm test --workspace packages/core/competency-model` runs (with zero tests) and
`npm run coverage --workspace packages/core/competency-model` is wired up.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared type definitions both user stories build on.

**⚠️ CRITICAL**: Both user stories add fields/behavior around this same `Competency` type — it
must exist first.

- [x] T004 Define `Subject` (`id: string`, `nameKey: string`) and `Competency` (`id: string`,
  `nameKey: string`, `descriptionKey: string`, `subjectId: string`, `level: 1|2|3|4|5`,
  `tierCount: number`, `prerequisiteIds: string[]`) interfaces in
  `packages/core/competency-model/src/types.ts`, exactly per `data-model.md`'s field tables —
  `nameKey`/`descriptionKey` are translation-key strings, never literal display text (FR-002)
- [x] T005 Create empty `packages/core/competency-model/src/validate.ts` (module scaffold, no
  logic yet) and `packages/core/competency-model/src/index.ts` barrel file re-exporting
  `./types` (US1/US2 add exports to it incrementally)

**Checkpoint**: Types compile under strict mode; both user stories can now build on them
independently.

---

## Phase 3: User Story 1 - Stable target for mastery tracking (Priority: P1) 🎯 MVP

**Goal**: A competency+tier pair is addressable unambiguously, prerequisites are readable but
never block, and malformed data (duplicate ids, dangling references, cycles) is rejected at
validation time rather than silently accepted.

**Independent Test**: Define a handful of competencies (single subject) with mock tiers, run
`validateCompetencyModel`, and confirm valid data passes, prerequisite cycles are rejected, and
prerequisites never gate anything — matches `quickstart.md` Scenarios 1–2 and both edge cases
about zero prerequisites / circular prerequisites.

### Tests for User Story 1

- [x] T006 [P] [US1] Write unit tests in
  `packages/core/competency-model/tests/validate.test.ts` for: unique `id` enforcement
  (`duplicate-competency-id` error), `tierCount` must be an integer `>= 1` (`invalid-tier-count`
  error — including a 1-tier competency being *valid*, per spec edge case), `level` must be an
  integer in `1..5` (`invalid-level` error)
- [x] T007 [P] [US1] Write unit tests in
  `packages/core/competency-model/tests/validate.test.ts` for: a competency with zero
  `prerequisiteIds` validates successfully with no placeholder required (spec edge case), an
  unknown id inside `prerequisiteIds` produces an `unknown-prerequisite-reference` error, and a
  direct or transitive cycle in `prerequisiteIds` (e.g. `a → b → a`) produces a
  `prerequisite-cycle` error naming every competency id in the cycle

### Implementation for User Story 1

- [x] T008 [US1] Implement `detectPrerequisiteCycles(competencies: Competency[]): string[]` in
  `packages/core/competency-model/src/validate.ts` — pure function, returns the ids participating
  in any cycle over the `prerequisiteIds` graph, or `[]` if acyclic (depends on T004; makes T007
  pass)
- [x] T009 [US1] Implement `validateCompetencyModel(subjects, competencies): ValidationResult`
  in `packages/core/competency-model/src/validate.ts` with the `ValidationResult`/`ValidationError`
  union from `contracts/competency-model.api.md`, wiring in: duplicate-id detection,
  `tierCount >= 1` and `level` in `1..5` bounds checks, dangling `prerequisiteIds` detection, and
  `detectPrerequisiteCycles` from T008 (depends on T008; makes T006/T007 pass) — subject-related
  checks (`duplicate-subject-id`, `unknown-subject-reference`) are added in US2 (T013)
- [x] T010 [US1] Implement `findCompetency(competencies: Competency[], id: string): Competency |
  undefined` in `packages/core/competency-model/src/validate.ts` — never throws on a missing id
- [x] T011 [US1] Export `Competency`, `validateCompetencyModel`, `detectPrerequisiteCycles`,
  `findCompetency`, `ValidationResult`, `ValidationError` from
  `packages/core/competency-model/src/index.ts`

**Checkpoint**: User Story 1 is fully functional and testable independently — a single-subject
competency set with prerequisites can be validated, with prerequisites never blocking access
(confirmed by test intent in T007, not by any filtering code — there is none to write).

---

## Phase 4: User Story 2 - Subject- and language-agnostic authoring (Priority: P2)

**Goal**: A second subject (and a second competency in it) can be added as pure data, with zero
change to `types.ts`/`validate.ts`, and malformed subject references are rejected the same way
prerequisite references are in US1.

**Independent Test**: Add a competency for a hypothetical second subject (e.g. "science") to an
already-valid US1 dataset and confirm `validateCompetencyModel` still reports valid with no code
change required — matches `quickstart.md` Scenario 3.

### Tests for User Story 2

- [x] T012 [P] [US2] Write unit tests in
  `packages/core/competency-model/tests/index.test.ts` for: unique `Subject.id` enforcement
  (`duplicate-subject-id` error), a `Competency.subjectId` referencing a non-existent subject
  producing an `unknown-subject-reference` error, and — matching `quickstart.md` Scenario 3 —
  adding a second `Subject` plus a `Competency` referencing it to an existing valid
  mathematics-only dataset still validates successfully using the same imported types/functions
  with no edits to `src/types.ts` or `src/validate.ts`

### Implementation for User Story 2

- [x] T013 [US2] Extend `validateCompetencyModel` in
  `packages/core/competency-model/src/validate.ts` (from T009) with `duplicate-subject-id` and
  `unknown-subject-reference` checks against the `subjects: Subject[]` parameter
- [x] T014 [US2] Export `Subject` from `packages/core/competency-model/src/index.ts` (extends
  T011)

**Checkpoint**: Both user stories are independently functional — US1's dataset still validates
unchanged, and a second subject can be layered in as data only.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the package meets the project's quality bar end-to-end.

- [x] T015 Run `npm run coverage --workspace packages/core/competency-model` and confirm
  `src/validate.ts` and `src/index.ts` are at or above the 95% line/branch threshold from T003;
  add any missing edge-case test to close a gap (ADR-0004)
- [x] T016 [P] Run `npx eslint packages/core/competency-model` and
  `npx tsc --noEmit -p packages/core/competency-model/tsconfig.json`; fix any lint or strict-mode
  type error (ADR-0004: ESLint + Prettier + `strict: true` workspace-wide)
- [x] T017 Walk through every scenario in `quickstart.md` against the finished package (Scenarios
  1–3 plus both edge cases) and confirm each expected outcome holds

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS both user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational only. No dependency on US2.
- **User Story 2 (Phase 4)**: Depends on Foundational; T013 textually extends the
  `validateCompetencyModel` body T009 wrote, so within a solo implementation order T009 before
  T013 — but US2's own tests (T012) and independent test criteria stand on their own and do not
  require US1's tests to exist.
- **Polish (Phase 5)**: Depends on both user stories being complete.

### Parallel Opportunities

- T003 can run alongside T001/T002 (Setup).
- T006 and T007 (both US1 tests, same file but non-overlapping test blocks) can be drafted in
  parallel then merged.
- T012 (US2 tests) can be drafted in parallel with any US1 task once Foundational (Phase 2) is
  done, since it lives in a separate test file.
- T016 can run in parallel with T015/T017 (Polish).

---

## Parallel Example: User Story 1

```bash
# After Phase 2 (Foundational) completes:
Task: "Write unit tests for competency identity & tier validation in tests/validate.test.ts"
Task: "Write unit tests for prerequisite handling (zero prereqs, dangling refs, cycles) in tests/validate.test.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — a single-subject competency model with prerequisite/cycle
   validation is already independently useful and unblocks `004-exercise-plugin-engine` for its
   one V1 competency (`math.addition.mental`).
3. **STOP and VALIDATE**: run `quickstart.md` Scenarios 1–2 and both edge cases.
4. Proceed to Phase 4 (User Story 2) to prove multi-subject extensibility before moving to the
   next spec in the V1 build order (`004-exercise-plugin-engine`).

### Incremental Delivery

1. Setup + Foundational → package scaffolded, types compile.
2. User Story 1 → single-subject validation works, mergeable on its own.
3. User Story 2 → multi-subject extensibility proven, no earlier code touched except the one
   planned extension point (T013).
4. Polish → coverage/lint gates green, quickstart fully walked.
