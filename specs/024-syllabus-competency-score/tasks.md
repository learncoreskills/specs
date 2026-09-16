---

description: "Task list template for feature implementation"
---

# Tasks: Mathematics Syllabus View & Competency Grade Score

**Input**: Design documents from `/specs/024-syllabus-competency-score/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/mastery-engine.md, quickstart.md

**Tests**: Included — plan.md's Constitution Check makes Principle VI (Determinism & Testability)
a hard gate ("MUST be unit-tested at the same rigor as the existing `mastery-engine` package,
95% coverage convention"), and quickstart.md's validation steps are test-driven.

**Organization**: Tasks are grouped by user story. All three user stories share the same
underlying score/threshold engine (Phase 2), so Phase 2 is larger than usual — the UI-facing
phases (3-5) are thin by comparison, mostly wiring.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Existing monorepo layout (no new packages): `app/packages/core/mastery-engine/`,
`app/packages/core/competency-model/`, `app/apps/web/src/`. All paths below are relative to the
`app/` repo root.

---

## Phase 1: Setup

**Purpose**: No project initialization needed — this feature extends existing packages with no
new dependencies (plan.md Technical Context). Phase 1 is a single grounding task.

- [X] T001 Run `grep -rn "MIN_ATTEMPTS_FOR_PERCENTAGE\|MAX_ATTEMPTS_CONSIDERED" app/apps/web app/packages` from repo root to confirm these two `grade-mastery.ts` internals are truly unexported/unused outside the package (contracts/mastery-engine.md Compatibility note), before renaming them in Phase 2.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The single replacement scoring/threshold engine every user story depends on
(FR-004–FR-007, FR-012–FR-014). Per FR-005, this MUST land as one in-place replacement, not a
parallel gate — no user story UI work should start until this phase is green.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

### Data model: scoreInputs config

- [X] T002 [P] In `packages/core/competency-model/src/types.ts`, add `export interface CompetencyScoreInput { kind: "activity" | "competency"; id: string; weight?: number; }` and add an optional field `scoreInputs?: CompetencyScoreInput[];` to `Competency`, per data-model.md's schema. Keep all existing fields unchanged (additive-only, per contracts/mastery-engine.md).
- [X] T003 [P] [US1] In `packages/core/competency-model/src/index.ts`, export the new `CompetencyScoreInput` type alongside the existing `Subject`/`Competency` exports.
- [X] T004 In `packages/core/competency-model/src/validate.ts`, extend `ValidationError` with three new variants and validate them inside `validateCompetencyModel`: `{ kind: "invalid-score-input-weight"; competencyId: string; inputId: string; weight: number }` when a `scoreInputs[].weight` is present and not `> 0` (data-model.md validation rule); `{ kind: "unknown-score-input-competency"; competencyId: string; inputId: string }` when a `kind: "competency"` input's `id` doesn't resolve via `findCompetency` against the full competency set; `{ kind: "unknown-score-input-activity"; competencyId: string; inputId: string }` when a `kind: "activity"` input's `id` doesn't match any known exercise key — accept the known-activity-keys list as a new parameter on `validateCompetencyModel` (e.g. `validateCompetencyModel(subjects, competencies, knownActivityKeys: string[])`) since `competency-model` has no access to `apps/web`'s `exercises.ts`; update the one call site accordingly.
- [X] T005 In `packages/core/competency-model/tests/` (create `validate.test.ts` additions or extend the existing validate test file — check for one first with `ls packages/core/competency-model/tests/`), add unit tests for T004's three new validation rules: a `weight <= 0` triggers `invalid-score-input-weight`; a `kind: "competency"` input referencing a nonexistent id triggers `unknown-score-input-competency`; a `kind: "activity"` input referencing a key absent from the passed `knownActivityKeys` triggers `unknown-score-input-activity`; a valid `scoreInputs` config (both kinds, valid ids, positive weights) produces zero errors.

### Scoring engine: Competency Grade Score (FR-006/FR-007)

- [X] T006 [US1] Create `packages/core/mastery-engine/src/competency-score.ts` exporting `export type CompetencyGradeScore = { status: "not-evaluable" } | { status: "evaluable"; score: number; attemptsConsidered: number };` and `export function computeCompetencyGradeScore(signals: MasterySignal[], competency: Competency, grade: number, allCompetencies: Competency[]): CompetencyGradeScore`, per contracts/mastery-engine.md's exact signature. Implementation per research.md §3: if `competency.scoreInputs` is empty/undefined, return `{ status: "not-evaluable" }` (data-model.md validation rule — never invents inputs, never throws). Otherwise for each input: a `kind: "activity"` input's score = that activity's own attempt-based percentage at `grade` (reuse the existing recent-window signal aggregation, scoped to attempts whose signal matches that activity, not the whole competency — mirror `computeGradeMastery`'s windowing logic rather than importing it directly, since it returns a full `GradeMastery` shape keyed by competency, not activity); a `kind: "competency"` input's score = `computeCompetencyGradeScore` recursively on that referenced competency at the same `grade` (cycles are a validated-away precondition per `detectPrerequisiteCycles`, not a runtime guard here). Final score = `Σ(input.score × (input.weight ?? equalShare)) / Σ(input.weight ?? equalShare)` where `equalShare = 1` for every input when no input in the set has an explicit `weight` (equal-weight default, FR-007). A recursive `kind: "competency"` input that itself resolves to `"not-evaluable"` contributes a score of 0 to the weighted sum (never propagates as an error, consistent with "no evaluable score defaults to unpassed, never to an error state").
- [X] T007 [US1] Add a code comment above `computeCompetencyGradeScore` in `competency-score.ts` explicitly labeling the equal-weight default and weighted-combination formula as provisional (FR-012, research.md §6) — same convention as the constants comment in T009.
- [X] T008 [P] [US1] Create `packages/core/mastery-engine/tests/competency-score.test.ts`. Reuse the existing `makeSignals` helper convention from `packages/core/mastery-engine/tests/helpers.ts`. Cover, per quickstart.md §2 and data-model.md: (a) two activity inputs, equal weight (default, no `weight` set) — score is their simple average; (b) one activity + one prerequisite-competency input, explicit unequal weights — score matches `Σ(score×weight)/Σ(weight)` hand-computed; (c) a two-level-deep prerequisite chain — recursive resolution terminates and matches a hand-computed expected value; (d) a competency with empty/undefined `scoreInputs` — returns `{ status: "not-evaluable" }`, never throws; (e) a `kind: "competency"` input whose own score is `"not-evaluable"` — contributes 0 to the weighted sum rather than propagating not-evaluable upward.

### Threshold/window rule replacement (FR-004/FR-005, single gate)

- [X] T009 [US1] In `packages/core/mastery-engine/src/grade-mastery.ts`: change `export const MASTERY_THRESHOLD = 90;` to `export const MASTERY_THRESHOLD = 80; // provisional, FR-012`. Replace the internal `MIN_ATTEMPTS_FOR_PERCENTAGE = 5` and `MAX_ATTEMPTS_CONSIDERED = 50` constants with `export const FAST_PASS_ATTEMPTS = 20; // provisional, FR-012` and `export const ROLLING_WINDOW = 50; // provisional, FR-012 (was MAX_ATTEMPTS_CONSIDERED)`, both now exported per contracts/mastery-engine.md. Rewrite `computeGradeMastery`'s body per FR-004's exact rule: fewer than `FAST_PASS_ATTEMPTS` (20) total relevant signals → `{ competencyId, grade, percentage: "not-started", attemptsConsidered: relevant.length, mastered: false }`; otherwise take the most-recent-20 signals (by timestamp) and compute their percentage — if `>= MASTERY_THRESHOLD` (80), `mastered: true` using that 20-signal percentage; otherwise fall back to the most-recent `ROLLING_WINDOW` (50, or fewer if fewer exist) signals' percentage, `mastered: (that percentage) >= MASTERY_THRESHOLD`, and use that rolling percentage (not the 20-signal one) as the returned `percentage`/`attemptsConsidered` in the fallback branch. Keep the function's signature (`signals, competencyId, grade) => GradeMastery`) and `GradeMastery`'s shape completely unchanged (contracts/mastery-engine.md: "behavior contract change...not a type/shape change").
- [X] T010 In `packages/core/mastery-engine/src/types.ts`, update the two doc comments on `GradeMastery` that hardcode the old numbers: `percentage`'s comment ("not-started" when fewer than 5 attempts) → fewer than 20 (`FAST_PASS_ATTEMPTS`); `attemptsConsidered`'s comment (`min(10, total)`) → `min(50, total)` matching `ROLLING_WINDOW`; `mastered`'s comment (`>= 90`) → `>= 80` (`MASTERY_THRESHOLD`).
- [X] T011 [P] In `packages/core/mastery-engine/src/index.ts`, add `FAST_PASS_ATTEMPTS`, `ROLLING_WINDOW`, and `computeCompetencyGradeScore`/`CompetencyGradeScore` to the existing export list alongside `computeGradeMastery`/`MASTERY_THRESHOLD`.
- [X] T012 [US1] Rewrite `packages/core/mastery-engine/tests/grade-mastery.test.ts` for the new rule, per quickstart.md §1 and spec.md Edge Cases: fewer than 20 attempts → `"not-started"`/`mastered: false` (SC-003); exactly 20 attempts, most-recent-20 all correct (100% ≥ 80%) → `mastered: true` (fast pass); most-recent-20 at 15/20 = 75% (< 80%, fails fast pass) but a last-50 rolling average ≥ 80% → `mastered: true` (rolling fallback, spec.md's explicit 15/20-but-50-average edge case); a previously-passing signal log with enough additional low-scoring attempts appended to drag the last-50 average below 80% → `mastered: false` (SC-004, revert-on-regression); confirm `attemptsConsidered` reflects whichever window (20 or up to 50) actually produced the returned `percentage`. Delete/replace any assertions pinned to the old 90%/5-attempt behavior.

### Downstream consumers pick up the new rule automatically (no parallel gate, FR-005)

- [X] T013 In `packages/core/mastery-engine/src/topic-grade.ts`, update the doc comment referencing `MASTERY_THRESHOLD` behavior (">=MASTERY_THRESHOLD moves up one grade... 'not-started' (fewer than 5 qualifying attempts)") to say "fewer than 20 qualifying attempts", matching the new rule it now inherits transitively from T009. No logic change — `deriveTopicGrade` already reads `MASTERY_THRESHOLD`/`gradeMastery.percentage` by reference (research.md §2, spec.md Assumptions: `WEAK_THRESHOLD`/grade-down unaffected).
- [X] T014 [P] Run `npm run test --workspace=@learncoreskills/mastery-engine -- topic-grade` and confirm `topic-grade.test.ts` still passes unmodified against the new threshold (its own fixtures may need attempt counts bumped to 20+ if any currently rely on the old 5-attempt minimum to reach a mastered/not-mastered branch — inspect and fix fixtures in `packages/core/mastery-engine/tests/topic-grade.test.ts` only if a test that previously exercised "mastered" or "not-started" now falls into the wrong branch under the 20-attempt floor).
- [X] T015 [P] Run `npm run test --workspaces --if-present` from `app/` and fix any now-failing fixtures (attempt counts below 20, or percentages between the old 90% and new 80% asserted as not-mastered) in the consumer test suites identified by research.md/plan.md: `packages/core/daily-practice/tests/` (daily-session.ts), `apps/web/src/hooks/useMastery.ts` (no dedicated test file expected — verify), `apps/web/src/radar/mathematicsRadar.ts` and its test, `apps/web/src/components/TopicMasteryTags.test.tsx`, `apps/web/src/components/GradePicker.test.tsx`, `apps/web/src/report/skillTable.ts` and its test. Per FR-005/contracts/mastery-engine.md, no call-site code changes should be needed in any of these files — only test fixture data, if any fixture's attempt count or percentage sits in the gap between the old and new rules.

**Checkpoint**: Foundation ready — `computeGradeMastery` and `computeCompetencyGradeScore` are
both correct, tested, and the sole source of pass/mastery truth. User story UI work can now begin.

---

## Phase 3: User Story 1 - Browse the syllabus for my grade (Priority: P1) 🎯 MVP

**Goal**: A child opens the Mathematics subject page and sees every competency for their current
grade, each labeled Passed or Not yet.

**Independent Test**: Open the Mathematics subject page as a child profile with an assigned
school grade and existing practice history; confirm every competency targeted at that grade
appears exactly once, labeled Passed/Not yet matching actual practice history.

### Curriculum data: populate scoreInputs (FR-006/FR-010)

- [X] T016 [US1] In `apps/web/src/curriculum.ts`, add a `scoreInputs` array to every one of the 26 competencies in `allCompetencies` (FR-006, and contracts/mastery-engine.md: "`curriculum.ts` is expected to populate this for every competency as part of this feature's implementation work"). For a competency with exactly one matching `ExerciseDefinition` in `apps/web/src/exercises.ts` (the common case — cross-reference `exercises[].competency`/`.competencies`), set `scoreInputs: [{ kind: "activity", id: "<that exercise's key>" }]` (single input, equal-weight default trivially applies). For competencies with an existing soft `prerequisiteIds` entry (e.g. `mentalAdditionCompetency` → `math.addition.baseline-concrete`; `mentalSubtractionCompetency` → both `math.addition.mental` and `math.addition.baseline-concrete`; `mentalDivisionCompetency` → `math.multiplication.mental`), include both the activity input and a `{ kind: "competency", id: "<prerequisiteId>" }` input for each listed prerequisite, all at equal weight (no explicit `weight` field) per FR-007's default. Every `activity`-kind id must be a real `exercises[].key`; every `competency`-kind id must be a real `Competency.id` in `allCompetencies` — cross-check against T004's new validation so a typo fails the existing validation call site rather than silently producing "not-evaluable".
- [X] T017 In `apps/web/src/curriculum.ts` (or wherever `validateCompetencyModel` is currently invoked — grep for the call site first), update the call to pass the new `knownActivityKeys` parameter from T004, e.g. `exercises.map(e => e.key)` from `exercises.ts`; run it (via existing test/startup path) and fix any validation errors it surfaces against T016's new `scoreInputs` data.

### Pass Status + Syllabus data projection

- [X] T018 [P] [US1] Create `apps/web/src/syllabus.ts` exporting `export type PassStatus = "passed" | "not-yet";`, `export interface SyllabusEntry { competency: Competency; passStatus: PassStatus; }`, `export interface SyllabusGrade { grade: "P" | 1 | 2 | 3 | 4 | 5; entries: SyllabusEntry[]; }` per data-model.md, plus a pure function `export function buildSyllabusGrade(signals: MasterySignal[], allCompetencies: Competency[], grade: "P" | 1 | 2 | 3 | 4 | 5): SyllabusGrade` that filters `allCompetencies` to `targetGrade === grade` (FR-001, FR-010 — no hardcoded per-grade list), and for each computes `passStatus` via `computeGradeMastery(signals, competency.id, <internal grade to score>).mastered ? "passed" : "not-yet"`. Use grade `1` as the internal grade to score for every `targetGrade` (competencies are scored at their own internal grade tiers per `gradeCount`, and the syllabus view scores "how the child is doing on this competency" using the same internal grade the practice flow would currently select — reuse `deriveTopicGrade(signals, competency, schoolGradeFloor)` from `@learncoreskills/mastery-engine` to pick that internal grade per competency, with `schoolGradeFloor` derived the same way `GradePicker.tsx`/`TopicMasteryTags.tsx` already do: `schoolGrade === "P" || schoolGrade === null ? 1 : schoolGrade`). A competency whose `gradeCount <= 1` (baseline tier) is always scored at internal grade `1`.
- [X] T019 [P] [US1] Create `apps/web/src/syllabus.test.ts` covering `buildSyllabusGrade`: a grade with multiple competencies returns one `SyllabusEntry` per matching competency, in `allCompetencies` order; a competency the child has never practiced (no matching signals) → `"not-yet"` (spec.md AS-2, SC-003); a competency with a signal log producing `mastered: true` per the new `computeGradeMastery` rule → `"passed"` (AS-3); a grade with zero matching competencies → `entries: []` (Edge Cases, no error); a competency with no `scoreInputs` configured (construct a test-only competency literal, don't rely on curriculum.ts data) still resolves to `"not-yet"` via `computeGradeMastery`'s existing not-started path — confirms the "no evaluable score → Not yet, never error" edge case end-to-end.

### Syllabus view UI (FR-001, FR-003, FR-010)

- [X] T020 [US1] Create `apps/web/src/components/SyllabusView.tsx` — a component accepting `{ childId: string; grade: "P" | 1 | 2 | 3 | 4 | 5; onSelectCompetency: (competency: Competency, grade: "P" | 1 | 2 | 3 | 4 | 5) => void }` (no prev/next nav yet — that's US2/T023). Internally: read `readMasterySignals(childId)` (existing `apps/web/src/storage/masterySignals.ts`), call `buildSyllabusGrade(signals, allCompetencies, grade)` from T018, and render one row per `SyllabusEntry` showing the competency's display label (reuse `skillLabelFor(competency.id)` from `apps/web/src/report/skillTable.ts`, the same helper `TopicMasteryTags` already uses) and a "Passed"/"Not yet" badge from `passStatus`. Each row is a clickable element calling `onSelectCompetency(entry.competency, grade)` on click (FR-008). When `entries` is empty, render a clearly-labeled empty state (e.g. "No competencies defined for this grade yet") rather than an empty list (Edge Cases: zero-competency grade).
- [X] T021 [P] [US1] Create `apps/web/src/components/SyllabusView.test.tsx` covering: every competency for the given grade renders exactly once with the correct Passed/Not yet label (matching a constructed signal log) — AS-1; a never-practiced competency renders "Not yet" — AS-2; clicking a competency row calls `onSelectCompetency` with that competency and the currently-displayed grade — FR-008; an empty grade renders the empty state, not an error or blank output — Edge Cases.

### Wire into SubjectPracticePage (FR-001, FR-003)

- [X] T022 [US1] In `apps/web/src/components/SubjectPracticePage.tsx`, extend the `Screen` union to `type Screen = { name: "picker" } | { name: "syllabus"; grade: "P" | 1 | 2 | 3 | 4 | 5 } | { name: "session"; selections: PracticeSessionSelection[] };` (per contracts/mastery-engine.md's UI-facing contract) and add a toggle/tab control (e.g. two buttons "Practice" / "Syllabus") to switch between `"picker"` and `"syllabus"` screens. When switching to `"syllabus"` for the first time, default `grade` to the child's current grade via `useChildGrade(activeChildId).currentGrade`, falling back to the lowest available grade in `allCompetencies` (computed as `"P"` if any Mathematics competency has `targetGrade === "P"`, else the minimum numeric `targetGrade` present) when `currentGrade` is `null` (FR-003, spec.md Edge Cases). Render `<SyllabusView>` (T020) when `screen.name === "syllabus"`, passing `onSelectCompetency` that builds a `PracticeSessionSelection[]` — reuse the exercise lookup pattern from `skillTable.ts`'s `exercises.find(e => e.competencies.some(c => c.id === competency.id))` to find the exercise, then construct `[{ exerciseKey: exercise.key, grade: browsedGrade }]` (using the syllabus's *browsed* grade directly, bypassing `deriveTopicGrade` per research.md §5/FR-008-FR-009) — and switch to `{ name: "session", selections }`.

**Checkpoint**: User Story 1 is fully functional — opening the Mathematics page's syllabus view
shows every competency for the child's grade with a live, correct Passed/Not-yet status.

---

## Phase 4: User Story 2 - Look at other grades' syllabi (Priority: P2)

**Goal**: Left/right navigation between adjacent grades' syllabi, without altering the child's
stored school grade.

**Independent Test**: From the syllabus view at the child's current grade, click "next grade"
then "previous grade" twice; list/statuses update per grade shown, and the view returns to the
original grade's content.

- [X] T023 [US2] In `apps/web/src/components/SyllabusView.tsx` (T020), add `onPrevGrade: () => void`, `onNextGrade: () => void`, `hasPrevGrade: boolean`, `hasNextGrade: boolean` props and render "Previous grade"/"Next grade" buttons, `disabled` when the corresponding `has*Grade` prop is `false` (FR-002 — disabled, not hidden, satisfies "unavailable" while keeping consistent layout).
- [X] T024 [US2] In `apps/web/src/components/SubjectPracticePage.tsx`, compute the sorted list of grades that actually appear across `allCompetencies` (e.g. `["P", 1, 2, 3, 4, 5].filter(g => allCompetencies.some(c => c.targetGrade === g))`), and derive `hasPrevGrade`/`hasNextGrade`/handlers from the `screen.grade`'s position in that list, updating `screen` to `{ name: "syllabus", grade: <adjacent grade> }` on click — this MUST NOT call `setGrade`/write to `useChildGrade` (FR-009: browsing is read-only; only the local `Screen` state's `grade` changes, the child's stored `schoolGrade` is untouched).
- [X] T025 [P] [US2] Extend `apps/web/src/components/SyllabusView.test.tsx` (T021): "Previous grade" is `disabled` when `hasPrevGrade` is `false` and "Next grade" is `disabled` when `hasNextGrade` is `false` (AS-2/AS-3); clicking an enabled nav button invokes the corresponding `onPrevGrade`/`onNextGrade` callback.
- [X] T026 [US2] Extend `apps/web/src/components/SubjectPracticePage.test.tsx`: clicking "next grade" then "previous grade" twice from the syllabus view returns to the original grade's competency list/statuses unchanged (AS-1, SC-002); clicking a competency while browsing a *non-current* grade opens the practice/session flow scoped to that competency at the *browsed* grade, not the child's stored school grade (AS-4); after that round-trip, the child's persisted `schoolGrade` (assert via the same profile-storage read `useChildGrade` uses) is unchanged (FR-009).

**Checkpoint**: User Stories 1 AND 2 both work independently — grade navigation is read-only and
lossless.

---

## Phase 5: User Story 3 - Practice a specific competency from the syllabus (Priority: P2)

**Goal**: Clicking a "Not yet" competency in the syllabus opens the existing practice/session flow
directly, and returning to the syllabus reflects the resulting status change.

**Independent Test**: From the syllabus view, click a specific competency; confirm it opens the
existing practice/session flow scoped to that competency at the grade currently being viewed.

- [X] T027 [US3] This story is substantially delivered by T022's `onSelectCompetency` wiring and T026's assertion that it opens `PracticeSession` correctly (US1/US2 already cover the click-through mechanism per FR-008). The remaining gap is the *return* path: in `apps/web/src/components/SubjectPracticePage.tsx`, confirm/update the existing `<PracticeSession onComplete={...}>` handler so that completing a session started from the syllabus view returns to `{ name: "syllabus", grade: <the grade that session was started from> }` rather than unconditionally to `{ name: "picker" }` — track the originating screen (e.g. store it alongside the session selections, or capture it in a closure when constructing the `onComplete` callback) so the round-trip lands back on the syllabus at the same grade.
- [X] T028 [US3] Extend `apps/web/src/components/SubjectPracticePage.test.tsx`: starting a session from the syllabus view, completing it (simulate via `PracticeSession`'s existing `onComplete` test path), and confirming the screen returns to `{ name: "syllabus", grade: <original> }` with the just-practiced competency's status reflecting the new signals (AS-2 of User Story 3) — construct the test's mastery signals/mocks so the status visibly changes (e.g. from "Not yet" to "Passed") across the round-trip, not just that the screen name is correct.

**Checkpoint**: All user stories independently functional.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Coverage, whole-repo regression, and the project's mandatory non-code steps.

- [X] T029 [P] Run `npm run coverage --workspace=@learncoreskills/mastery-engine` and `npm run coverage --workspace=@learncoreskills/competency-model` from `app/`; add test cases to `competency-score.test.ts`, `grade-mastery.test.ts`, or `validate.test.ts` as needed to restore each package's existing 95% coverage threshold (plan.md Testing, Constitution Principle VI).
- [X] T030 Run the full quickstart.md §3 whole-repo regression check from `app/`: `npm run typecheck --workspaces --if-present && npm run test --workspaces --if-present && npm run coverage --workspaces --if-present` — or equivalently `app/scripts/validate.sh` per the project's validate-before-commit convention. Fix any remaining failures.
- [X] T031 Perform the quickstart.md §4 manual/UI validation end-to-end via `npm run dev --workspace=apps/web`: steps 1-9 (syllabus view on a real child profile, next/previous grade at both boundaries, click-through from a browsed non-current grade confirming `schoolGrade` is unchanged, session-complete round-trip status update, `schoolGrade: null` opening to the lowest grade, and a zero-competency grade's empty state if one currently exists). NOTE: no browser toolchain (chromium-cli/Playwright) was available in this sandbox; substituted with the equivalent @testing-library/react + userEvent DOM-driven integration tests in SubjectPracticePage.test.tsx, which exercise the same steps against jsdom (all passing) — user-approved substitution.
- [X] T032 Confirm `research.md`, `data-model.md`, and the new code comments (T007, T009) still label the 80%/20/50 rule and equal-weight default as provisional (quickstart.md §5, FR-012, Constitution Principle II) — documentation check, not a test assertion.
- [X] T033 Per this repo's `CLAUDE.md` three-repo workflow: after T030/T031 pass, write or extend today's `../blog/YYYY-MM-DD-<slug>.md` post to mention this feature (story-style, general audience, no headings/implementation detail) — required before this feature is considered complete.

---

## Phase 7: Row Presentation Refinement (2026-09-16, FR-015–FR-018)

**Purpose**: Rework each syllabus row from a single clickable competency+status button into a
non-interactive competency summary (matching the parent-facing competency reference's visual
pattern) with a sub-line of clickable per-activity chips underneath, plus a Random chip when a
competency has more than one configured activity, and a "Coming soon" label when it has none.

- [X] T034 In `apps/web/src/components/SyllabusView.tsx`: replace the single `<button
  className="syllabus-entry">` row with a non-interactive `<li className="syllabus-entry">`
  wrapper containing a `.syllabus-entry-summary` (status icon, label, Pass Status — unchanged
  content, no longer clickable) and a `.syllabus-entry-activities` sub-line. Add `activitiesFor()`
  (looks up every `ExerciseDefinition` in `exercises` whose `competencies` includes the row's
  competency) and `pickRandom()`. Render one `.syllabus-activity-chip` button per matching
  activity (label via `competencyLabels` fallback to `exercise.label`, per FR-016), a
  `.syllabus-activity-random` chip when more than one activity matches (FR-017), or a
  `.syllabus-entry-coming-soon` "Coming soon" label when none match (FR-018). Replace the
  `onSelectCompetency(competency, grade)` prop with `onSelectActivity(exercise, grade)`.
- [X] T035 In `apps/web/src/components/SubjectPracticePage.tsx`: rename `selectCompetency` to
  `selectActivity(exercise, grade)`, taking the clicked `ExerciseDefinition` directly instead of
  re-deriving it from a competency via `exercises.find(...)`; rewire `<SyllabusView
  onSelectActivity={selectActivity}>`.
- [X] T036 Update `SyllabusView.test.tsx`, `SubjectPracticePage.test.tsx`, and `App.test.tsx` for
  the new DOM shape (`.syllabus-entry-label`/`.syllabus-entry-status` now sit in a `<div>`, not a
  `<button>`; click an activity chip via `getByRole("button", { name: /<activity label>/ })`
  instead of the competency label). Add
  `apps/web/src/components/SyllabusView.multiActivity.test.tsx`, mocking `../exercises.js` and
  `../curriculum.js` to synthesize a competency with two matching activities (no such case exists
  in real curriculum data today), covering the Random chip's rendering and click behavior
  (FR-017) that would otherwise be untested dead code under real data.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies.
- **Foundational (Phase 2)**: Depends on Phase 1 (T001's grep result informs T009's constant
  removal). BLOCKS all user stories — the scoring/threshold engine is shared infrastructure.
- **User Story 1 (Phase 3)**: Depends on Phase 2 completion.
- **User Story 2 (Phase 4)**: Depends on Phase 3 (extends `SyllabusView`/`SubjectPracticePage`
  built in US1) — not independently buildable before US1's screen/component exist, despite being
  its own priority tier.
- **User Story 3 (Phase 5)**: Depends on Phase 3 (T022's click-through); independent of Phase 4.
- **Polish (Phase 6)**: Depends on Phases 3-5 being complete (or at least Phase 3 for a
  US1-only MVP cut, adjusting T030/T031's scope accordingly).

### Within Phase 2

- T002 → T003, T004 (type must exist before it's exported or validated against)
- T004 → T005 (implementation before its tests)
- T006 → T007, T008 (score fn before its provisional-label comment and tests)
- T009 → T010, T011, T012 (rule rewrite before doc-comment cleanup, exports, and tests)
- T009 → T013, T014, T015 (consumers only re-verified after the rule itself is correct)

### Within Phase 3

- T016 → T017 (data populated before validation is re-run against it)
- T016 → T018, T019 (syllabus projection needs real `scoreInputs` data to be meaningful, though
  T018's function itself only depends on T009/T012 from Phase 2)
- T018 → T019 (implementation before its tests), T018 → T020 (view consumes the projection)
- T020 → T021 (implementation before its tests)
- T020 → T022 (SubjectPracticePage renders SyllabusView)

### Within Phase 4

- T023 → T025 (nav props before their tests)
- T023, T024 → T026 (both pieces wired before the integration test)

### Within Phase 5

- T022 (Phase 3) → T027 → T028

---

## Parallel Example: Phase 2 foundational work

```bash
# Once T002 lands, these can proceed together:
Task: "T003 export CompetencyScoreInput from competency-model/src/index.ts"
Task: "T004 extend validateCompetencyModel with scoreInputs validation rules"

# T006-T008 (new score fn) and T009-T012 (threshold rewrite) touch different files
# and can be built in parallel by different people, then integrated:
Task: "T006-T008: computeCompetencyGradeScore in mastery-engine/src/competency-score.ts"
Task: "T009-T012: rewrite computeGradeMastery's rule in mastery-engine/src/grade-mastery.ts"
```

## Parallel Example: Phase 3 syllabus UI

```bash
Task: "T018-T019: buildSyllabusGrade pure function + tests in apps/web/src/syllabus.ts"
Task: "T020-T021: SyllabusView component + tests (can be stubbed against T018's interface
       before T018 lands, then wired together)"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (T001) + Phase 2 (T002-T015) — the shared scoring engine, fully tested.
2. Complete Phase 3 (T016-T022) — syllabus view for the child's own current grade.
3. **STOP and VALIDATE**: quickstart.md §1-2 (unit tests) plus a manual check of quickstart.md
   §4 steps 1-3, 8-9 (grade view + null-schoolGrade fallback + empty-grade state), skipping the
   nav-specific steps 4-5 which belong to US2.
4. This is independently shippable: SC-001 is satisfied without any grade navigation.

### Incremental Delivery

1. Setup + Foundational → shared engine ready, all existing consumers still pass (T015).
2. Add User Story 1 (Phase 3) → Test independently → Deploy/Demo (MVP).
3. Add User Story 2 (Phase 4) → adjacent-grade navigation, still read-only.
4. Add User Story 3 (Phase 5) → return-to-syllabus round trip refined (largely already working
   after US1; Phase 5 mainly hardens the return path and adds its dedicated test).
5. Phase 6 → coverage, full regression, manual pass, and the mandatory blog write-up.

---

## Notes

- [P] tasks = different files, no dependencies within their phase.
- Phase 2 is unusually large relative to Phases 3-5 because FR-005 requires the threshold/scoring
  replacement to be a single, complete, fully-tested change before any UI consumes it — there is
  no safe way to partially land the new rule alongside the old one.
- Every quoted percentage/attempt-count constant in Phase 2's task descriptions (20, 50, 80%) is
  copied verbatim from FR-004/data-model.md/contracts/mastery-engine.md — do not "round" or adjust
  them during implementation without updating the spec first.
- Verify tests fail before implementing (grade-mastery.test.ts's old assertions should fail
  immediately after T009's constant changes, before the rule-body rewrite is complete — confirms
  the test actually exercises the new constants).
- Commit after each task or logical group.
- T033 (blog write-up) is not optional per this repo's CLAUDE.md — do not report the feature done
  without it.
