---

description: "Task list for Mixed-Operation Practice Sessions & Grade Rename"
---

# Tasks: Mixed-Operation Practice Sessions & Grade Rename

**Input**: Design documents from `/specs/015-mixed-operations-grade-rename/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, quickstart.md (all present)

**Tests**: Included — this repo's constitution (Principle VI, NON-NEGOTIABLE) and every touched
package's existing ADR-0004 95% line/branch coverage gate make tests mandatory, not optional, for
this project.

**Organization**: Tasks are grouped by user story (spec.md) to enable independent implementation
and testing. Phase 2 (Foundational) carries the tier→grade/level→targetGrade rename itself, because
every user story's code depends on the renamed types — this is a rename-and-extend feature, not a
greenfield one, so the "foundational" work here is "make the existing stack say Grade" rather than
new scaffolding.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies on an incomplete task)
- **[Story]**: US1 = mixed sessions (P1, MVP), US2 = single-operation parity (P2), US3 = terminology
  consistency + data continuity (P3)
- All paths are relative to `/home/vboxdev/Dev/learn-core-skills/app` unless prefixed `specs/`
  (relative to `/home/vboxdev/Dev/learn-core-skills/specs`)

---

## Phase 1: Setup

**Purpose**: Confirm the workspace builds before touching anything.

- [x] T001 Run `npm install` at the `app` repo root and `npm run build --workspaces` (or the
  project's existing equivalent) to confirm a clean baseline before the rename begins. No new
  dependencies are introduced by this feature.

---

## Phase 2: Foundational — tier→grade / level→targetGrade rename (Blocking Prerequisites)

**Purpose**: Every user story's code (the picker, the session composer, the migrations) references
`Grade`, `.grade`, `gradeCount`, `targetGrade`, `GradeMastery`, `computeGradeMastery`, and
`isValidGrade` — none of that exists until this phase renames it from `Tier`/`tier`/`tierCount`/
`level`/`TierMastery`/`computeTierMastery`/`isValidTier`. Order follows the dependency chain
bottom-up (data-model.md §1, research.md's inventory): competency-model → plugin-engine →
mastery-engine/daily-practice → the four exercise packages → `apps/web` core.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

### Core packages

- [x] T002 Rename `Competency.tierCount`→`gradeCount` and `Competency.level`→`targetGrade` in
  `packages/core/competency-model/src/types.ts`; rename validate.ts error kinds
  `"invalid-tier-count"`→`"invalid-grade-count"` and `"invalid-level"`→`"invalid-target-grade"` in
  `packages/core/competency-model/src/validate.ts` (data-model.md §1)
- [x] T003 [P] Update `packages/core/competency-model/tests/index.test.ts` and
  `packages/core/competency-model/tests/validate.test.ts` for the T002 field/error-kind renames
  (every `level: 1` fixture → `targetGrade: 1`, every `tierCount` → `gradeCount`, `"invalid-level"`
  → `"invalid-target-grade"`, `"invalid-tier-count"` → `"invalid-grade-count"`)
- [x] T004 Rename `MasterySignal.tier`→`grade` and `Plugin.generateQuestion(tier, seed)`→
  `(grade, seed)` in `packages/core/plugin-engine/src/types.ts`
  (contracts/plugin-engine-and-exercises.api.md)
- [x] T005 Rename `packages/core/plugin-engine/src/tier.ts` to
  `packages/core/plugin-engine/src/grade.ts`: `isValidTier(competency, tier)` →
  `isValidGrade(competency, grade)`; update the export in `packages/core/plugin-engine/src/index.ts`
- [x] T006 [P] Rename `packages/core/plugin-engine/tests/tier.test.ts` to
  `packages/core/plugin-engine/tests/grade.test.ts` and update
  `packages/core/plugin-engine/tests/registry.test.ts` /
  `packages/core/plugin-engine/tests/index.test.ts` for the T004/T005 renames (including
  `level: 1`→`targetGrade: 1` fixture competencies)
- [x] T007 Rename `packages/core/mastery-engine/src/types.ts`'s `TierMastery`→`GradeMastery`
  (`tier: number`→`grade: number`) and `CompetencyMastery.tiers`→`grades` (data-model.md §1)
- [x] T008 Rename `packages/core/mastery-engine/src/tier-mastery.ts` to
  `packages/core/mastery-engine/src/grade-mastery.ts`: `computeTierMastery(signals, competencyId,
  tier)` → `computeGradeMastery(signals, competencyId, grade)`, filter `s.tier === tier` →
  `s.grade === grade`
- [x] T009 Update `packages/core/mastery-engine/src/competency-mastery.ts` to call
  `computeGradeMastery`, iterate `competency.gradeCount`, and build `{ competencyId, percentage,
  grades }`; update `packages/core/mastery-engine/src/index.ts`'s exports
  (`GradeMastery`/`computeGradeMastery`)
- [x] T010 [P] Rename `packages/core/mastery-engine/tests/tier-mastery.test.ts` to
  `packages/core/mastery-engine/tests/grade-mastery.test.ts` and update
  `packages/core/mastery-engine/tests/competency-mastery.test.ts`,
  `packages/core/mastery-engine/tests/rank.test.ts`, and
  `packages/core/mastery-engine/tests/helpers.ts` for the T007–T009 renames
- [x] T011 Update `packages/core/daily-practice/src/types.ts`: `DailySessionBlock.tier`→`grade`,
  `GenerateDailySessionOptions.forcedTier?`→`forcedGrade?` (data-model.md §1)
- [x] T012 Update `packages/core/daily-practice/src/daily-session.ts`:
  `CURRENT_TIER_BLOCK_COUNT`→`CURRENT_GRADE_BLOCK_COUNT`, `deriveCurrentTier`→
  `deriveCurrentGrade` (reads `mastery.grades`, not `mastery.tiers`), `clampSwingTarget`'s
  `tierCount`/`currentTier` params → `gradeCount`/`currentGrade`, `selectSwingTiers`'s
  `tierCount`/`currentTier` locals → `gradeCount`/`currentGrade`, `generateDailySession`'s
  `forcedTier`/`tierCount`/`currentTier`/`swingTiers`/`tiers`/error-message locals renamed to their
  grade equivalents, and each built `DailySessionBlock`'s `tier` field → `grade`
- [x] T013 [P] Update `packages/core/daily-practice/tests/helpers.ts`,
  `packages/core/daily-practice/tests/override.test.ts`,
  `packages/core/daily-practice/tests/review.test.ts`, and
  `packages/core/daily-practice/tests/allocation.test.ts` for the T011/T012 renames

### Exercise packages (each independent of the other three — parallelizable as a group)

- [x] T014 [P] Rename `Tier`→`Grade` and every `tier` field/param→`grade` across
  `packages/exercises/mental-addition/src/types.ts`, `generate.ts` (`isValidTier`→`isValidGrade`,
  `generateTier1`..`generateTier5`→`generateGrade1`..`generateGrade5`,
  `generateAdditionQuestion(tier, seed)`→`(grade, seed)`), `plugin.ts` (`createMasterySignal`'s
  `tier: question.tier`→`grade: question.grade`, `createSession(tier: Tier, seed)`→`(grade: Grade,
  seed)`, `generateQuestion(tier, seed)`→`(grade, seed)`), and `index.ts`'s `Grade` export
- [x] T015 [P] Update `packages/exercises/mental-addition/tests/generate.test.ts` and
  `packages/exercises/mental-addition/tests/plugin.test.ts` for the T014 renames
- [x] T016 [P] Rename `Tier`→`Grade` and every `tier` field/param→`grade` across
  `packages/exercises/mental-subtraction/src/types.ts`, `generate.ts` (`isValidTier`→
  `isValidGrade`, `generateTier1`..`generateTier5`→`generateGrade1`..`generateGrade5`,
  `generateSubtractionQuestion(tier, seed)`→`(grade, seed)`, its
  `` `mental-subtraction-${tier}-${seed}` `` id template → `` `mental-subtraction-${grade}-${seed}` ``),
  `plugin.ts`, and `index.ts`'s `Grade` export
- [x] T017 [P] Update `packages/exercises/mental-subtraction/tests/generate.test.ts` and
  `packages/exercises/mental-subtraction/tests/plugin.test.ts` for the T016 renames
- [x] T018 [P] Rename `Tier`→`Grade` and every `tier` field/param→`grade` across
  `packages/exercises/mental-multiplication/src/types.ts`, `generate.ts` (`isValidTier`→
  `isValidGrade`, `generateSymmetricTier`→`generateSymmetricGrade`, `generateTier5`→
  `generateGrade5`, `generateMultiplicationQuestion(tier, seed)`→`(grade, seed)`), `plugin.ts`, and
  `index.ts`'s `Grade` export
- [x] T019 [P] Update `packages/exercises/mental-multiplication/tests/generate.test.ts` and
  `packages/exercises/mental-multiplication/tests/plugin.test.ts` for the T018 renames
- [x] T020 [P] Rename `Tier`→`Grade` and every `tier` field/param→`grade` across
  `packages/exercises/mental-division/src/types.ts`, `generate.ts` (`isValidTier`→`isValidGrade`,
  `generateSymmetricTier`→`generateSymmetricGrade`, `generateTier5`→`generateGrade5`,
  `generateDivisionQuestion(tier, seed)`→`(grade, seed)`), `plugin.ts`, and `index.ts`'s `Grade`
  export
- [x] T021 [P] Update `packages/exercises/mental-division/tests/generate.test.ts` and
  `packages/exercises/mental-division/tests/plugin.test.ts` for the T020 renames

### `apps/web` core (depends on every package above)

- [x] T022 Rename `Tier`→`Grade` in `apps/web/src/exercises.ts`:
  `NormalizedQuestion.tier`/`NormalizedSession.tier`→`.grade`, `ExerciseDefinition.createSession(tier,
  seed)`→`(grade, seed)`, and each of the four per-operation `createSession` bodies' `tier`
  references → `grade` (data-model.md §1)
- [x] T023 Update `apps/web/src/curriculum.ts`: `level: 1` → `targetGrade: 1` on all four
  `Competency` literals (`mentalAdditionCompetency`, `mentalSubtractionCompetency`,
  `mentalMultiplicationCompetency`, `mentalDivisionCompetency`)
- [x] T024 Update `apps/web/src/radar/mathematicsRadar.ts`: `c.level === currentGrade` →
  `c.targetGrade === currentGrade` (data-model.md §0/§1 — keep `currentGrade`, the child's own
  real grade, unchanged; only the `Competency` field name changes)
- [x] T025 [P] Update `apps/web/src/radar/mathematicsRadar.test.ts` for the T023/T024 renames
  (`level: 1` fixture → `targetGrade: 1`)

**Checkpoint**: Every package builds and its existing tests pass under the new `Grade`/`targetGrade`
names, with no behavioral change yet to session composition or the picker UI. User story
implementation can now begin.

---

## Phase 3: User Story 1 - Practice several operations together in one session (Priority: P1) 🎯 MVP

**Goal**: A child can check 2+ operations in the picker and get one 10-question session mixing
questions from all of them, interleaved.

**Independent Test**: Check two or more operations, start a session, and observe 10 total
questions drawn from more than one checked operation in a shuffled (not blocked) order.

### Tests for User Story 1

- [x] T026 [P] [US1] Write `apps/web/src/mixedSession.test.ts`: for 2, 3, and 4 checked
  operations, asserts `composeMixedSession` returns exactly 10 questions total, every checked
  operation is represented at least once, the same `(selections, seed)` always returns a
  deep-equal result (determinism, Constitution Principle VI), and the per-operation ordering is not
  a rigid contiguous block for at least some seeds (contracts/mixed-session-composer.api.md,
  quickstart.md Scenario 1)

### Implementation for User Story 1

- [x] T027 [US1] Create `apps/web/src/mixedSession.ts` implementing `composeMixedSession(selections:
  PracticeSessionSelection[], seed: number): NormalizedSession` per
  contracts/mixed-session-composer.api.md: round-robin-allocate 10 questions across `selections` in
  fixed order `["addition","subtraction","multiplication","division"]` filtered to the checked
  ones (research.md #2); for each selection call that operation's existing `createSession(grade,
  seed)` and take its first *k* questions; concatenate in fixed order and apply one seeded
  Fisher-Yates shuffle (reusing the `mulberry32`-style local-RNG pattern already used in each
  exercise package, research.md #3); throw if `selections` is empty or has a duplicate
  `exerciseKey`
- [x] T028 [US1] Rename `apps/web/src/components/TierPicker.tsx` to
  `apps/web/src/components/GradePicker.tsx`: replace the single `<select id="exercise-select">`
  with one checkbox per operation (reusing the existing `exercises` array/order); for each checked
  operation, show a "Grade" `<select>` (values 1..that operation's `competency.gradeCount`,
  default 1) in place of the old single global `<select id="tier-select">`; `onStart` now receives
  `PracticeSessionSelection[]` (data-model.md §4)
- [x] T029 [P] [US1] Rename `apps/web/src/components/TierPicker.test.tsx` to
  `apps/web/src/components/GradePicker.test.tsx` and update for T028: checking multiple operations
  reveals a grade selector per checked operation, `onStart` is called with the corresponding
  `PracticeSessionSelection[]`, and option text reads "Grade" not "Tier"
- [x] T030 [US1] Update `apps/web/src/components/PracticeSession.tsx`: replace the single
  `exerciseKey`/`tier` props with `selections: PracticeSessionSelection[]`; build the session via
  `composeMixedSession(selections, Date.now())` instead of calling one exercise's `createSession`
  directly; route each answered question's `handleSubmit` to the originating exercise's own
  `createMasterySignal` (via `question.raw`'s existing shape, data-model.md §3) so mixed-operation
  answers are still tagged with the right `competencyId`
- [x] T031 [P] [US1] Update `apps/web/src/components/PracticeSession.test.tsx` for the T030 prop
  change (`selections={[...]}` instead of `tier={...}`/`exerciseKey={...}`), plus a new
  multi-operation end-to-end case asserting mixed-session questions from 2+ operations each record
  a `MasterySignal` with the correct `competencyId`
- [x] T032 [US1] Update `apps/web/src/App.tsx`: `Screen`'s session variant carries `selections:
  PracticeSessionSelection[]` instead of `exerciseKey`/`tier`; wire `GradePicker`'s `onStart` to
  set that screen state and pass `selections` through to `PracticeSession`
- [x] T033 [P] [US1] Update `apps/web/src/App.test.tsx` for the T032 renames, including its
  existing "no Tier text visible" regression assertion (now asserting "Grade" appears and "Tier"
  does not)

**Checkpoint**: A child can check 2+ operations and complete a real, mixed 10-question session
end-to-end in the browser. MVP deliverable.

---

## Phase 4: User Story 2 - Practice a single operation exactly as before (Priority: P2)

**Goal**: Checking exactly one operation behaves identically to today's single-operation session;
checking zero operations cannot start a session.

**Independent Test**: Check exactly one operation, start a session, and confirm it is
indistinguishable from today's single-operation session (10 questions, all one operation, that
operation's own grade). Separately, confirm unchecking every operation prevents starting a session.

### Tests for User Story 2

- [x] T034 [P] [US2] Add a parity case to `apps/web/src/mixedSession.test.ts`:
  `composeMixedSession([{ exerciseKey, grade }], seed)` deep-equals calling that exercise's own
  `createSession(grade, seed)` directly (same 10 questions, same order) — contracts/mixed-session-
  composer.api.md, quickstart.md Scenario 2, spec.md SC-002
- [x] T035 [P] [US2] Add a case to `apps/web/src/components/GradePicker.test.tsx`: with zero
  operations checked, the "Start session" control is disabled/cannot be activated; checking one
  operation enables it (spec.md FR-002, User Story 2 AS-2)

### Implementation for User Story 2

- [x] T036 [US2] In `apps/web/src/mixedSession.ts` (from T027), ensure the single-selection case
  skips the shuffle step entirely (nothing to interleave) so T034's parity assertion holds exactly
  — implement this now if T027 did not already guarantee it
- [x] T037 [US2] In `apps/web/src/components/GradePicker.tsx` (from T028), disable the "Start
  session" button (or otherwise block `onStart`) whenever the checked-operations count is 0
  (spec.md FR-002)

**Checkpoint**: Both single- and zero-operation edge cases are covered; existing single-operation
muscle memory is fully preserved.

---

## Phase 5: User Story 3 - See "Grade" consistently, with progress preserved (Priority: P3)

**Goal**: No practice-session UI says "Tier"; a child's mastery history and target-grade placement
recorded before this change are unchanged after it.

**Independent Test**: Confirm no practice-session screen shows "Tier"; load a pre-change child
profile and confirm its mastery percentages are unchanged.

### Tests for User Story 3

- [x] T038 [P] [US3] Write a migration test in `apps/web/src/storage/masterySignals.test.ts`: an
  old-shape (`tier`) record read via `readMasterySignals` comes back with `.grade` set and no
  `.tier`; re-reading an already-migrated record is a no-op (idempotent); a log containing a mix of
  old- and new-shape records migrates only the old ones (quickstart.md Scenario 5, spec.md
  FR-011/FR-012)
- [x] T039 [P] [US3] Extend `packages/core/child-export/src/parse.test.ts`: parsing the new
  `v3.json` fixture succeeds as-is; parsing the existing `v1.json`/`v2.json` fixtures now migrates
  all the way to v3 (`.grade`, not `.tier`, on every signal), extending rather than replacing the
  existing v1→v2 coverage (quickstart.md Scenario 6)

### Implementation for User Story 3

- [x] T040 [US3] Add a private `migrateStoredSignal` helper in
  `apps/web/src/storage/masterySignals.ts` and apply it to every element inside
  `readMasterySignals` right after `JSON.parse`: an object with a numeric `tier` and no `grade` is
  copied to `{ ...rest, grade: tier }` (dropping `tier`); anything else passes through unchanged
  (data-model.md §2a)
- [x] T041 [US3] Add `ChildExportFileV3` to `packages/core/child-export/src/types.ts`
  (`masterySignals: MasterySignal[]` now grade-shaped) and bump `CURRENT_SCHEMA_VERSION` to `3`
  (contracts/child-export-v3.api.md)
- [x] T042 [US3] Register a `{ fromVersion: 2, migrate }` step in
  `packages/core/child-export/src/migrations.ts` that maps every `masterySignals[i].tier` to
  `.grade` (spreading the rest of each signal unchanged), alongside the existing `fromVersion: 1`
  step, so `parse.ts`'s existing migration-chain loop carries a v1 file all the way to v3 with no
  change to that loop itself (data-model.md §2b)
- [x] T043 [US3] Update `packages/core/child-export/src/serialize.ts`'s `serializeChildExport`
  return type to `ChildExportFileV3` (body unchanged — it already passes `masterySignals` through
  as given)
- [x] T044 [US3] Add `packages/core/child-export/tests/fixtures/v3.json`, mirroring
  `v1.json`/`v2.json`'s existing sample content but with `schemaVersion: 3` and `grade` (not
  `tier`) in each signal
- [x] T045 [P] [US3] Update `packages/core/child-export/src/serialize.test.ts` for the T041/T043
  renames (`tier: 1` fixture → `grade: 1`, expected return `schemaVersion: 3`)
- [x] T046 [P] [US3] Update `apps/web/src/io/exportChild.test.ts`,
  `apps/web/src/io/importChild.test.ts`, and
  `apps/web/src/components/parent/ImportConflictDialog.test.tsx` for the T040–T045 renames
- [x] T047 [US3] Update `apps/web/src/components/parent/AdvancementReport.tsx`:
  `mastery.tiers.every(...)` → `mastery.grades.every(...)` (data-model.md §1)
- [x] T048 [P] [US3] Update `apps/web/src/components/parent/AdvancementReport.test.tsx`,
  `apps/web/src/hooks/useMastery.test.ts`, and `apps/web/src/components/MasteryDisplay.test.tsx`
  for the T007/T009/T047 `CompetencyMastery.grades` rename (and the "level 1" comment in
  AdvancementReport.test.tsx → "target grade 1")

**Checkpoint**: No practice-session-facing text says "Tier"; a child profile carrying pre-change
data (live localStorage or an imported older export file) loads with identical mastery numbers and
history after the change.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Close out the rename cleanly and confirm nothing was missed or broken.

- [x] T049 Grep `packages/` and `apps/web/src` for any remaining `tier`/`Tier` identifier outside
  the intentionally-untouched `SkillsFrameworkTier`/`.competency-tier*`/spec-013 surface
  (research.md #7); fix any occurrence missed by Phases 2–5
- [x] T050 Run `npm test --workspaces` (or each touched package's own `npm test`/`npm run
  coverage`) and confirm every touched package still meets its existing 95% line/branch coverage
  gate (ADR-0004)
- [x] T051 Walk through quickstart.md's Scenarios 1–7 end-to-end (as committed tests, or manually
  where a scenario is UI-only) and confirm all pass
- [X] T052 [P] Update `specs/001-competency-model/spec.md`, `specs/002-mental-addition-exercise/
  spec.md`, `specs/003-mastery-engine/spec.md`, `specs/004-exercise-plugin-engine/spec.md`,
  `specs/005-daily-practice/spec.md`, and `specs/014-mental-subtraction-multiplication-division-
  exercise/spec.md`'s prose/FR language from "tier"/"Tier" to "grade"/"Grade" and "target Level" to
  "target Grade", per this feature's spec.md FR-008/FR-009, so the spec corpus itself stays
  consistent with the shipped implementation (paths relative to the `specs` repo) — re-checked
  while auditing all features for pending work: none of these six files contain "tier" or "target
  level" language any more (verified via case-insensitive grep), so this was already satisfied by
  other edits; no content change needed here, just marking it done.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup. BLOCKS every user story — nothing in US1/US2/US3
  compiles against `Grade`/`targetGrade` until this phase lands.
- **User Story 1 (Phase 3)**: Depends on Phase 2. Delivers the MVP on its own.
- **User Story 2 (Phase 4)**: Depends on Phase 2 and on `mixedSession.ts`/`GradePicker.tsx`
  existing (T027/T028 from Phase 3) — its tasks are guards/parity checks on top of US1's new code,
  not a parallel track, since there is nothing to guard until US1 exists.
- **User Story 3 (Phase 5)**: Depends only on Phase 2 (the rename) — its migration and label-
  consistency work does not depend on US1/US2 and could, in principle, run in parallel with Phase
  3/4 by a second contributor, though it is listed after them here in priority order.
- **Polish (Phase 6)**: Depends on Phases 2–5 all being complete.

### Within Each Phase

- Tests are written alongside/just before their corresponding implementation task and MUST fail
  first where the task introduces new behavior (T026 before T027; T038/T039 before T040/T042).
- Within Phase 2, the four exercise-package groups (T014–T021) are mutually independent and
  parallelizable; everything in Phase 2 must still complete before any `apps/web` core task
  (T022–T025), since those import from every package above.

### Parallel Opportunities

- Phase 2: T003, T006, T010, T013 (test-update tasks) are each parallelizable once their
  corresponding src rename lands; the four exercise-package pairs (T014/T015, T016/T017,
  T018/T019, T020/T021) are parallelizable against each other as a whole group.
- Phase 3: T026 (test) can be written in parallel with early T027 work (though it must fail first,
  per TDD); T029, T031, T033 (test-update tasks) are each parallelizable once their corresponding
  implementation task lands.
- Phase 5: T038/T039 (tests) are independent of each other; T045, T046, T048 (test-update tasks)
  are mutually parallelizable once their corresponding implementation tasks land.

---

## Parallel Example: Phase 2 exercise packages

```bash
# Once T002-T013 (core packages) are done, the four exercise packages can proceed together:
Task: "Rename Tier->Grade across packages/exercises/mental-addition/src/*.ts (T014)"
Task: "Rename Tier->Grade across packages/exercises/mental-subtraction/src/*.ts (T016)"
Task: "Rename Tier->Grade across packages/exercises/mental-multiplication/src/*.ts (T018)"
Task: "Rename Tier->Grade across packages/exercises/mental-division/src/*.ts (T020)"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup.
2. Complete Phase 2: Foundational rename (CRITICAL — blocks everything).
3. Complete Phase 3: User Story 1 (mixed sessions).
4. **STOP and VALIDATE**: check 2+ operations in the browser, confirm a real mixed 10-question
   session works end-to-end.
5. Demo if ready — this is already the feature's core value (spec.md).

### Incremental Delivery

1. Setup + Foundational → renamed foundation, no behavior change yet, all existing tests green
   under new names.
2. + User Story 1 → mixed sessions work (MVP).
3. + User Story 2 → single-operation parity and the zero-operation guard are explicitly verified.
4. + User Story 3 → "Tier" is gone from the UI, and pre-change data survives the change.
5. + Polish → full-repo consistency sweep, coverage confirmed, spec corpus updated to match.

---

## Notes

- [P] tasks touch different files with no dependency on an incomplete task.
- [Story] labels map each Phase 3+ task to spec.md's User Story 1/2/3 for traceability.
- Commit after each task or logical group, per this repo's existing per-feature-branch convention
  (Development Workflow) — though this repo's actual practice has been direct commits to `main`
  per feature (no long-lived feature branches in its git history); follow whichever the
  implementer confirms is still current practice.
- Avoid: renaming `SkillsFrameworkTier`/`.competency-tier*` (spec 013) — explicitly out of scope,
  research.md #7.
