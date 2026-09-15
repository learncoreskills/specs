# Feature Specification: Progression Radar Chart

**Feature Branch**: `012-progression-radar-chart`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "given this skill we expect to have, i would like to show and the
progression report some kind of spider net graph with make skill category, where the kids stands
and where he should be in G1,G2,G3,G4 and G5. it will help visually see where the kid is." Refined
through follow-up: two radar variants (a mathematics-focused one using `docs/product/CURRICULUM.md`
top-level areas, and an illustrative whole-child one spanning every domain in
`docs/product/PRIMARY-SKILLS-FRAMEWORK.md`); current position is the average mastery percentage,
per category, of that category's competencies targeted at the child's current grade; the target is
full (100%) mastery of the current grade's expected competencies, shown as a reference shape so
gaps are visually obvious. Per the constitution's 1.5.0 amendment, the whole-child radar's
non-mathematics axes are illustrative placeholders only ("not tracked yet") — no new subject data
or computation.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See the mathematics radar at a glance (Priority: P1)

As a parent, I want a radar/spider chart in the advancement report with one axis per top-level
mathematics area (Number sense, Addition, Fractions, Geometry, ...), showing my child's current
mastery against full mastery of their current grade, so I can immediately see which areas are
strong and which need attention — without reading a long list of percentages.

**Why this priority**: This is the feature's core value and the only variant backed by real,
existing mastery data (`specs/003-mastery-engine`, whose FR-006 already anticipates exposing
mastery "in a shape suitable for a radar/spider-chart visualization"). It extends the advancement
report from `specs/011-parent-area-export-import`, which explicitly deferred charts as a future
enhancement — this is that enhancement, scoped to mathematics.

**Independent Test**: Can be tested by opening the advancement report for a child with recorded
mastery signals across several mathematics areas and a set current grade, and confirming the chart
renders one axis per area with a plotted current-mastery value and a full-mastery target shape,
matching the underlying per-competency mastery percentages.

**Acceptance Scenarios**:

1. **Given** a child with a set current grade and recorded mastery signals in multiple mathematics
   areas, **When** the parent opens the advancement report, **Then** the mathematics radar renders
   one axis per top-level mathematics area, each plotted at the average mastery percentage of that
   area's competencies targeted at the child's current grade, alongside a target shape at 100%.
2. **Given** a mathematics area with zero competencies targeted at the child's current grade (e.g.
   an area that only introduces content at a later grade), **When** the chart renders, **Then**
   that axis is shown in a distinct "not yet applicable at this grade" state rather than as 0%
   mastery (which would misleadingly suggest a weakness).
3. **Given** a child with no recorded mastery signals at all, **When** the parent opens the
   advancement report, **Then** the mathematics radar renders with every axis at 0% current
   mastery and the target shape still visible, consistent with the existing "no progress yet"
   state from `specs/011-parent-area-export-import`.

---

### User Story 2 - Set and change a child's current grade (Priority: P1)

As a parent, I want to tell the system which grade (G1–G5) my child is currently in, so the radar
chart's target — "full mastery of the current grade" — reflects my child's actual grade rather
than a guess, and so I can update it as my child advances.

**Why this priority**: Every other part of this feature depends on knowing the child's current
grade; no existing spec captures it (`specs/006-accounts-privacy` explicitly deferred age/age band
to a later phase, and no grade field exists anywhere in the child profile today). Without this
story, the radar chart has no way to know which competencies count toward "the current grade's
target."

**Independent Test**: Can be tested by setting a current grade for a child in the parent area,
confirming it persists across sessions, and confirming the radar charts recompute against the
newly set grade.

**Acceptance Scenarios**:

1. **Given** a child profile with no current grade set, **When** the parent opens the advancement
   report, **Then** they see a prompt to set the child's current grade before either radar chart
   renders its target shape.
2. **Given** a child profile, **When** the parent sets or changes its current grade to any of
   G1–G5, **Then** the value is saved to that child's profile and both radar charts (where
   applicable) immediately reflect the new grade.

---

### User Story 3 - See the illustrative whole-child skill map (Priority: P2)

As a parent, I want a second, whole-child radar chart spanning every domain from the primary-skills
framework (language, science, money, physical skills, and so on — not only mathematics), so I can
see the full map of what a well-rounded primary education covers, even though today's app only
tracks mathematics in detail.

**Why this priority**: Lower priority than User Story 1 because it is explicitly illustrative
rather than data-backed for 19 of its 20 axes — it delivers orientation/context value ("here is the
whole map, and here is the one slice we track today"), not a new tracked capability. This story
exists only because of the constitution's 1.5.0 exception permitting a purely illustrative
whole-child visualization without implying new subject scope.

**Independent Test**: Can be tested by opening the advancement report and confirming a second chart
renders with one axis per `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` domain, where the mathematics
axis shows the same real value as User Story 1's chart (aggregated to one point) and every other
axis is visibly and unambiguously marked as not tracked, with no fabricated percentage.

**Acceptance Scenarios**:

1. **Given** a child with a set current grade, **When** the parent opens the advancement report,
   **Then** a whole-child radar renders with one axis per framework domain (A through T); the
   mathematics axis shows that child's overall current-grade mathematics mastery (the average
   across all mathematics areas), and every other axis is rendered as an explicit "not tracked
   yet" placeholder, visually distinguished from a real 0% value.
2. **Given** the whole-child radar is displayed, **When** a parent inspects a "not tracked yet"
   axis (e.g. by hovering or tapping it, per platform convention), **Then** they see a short
   explanation that the app does not track that subject yet, without implying the child is
   failing that area.

---

### Edge Cases

- What happens when a mathematics area has some competencies at the child's current grade and some
  at other grades? Only the competencies targeted at the child's current grade count toward that
  area's axis value (per User Story 1, AS-1); competencies targeted at other grades are excluded
  from this chart entirely (they may still appear elsewhere, e.g. a full competency list).
- What happens when a child's current grade is changed after mastery signals already exist? The
  radar recomputes from the existing mastery data against the newly set grade's competency set —
  no mastery data is lost or recalculated differently; only which competencies count toward each
  axis changes.
- What happens when a competency that contributes to an axis's average has zero recorded attempts
  ("not started", per `specs/003-mastery-engine` FR-007)? It contributes 0% to that axis's average,
  consistent with how the mastery engine already treats unattempted tiers/competencies elsewhere
  (`specs/003-mastery-engine` FR-008).
- What happens when a competency referenced by the current grade's target set no longer exists in
  the current competency model (e.g. after a content change)? It is excluded from the average,
  mirroring the existing edge case in `specs/011-parent-area-export-import`.
- What happens on the whole-child radar if mathematics itself has zero applicable competencies at
  the child's current grade (e.g. grade set but content not yet authored for it)? The mathematics
  axis shows a "not yet applicable at this grade" state (same as User Story 1, AS-2), distinct from
  the other axes' "not tracked yet" state — one means "we track this subject but not at this
  grade," the other means "we don't track this subject at all."

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The parent area MUST let a parent set and change the active child's current grade,
  as one of G1, G2, G3, G4, or G5.
- **FR-002**: The advancement report MUST prompt the parent to set a current grade for any child
  who does not yet have one, before rendering either radar chart's target shape (per User Story 2,
  AS-1).
- **FR-003**: The advancement report MUST render a mathematics radar chart with one axis per
  top-level mathematics competency area (as listed in `docs/product/CURRICULUM.md`).
- **FR-004**: For each mathematics axis, the system MUST compute the current-position value as the
  average mastery percentage (per `specs/003-mastery-engine`) across that area's competencies
  targeted at the child's current grade, and MUST render a target shape representing 100% (full
  mastery of the current grade's expected competencies) on the same axes.
- **FR-005**: An axis with zero competencies targeted at the child's current grade MUST be
  rendered in a distinct "not yet applicable at this grade" state, never as a 0% value.
- **FR-006**: The advancement report MUST also render a second, whole-child radar chart with one
  axis per domain defined in `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`, per the constitution's
  illustrative-exception carve-out (v1.5.0).
- **FR-007**: On the whole-child radar, the mathematics axis MUST show the child's overall current
  mathematics mastery (the average across all mathematics areas' current-grade values from
  FR-004); every other axis MUST be rendered as an explicit "not tracked yet" placeholder backed
  by no computed value, clearly and unambiguously distinguished from a real 0% or low-mastery
  value.
- **FR-008**: The whole-child radar's "not tracked yet" axes MUST NOT imply, through labeling or
  visual weight, that the child is failing or behind in those domains — they communicate absence
  of tracking, not absence of skill.
- **FR-009**: Both radar charts MUST use the calm/professional parent-facing visual language (per
  the constitution's two-audience look-and-feel split), consistent with the rest of the advancement
  report.
- **FR-010**: Both radar charts MUST recompute immediately (without requiring a page reload) when
  the active child's current grade changes or when new mastery signals are recorded.
- **FR-011**: Neither radar chart's rendering MUST require a network connection or any
  server-side component (per Constitution Principle IV) — both are computed entirely from
  on-device data.

### Key Entities

- **Current grade**: a new attribute on a child's profile (extending
  `specs/006-accounts-privacy/spec.md`'s `ChildProfile`), one of G1–G5, set and changed by the
  parent. Not derived from age/age band, which remains out of scope per that spec. Drives which
  competencies count as "the current grade's target" for both radar charts.
- **MathematicsAreaProgress**: a derived, read-only value per top-level mathematics area — the
  area's label, its current-position percentage (or "not yet applicable at this grade"), and the
  fixed 100% target. Computed from existing `CompetencyMastery` data
  (`specs/003-mastery-engine`); not a new stored data type.
- **WholeChildSkillMap**: a derived, read-only, illustrative view with one entry per
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` domain — a label, and either a real percentage
  (mathematics only, reused from MathematicsAreaProgress) or a "not tracked yet" marker (every
  other domain). Not a new stored data type, and never a basis for exercises, mastery computation,
  or any other subject's product functionality (per the constitution's illustrative-only
  exception).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent can identify their child's single weakest mathematics area from the radar
  chart, without reading any numeric list, in one glance (validated as: correctly identified in a
  usability check without prompting).
- **SC-002**: 100% of mathematics radar axis values exactly match the corresponding average of
  `specs/003-mastery-engine` mastery percentages for that area's current-grade competencies, for
  every rendering.
- **SC-003**: 100% of non-mathematics axes on the whole-child radar are visually and textually
  distinguishable from a real data value in a blind review (no reviewer mistakes a "not tracked
  yet" axis for a real low-mastery score).
- **SC-004**: A parent can set or change their child's current grade in 2 actions or fewer from the
  advancement report.
- **SC-005**: Both radar charts reflect a changed current grade or newly recorded mastery signal
  without any manual refresh action.

## Assumptions

- **Mathematics-area grouping is a content-authoring concern, not a new runtime data model.** Each
  `Competency` (`specs/001-competency-model`) is assumed to be attributable to exactly one
  top-level mathematics area from `docs/product/CURRICULUM.md` (e.g. via its existing id namespace
  or a lightweight grouping key added at content-authoring time) — this spec does not mandate a
  specific mechanism, only that the grouping exists and is unambiguous per competency.
- **Current grade is per-child, parent-set, and independent of the deferred age/age band field.**
  `specs/006-accounts-privacy` deferred age/age band entirely; this spec introduces "current
  grade" as its own minimal field rather than waiting on or conflating with that deferred work,
  since the radar chart cannot function without knowing which grade's competencies are "current."
- **"Average mastery percentage" is a simple, unweighted mean** across the applicable
  competencies' `CompetencyMastery` percentages (treating any competency with zero recorded
  attempts as 0%, consistent with how `specs/003-mastery-engine` FR-008 already treats unattempted
  tiers) — no competency within an area is weighted more heavily than another for v1.
- **The whole-child radar's domain list is a fixed, static list of labels** derived from
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`'s section headings (A–T), not read from any runtime
  `Subject` data store — since only mathematics exists as a real `Subject` today, the other 19
  labels exist purely for display.
- **Both charts share the same current-grade target concept**: "the target" always means 100% of
  the competencies tagged for the child's current grade — never a fixed end-of-primary (G5)
  ceiling regardless of the child's actual current grade. A younger child's target circle is
  therefore based on a smaller, easier competency set than an older child's, not a harder,
  fixed one.

## Out of Scope

- Any real mastery tracking, exercise content, or competency model for subjects other than
  mathematics (the whole-child radar's other 19 axes remain permanently illustrative until a
  future spec deliberately brings another subject into scope, per the constitution).
- Historical/trend views (e.g. how the radar looked last month) — this spec shows only the current
  snapshot, consistent with `specs/011-parent-area-export-import`'s deferral of trend lines.
- Deriving current grade automatically from age, age band, or mastery data — it is explicitly
  parent-set (User Story 2).
- Multi-child comparison on the same chart — the chart is scoped to the single active child, per
  `specs/011-parent-area-export-import`'s existing single-child assumption.
- Printable/exportable versions of the chart image itself (distinct from the existing data
  export/import in `specs/011-parent-area-export-import`, which remains text/data, not a chart
  image).

## Related

- `specs/011-parent-area-export-import/spec.md` — the advancement report this feature extends;
  explicitly deferred charts as a future enhancement.
- `specs/003-mastery-engine/spec.md` — source of per-competency mastery percentages; FR-006
  already anticipated a radar/spider-chart consumer of this data.
- `specs/001-competency-model/spec.md` — defines `Competency.level` (1–5), the basis for "targeted
  at the child's current grade."
- `specs/006-accounts-privacy/spec.md` — defines `ChildProfile`, extended here with a current-grade
  field.
- `docs/product/CURRICULUM.md` — source of the mathematics radar's top-level area labels.
- `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` — source of the whole-child radar's domain labels.
- `.specify/memory/constitution.md` (v1.5.0) — the illustrative-only exception permitting the
  whole-child radar's non-mathematics axes.
