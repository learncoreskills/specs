---

description: "Task list template for feature implementation"
---

# Tasks: Progression Radar Chart

**Input**: Design documents from `/specs/012-progression-radar-chart/` (spec.md, plan.md,
research.md, data-model.md, contracts/screen-flow.md, contracts/radar-chart-component.md,
quickstart.md)

**Tests**: Included. `apps/web` carries a 70% coverage bar (ADR-0004) and the established Vitest +
React Testing Library convention (`009`/`010`/`011`); `packages/core/*` carries a 95% bar
(`packages/core/profiles/vitest.config.ts`), and Constitution Principle VI requires the new pure
aggregation functions (`radar/mathematicsRadar.ts`, `radar/wholeChildRadar.ts`) and the extended
`profiles`/`child-export` logic be directly, deterministically tested.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1 mathematics radar,
User Story 2 = P1 set/change current grade, User Story 3 = P2 illustrative whole-child radar). All
paths are relative to the `learncoreskills/app` repo (not this `specs` repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

No new package or route. Two existing core packages gain a small field/version bump
(`packages/core/profiles`, `packages/core/child-export`); `apps/web/src` gains two new pure-logic
files (`radar/`), one new static data file (`skillsFramework.ts`), three new components
(`RadarChart.tsx`, `GradeSelector.tsx`, plus thin wrappers `MathematicsRadar.tsx` /
`WholeChildRadar.tsx`), and one new hook (`useChildGrade.ts`), all under
`apps/web/src/components/parent/` and `apps/web/src/hooks/` alongside the existing `011` files.
Tests are colocated as `*.test.ts(x)` next to their source file, the established convention — no
separate `tests/` directory. No i18n resolution layer exists in `apps/web` yet (confirmed: no
`i18next` wiring, no locale files) — new labels are hardcoded English strings for now, exactly
like the existing `AdvancementReport`'s "Mental addition mastery" text, while still carrying a
`nameKey`-style key in data (`curriculum.ts`, `skillsFramework.ts`) per Constitution Principle
VII, ready for a future translation layer without a further data-shape change.

**Note on story ordering vs. spec.md**: spec.md lists User Story 1 (mathematics radar) before
User Story 2 (set/change grade); both are P1. This file sequences US2 before US1's UI-integration
task because FR-002 requires the grade prompt to gate both radar charts — US1's *computation*
logic (T016-T019) has no dependency on US2 and can be built in parallel, but US1's task that wires
the mathematics radar into `AdvancementReport` (T021) needs US2's `GradeSelector` to exist first.
This matches how `plan.md`'s Project Structure and `contracts/screen-flow.md` already describe the
composition.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: No new package or dependency is needed (plan.md Technical Context — no charting
library added). Confirm the baseline is green before extending existing packages.

- [X] T001 Run `npm test --workspaces --if-present` and `npm run typecheck --workspaces
  --if-present` from the `app` repo root to confirm a clean baseline before starting (no code
  change; failing baseline must be resolved first, separately from this feature).

**Checkpoint**: Baseline green. Safe to start Foundational changes.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared data layer every user story depends on — the new `currentGrade` field,
its export/import support, and the generalization from one hardcoded competency to "all known
competencies" that both radar charts need to read.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

- [X] T002 [P] Add `currentGrade: 1 | 2 | 3 | 4 | 5 | null` to the `ChildProfile` interface in
  `packages/core/profiles/src/types.ts` (data-model.md: "MUST be an integer in `1..5`, or
  `null`"). Add a short doc comment noting a profile read from storage with no `currentGrade` key
  (created before this feature) is treated as `null`, not an error.
- [X] T003 [P] Add `setChildGrade(store: KeyValueStore, childId: string, grade: 1|2|3|4|5):
  void` to `packages/core/profiles/src/profiles.ts` (same read-modify-write shape as
  `switchActiveChild`: throws if `childId` doesn't match an existing profile), and update
  `readState`'s default so a profile object missing `currentGrade` normalizes to
  `currentGrade: null` when read. Export `setChildGrade` from `packages/core/profiles/src/index.ts`.
- [X] T004 [US-shared] Add tests in `packages/core/profiles/src/profiles.test.ts`: a freshly
  created profile has `currentGrade: null`; `setChildGrade` persists a value in `1..5` and it
  survives a fresh read; `setChildGrade` throws for an unknown `childId`; a profile object
  manually written to storage without a `currentGrade` key reads back as `null`. (depends on
  T002, T003)
- [X] T005 [P] Bump `packages/core/child-export/src/types.ts`: add `ChildExportFileV2`
  (`schemaVersion: 2`) with `profile.currentGrade: 1|2|3|4|5|null` alongside the unchanged v1
  fields (data-model.md); update `ChildExportProfile` to include `currentGrade`; set
  `CURRENT_SCHEMA_VERSION = 2`.
- [X] T006 Add the `{ fromVersion: 1, migrate }` step to `packages/core/child-export/src/migrations.ts`
  that sets `profile.currentGrade = null` on a v1 payload (research.md Decision "child-export
  bumps to schema v2"); do not modify `OLDEST_SUPPORTED_SCHEMA_VERSION` (v1 files must keep
  importing, per `specs/011` FR-005). (depends on T005)
- [X] T007 Update `packages/core/child-export/src/serialize.ts` to always write
  `schemaVersion: 2` and carry `currentGrade` through, and `packages/core/child-export/src/parse.ts`'s
  `isValidShape` to require `profile.currentGrade` be `null` or an integer in `1..5` — reject as
  `invalid-shape` otherwise (data-model.md validation rule; contracts/radar-chart-component.md's
  child-export contract). (depends on T005)
- [X] T008 [P] Extend `packages/core/child-export`'s tests: serialize/parse round-trip for a v2
  file with a non-null `currentGrade`; migrating a `schemaVersion: 1` fixture (add
  `tests/fixtures/v1.json` if one doesn't already exist, matching `specs/011`'s convention)
  produces `currentGrade: null`; a hand-edited file with `currentGrade: 6` (out of range) is
  rejected as `invalid-shape`. (depends on T006, T007)
- [X] T009 Generalize `apps/web/src/curriculum.ts`: export the full list of known competencies as
  `allCompetencies: Competency[]` (today just `[mentalAdditionCompetency]`), add a
  `mathematicsAreas` registry keyed by the 17 top-level areas from `docs/product/CURRICULUM.md`
  (each with a stable `areaKey` and a `nameKey`-style label), and a
  `getMathematicsAreaForCompetency(competency: Competency): string` lookup derived from each
  competency id's namespace segment (research.md: `math.addition.mental` → `"addition"`).
- [X] T010 Generalize `apps/web/src/hooks/useMastery.ts` to compute a `CompetencyMastery[]` (one
  entry per `curriculum.ts`'s `allCompetencies`) instead of being hardcoded to
  `mentalAdditionCompetency`; keep the same `refreshToken`-forces-recompute contract. Update
  `apps/web/src/hooks/useMastery.test.ts` accordingly (existing single-competency assertions must
  still pass unchanged — this is a mechanical generalization, not a behavior change for today's
  one real competency). (depends on T009)
- [X] T011 Refactor `apps/web/src/components/parent/AdvancementReport.tsx`'s existing
  single-competency display to read the mental-addition entry out of the now-array-shaped
  `useMastery` result, preserving its exact current rendered text/behavior (regression safety —
  `AdvancementReport.test.tsx`'s existing assertions must keep passing unmodified). (depends on
  T010)

**Checkpoint**: `currentGrade` exists end-to-end (profile → export/import), and mastery data is
available for every known competency, not just one. User story work can now begin.

---

## Phase 3: User Story 2 - Set and change a child's current grade (Priority: P1)

**Goal**: A parent can set the active child's current grade (G1–G5) and change it later, with the
value persisted and immediately available to both radar charts.

**Independent Test**: Set a grade via `GradeSelector`, reload the page, and confirm the same grade
is still shown; change it to a different value and confirm the new value persists.

### Implementation for User Story 2

- [X] T012 [P] [US2] Add `useChildGrade(childId: string | null)` hook in
  `apps/web/src/hooks/useChildGrade.ts`: reads the active child's `currentGrade` from
  `@learncoreskills/profiles` and exposes a `setGrade(grade: 1|2|3|4|5)` function that calls
  `setChildGrade` and updates local state. Add `apps/web/src/hooks/useChildGrade.test.ts` (mirrors
  `useProfiles.test.ts`'s structure).
- [X] T013 [US2] Implement `GradeSelector` in `apps/web/src/components/parent/GradeSelector.tsx`:
  renders five options labeled "G1".."G5" (research.md: numeric `1..5` storage, `` `G${n}` ``
  display), calls `useChildGrade`'s `setGrade` on selection, and shows the currently-selected
  grade when one is already set (so it doubles as the "change grade later" control, User Story 2
  AS-2). Add `apps/web/src/components/parent/GradeSelector.test.tsx`: renders all five options;
  selecting one calls through to persist it; re-rendering with an already-set grade shows it
  selected. (depends on T012)
- [X] T014 [US2] Wire `GradeSelector` into `AdvancementReport.tsx`: when the active child's
  `currentGrade` is `null` **and** at least one mastery signal exists (the existing "no progress
  yet" state from `specs/011` FR-003 takes precedence over the grade prompt, per
  contracts/screen-flow.md), render `GradeSelector` in place of both radar charts (FR-002); once a
  grade is set, keep `GradeSelector` visible as a small "change grade" control above the charts
  (satisfies SC-004: 2 actions or fewer). (depends on T013, T011)
- [X] T015 [US2] Extend `apps/web/src/components/parent/AdvancementReport.test.tsx`: a child with
  signals but no `currentGrade` shows the grade prompt and no radar chart; setting a grade removes
  the prompt; the set grade is still shown/selected after a simulated reload (re-render from
  fresh storage read). (depends on T014)

**Checkpoint**: A parent can set and change the active child's grade from the advancement report;
the value survives a reload. User Story 2 is independently functional and testable.

---

## Phase 4: User Story 1 - See the mathematics radar at a glance (Priority: P1) 🎯 MVP

**Goal**: The advancement report renders a radar chart with one axis per top-level mathematics
area, plotting current mastery (average, at the child's current grade) against a 100% target.

**Independent Test**: With a child's `currentGrade` set (via T003's `setChildGrade`, directly in a
test — no dependency on US2's UI to validate this story's own logic) and mastery signals recorded
for `math.addition.mental`, confirm the "Addition" axis shows the correct average percentage and
every other area axis shows the "not yet applicable at this grade" state, not 0%.

### Implementation for User Story 1

- [X] T016 [P] [US1] Implement `computeMathematicsAreaProgress(competencies, masterySignals,
  currentGrade)` in `apps/web/src/radar/mathematicsRadar.ts` (contracts/radar-chart-component.md
  signature; data-model.md `MathematicsAreaProgress`): for each `mathematicsAreas` entry, filter
  `competencies` to that area (via `getMathematicsAreaForCompetency`) with `level === currentGrade`;
  if none, return `status: "not-applicable-at-grade"`; otherwise compute the unweighted mean of
  each matching competency's `computeCompetencyMastery(...).percentage` (treating a competency
  with zero recorded attempts as contributing 0%, per FR-008/mastery-engine's own convention) as
  `currentPercentage`, with `targetPercentage: 100`.
- [X] T017 [P] [US1] Add `apps/web/src/radar/mathematicsRadar.test.ts`: an area with a matching,
  partially-mastered competency at the current grade returns the right average; an area with zero
  matching competencies at the current grade returns `"not-applicable-at-grade"` with no
  percentage; an unattempted competency at the current grade contributes 0%, not `null`/`NaN`;
  changing `currentGrade` changes which competencies are included (mirrors spec.md's Edge Cases
  and quickstart.md Scenario 4). (depends on T016)
- [X] T018 [P] [US1] Implement the generic `RadarChart` component in
  `apps/web/src/components/parent/RadarChart.tsx` per contracts/radar-chart-component.md: takes
  an `axes: { key, label, current, target, state }[]` prop (≥3 entries expected; falls back to a
  plain labeled list rather than crashing below that), renders one spoke per axis as inline SVG,
  plots `current`/`target` as two overlaid polygons for `state === "tracked"` axes only, and
  renders a visually muted spoke with no plotted point for any other `state`, with every axis's
  label and value/placeholder-state also exposed as text (not only inside the SVG shapes) per the
  component's accessibility contract.
- [X] T019 [P] [US1] Add `apps/web/src/components/parent/RadarChart.test.tsx`: renders one spoke
  per axis in the `axes` array; a `"tracked"` axis's current/target values are reflected in the
  rendered polygons (or their underlying point data) and in accessible text; a
  `"not-applicable-at-grade"`/`"not-tracked-yet"` axis renders no numeric 0/100 anywhere
  (SC-003) and its accessible text names the placeholder state; fewer than 3 axes falls back to a
  labeled list without throwing.
- [X] T020 [US1] Implement `MathematicsRadar` in `apps/web/src/components/parent/MathematicsRadar.tsx`:
  reads `curriculum.ts`'s `mathematicsAreas`/`allCompetencies`, the generalized `useMastery`
  result, and the active child's `currentGrade` (via `useChildGrade`), calls
  `computeMathematicsAreaProgress`, maps the result to `RadarChart`'s `axes` prop, and renders
  `RadarChart`. (depends on T016, T018, T009, T010)
- [X] T021 [US1] Wire `MathematicsRadar` into `AdvancementReport.tsx`: render it once
  `currentGrade` is non-null (after the grade-prompt gate from T014), alongside the existing
  per-competency text `AdvancementReport` already shows (T011) — this is additive, not a
  replacement. (depends on T020, T014)
- [X] T022 [US1] Extend `AdvancementReport.test.tsx` / add scenario coverage matching
  quickstart.md Scenarios 3–4: with a grade set and `math.addition.mental` signals recorded, the
  "Addition" axis shows the correct percentage and other areas show the placeholder state;
  changing the grade (via `GradeSelector`, now available from US2) changes which axis is
  "tracked". (depends on T021, T015)

**Checkpoint**: The mathematics radar is fully functional against real mastery data. Combined
with User Story 2, this is the feature's MVP — stop here and validate/demo if time-constrained.

---

## Phase 5: User Story 3 - See the illustrative whole-child skill map (Priority: P2)

**Goal**: A second radar chart spans every `PRIMARY-SKILLS-FRAMEWORK.md` domain; the mathematics
axis reuses real data from User Story 1, every other axis is an explicit, unambiguous "not
tracked yet" placeholder.

**Independent Test**: Open the advancement report with a grade set and confirm a second chart
renders 20 axes total, with exactly one ("Mathematics") showing a real value equal to the
mathematics radar's own aggregate, and the other 19 showing accessible "not tracked yet" text —
never a fabricated percentage.

### Implementation for User Story 3

- [X] T023 [P] [US3] Add `apps/web/src/skillsFramework.ts`: a static, ordered list of the 20
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` domains (sections A–T), each with a `domainKey` and a
  `nameKey`-style label — display-only data, no computation.
- [X] T024 [P] [US3] Implement `computeWholeChildSkillMap(mathematicsAreaProgress:
  MathematicsAreaProgress[])` in `apps/web/src/radar/wholeChildRadar.ts`
  (contracts/radar-chart-component.md: this function MUST NOT take `competencies`,
  `masterySignals`, or `currentGrade` as parameters, enforcing at the type level that
  non-mathematics domains can never gain a computed value): the `"mathematics"` domain entry gets
  `status: "tracked"`, `currentPercentage` = the mean of every `"tracked"`
  `MathematicsAreaProgress.currentPercentage`, `targetPercentage: 100`; every other
  `skillsFramework.ts` domain gets `status: "not-tracked-yet"`, `currentPercentage: null`,
  `targetPercentage: null`. Add `apps/web/src/radar/wholeChildRadar.test.ts` covering both cases,
  including "zero tracked mathematics areas" (mathematics itself shows
  `"not-applicable-at-grade"` upstream) producing a sensible mathematics-domain result rather than
  `NaN`. (depends on T023, T016)
- [X] T025 [US3] Implement `WholeChildRadar` in `apps/web/src/components/parent/WholeChildRadar.tsx`:
  takes the same `MathematicsAreaProgress[]` `MathematicsRadar` already computes, calls
  `computeWholeChildSkillMap`, maps to `RadarChart`'s `axes` prop (mapping `"not-tracked-yet"` to
  the same non-plotted, muted-with-accessible-text spoke style `RadarChart` already supports), and
  renders `RadarChart`. (depends on T024, T018)
- [X] T026 [US3] Wire `WholeChildRadar` into `AdvancementReport.tsx`, rendered alongside
  `MathematicsRadar` once `currentGrade` is set (contracts/screen-flow.md composition). (depends
  on T025, T021)
- [X] T027 [US3] Extend `AdvancementReport.test.tsx`: the whole-child radar's mathematics axis
  value matches the mathematics radar's own aggregate exactly; each of the other 19 axes exposes
  accessible text identifying it as not tracked (FR-008 — never phrased or styled as a failure);
  a blind-review-style assertion that no non-mathematics axis renders a numeric percentage
  anywhere in the DOM (SC-003). (depends on T026)

**Checkpoint**: All three user stories are independently functional. Full feature complete.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Consistency and verification across all three stories.

- [X] T028 [P] Add/extend styling in `apps/web/src/docs.css` for `RadarChart` and `GradeSelector`
  so both stay within the existing calm/professional parent-area theme (FR-009) — no new
  stylesheet, no child-facing (`App.css`) styles reused here.
- [X] T029 [P] Run `npm run coverage --workspace apps/web`, `--workspace packages/core/profiles`,
  and `--workspace packages/core/child-export`; confirm the 70%/95% bars (ADR-0004 /
  `profiles`'s `vitest.config.ts`) still hold with the new code included.
- [X] T030 Walk through `quickstart.md` Scenarios 1–6 end-to-end in a running `npm run dev
  --workspace apps/web` session, including the v1-export-still-imports regression check
  (Scenario 6).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — run first.
- **Foundational (Phase 2)**: Depends on Setup. BLOCKS all user stories (T002–T011 are the shared
  `currentGrade` + "all competencies" data layer every story reads).
- **User Story 2 (Phase 3)**: Depends on Foundational only.
- **User Story 1 (Phase 4)**: Its computation/UI-primitive tasks (T016–T020) depend only on
  Foundational and can proceed in parallel with Phase 3; its `AdvancementReport`-integration task
  (T021) additionally depends on Phase 3's T014 (the grade-prompt gate must exist first).
- **User Story 3 (Phase 5)**: Depends on Foundational and on User Story 1's `mathematicsRadar.ts`
  (T016) and `RadarChart` (T018); its integration task (T026) additionally depends on Phase 4's
  T021.
- **Polish (Phase 6)**: Depends on all three user stories being complete.

### Parallel Opportunities

- T002/T003 (profiles) and T005 (child-export types) can start in parallel; T009 (curriculum.ts)
  is independent of both and can also start immediately after Setup.
- Within Phase 4, T016/T017 (pure function + its tests) and T018/T019 (RadarChart + its tests) are
  fully independent of each other (different files, no shared state) and can be built in parallel;
  both must land before T020.
- Phase 3 (User Story 2) and Phase 4's T016–T020 (User Story 1's non-integration work) can proceed
  in parallel once Foundational is done — only the final integration tasks (T021, T014) have a
  cross-story ordering constraint.

## Implementation Strategy

### MVP First (User Stories 2 + 1)

1. Complete Phase 1 (Setup) and Phase 2 (Foundational).
2. Complete Phase 3 (User Story 2 — grade selection) — needed for FR-002's gate.
3. Complete Phase 4 (User Story 1 — mathematics radar).
4. **STOP and VALIDATE**: quickstart.md Scenarios 1–4. This is the feature's real value —
   demoable/shippable on its own even before the illustrative whole-child chart exists.

### Incremental Delivery

1. Foundational → grade + generalized mastery data ready.
2. User Story 2 → parent can set a grade → demo.
3. User Story 1 → mathematics radar renders real data → demo (MVP complete).
4. User Story 3 → whole-child illustrative chart added → demo.
5. Polish → styling consistency + coverage confirmation.
