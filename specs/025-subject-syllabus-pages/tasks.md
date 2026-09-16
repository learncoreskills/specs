---

description: "Task list template for feature implementation"
---

# Tasks: Per-Subject Syllabus Pages

**Input**: Design documents from `/specs/025-subject-syllabus-pages/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md,
contracts/subject-syllabus.md, quickstart.md

**Tests**: Included — plan.md's Constitution Check treats Principle VI (Determinism &
Testability) as binding for the new derivation module, and quickstart.md's validation steps are
test-driven. Existing component tests (`SyllabusView.test.tsx`, `SubjectPracticePage.test.tsx`,
`SubjectsList.test.tsx`, `AppNav.test.tsx`, `CompetencyReference.test.tsx`) must also be updated,
not just extended, since several of their subjects' current behavior changes.

**Organization**: Tasks are grouped by user story. All three user stories share the same new
`subjectSyllabus.ts` module and the same `SyllabusView` row-shape refactor (Phase 2), so Phase 2
is larger than the per-story phases that follow — those are mostly wiring and content removal.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Existing monorepo layout (no new packages): all paths below are relative to the `app/` repo root,
under `apps/web/src/`.

---

## Phase 1: Setup

**Purpose**: No project initialization needed — this feature adds one new module to an existing
package with no new dependencies (plan.md Technical Context). Phase 1 is a single grounding task.

- [X] T001 Run `grep -rln "CompetencySubjectSection" apps/web/src` and `grep -rn "subjectLabels" apps/web/src --include="*.tsx" --include="*.ts"` from the `app/` repo root to confirm the exact current reference set (contracts/subject-syllabus.md's "Removed" section, research.md §1) before Phase 2 changes them — expect `CompetencySubjectSection.tsx`/`.test.tsx` plus one import in `CompetencyReference.tsx`, and `subjectLabels` reads in `curriculum.ts` (definition), `SubjectsList.tsx`, and `AppNav.tsx`.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The new `subjectSyllabus.ts` module and the `SyllabusView` row-shape refactor that
every user story depends on (FR-001–FR-007, FR-014). No story-specific UI work should start until
this phase is green, since US1–US3 all render through the same refactored component.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

### New module: subject/label/reference-syllabus resolution

- [X] T002 [P] Create `apps/web/src/subjectSyllabus.ts` exporting `export type SubjectPageSource = { kind: "tracked"; subject: Subject } | { kind: "reference"; domain: SkillsFrameworkDomain } | { kind: "not-found" };` and `export function resolveSubjectPage(subjectId: string): SubjectPageSource` per contracts/subject-syllabus.md: check `allSubjects.find(s => s.id === subjectId)` first (import from `./curriculum.js`) — if found, return `{ kind: "tracked", subject }`; else check `skillsFrameworkDomains.find(d => d.domainKey === subjectId)` (import from `./skillsFramework.js`) — if found, return `{ kind: "reference", domain }`; else return `{ kind: "not-found" }`.
- [X] T003 [P] In `apps/web/src/subjectSyllabus.ts`, add `export function subjectLabelFor(subjectId: string): string` per contracts/subject-syllabus.md and research.md §1: `subjectLabels[subjectId] ?? skillsFrameworkDomains.find(d => d.domainKey === subjectId)?.label ?? subjectId` (import `subjectLabels` from `./curriculum.js`).
- [X] T004 [US1] In `apps/web/src/subjectSyllabus.ts`, add the shared row type per data-model.md: `export interface SyllabusRowActivity { key: string; icon: string; label: string; onSelect: () => void; }` and `export interface SyllabusRow { id: string; label: string; statusLabel: "Passed" | "Not yet" | "Reference"; statusIcon: "✓" | "○" | null; activities: SyllabusRowActivity[]; allowRandom: boolean; }`.
- [X] T005 [US1] In `apps/web/src/subjectSyllabus.ts`, add `export function buildReferenceSyllabusGrade(domainKey: string, tier: SkillsFrameworkTier): SyllabusRow[]` per contracts/subject-syllabus.md and data-model.md: read `skillsFrameworkSkillsByDomain[domainKey]?.[tier] ?? []` (import from `./skillsFrameworkSkills.js`); for each skill text at `index`, build one `SyllabusRow` with `id: \`${domainKey}.${tier}.${index}\``, `label` = the verbatim skill text (data-model.md validation rule: never rewritten), `statusLabel: "Reference"`, `statusIcon: null`, `allowRandom: false`, and `activities` from `exercises.filter(e => e.competencies.some(c => c.id === id))` mapped to `SyllabusRowActivity` (import `exercises` from `./exercises.js`) — same lookup pattern as the existing Mathematics `activitiesFor`, not a hardcoded `[]`, so a future activity referencing a reference-item id is picked up automatically (spec Edge Cases).
- [X] T006 [P] [US1] Create `apps/web/src/subjectSyllabus.test.ts` covering: `resolveSubjectPage("mathematics")` → `{ kind: "tracked", ... }`; `resolveSubjectPage("science")` → `{ kind: "reference", ... }`; `resolveSubjectPage("not-a-real-id")` → `{ kind: "not-found" }`; `subjectLabelFor("mathematics")` → `"Mathematics"`; `subjectLabelFor("money-financial-literacy")` → `"Money"`; a parameterized test asserting `buildReferenceSyllabusGrade(domainKey, tier).length === (skillsFrameworkSkillsByDomain[domainKey]?.[tier]?.length ?? 0)` for every domain in `skillsFrameworkDomains` × every tier in `["P","G1","G2","G3","G4","G5"]` (quickstart.md §1, SC-002/FR-004 exhaustive check); every returned row's `label` equals the source array's string at that index exactly (FR-003, assert against the source array directly, not a hand-copied string); every returned row has `statusLabel: "Reference"`, `statusIcon: null`, `activities: []` under today's real `exercises.ts` data (no exercise references a non-Mathematics id yet).

### SyllabusView row-shape refactor (Mathematics path preserved)

- [X] T007 [US1] In `apps/web/src/syllabus.ts`, add a pure adapter `export function toSyllabusRows(entries: SyllabusEntry[]): SyllabusRow[]` (import `SyllabusRow` from `./subjectSyllabus.js`) mapping each existing `{ competency, passStatus }` to a `SyllabusRow`: `id: competency.id`, `label: skillLabelFor(competency.id)` (existing import from `./report/skillTable.js`), `statusLabel: passStatus === "passed" ? "Passed" : "Not yet"`, `statusIcon: passStatus === "passed" ? "✓" : "○"`, `activities` built the same way `SyllabusView.tsx`'s current `activitiesFor`/`activityLabelFor` do today (per-competency `exercise.competencyLabels?.[competency.id] ?? exercise.label`, each `onSelect` bound to `onSelectActivity(exercise, grade)`), `allowRandom: activities.length > 1`.
- [X] T008 [US1] Refactor `apps/web/src/components/SyllabusView.tsx` per contracts/subject-syllabus.md's "Changed consumers" section: change props to `{ rows: SyllabusRow[]; gradeLabel: string; onPrevGrade: () => void; onNextGrade: () => void; hasPrevGrade: boolean; hasNextGrade: boolean; onRandomSelect?: (row: SyllabusRow) => void }` (import `SyllabusRow` from `../subjectSyllabus.js`). Remove the internal `readMasterySignals`/`buildSyllabusGrade`/`allCompetencies` calls and the `passedCount`/`entries.length` subtitle computation — the subtitle becomes a prop-computed value passed in by the caller, OR keep a `passedTotal?: { passed: number; total: number }` optional prop shown only when present (Mathematics passes it; reference pages don't, since "Reference" rows have no Passed/Not-yet count to show). Render each `row.activities` as `.syllabus-activity-chip` buttons calling `activity.onSelect()`, an `.syllabus-activity-random` chip when `row.allowRandom` is true, calling `onRandomSelect?.(row)`, and `.syllabus-entry-coming-soon` when `row.activities.length === 0`. Render `row.statusIcon` only when non-null; when `null` (Reference rows), omit the icon span entirely but keep `.syllabus-entry-status` showing `row.statusLabel` ("Reference"). Keep the empty-state ("No competencies/items defined for this grade yet") and disabled-at-ends prev/next button behavior unchanged.
- [X] T009 [US1] In `apps/web/src/components/SubjectPracticePage.tsx`, update the Mathematics syllabus-rendering branch: keep reading `readMasterySignals(childId)` and `buildSyllabusGrade(signals, allCompetencies, grade)` (existing, unchanged), then call `toSyllabusRows(entries)` (T007) and pass the result as `rows` to the refactored `<SyllabusView>` (T008), along with `gradeLabel` (existing `skillsFrameworkTierLabels[GRADE_TIER[grade]]` computation, moved up from inside `SyllabusView.tsx`) and `passedTotal={{ passed: passedCount, total: entries.length }}`. Keep `onRandomSelect` wired to the existing random-pick-then-`onSelectActivity` behavior.
- [X] T010 [P] [US1] Update `apps/web/src/components/SyllabusView.test.tsx` for the new `rows`-based props per quickstart.md §2: construct `SyllabusRow[]` fixtures directly instead of mocking `readMasterySignals`/`curriculum.ts`; keep every existing assertion's intent (Passed/Not yet rendering, activity chips, Random chip when `allowRandom`, "Coming soon" when `activities` is empty, disabled prev/next at range ends, empty state) passing against the refactored component — this is the regression check that FR-007 (Mathematics behavior unchanged) actually holds structurally, not just by inspection.

**Checkpoint**: Foundation ready — `subjectSyllabus.ts` exists and is tested, `SyllabusView`
renders from the shared `SyllabusRow` shape, and Mathematics's existing behavior is proven
unchanged through the refactor. User story UI work can now begin.

---

## Phase 3: User Story 1 - Browse any subject's syllabus from its own page (Priority: P1) 🎯 MVP

**Goal**: Every one of the 20 subjects is reachable at its own `/subjects/:id` page with a
Syllabus tab showing the same per-grade item text and counts as today's parent-page reference, in
the same row style as Mathematics.

**Independent Test**: From the home page, open any subject (tracked or reference-only), switch to
its Syllabus tab, and confirm the grade currently shown lists every item the parent page's
reference lists for that subject and grade today, with matching wording and the same
previous/next grade controls as the Mathematics syllabus.

### Wire subject-page resolution and reference syllabus rendering

- [X] T011 [US1] In `apps/web/src/components/SubjectPracticePage.tsx`, replace `const subject = allSubjects.find((s) => s.id === subjectId); if (activeChildId === null || subject === undefined) { return <Navigate to="/" replace />; }` with `const pageSource = resolveSubjectPage(subjectId ?? ""); if (activeChildId === null || pageSource.kind === "not-found") { return <Navigate to="/" replace />; }` (import `resolveSubjectPage` from `../subjectSyllabus.js`, per contracts/subject-syllabus.md).
- [X] T012 [US1] In `apps/web/src/components/SubjectPracticePage.tsx`, compute `AVAILABLE_GRADES` per source kind: for `pageSource.kind === "tracked"`, keep the existing `allCompetencies`-derived list unchanged; for `pageSource.kind === "reference"`, derive it from which tiers have any items: `(["P","G1","G2","G3","G4","G5"] as const).filter(tier => (skillsFrameworkSkillsByDomain[pageSource.domain.domainKey]?.[tier]?.length ?? 0) > 0)`, mapped to the existing `"P" | 1 | 2 | 3 | 4 | 5` `Grade` type via the existing `GRADE_TIER`-style mapping (reuse/export the tier↔grade mapping already in `SyllabusView.tsx` if still present after T008, or move it into `subjectSyllabus.ts` if it's needed in both places — prefer the latter to avoid duplication).
- [X] T013 [US1] In `apps/web/src/components/SubjectPracticePage.tsx`, in the `screen.name === "syllabus"` render branch, build `rows` via `pageSource.kind === "tracked" ? toSyllabusRows(buildSyllabusGrade(...).entries) : buildReferenceSyllabusGrade(pageSource.domain.domainKey, GRADE_TIER[screen.grade])` (T005/T007), and pass `passedTotal` only in the `"tracked"` case (per T008's optional prop).

### Home page and nav: all 20 subjects reachable

- [X] T014 [P] [US1] In `apps/web/src/components/SubjectsList.tsx`, replace `import { allSubjects, subjectLabels } from "../curriculum.js";` + `allSubjects.map(...)` + `subjectLabels[subject.id] ?? subject.id` with iterating `skillsFrameworkDomains` (import from `../skillsFramework.js`) and `subjectLabelFor(domain.domainKey)` (import from `../subjectSyllabus.js`) for each link's text, linking to `/subjects/${domain.domainKey}` (per contracts/subject-syllabus.md's "Changed consumers"; `skillsFrameworkDomains` already includes `mathematics`, so no special-casing is needed).
- [X] T015 [P] [US1] In `apps/web/src/components/nav/AppNav.tsx`, replace the `subjectLabels[subjectId] ?? subjectId` line in `useCurrentPage()` with `subjectLabelFor(subjectId)` (import from `../../subjectSyllabus.js` instead of `subjectLabels` from `../../curriculum.js`).
- [X] T016 [P] [US1] Update `apps/web/src/components/SubjectsList.test.tsx`: assert all 20 domains render as links (not just Mathematics), each with the label from `skillsFrameworkDomains`/`subjectLabelFor`, each `href`/`to` pointing at `/subjects/<domainKey>`.
- [X] T017 [P] [US1] Update `apps/web/src/components/nav/AppNav.test.tsx`: assert visiting a non-Mathematics subject route (e.g. `/subjects/science`) shows the correct fallback label ("Science") in the nav, not the raw `domainKey`.
- [X] T018 [US1] Update `apps/web/src/components/SubjectPracticePage.test.tsx` for T011–T013: a non-Mathematics `subjectId` (e.g. `"science"`) no longer redirects to `/`; its Syllabus tab renders `ReferenceSyllabusItem`-derived rows matching `skillsFrameworkSkillsByDomain["science"]` counts and text at whichever grade is shown (SC-002); previous/next grade navigation across `AVAILABLE_GRADES` works and is disabled at both ends, mirroring the existing Mathematics assertions.

**Checkpoint**: User Story 1 is fully functional — every subject has its own page with a working
Syllabus tab showing the correct, matching content and row presentation.

---

## Phase 4: User Story 2 - See an activity chip where one exists, "Coming soon" where it doesn't (Priority: P1)

**Goal**: Mathematics syllabus rows keep their real activity chips/Random control exactly as
before; every non-Mathematics row shows "Coming soon"; a subject with zero activities shows a
placeholder on its Practice tab instead of an empty picker.

**Independent Test**: Open Mathematics's Syllabus tab and confirm items with a matching exercise
show clickable activity chip(s) (and Random when more than one matches) exactly as before. Open
any other subject's Syllabus tab and confirm every item shows "Coming soon".

- [X] T019 [US2] Confirm (via T010's regression-updated tests, not new code) that Mathematics rows built by T007's `toSyllabusRows` still show real activity chips and the Random control exactly as before the refactor — if T010 already covers this, this task is verifying/closing that coverage rather than adding new logic; add any missing assertion directly to `SyllabusView.test.tsx` if a gap is found.
- [X] T020 [US2] Confirm (via T006's parameterized test) that every `buildReferenceSyllabusGrade` row shows `activities: []` → "Coming soon" under current `exercises.ts` data; if T006 already asserts this exhaustively, this task closes that coverage rather than adding new logic.
- [X] T021 [US2] In `apps/web/src/components/SubjectPracticePage.tsx`, in the `screen.name === "picker"` render branch, compute `const hasAnyActivity = exercises.some(e => e.competencies.some(c => pageSource.kind === "tracked" ? c.subjectId === pageSource.subject.id : false));` (today only ever true for `"tracked"`/Mathematics, but written as a general subject-agnostic check per research.md §6, not a hardcoded `subjectId === "mathematics"` special case) — when `false`, render a `<p className="practice-tab-coming-soon">Practice activities for this subject are coming soon.</p>` in place of `<GradePicker>`.
- [X] T022 [P] [US2] Add a CSS rule for `.practice-tab-coming-soon` to `apps/web/src/App.css` near the existing "Subject page: Practice / Syllabus tabs" section, reusing the visual weight of the existing `.syllabus-entry-coming-soon` treatment (muted text, no button affordance) for consistency.
- [X] T023 [US2] Extend `apps/web/src/components/SubjectPracticePage.test.tsx`: a non-Mathematics subject's Practice tab renders the "coming soon" placeholder, not `<GradePicker>`; Mathematics's Practice tab is unchanged (still renders `<GradePicker>`).

**Checkpoint**: User Stories 1 AND 2 both work independently — Mathematics behavior is unchanged,
and every non-Mathematics subject page is fully non-erroring with correct placeholders.

---

## Phase 5: User Story 3 - Parent page keeps its intro, loses the big expandable list (Priority: P2)

**Goal**: The parent page keeps its "What your child will learn" heading and intro paragraph, but
no longer renders the expandable per-domain list — a plain list of subject links replaces it.

**Independent Test**: Open the parent page and confirm the existing intro paragraph is still
present essentially unchanged, the expandable per-subject grade list is gone, and every subject
remains reachable from the parent page.

- [X] T024 [US3] Rewrite `apps/web/src/components/parent/CompetencyReference.tsx` per
  contracts/subject-syllabus.md's "Changed consumers" section: keep the `<h2>What your child will
  learn</h2>` heading and the existing `<p className="competency-reference-intro">` text
  unchanged (FR-010 — "kept as close to today's kid-friendly wording as reasonable," per the
  user's explicit instruction to keep the intro as-is); remove the `useMemo(buildSubjects, [])`
  call, the `buildSubjects` function, and the `<CompetencySubjectSection>` mapping; replace them
  with a `<ul className="competency-subject-links">` rendering one `<li><Link
  to={\`/subjects/${domain.domainKey}\`}>{domain.label}</Link></li>` per entry in
  `skillsFrameworkDomains` (FR-011, FR-012).
- [X] T025 [US3] Delete `apps/web/src/components/parent/CompetencySubjectSection.tsx` and
  `apps/web/src/components/parent/CompetencySubjectSection.test.tsx` (confirm via T001's grep
  output that nothing besides `CompetencyReference.tsx` and its own test referenced them before
  deleting, per plan.md's Structure Decision).
- [X] T026 [P] [US3] Add a CSS rule for `.competency-subject-links` to `apps/web/src/docs.css` (or
  wherever `.competency-subject-list`/`.competency-subject` currently live — grep first) replacing
  the removed `<details>`-based styling; remove now-unused `.competency-subject`,
  `.competency-subject-summary`, `.competency-subject-body`, `.competency-tier`,
  `.competency-skill-list`, `.competency-badge*` rules if nothing else references them (grep
  before deleting).
- [X] T027 [US3] Rewrite `apps/web/src/components/parent/CompetencyReference.test.tsx`: assert the
  heading and intro paragraph text are still present and unchanged; assert the old expandable
  `<details>`/`competency-subject` elements are no longer rendered; assert a link to each of the 20
  subjects' pages (`/subjects/<domainKey>`) is present, per domain label.
- [X] T028 [P] [US3] Update `apps/web/src/components/parent/ParentArea.test.tsx` if it makes any
  assertion about `CompetencyReference`'s internal content (e.g. asserting a specific domain's
  expandable section renders) — adjust to the new link-list shape; if it only asserts
  `CompetencyReference` is present at all, no change needed.

**Checkpoint**: All user stories independently functional — content has fully relocated from the
parent page to each subject's own page.

---

## Phase 5b: Amendment (2026-09-16) — Mathematics item-count parity

**Goal**: Fix a gap discovered after Phase 5 shipped: Mathematics's syllabus tab was left reading
only `curriculum.ts`'s tracked competencies (per the original FR-007/Assumptions carve-out), so it
did not actually satisfy FR-004/SC-002 — Grade 2 had zero tracked competencies (unreachable in
grade navigation) and Grade 4 showed 2 of 33 reference items. See spec.md's "Session 2026-09-16
(amendment)" clarification and data-model.md's "Amendment" section.

- [X] T034 Add optional `frameworkSkillId?: string` to `Competency` in
  `app/packages/core/competency-model/src/types.ts`, naming the
  `` `${domainKey}.${tier}.${index}` `` framework bullet a competency represents.
- [X] T035 In `app/apps/web/src/curriculum.ts`, set `frameworkSkillId` on all 26 non-baseline-absent
  Mathematics competencies (10 "P" baselines + 16 Grade 1-5 competencies), matching each to its
  closest `skillsFrameworkSkillsByDomain["mathematics"]` bullet; comment inline on the ~4 best-effort
  matches (G1 mental addition/subtraction/multiplication/division) where the framework only
  describes the skill at a coarser grain than the tracked competency.
- [X] T036 Replace `buildSyllabusGrade`/`toSyllabusRows` in `app/apps/web/src/syllabus.ts` with
  `buildMathematicsSyllabusGrade(signals, allCompetencies, tier, onSelectActivity)`: builds one row
  per `skillsFrameworkSkillsByDomain["mathematics"][tier]` bullet (full parity, matching every other
  subject), substituting a tracked competency's real Passed/Not-yet status and activity chips
  wherever its `frameworkSkillId` matches that bullet's id; label is always the framework bullet
  text now (not the short exercise name `skillLabelFor` returned before).
- [X] T037 Update `app/apps/web/src/components/SubjectPracticePage.tsx`: `availableGradesFor`'s
  `"tracked"` branch now derives from `skillsFrameworkSkillsByDomain["mathematics"]`, same as the
  `"reference"` branch, instead of `allCompetencies.some(c => c.targetGrade === g)` — this is what
  makes Grade 2 reachable again; the syllabus-row-building branch calls
  `buildMathematicsSyllabusGrade` (T036) in place of the old two-call sequence.
- [X] T038 [P] Rewrite `app/apps/web/src/syllabus.test.ts` against `buildMathematicsSyllabusGrade`:
  row count matches `skillsFrameworkSkillsByDomain["mathematics"][tier].length` exactly; a bullet
  with no matching competency renders `statusLabel: "Reference"`/`statusIcon: null`; a tracked
  competency's `frameworkSkillId` match substitutes real Passed/Not-yet status; `passedTotal` counts
  only tracked rows.
- [X] T039 [P] Update `app/apps/web/src/components/SubjectPracticePage.test.tsx` and
  `app/apps/web/src/App.test.tsx`: replace `.syllabus-entry-label` assertions expecting the old
  short exercise-name text ("Addition", "Shape Recognition") with the full framework bullet text
  ("Adds and subtracts within 20.", "Names circle, square, triangle, rectangle.") — activity-chip
  button-name assertions (`{ name: /Addition/ }`) are unaffected, since chip labels still come from
  `exercise.competencyLabels`/`exercise.label`, unrelated to the row label.
- [X] T040 Run `app/scripts/validate.sh` (lint, typecheck, test, coverage) and fix any remaining
  failures before considering this amendment complete.
- [X] T041 Per this repo's `CLAUDE.md` three-repo workflow: add a short paragraph to today's
  `../blog/YYYY-MM-DD-<slug>.md` post mentioning this fix (story-style, general audience, no
  headings/implementation detail) — required before this amendment is considered complete.

**Checkpoint**: Mathematics's syllabus tab shows every grade (including Grade 2) with the full
framework item count per grade, matching every other subject, while rows backed by a real tracked
competency keep showing live Passed/Not-yet status and activity chips exactly as before.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Coverage, whole-repo regression, and the project's mandatory non-code steps.

- [X] T029 [P] Run `npm run coverage --workspace=apps/web` from `app/`; add test cases to
  `subjectSyllabus.test.ts`, `SyllabusView.test.tsx`, `SubjectPracticePage.test.tsx`,
  `SubjectsList.test.tsx`, `AppNav.test.tsx`, or `CompetencyReference.test.tsx` as needed to
  restore the package's existing 95% coverage threshold (plan.md Testing, Constitution Principle
  VI).
- [X] T030 Run the full quickstart.md §2 whole-repo regression check from `app/`: `npm run
  typecheck --workspaces --if-present && npm run test --workspaces --if-present && npm run
  coverage --workspaces --if-present` — or equivalently `app/scripts/validate.sh` per the
  project's validate-before-commit convention. Fix any remaining failures.
- [X] T031 Perform the quickstart.md §3 manual/UI validation end-to-end via `npm run dev
  --workspace=apps/web`: steps 1–7 (all 20 subjects listed with real labels, a non-Mathematics
  subject's Practice tab placeholder, its Syllabus tab content/wording/count match, prev/next
  grade navigation, Mathematics's syllabus fully unchanged, parent page intro kept with the
  expandable list gone and subject links present). If no browser toolchain is available in the
  sandbox, substitute with equivalent `@testing-library/react` + `userEvent` DOM-driven
  integration tests against jsdom covering the same steps, noting the substitution explicitly (per
  024's precedent, T031).
- [X] T032 Confirm no new `Competency`/`Subject`/exercise data was added for any subject other than
  Mathematics: `git diff main -- apps/web/src/curriculum.ts apps/web/src/exercises.ts` shows no
  non-Mathematics additions (FR-013, quickstart.md §4).
- [X] T033 Per this repo's `CLAUDE.md` three-repo workflow: after T030/T031 pass, write or extend
  today's `../blog/YYYY-MM-DD-<slug>.md` post to mention this feature (story-style, general
  audience, no headings/implementation detail) — required before this feature is considered
  complete.

---

## Phase 6b: Amendment 2 (2026-09-16) — Syllabus tab opens by default

**Purpose**: Implements the spec.md "Session 2026-09-16 (amendment 2 — default tab)" Clarification
and new FR-008a: a subject page opens on its Syllabus tab on first arrival, with Practice as the
second tab — reversing 022-home-subjects-navigation's original "Practice by default" behavior.
Returning to a subject page after a completed practice session still lands on the Practice tab
(unchanged from 022's FR-007) — only the *first* arrival changes.

- [X] T042 [US1] In `apps/web/src/components/SubjectPracticePage.tsx`, change the initial state
  from `useState<Screen>({ name: "picker" })` to open on Syllabus by default instead: compute the
  default grade the same way `openSyllabus()` already does (child's current school grade if
  available in `AVAILABLE_GRADES`, else the lowest available grade) and initialize with `useState<Screen>(() => ({ name: "syllabus", grade: <that default grade> }))`. Since `AVAILABLE_GRADES`
  and `schoolGrade` are computed after `pageSource`/`activeChildId` resolution in this component
  today, reorder or restructure as needed so the initializer has what it needs — do not duplicate
  `openSyllabus()`'s default-grade logic verbatim in two places if it can be shared.
- [X] T043 [US1] Confirm no change is needed to `openSyllabus()` itself, to `navigateGrade()`, or to
  the `screen.name === "session"` → `onComplete` return-to-Practice-tab behavior (`setScreen(screen.returnTo ?? { name: "picker" })`) — the amendment only changes the *initial* `useState` value, not any transition logic (spec FR-008a's "returning... still lands back on Practice").
- [X] T044 [P] [US1] Update `apps/web/src/components/SubjectPracticePage.test.tsx`: change any
  assertion that a freshly-mounted subject page shows the Practice/picker content by default to
  instead assert it shows the Syllabus tab active (Syllabus button has the `active` class) and the
  child's grade syllabus content, at the child's own current grade when available; add/keep a
  separate assertion that completing a practice session still returns to the Practice tab (T043).
- [X] T045 [P] [US1] Update `specs/025-subject-syllabus-pages/quickstart.md` (and
  `specs/022-home-subjects-navigation/spec.md`'s Assumptions or a superseding note there if it
  asserts "opens showing the activity picker" as current behavior) to describe Syllabus as the
  landing tab, so these docs don't contradict shipped behavior.
- [X] T046 Run the full validation suite (`npm run lint`, `npm run typecheck`, `npm test`, `npm run
  coverage`, or `validate-before-commit`) across the whole `app` workspace after T042's change,
  fixing any test that assumed Practice-first as the default.
- [X] T047 Per this project's constitution (`Development Workflow`, three-repo sequence) and
  `specs/CLAUDE.md`, add a short paragraph to today's dated post in the sibling `blog` repo
  (`../blog/YYYY-MM-DD-<slug>.md`) — or a new day's post if today's post is already published and
  the day has changed — mentioning that subject pages now open on their Syllabus view first,
  story-style for a general audience, once implementation and validation above are complete.

**Checkpoint**: Opening any subject from the home page lands on its Syllabus tab at the child's
current grade; Practice remains one click away as the second tab; finishing a practice session
still returns to Practice, not Syllabus.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies.
- **Foundational (Phase 2)**: Depends on Phase 1 (T001's grep result informs T025's deletion
  safety check later, and confirms the exact call sites T014/T015 must change). BLOCKS all user
  stories — `subjectSyllabus.ts` and the `SyllabusView` row-shape refactor are shared
  infrastructure every story's UI renders through.
- **User Story 1 (Phase 3)**: Depends on Phase 2 completion.
- **User Story 2 (Phase 4)**: Depends on Phase 3 (T011–T013's `pageSource`/`AVAILABLE_GRADES`
  wiring) for the Practice-tab check's `pageSource` variable, and on Phase 2 (T006/T010) for the
  underlying "Coming soon"/chip behavior it verifies — largely a verification + one new placeholder
  branch, not new core logic.
- **User Story 3 (Phase 5)**: Depends on Phase 2 (T002 `skillsFrameworkDomains` re-export path) but
  is otherwise independent of Phases 3–4 — it only touches `CompetencyReference.tsx` and its
  sibling files, not `SubjectPracticePage.tsx`.
- **Polish (Phase 6)**: Depends on Phases 3–5 being complete (or at least Phase 3 for a
  US1-only MVP cut, adjusting T031's scope accordingly).

### Within Phase 2

- T002, T003 → T004, T005 (module's core types/lookups exist before the row-builder that uses
  them)
- T004 → T005, T007 (shared `SyllabusRow` type before anything produces it)
- T005 → T006 (implementation before its tests)
- T004, T007 → T008 (row type + Mathematics adapter before `SyllabusView` is refactored to consume
  rows)
- T008 → T009 (refactored component before its caller is updated)
- T008 → T010 (implementation before its regression tests)

### Within Phase 3

- T002 → T011 (resolution function before it's used)
- T011 → T012, T013 (page-source branch before grade-list/row-building depend on it)
- T005, T007, T012 → T013 (both row sources must exist before the branch that picks between them)
- T003 → T014, T015 (label helper before its consumers)
- T014 → T016 (implementation before its tests), T015 → T017 (implementation before its tests)
- T013 → T018 (implementation before its tests)

### Within Phase 4

- T010 → T019 (Mathematics regression coverage must exist before it can be confirmed complete)
- T006 → T020 (reference-item coverage must exist before it can be confirmed complete)
- T011 → T021 (needs `pageSource` from Phase 3)
- T021 → T022 (implementation before its styling), T021 → T023 (implementation before its tests)

### Within Phase 5

- T002 → T024 (needs `skillsFrameworkDomains` import, already used today but confirming the
  dependency direction is unchanged)
- T024 → T025 (new content in place before the now-dead component is deleted)
- T024 → T026 (markup change before its styling), T024 → T027 (implementation before its tests)
- T024 → T028 (only if `ParentArea.test.tsx` needs adjustment)

---

## Parallel Example: Phase 2 foundational work

```bash
# T002/T003 (module skeleton) can proceed together, then T004 depends on both:
Task: "T002: resolveSubjectPage in subjectSyllabus.ts"
Task: "T003: subjectLabelFor in subjectSyllabus.ts"

# Once T004 (SyllabusRow type) lands, these can proceed in parallel by different people:
Task: "T005-T006: buildReferenceSyllabusGrade + tests in subjectSyllabus.ts"
Task: "T007: toSyllabusRows adapter in syllabus.ts (Mathematics path)"
```

## Parallel Example: Phase 3 subject reachability

```bash
Task: "T014: SubjectsList.tsx — all 20 domains"
Task: "T015: AppNav.tsx — subjectLabelFor fallback"
Task: "T016: SubjectsList.test.tsx"
Task: "T017: AppNav.test.tsx"
# All four touch different files with no cross-dependency once T002/T003 (Phase 2) exist.
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (T001) + Phase 2 (T002–T010) — the shared resolution module and row-shape
   refactor, fully tested, Mathematics behavior proven unchanged.
2. Complete Phase 3 (T011–T018) — every subject reachable with a working Syllabus tab.
3. **STOP and VALIDATE**: quickstart.md §1 (unit tests) plus a manual check of quickstart.md §3
   steps 1, 2, 4, 5, 6 (subject list, a non-Mathematics page loading, its syllabus content/count,
   grade nav, Mathematics unchanged), skipping the Practice-tab placeholder (US2) and parent-page
   cleanup (US3) steps.
4. This is independently shippable: SC-001 and SC-002 are satisfied without US2/US3.

### Incremental Delivery

1. Setup + Foundational → shared module ready, `SyllabusView` refactored with Mathematics
   regression-tested as unchanged.
2. Add User Story 1 (Phase 3) → Test independently → Deploy/Demo (MVP).
3. Add User Story 2 (Phase 4) → Practice-tab placeholder + confirmed chip/"Coming soon" behavior.
4. Add User Story 3 (Phase 5) → parent page cleaned up, content fully relocated.
5. Phase 6 → coverage, full regression, manual pass, and the mandatory blog write-up.

---

## Notes

- [P] tasks = different files, no dependencies within their phase.
- Phase 2 is larger than Phases 3–5 because every story renders through the same
  `subjectSyllabus.ts` module and refactored `SyllabusView` — there is no safe way to build a
  story's UI against the old per-story-specific shapes and migrate later.
- T008's `SyllabusView` prop-shape change is a breaking change to an internal, non-exported
  component — every caller and every existing test must be updated in the same phase, not left
  for a later cleanup pass (contracts/subject-syllabus.md).
- Every id format quoted in task descriptions (`` `${domainKey}.${tier}.${index}` ``) is copied
  verbatim from data-model.md/contracts/subject-syllabus.md — do not alter it during
  implementation without updating the spec first.
- Verify tests fail before implementing where practical (e.g. T010's updated `SyllabusView.test.tsx`
  should fail against the pre-T008 component before the refactor lands).
- Commit after each task or logical group.
- T033 (blog write-up) is not optional per this repo's CLAUDE.md — do not report the feature done
  without it.
