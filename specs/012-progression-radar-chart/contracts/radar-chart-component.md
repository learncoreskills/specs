# Component Contract: `RadarChart`

The one new, generic, reusable UI primitive this feature introduces
(`apps/web/src/components/parent/RadarChart.tsx`). Both `MathematicsRadar` and `WholeChildRadar`
(contracts/screen-flow.md) are thin data-mapping wrappers around this same component — it has no
mathematics- or framework-specific knowledge.

## Props (shape, not literal TypeScript)

```text
RadarChart({
  axes: Array<{
    key: string                 // stable identity, e.g. areaKey / domainKey
    label: string                // already-resolved display text (i18n resolved by the caller)
    current: number | null       // 0-100, or null when not plottable
    target: number | null        // 0-100, or null when not plottable
    state: "tracked" | "not-applicable-at-grade" | "not-tracked-yet"
  }>
})
```

- `axes` MUST have at least 3 entries to render as a polygon (a radar chart is undefined below 3
  axes); both callers in this feature always pass their full fixed axis list (17 mathematics
  areas, 20 whole-child domains), so this floor is never actually exercised at the call sites, but
  the component MUST NOT crash if it ever is — it falls back to a simple labeled list.
- When `state !== "tracked"`, `current` and `target` MUST be `null` and the component MUST render
  that axis's spoke in a visually distinct, muted style (not a 0% or 100% point on the two
  plotted shapes) with the `label` still shown, so the axis remains legible as "not measured" —
  never as "measured at zero" (spec SC-003, FR-005, FR-008).
- When `state === "tracked"`, the component plots `current` on the "current mastery" polygon and
  `target` on the "target" polygon/shape for that axis, both on the same 0–100 radial scale
  shared by every axis.
- The component is purely presentational: it performs no data fetching, no aggregation, and no
  i18n resolution — all of that happens in the caller (`radar/mathematicsRadar.ts`,
  `radar/wholeChildRadar.ts`) per data-model.md, keeping `RadarChart` itself trivially unit
  testable with hand-constructed `axes` arrays.

## Accessibility contract

- Every axis's `label` and current value (or placeholder state) MUST also be available as text
  (e.g. an adjacent visually-hidden list or `<title>`/`aria-label` per point) — the SVG shapes
  alone MUST NOT be the only way to read the data, consistent with the calm/professional
  parent-facing UI's general accessibility expectations (no chart-only information).

## Radar-data function contracts (pure functions, data-model.md)

```text
computeMathematicsAreaProgress(
  competencies: Competency[],
  masterySignals: MasterySignal[],
  currentGrade: 1 | 2 | 3 | 4 | 5,
) => MathematicsAreaProgress[]

computeWholeChildSkillMap(
  mathematicsAreaProgress: MathematicsAreaProgress[],
) => WholeChildSkillMap[]
```

- Both are pure (Constitution Principle VI): same inputs always produce the same output, no
  I/O, no `Date.now()`/randomness. Unit-testable exactly like
  `@learncoreskills/mastery-engine`'s existing `computeCompetencyMastery`/`rankWeakestCompetencies`.
- `computeMathematicsAreaProgress` MUST be called only when `currentGrade` is non-null (the
  screen-flow contract's `GradeSelector` gate enforces this at the call site); it has no defined
  behavior for `currentGrade: null` and MUST NOT be called with it.
- `computeWholeChildSkillMap` never reads `masterySignals`, `competencies`, or `currentGrade`
  directly — only the mathematics domain's already-computed values from its `mathematicsRadar`
  argument — enforcing at the type level that non-mathematics domains can never accidentally gain
  a computed value (Constitution v1.5.0 exception boundary).

## Child-export schema v2 contract (extends `packages/core/child-export`)

- `serializeChildExport` MUST always write `schemaVersion: 2` and include `profile.currentGrade`
  (research.md, data-model.md).
- `parseChildExport` MUST accept both `schemaVersion: 1` (migrating `currentGrade` to `null`) and
  `schemaVersion: 2`, per `specs/011`'s FR-005 "old files always import" contract — this feature
  MUST NOT drop v1 support as a side effect of adding v2.
- A hand-edited or corrupted file with `profile.currentGrade` outside `null`/`1..5` MUST be
  rejected as `invalid-shape`, same `ParseResult` contract `specs/011` already defines — no new
  `reason` value is introduced by this feature.
