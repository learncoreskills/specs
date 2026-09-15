# Contract: Skill Table Data & Composition

This feature extends `specs/011-parent-area-export-import`'s existing `ParentArea` / `/parent`
route and `specs/012-progression-radar-chart`'s existing `AdvancementReport` composition. No new
route is added.

## `ParentArea` → `AdvancementReport` composition (extended)

```text
ParentArea                                          (unchanged route: /parent)
└── AdvancementReport
    ├── "no progress yet" state      — unchanged (011 FR-003)
    ├── GradeSelector                — unchanged (012 FR-002)
    ├── MathematicsRadar             — unchanged (012)
    ├── WholeChildRadar              — unchanged (012)
    └── SkillMasteryTable            — NEW, shown whenever at least one competency has been
                                        attempted (spec FR-001), independent of whether
                                        `currentGrade` is set — the table has no per-grade
                                        "target" concept the way the radar charts do, so it does
                                        not wait on `GradeSelector`
        └── (rows from apps/web/src/report/skillTable.ts, data-model.md SkillTableRow[])
```

- **`SkillMasteryTable`** does not depend on `currentGrade` — unlike the two radar charts (which
  need a current grade to know which competencies "count" toward each axis), the table simply
  shows every attempted competency's full grade-by-grade breakdown, so it renders as soon as any
  mastery signal exists, before or after a grade is chosen.
- **The "no progress yet" state (011 FR-003) still takes precedence**: a child with zero mastery
  signals sees the existing empty state; `SkillMasteryTable` is not rendered in that state
  (spec Acceptance Scenario 4), consistent with both radar charts' existing precedence rule.
- `SkillMasteryTable` recomputes on the same trigger the rest of `AdvancementReport` already reacts
  to (`useMastery`'s existing `refreshToken` contract) — no polling, no new subscription mechanism.

## `skillTable(competencies, mastery)` function contract

```text
function deriveSkillTableRows(
  competencies: Competency[],
  mastery: CompetencyMastery[],
): SkillTableRow[]
```

- **Input**: the same `Competency[]` (`allCompetencies`) and `CompetencyMastery[]` (`useMastery`'s
  result) `AdvancementReport` already holds — no new data source, no new read of the signal log.
- **Output**: one `SkillTableRow` (data-model.md) per competency with at least one grade tier whose
  `percentage !== "not-started"` (research.md's "attempted" definition), in `competencies` order.
  A competency with every grade tier `"not-started"` produces no row (spec FR-002/FR-003).
- **Purity**: deterministic given its inputs, no side effects, no read of storage itself
  (Constitution Principle VI) — same contract shape as `computeMathematicsAreaProgress`.
- **Empty result**: when every competency is entirely unattempted, returns `[]`; the caller
  (`AdvancementReport`) is expected to already be in the "no progress yet" empty state in that
  case (spec Acceptance Scenario 4), so `SkillMasteryTable` is simply not rendered rather than
  rendered with zero rows.

## `SkillMasteryTable` component contract

- **Props**: `{ rows: SkillTableRow[] }` — purely presentational, no computation, no data access
  of its own (same split `RadarChart` established: computation in a pure function/hook, rendering
  in a dumb component).
- **Rendering**: one `<table>` with a header row (`Subject`, `Skill`, one header cell per grade
  tier present across `rows` — see below) and one body row per `SkillTableRow`.
- **Column set**: the table's grade-tier columns span `1..max(row.grades.length for row in rows)`
  across all rows, so a competency with fewer grade tiers than another simply leaves the extra
  cells blank rather than the table needing a variable-width layout per row (spec Edge Cases: no
  skill currently has fewer than 5 tiers, but the contract must not assume exactly 5).
- **Blank cells**: a grade tier with `percentage: null` (data-model.md) renders as an empty cell
  (e.g. an em dash or blank `<td>`), never `"0%"` (spec FR-006) — same visual convention the radar
  charts already use for their own "not applicable" / "not tracked" axis states, so a parent reads
  "blank" consistently as "not attempted" throughout the whole report.

## Consumer guarantees

- Opening `/parent` for a child with at least one attempted competency always shows
  `SkillMasteryTable` with exactly the competencies that have real data — never a row for an
  untouched skill, never a fabricated score for an unattempted grade tier (spec SC-002, SC-003).
- Every percentage shown in `SkillMasteryTable` is byte-for-byte the same number
  `computeGradeMastery` would return for that competency+grade elsewhere in the app (spec SC-003)
  — there is exactly one mastery calculation in the codebase, reused everywhere.
