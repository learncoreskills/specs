# Screen-Flow Contract: Progression Radar Chart

This feature extends `specs/011-parent-area-export-import`'s existing `ParentArea` / `/parent`
route (introduced by `010-docs-and-blog`, professional `docs.css` theme). No new route is added.

## `ParentArea` → `AdvancementReport` composition (extended)

```text
ParentArea                                          (unchanged route: /parent)
└── AdvancementReport
    ├── GradeSelector                — shown whenever the active child's currentGrade is null
    │                                   (FR-002); lets the parent pick G1–G5 (FR-001)
    ├── "no progress yet" state      — unchanged from 011 FR-003, shown when there are zero
    │                                   recorded mastery signals at all, regardless of grade
    ├── MathematicsRadar             — shown once currentGrade is set (FR-003/FR-004/FR-005)
    │   └── RadarChart                   (generic, reusable inline-SVG component)
    └── WholeChildRadar              — shown once currentGrade is set (FR-006/FR-007/FR-008)
        └── RadarChart                   (same generic component, different data + placeholder
                                           axis styling)
```

- **`GradeSelector`** is the only new interactive control. It renders instead of both radar
  charts when `currentGrade` is `null`, and remains reachable afterwards (to change grade later,
  User Story 2 AS-2) as a small control above the charts, not buried in a separate settings
  screen — this satisfies SC-004's "2 actions or fewer" from the advancement report itself.
- **`MathematicsRadar`** and **`WholeChildRadar`** are thin, presentational wrappers around the
  shared `RadarChart` component — they compute their `axes` prop from
  `radar/mathematicsRadar.ts` / `radar/wholeChildRadar.ts` (data-model.md) and pass it down;
  `RadarChart` itself has no knowledge of mathematics vs. whole-child, only of generic
  `{ label, current: number | null, target: number | null, placeholderReason?: string }[]` axes
  (contracts/radar-chart-component.md).
- **The "no progress yet" state (011 FR-003) takes precedence over the grade prompt**: a child
  with zero mastery signals sees the existing empty state regardless of whether a grade is set,
  since there is nothing for either radar to plot yet. Once at least one signal exists, the
  grade prompt (if `currentGrade` is still `null`) takes over from the empty state.
- Both radar charts recompute on the same triggers `AdvancementReport` already reacts to today
  (a changing `refreshToken` after a new mastery signal, per `useMastery`'s existing contract) plus
  a change to `currentGrade` (FR-010) — no polling, no new subscription mechanism.

## Consumer guarantees

- Opening `/parent` for a child with no `currentGrade` set never shows a broken chart or a
  fabricated 0%/100% value — it shows `GradeSelector` instead (FR-002).
- Every axis rendered by either radar chart is in exactly one of three states — a real
  `current`/`target` pair, `"not-applicable-at-grade"` (mathematics areas only), or
  `"not-tracked-yet"` (whole-child non-mathematics domains only) — never an unlabeled or
  ambiguous state (spec SC-003).
