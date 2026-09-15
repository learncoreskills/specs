# Phase 1 Data Model: Advancement Report Skill Table

Derived from `spec.md` Key Entities, refined by `research.md`. Every entity below is either an
unchanged existing type, a one-constant change to existing logic, or a derived (computed, not
stored) view — no new stored field and no new storage mechanism.

## `GradeMastery` / `CompetencyMastery` (unchanged shape, changed window — `@learncoreskills/mastery-engine`)

| Field | Type | Notes |
|---|---|---|
| `MAX_ATTEMPTS_CONSIDERED` (internal constant, `grade-mastery.ts`) | `number` | Changes from `10` to `50` (research.md). Not part of either type's public shape — an implementation detail of `computeGradeMastery`. |
| `GradeMastery.percentage` | `number \| "not-started"` | Unchanged shape; now derived from up to the most recent 50 signals instead of 10. |
| `GradeMastery.attemptsConsidered` | `number` | Unchanged shape; now `min(50, total attempts)` instead of `min(10, total)`. |
| `GradeMastery.mastered` | `boolean` | Unchanged: `percentage >= 90`. Threshold itself is untouched by this feature. |
| `CompetencyMastery.percentage` | `number` | Unchanged shape: average of `grades[].percentage`, "not-started" counted as 0. Now reflects the wider per-grade window transitively. |

**Validation rules**: none change. `MIN_ATTEMPTS_FOR_PERCENTAGE = 5` (the "not-started" threshold)
and `MASTERY_THRESHOLD = 90` are unchanged (spec FR-009).

**State transitions**: none change — this is a recomputation-window change, not a new state.

## `SkillTableRow` (derived, not stored)

One entry per attempted competency (spec FR-002/FR-003), computed fresh on every render from
`(competencies: Competency[], mastery: CompetencyMastery[])`.

| Field | Type | Notes |
|---|---|---|
| `competencyId` | `string` | e.g. `"math.addition.mental"` — joins back to `Competency`/`CompetencyMastery`. |
| `subjectLabel` | `string` | The competency's subject display label (today always "Mathematics" — spec Assumptions). Sourced the same way `AdvancementReport`/`CompetencySubjectSection` already resolve subject labels, not re-derived. |
| `skillLabel` | `string` | The competency's display name (`nameKey`-resolved, matching existing convention — Constitution Principle VII). |
| `grades` | `Array<{ grade: number; percentage: number \| null }>` | One entry per grade tier `1..competency.gradeCount` (research.md: length-driven, not hardcoded). `percentage` is `null` when that tier's `GradeMastery.percentage === "not-started"` (spec FR-006: renders as a blank cell, never 0%). |

**Computed by**: `apps/web/src/report/skillTable.ts` (pure function, per Constitution Principle
VI). Filters `mastery` down to competencies with at least one non-"not-started" grade entry
(research.md's "attempted" definition), then maps each survivor's `CompetencyMastery.grades` into
this row shape, joining in the source `Competency` for its subject/label.

**Ordering**: rows are emitted in `allCompetencies` order (the existing canonical competency list
order — same convention `useMastery` already returns), so the table's row order is stable and
matches the order competencies are declared in `curriculum.ts`.

## Relationships

```text
Competency * ──── 1 CompetencyMastery          (existing, via computeCompetencyMastery)
CompetencyMastery.grades[] ──── 1..1 SkillTableRow.grades[]   (reshaped 1:1, same length)
CompetencyMastery[] ──filter(attempted)──> SkillTableRow[]    (this feature, new derivation)
```

- `SkillTableRow[]` is a view, recomputed on every render from data `AdvancementReport` already
  holds (`useMastery`'s existing `CompetencyMastery[]`, `allCompetencies`) — it is never itself
  persisted, per Constitution Principle VI (recomputable from source of truth, never a mutable
  aggregate), matching `MathematicsAreaProgress`/`WholeChildSkillMap`'s precedent from
  `012-progression-radar-chart`.

## Out of scope (confirmed from spec)

- Any change to `@learncoreskills/competency-model` or `@learncoreskills/plugin-engine` — untouched.
- Any change to how `MasterySignal`s are recorded or stored — only how many of them are considered
  when computing a grade-tier percentage.
- Sorting, filtering, or pagination controls on the table beyond the attempted-only row filter
  (spec Assumptions).
- Any change to `ChildExportFileV2` or export/import — the window change affects computation over
  existing signals, not the signal log's own shape.
