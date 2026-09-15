# Phase 0 Research: Progression Radar Chart

No `NEEDS CLARIFICATION` markers remained in the Technical Context (the spec's own Assumptions
section already resolved every open product question). The items below are the technical
decisions made while grounding the plan in the actual `../app` codebase.

## Decision: hand-rolled inline SVG, no charting library

**Decision**: Build `RadarChart.tsx` as a small, dependency-free inline SVG component.

**Rationale**: `apps/web/package.json` has zero charting/UI-kit dependencies today —
`AdvancementReport`, `BuildInfo`, and every other parent-area component are plain React + hand
written CSS (`docs.css`). A radar chart with ≤20 axes, two overlaid shapes (current + target), and
a distinct "not tracked" / "not yet applicable" per-axis visual state is well within what a ~150
line SVG component can do (compute point positions with basic trig, one `<polygon>` per shape,
one `<text>`/marker per axis). Matches the project's established minimal-dependency pattern and
avoids taking on a chart library's bundle size, theming friction, and API surface for a shape this
simple.

**Alternatives considered**:
- A charting library (e.g. Recharts, Chart.js): rejected — first new runtime UI dependency in the
  project, disproportionate to the actual complexity of a radar chart with two series, and would
  need its own theming work to match the existing calm/professional parent-area look anyway.

## Decision: category/domain grouping lives in `apps/web`, not in a core package

**Decision**: Mathematics-area grouping (which competency belongs to "Addition" vs "Fractions"
etc.) and the whole-child domain list are both app-layer, presentation-facing data — not new
fields on the `Competency` type in `@learncoreskills/competency-model`.

**Rationale**: `specs/003-mastery-engine`'s FR-006 already anticipated this exact chart and
explicitly scoped "the chart itself is a UI concern, not part of this spec" — the mastery engine's
job stops at per-competency percentages. `@learncoreskills/competency-model`'s data model
(`specs/001-competency-model/data-model.md`) also treats content grouping above the individual
competency as out of scope ("the actual mathematics competency tree content" is `CURRICULUM.md`'s
job, not the schema's). Keeping grouping in `apps/web/src/curriculum.ts` (mathematics areas) and a
new `apps/web/src/skillsFramework.ts` (whole-child domains) avoids widening any core package's
contract for what is, today, purely a display concern with a single real competency behind it.

**Mechanism**: each `Competency.id` already encodes its area in its namespace (the one real
example, `math.addition.mental`, encodes area `addition` as its second segment). A small lookup
table in `curriculum.ts` maps each known competency to one of the 17 `CURRICULUM.md` area keys;
content authors extend that table as new competencies are added. This needs no schema change and
no migration.

**Alternatives considered**:
- Add a `categoryKey` field to `Competency` itself: rejected for now — would touch
  `@learncoreskills/competency-model`'s validated schema (`validate.ts`) for a grouping that, with
  exactly one real competency in the whole app today, has no second data point to validate the
  design against. Revisit once real multi-area mathematics content exists (tracked as a follow-up,
  not blocking this feature).

## Decision: `currentGrade` stored as `1 | 2 | 3 | 4 | 5 | null`, not a `"G1"`-style string

**Decision**: `ChildProfile.currentGrade` uses the same `1 | 2 | 3 | 4 | 5` numeric domain as
`Competency.level` (`@learncoreskills/competency-model`); `null` means "not yet set" (FR-002's
prompt state).

**Rationale**: Every comparison this feature needs ("is this competency's level the child's
current grade") is a direct `===` against `Competency.level`, which is already numeric
(`specs/001-competency-model/data-model.md`). Storing a `"G3"`-style string would require parsing
at every comparison site for no benefit — the "G1..G5" label is purely a display convention, not a
storage detail. UI components render `currentGrade` as `` `G${currentGrade}` ``.

**Alternatives considered**:
- String enum `"G1" | ... | "G5"`: rejected as an unnecessary parse/format step at every
  comparison, for a value never persisted or displayed outside this app's own UI.

## Decision: `currentGrade` bumps `child-export` to schema v2 with a trivial migration

**Decision**: Add `currentGrade` to `ChildExportProfile`/`ChildExportFileV2`
(`schemaVersion: 2`); add one migration step `{ fromVersion: 1, migrate }` that sets
`currentGrade: null` on any v1 file being imported, per the existing pattern documented in
`packages/core/child-export/src/migrations.ts`.

**Rationale**: `specs/011-parent-area-export-import` FR-005 requires every schema change to ship
as a new version plus a migration, never a silent shape change — this is exactly that case. A v1
export was written before `currentGrade` existed, so "not yet set" (`null`) is the only correct
interpretation of an old file, matching how a real device with no grade set behaves today (FR-002
prompt).

**Alternatives considered**:
- Treat `currentGrade` as forward-compatible "extra field, ignore if absent" without bumping the
  version: rejected — contradicts `specs/011`'s explicit FR-005 contract (every shape change is a
  new, documented version), and `child-export/src/parse.ts`'s `isValidShape` already treats the
  shape strictly, not permissively.

## Decision: generalize `useMastery` rather than add a parallel hook

**Decision**: `apps/web/src/hooks/useMastery.ts` is generalized to compute
`CompetencyMastery[]` for every competency in the app's known competency list (currently just
`mentalAdditionCompetency`), instead of being hardcoded to one competency. The radar
aggregation functions (`radar/mathematicsRadar.ts`, `radar/wholeChildRadar.ts`) consume that
array; `AdvancementReport`'s existing single-competency display is refactored to read from the
same array (its own behavior is unchanged — same data, sourced generically instead of by name).

**Rationale**: Avoids two separate code paths reading the same underlying signal log for
overlapping purposes, which would otherwise drift as more competencies are authored. This is a
mechanical generalization (loop over competencies instead of naming one), not a behavior change
for the existing single-competency case.

**Alternatives considered**:
- Leave `useMastery` as-is and add a second, radar-specific hook that also reads the signal log:
  rejected — duplicates the read path and the "which competencies exist" list in two places.
