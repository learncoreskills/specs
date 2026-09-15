# Implementation Plan: Advancement Report Skill Table

**Branch**: `016-advancement-report-table` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/016-advancement-report-table/spec.md`

## Summary

Add a per-skill mastery table to the parent-facing advancement report (`specs/011`), alongside the
existing radar charts (`specs/012`): one row per mathematics competency the child has attempted at
least once, one score column per grade tier the competency defines (today always G1-G5), blank
where that tier hasn't been attempted. This reuses `@learncoreskills/mastery-engine`'s existing
per-grade mastery computation unchanged — no new mastery logic, just a new presentational
aggregation over the same `GradeMastery[]` data `useMastery` already produces. Alongside this, widen
the mastery engine's rolling window from the most recent 10 attempts to the most recent 50, in
`packages/core/mastery-engine`, which is a one-constant change with app-wide effect (also changes
the existing mastery text and both radar charts, as intended).

## Technical Context

**Language/Version**: TypeScript (workspace `tsconfig.base.json`, ES2022 target), React 19.

**Primary Dependencies**: React 19 (`apps/web`); no new dependency — a plain HTML `<table>`,
consistent with the app's existing zero-UI-kit, hand-rolled-component pattern (`RadarChart.tsx`,
`CompetencySubjectSection.tsx`).

**Storage**: Browser `localStorage`, via the existing mastery-signal log storage
(`apps/web/src/storage/masterySignals.ts`). No new storage mechanism, no schema change — the
window widening is a pure change to how existing signals are read, not to what's stored.

**Testing**: Vitest + `@testing-library/react`, matching existing conventions
(`useMastery.test.ts`, `AdvancementReport.test.tsx`, `mastery-engine`'s existing
`grade-mastery.test.ts` / `competency-mastery.test.ts`).

**Target Platform**: Browser (responsive web/PWA) — same target as the rest of `apps/web`.

**Project Type**: Web application — npm workspaces monorepo (`packages/core/*` pure TypeScript
logic, `apps/web` React UI), existing structure, no new package boundary.

**Performance Goals**: Table computation and render complete within a single React render pass for
the realistic V1 scale (a handful of competencies per child) — no special performance work needed.

**Constraints**: Must work fully on-device, no network dependency (Constitution Principle IV) — the
table and the window change are both pure client-side computation over already-local data.

**Scale/Scope**: One child at a time (the active profile). Today's real competency content is four
competencies (`math.addition.mental`, `math.subtraction.mental`, `math.multiplication.mental`,
`math.division.mental`), each spanning grade tiers 1-5 (`gradeCount: 5`) — the table's row count and
column count both grow correctly as more competencies are authored, without further changes,
because both are driven by data (`allCompetencies`, each competency's own `gradeCount`) rather than
hardcoded.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First**: N/A — no lesson content, no change to the practice loop. Pass.
- **II. Mastery Over Completion**: The table and the window change both reuse
  `computeCompetencyMastery`/`computeGradeMastery`'s existing sustained-performance formula
  (minimum 5 attempts before showing a percentage, now considering up to the most recent 50 rather
  than 10 — a *larger* sustained-performance sample, strictly in the spirit of this principle, not
  against it). No new, weaker mastery notion introduced. Pass.
- **III. Progressive, Non-Linear Difficulty**: The table surfaces the existing Grade 1-5
  abstraction per skill; it introduces no new progression model and does not assume linear,
  one-at-a-time progression — a child can show scores at multiple grade tiers of the same skill
  simultaneously, which the table displays exactly as-is. Pass.
- **IV. Local-First Privacy**: All computation stays on-device, over already-stored signals; no
  new field, no new storage, no network call. Pass.
- **V. Plugin Architecture**: No exercise plugin touched; the table is app-layer presentation over
  existing mastery output. Pass.
- **VI. Determinism & Testability (NON-NEGOTIABLE)**: The window-widening change is a one-constant
  edit to an already deterministic, already heavily-unit-tested pure function
  (`computeGradeMastery`); existing tests pinned to the old 10-attempt window must be updated
  alongside it, and new tests must cover the wider window explicitly (spec User Story 2 acceptance
  scenarios). The table's own row/column derivation is a new pure function, unit-tested the same
  way as `computeMathematicsAreaProgress`. Pass.
- **VII. Multilingual and Multi-Subject by Design**: Table column/row labels reuse the existing
  `Subject`/`Competency` `nameKey`-style labels already used elsewhere in the report — no new
  hardcoded display strings introduced beyond what the codebase's pre-i18n convention already
  accepts (same as every existing parent-area component). Pass.
- **VIII. Free Core, Paid Convenience**: The advancement report remains part of the free core
  product; nothing here is gated. Pass.
- **Product Constraints (mathematics-only)**: Every row is a real, mathematics competency with real
  tracked mastery data — no non-mathematics domain, no illustrative/placeholder content, so this
  feature isn't even relying on the constitution's illustrative-content exception. Pass.

No violations. Complexity Tracking is not needed.

## Project Structure

### Documentation (this feature)

```text
specs/016-advancement-report-table/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
│   └── skill-table-data.md
└── tasks.md             # Phase 2 output (/speckit-tasks — not created by this command)
```

### Source Code (repository: `../app`, sibling to this `specs` repo)

```text
packages/core/mastery-engine/src/
├── grade-mastery.ts           # MAX_ATTEMPTS_CONSIDERED: 10 -> 50 (one-constant change)
└── grade-mastery.test.ts      # existing tests re-pinned to the new window; new cases added for
                                #   >10 and >50 attempt histories (spec User Story 2)

apps/web/src/
├── report/                    # NEW directory (or alongside radar/, sibling convention)
│   ├── skillTable.ts          # NEW — pure fn: (competencies, mastery: CompetencyMastery[]) ->
│   │                           #   SkillTableRow[], filtering out untouched competencies
│   └── skillTable.test.ts
└── components/parent/
    ├── SkillMasteryTable.tsx  # NEW — renders SkillTableRow[] as an HTML table
    ├── SkillMasteryTable.test.tsx
    ├── AdvancementReport.tsx  # extended to compute SkillTableRow[] from the existing `useMastery`
    │                           #   result and render <SkillMasteryTable> alongside the radar charts
    └── AdvancementReport.test.tsx  # existing file, extended
```

**Structure Decision**: Extends the existing monorepo layout exactly as-is — one one-constant
change in an existing core package (`mastery-engine`) plus new app-layer modules under
`apps/web/src` (one new pure-function module, one new component), following the same
data-model/component split `012-progression-radar-chart` already established for the radar charts
(`radar/mathematicsRadar.ts` + `components/parent/MathematicsRadar.tsx`). No new package, no new
top-level directory, no new external dependency.

## Complexity Tracking

*No violations — section not needed.*
