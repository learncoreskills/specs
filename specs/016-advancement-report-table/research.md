# Phase 0 Research: Advancement Report Skill Table

No `NEEDS CLARIFICATION` markers remained in the Technical Context — the two open product
questions (row/column shape of the table, and whether the rolling-window change was in scope) were
resolved directly with the user before `spec.md` was written. The items below are the technical
decisions made while grounding the plan in the actual `../app` codebase.

## Decision: widen `MAX_ATTEMPTS_CONSIDERED` in place, no new parameter

**Decision**: In `packages/core/mastery-engine/src/grade-mastery.ts`, change the constant
`MAX_ATTEMPTS_CONSIDERED` from `10` to `50`. `computeGradeMastery` and `computeCompetencyMastery`
keep their existing signatures — no new parameter, no per-caller opt-in/opt-out.

**Rationale**: Spec User Story 2 requires this to be an app-wide change with a single source of
truth, affecting every existing consumer (mastery text, both radar charts) identically to the new
table. `computeGradeMastery` already isolates this as one named constant with a doc comment stating
the exact window size (`grade-mastery.ts:6,12`) — bumping it is a one-line change with no ripple
effect on the function's shape, callers, or the `GradeMastery`/`CompetencyMastery` types. Every
caller already goes through `computeCompetencyMastery`/`computeGradeMastery`
(`useMastery.ts`, `mathematicsRadar.ts`), so there is exactly one place to change.

**Alternatives considered**:
- Add a `windowSize` parameter, defaulting to 50, so callers could opt into different windows:
  rejected — the spec calls for one uniform window everywhere, and no current or anticipated
  caller needs a different value; a parameter nobody varies is unjustified surface area (YAGNI).
- Compute two windows (10 and 50) and let the table use the new one while other displays keep the
  old one: rejected — spec User Story 2 explicitly requires the existing text and radar charts to
  also reflect the wider window; keeping two windows would contradict FR-008.

## Decision: skill table derivation lives in `apps/web`, as a pure function over `CompetencyMastery[]`

**Decision**: A new pure function (`apps/web/src/report/skillTable.ts`) takes the same
`Competency[]` and `CompetencyMastery[]` that `AdvancementReport` and `useMastery` already have in
hand, and derives `SkillTableRow[]`: one row per competency with at least one non-"not-started"
grade entry, carrying that competency's `grades: GradeMastery[]` through largely as-is for the
component to render as columns.

**Rationale**: No new mastery computation is needed — `CompetencyMastery.grades` (from
`@learncoreskills/mastery-engine`) already has exactly the shape the table needs: one
`GradeMastery` per grade tier, each either a `percentage` or `"not-started"`. This mirrors how
`computeMathematicsAreaProgress` (`012-progression-radar-chart`) is a thin, pure aggregation over
the same underlying data rather than a new mastery formula — the table follows the same pattern one
level down (per-skill rows instead of per-area axes).

**Alternatives considered**:
- Compute the table inline inside `AdvancementReport.tsx`: rejected — the same "pure function,
  independently unit-testable" pattern the radar charts already established
  (`radar/mathematicsRadar.ts`) keeps the row-filtering/shaping logic (spec FR-002/FR-003: only
  attempted skills) testable without rendering React, and keeps `AdvancementReport` itself a thin
  composition root, consistent with its current role.
- Extend `mastery-engine` itself with a "table view" function: rejected — filtering to
  "attempted-only" and reshaping into row/column form is presentation logic specific to this one
  parent-facing table, not a general mastery-computation concern; `mastery-engine` stays scoped to
  computing mastery, not to shaping it for a particular UI (same boundary `research.md` for 012
  already drew for area/domain grouping).

## Decision: "attempted" means "at least one grade with `percentage !== "not-started"`"

**Decision**: A competency is included as a table row iff at least one of its `GradeMastery` entries
has a numeric `percentage` (i.e. `attemptsConsidered >= 5` at that grade tier, the existing
"not-started" threshold from `grade-mastery.ts`). A competency where every grade tier is
`"not-started"` is omitted entirely (spec FR-003).

**Rationale**: Reuses the existing, already-defined "not-started" threshold
(`MIN_ATTEMPTS_FOR_PERCENTAGE = 5`) as the sole notion of "attempted enough to show" — there is no
separate, looser "has the child touched this at all" signal to introduce, and the spec explicitly
asks for blank cells (not 0%) below that threshold (FR-006), which only makes sense if the same
threshold also governs row inclusion. This keeps exactly one definition of "attempted" in the
whole feature, at exactly one existing threshold.

**Alternatives considered**:
- Include a row for any competency with at least one *raw* signal (even below the 5-attempt
  threshold), showing all-blank cells until 5 attempts accumulate: rejected — spec Acceptance
  Scenario 5 and FR-006 treat sub-threshold attempts as blank, and a row that is 100% blank cells
  provides the parent no information while still cluttering the table; waiting for the first
  populated cell before showing the row is simpler and matches "no progress yet" precedent from
  `011-parent-area-export-import`.

## Decision: table column set is driven by `Competency.gradeCount`, not hardcoded to G1-G5

**Decision**: `SkillMasteryTable` renders one column per grade tier from `1` to that competency's
row's `gradeCount` — sourced from the row's own `grades.length` (already exactly `gradeCount` long,
per `computeCompetencyMastery`), not a literal `[1,2,3,4,5]` constant.

**Rationale**: Spec Edge Cases explicitly calls out that the table must not require every skill to
have exactly 5 tiers, even though every skill happens to today. `CompetencyMastery.grades` is
already generated as `Array.from({ length: competency.gradeCount }, ...)`
(`competency-mastery.ts:15`), so reading its length is both correct and requires no new field.

**Alternatives considered**:
- Render a fixed 5-column table (`G1`..`G5`) unconditionally: rejected — technically simpler today
  (every competency currently has `gradeCount: 5`) but silently wrong the day a competency with a
  different `gradeCount` is authored; deriving from data costs nothing extra now.
