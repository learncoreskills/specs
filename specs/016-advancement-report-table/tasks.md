---

description: "Task list template for feature implementation"
---

# Tasks: Advancement Report Skill Table

**Input**: Design documents from `/specs/016-advancement-report-table/` (spec.md, plan.md,
research.md, data-model.md, contracts/skill-table-data.md, quickstart.md)

**Tests**: Included. `apps/web` carries a 70% coverage bar (ADR-0004) and the established Vitest +
React Testing Library convention (`009`/`010`/`011`/`012`); `packages/core/mastery-engine` carries
a 95% bar (`packages/core/mastery-engine/vitest.config.ts`), and Constitution Principle VI requires
the widened window and the new pure row-derivation function be directly, deterministically tested.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1 per-skill mastery
table, User Story 2 = P1 wider rolling window). All paths are relative to the
`learncoreskills/app` repo (not this `specs` repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)

## Path Conventions

No new package or route. `packages/core/mastery-engine` gets a one-constant change; `apps/web/src`
gains one new pure-logic file (`report/skillTable.ts`) and one new component
(`components/parent/SkillMasteryTable.tsx`), wired into the existing
`components/parent/AdvancementReport.tsx` alongside `011`/`012`'s existing content. Tests are
colocated as `*.test.ts(x)` next to their source file, the established convention.

**Note on story independence**: Unlike `012`, User Story 1 (the table) and User Story 2 (the wider
window) touch entirely disjoint files and have no ordering dependency on each other — the table's
row-derivation function (`skillTable.ts`) simply consumes whatever `CompetencyMastery[]`
`useMastery` already produces, regardless of the window size behind it. Both are listed as
Foundational-free, independently startable phases; they only compose at runtime (the shipped table
happens to show last-50 numbers once both land).

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: No new package or dependency is needed (plan.md Technical Context — no charting
library, no new UI-kit). Confirm the baseline is green before extending existing code.

- [X] T001 Run `npm test --workspaces --if-present` and `npm run typecheck --workspaces
  --if-present` from the `app` repo root to confirm a clean baseline before starting (no code
  change; a failing baseline must be resolved first, separately from this feature).

**Checkpoint**: Baseline green. Safe to start either user story.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Neither user story requires new shared infrastructure beyond what `009`-`012` already
built (`useMastery`, `allCompetencies`, `CompetencyMastery`/`GradeMastery` types,
`AdvancementReport`'s existing empty-state gate all already exist). No tasks in this phase.

**Checkpoint**: N/A — proceed directly to user story phases after Phase 1.

---

## Phase 3: User Story 1 - See a per-skill mastery table (Priority: P1) 🎯 MVP

**Goal**: The advancement report renders a table with one row per attempted mathematics skill and
one score column per grade tier the skill defines, blank where that tier hasn't been attempted.

**Independent Test**: With mastery signals recorded for one competency at one grade tier (≥5
attempts) and at least one other competency left completely untouched, confirm the table shows
exactly one row, with only the attempted grade tier's column filled in and the untouched
competency absent entirely.

### Implementation for User Story 1

- [X] T002 [P] [US1] Define `SkillTableRow` (data-model.md: `competencyId`, `subjectLabel`,
  `skillLabel`, `grades: Array<{ grade: number; percentage: number | null }>`) and implement
  `deriveSkillTableRows(competencies: Competency[], mastery: CompetencyMastery[]):
  SkillTableRow[]` in `apps/web/src/report/skillTable.ts` (contracts/skill-table-data.md): include
  a competency iff at least one `GradeMastery.percentage !== "not-started"` (research.md's
  "attempted" definition); map each survivor's `grades` 1:1, converting `"not-started"` to `null`
  (spec FR-006); emit rows in `competencies` order (data-model.md Ordering); resolve
  `subjectLabel`/`skillLabel` the same way `AdvancementReport`/`CompetencySubjectSection` already
  resolve subject/competency display labels.
- [X] T003 [P] [US1] Add `apps/web/src/report/skillTable.test.ts`: a competency with one attempted
  grade tier and others below the 5-attempt threshold produces one row with only that tier's
  percentage filled and the rest `null`; a competency with zero attempted tiers produces no row
  (spec FR-002/FR-003); two attempted competencies produce two independent rows in
  `allCompetencies` order; an all-untouched `mastery` array returns `[]`. (depends on T002)
- [X] T004 [US1] Implement `SkillMasteryTable` in
  `apps/web/src/components/parent/SkillMasteryTable.tsx`: props `{ rows: SkillTableRow[] }`
  (contracts/skill-table-data.md), renders one `<table>` with header cells "Subject", "Skill", and
  one header cell per grade tier spanning `1..max(row.grades.length)` across all `rows`, one body
  row per `SkillTableRow`; a grade tier with `percentage: null` renders as a blank cell (e.g. an
  em dash), never `"0%"` (spec FR-006). Purely presentational — no computation, no data access of
  its own. (depends on T002)
- [X] T005 [P] [US1] Add `apps/web/src/components/parent/SkillMasteryTable.test.tsx`: renders one
  row per entry in `rows` with Subject/Skill text and correct score/blank per grade-tier cell; a
  `null` grade entry never renders `"0%"` anywhere; an empty `rows` array renders a table with only
  header content (no body rows) without throwing. (depends on T004)
- [X] T006 [US1] Wire `SkillMasteryTable` into `apps/web/src/components/parent/AdvancementReport.tsx`:
  compute `deriveSkillTableRows(allCompetencies, allMastery)` from the existing `useMastery` result
  already held there, and render `<SkillMasteryTable rows={rows} />` whenever `rows.length > 0`,
  alongside (not gated by) the existing `GradeSelector`/radar charts — the table does not depend on
  `currentGrade` being set (contracts/skill-table-data.md composition). The existing "no progress
  yet" empty-state return continues to take precedence, so the table is naturally absent in that
  state. (depends on T006's dependencies T002, T004)
- [X] T007 [US1] Extend `apps/web/src/components/parent/AdvancementReport.test.tsx` matching
  quickstart.md Scenarios 1-5: one attempted skill at one grade tier shows one row with only that
  column filled; two attempted skills (different competencies) show two independent rows; a never-
  attempted competency never appears as a row; a child with zero mastery signals shows the existing
  empty state with no table rendered; a grade tier with attempts below the 5-attempt threshold
  renders blank, not `"0%"`. (depends on T006)

**Checkpoint**: The per-skill table is fully functional against real mastery data, independent of
whether a grade is set. This is the feature's MVP — stop here and validate/demo if time-constrained.

---

## Phase 4: User Story 2 - Mastery scores reflect a longer recent history (Priority: P1)

**Goal**: Every mastery percentage in the app (the existing mastery text, both radar charts, and
the new table) is computed from up to the most recent 50 attempts per competency+grade, instead of
10, with the "not-started" (5 attempts) and "mastered" (90%) thresholds unchanged.

**Independent Test**: Record 20 signals for one competency+grade — the oldest 10 incorrect, the
most recent 10 correct — and confirm `computeGradeMastery` returns 50% (10 of 20 correct), not 100%
(which only the most-recent-10 window would produce); independent of whether the new table exists.

### Implementation for User Story 2

- [X] T008 [US2] Change `MAX_ATTEMPTS_CONSIDERED` from `10` to `50` in
  `packages/core/mastery-engine/src/grade-mastery.ts` (research.md: one-constant change, no
  signature change); update the function's doc comment ("Considers only the most recent min(10,
  total)...") to say 50 instead of 10.
- [X] T009 [US2] Update `packages/core/mastery-engine/src/grade-mastery.test.ts`: rewrite any
  existing assertion pinned to the old 10-attempt window for the new 50; add a case with 20 total
  signals (oldest 10 incorrect, most recent 10 correct) asserting the result reflects all 20, not
  only the most recent 10 (spec User Story 2 AS-1); add a case with more than 50 signals asserting
  attempts older than the most recent 50 have no effect on the result (spec AS-2); add/keep a case
  confirming fewer than 5 attempts still yields `"not-started"` (spec AS-3, threshold unchanged);
  add/keep a case confirming a computed percentage of exactly 90% is still `mastered: true` (spec
  AS-4, threshold unchanged). (depends on T008)
- [X] T010 [P] [US2] Review `packages/core/mastery-engine/src/competency-mastery.test.ts` for any
  fixture whose expected average implicitly assumed the old 10-attempt window; update expected
  values as needed so the suite passes against the new window with no behavioral gap left
  unverified. (depends on T008)
- [X] T011 [US2] Extend `apps/web/src/components/parent/AdvancementReport.test.tsx` (or
  `apps/web/src/radar/mathematicsRadar.test.ts`, whichever already exercises a multi-attempt
  fixture) with a regression case: record more than 10 signals for one competency+grade such that
  the last-10 and last-50 percentages would differ, and confirm the existing mastery text and the
  Mathematics Radar's corresponding axis both reflect the last-50 calculation with no code change
  required in either display beyond the shared `mastery-engine` fix (spec User Story 2 AS-5;
  contracts/skill-table-data.md's "exactly one mastery calculation, reused everywhere" guarantee).
  (depends on T008)

**Checkpoint**: The wider rolling window is in effect everywhere mastery is computed. Combined with
User Story 1, both P1 stories are complete — full feature delivered.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Consistency and verification across both stories.

- [X] T012 [P] Add/extend styling in `apps/web/src/docs.css` for `SkillMasteryTable` so it stays
  within the existing calm/professional parent-area theme, consistent with `RadarChart`'s and
  `CompetencySubjectSection`'s existing styling — no new stylesheet, no child-facing (`App.css`)
  styles reused here.
- [X] T013 [P] Run `npm run coverage --workspace apps/web` and `npm run coverage --workspace
  packages/core/mastery-engine`; confirm the 70%/95% bars (ADR-0004 /
  `mastery-engine/vitest.config.ts`) still hold with the new and changed code included.
- [X] T014 Walk through `quickstart.md` Scenarios 1-8 end-to-end in a running `npm run dev
  --workspace apps/web` session, including the wider-window regression checks (Scenarios 6-8).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — run first.
- **Foundational (Phase 2)**: Empty — no shared infrastructure needed beyond Phase 1's baseline
  check. Both user stories may start immediately after Phase 1.
- **User Story 1 (Phase 3)**: Depends on Phase 1 only.
- **User Story 2 (Phase 4)**: Depends on Phase 1 only. Fully independent of Phase 3 — different
  files, no shared state, no ordering constraint either direction.
- **Polish (Phase 5)**: Depends on both user stories being complete (T012 styles the component
  from Phase 3; T013/T014 verify both together).

### Parallel Opportunities

- Phase 3 (User Story 1) and Phase 4 (User Story 2) can be built fully in parallel by different
  contributors — they share no file.
- Within Phase 3: T002/T003 (pure function + its tests) can proceed in parallel with nothing else
  in that phase yet started; T004/T005 (component + its tests) depend on T002 but not on each
  other's test file until both exist; T006/T007 (integration) come last.
- Within Phase 4: T008 must land first (the constant change); T009 and T010 can then proceed in
  parallel (different test files); T011 depends only on T008.

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup).
2. Complete Phase 3 (User Story 1 — the table itself).
3. **STOP and VALIDATE**: quickstart.md Scenarios 1-5. The table is demoable/shippable on real
   mastery data even before the window widens (it will simply reflect last-10 numbers until Phase
   4 lands).

### Incremental Delivery

1. Setup → baseline confirmed green.
2. User Story 1 → per-skill table renders → demo (MVP).
3. User Story 2 → every mastery number (including the table's) widens to a 50-attempt window →
   demo.
4. Polish → styling consistency + coverage confirmation + full quickstart walkthrough.
