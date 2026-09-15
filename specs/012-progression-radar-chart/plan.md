# Implementation Plan: Progression Radar Chart

**Branch**: `012-progression-radar-chart` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/012-progression-radar-chart/spec.md`

## Summary

Add two radar/spider charts to the parent-facing advancement report (`specs/011`): a
mathematics-focused chart (one axis per top-level `CURRICULUM.md` area, real mastery data) and an
illustrative whole-child chart (one axis per `PRIMARY-SKILLS-FRAMEWORK.md` domain, mathematics
real, everything else an explicit "not tracked yet" placeholder per the constitution's v1.5.0
exception). Both charts plot current mastery against a 100%-of-current-grade target. This requires
a new `currentGrade` field on `ChildProfile` (parent-set, not previously specified anywhere), a
generalization of mastery lookup from today's single hardcoded competency to all known
competencies, and a hand-rolled SVG radar chart component — no new runtime dependency, consistent
with the app's existing minimal-dependency pattern (no charting library in `apps/web`'s
`package.json` today).

## Technical Context

**Language/Version**: TypeScript (workspace `tsconfig.base.json`, ES2022 target), React 19.

**Primary Dependencies**: React 19 + React Router 7 (`apps/web`); no charting library exists today
and none is added — the radar chart is a hand-rolled inline SVG component, consistent with how
`AdvancementReport`/`BuildInfo` are already plain React+CSS with zero UI-kit dependency.

**Storage**: Browser `localStorage`, via the existing `KeyValueStore` abstraction in
`@learncoreskills/profiles` (child profiles) and the existing mastery-signal log storage in
`apps/web/src/storage/masterySignals.ts`. No new storage mechanism.

**Testing**: Vitest + `@testing-library/react`, matching every existing package/app (`*.test.ts(x)`
colocated with source, per `useMastery.test.ts` / `AdvancementReport.test.tsx` conventions).

**Target Platform**: Browser (responsive web/PWA), per the constitution's Product Constraints —
same target as the rest of `apps/web`.

**Project Type**: Web application — npm workspaces monorepo (`packages/core/*` pure
TypeScript logic, `apps/web` React UI), existing structure, no new package boundary required
beyond the two small core-package changes below.

**Performance Goals**: Chart computation and render complete within a single React render pass
(no perceptible delay) for the realistic V1 scale of a handful of competencies per child — no
special performance work needed at this data volume.

**Constraints**: Must work fully on-device, no network dependency (Constitution Principle IV); no
new personal data field beyond the minimal-data allowlist (Constitution Principle IV) —
`currentGrade` is a coarse, non-identifying value (G1–G5), consistent with that allowlist's spirit.

**Scale/Scope**: One child at a time (the active profile); today's real competency content is a
single competency (`math.addition.mental`, level 1) — most mathematics-area axes and 19 of 20
whole-child axes will render in their "not yet applicable" / "not tracked yet" placeholder states
until more competency content is authored. This is expected, not a bug, and is exactly what FR-005
and FR-007 exist to handle gracefully.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First**: N/A — this feature adds no lesson content and does not gate practice.
  Pass.
- **II. Mastery Over Completion**: The radar reuses `@learncoreskills/mastery-engine`'s existing
  mastery percentages unchanged; it introduces no new, weaker notion of "mastered". Pass.
- **III. Progressive, Non-Linear Difficulty**: Unaffected — competency/tier model is untouched.
  Pass.
- **IV. Local-First Privacy**: All computation and the new `currentGrade` field stay on-device
  (`localStorage`), no network call introduced. `currentGrade` is coarse and non-identifying,
  consistent with the minimal-data intent even though it isn't literally one of the three
  enumerated fields (alias/country/age-band) — see Complexity Tracking for why this is the
  simplest option rather than overloading a deferred field. Pass, with justification noted.
- **V. Plugin Architecture**: No exercise plugin touched; category grouping is app-layer
  presentation logic, not a plugin concern. Pass.
- **VI. Determinism & Testability**: All new aggregation logic (category/domain averages) is pure
  functions over already-deterministic mastery data, unit-tested like existing mastery-engine
  code. Pass.
- **VII. Multilingual and Multi-Subject by Design**: Category/domain labels are translation keys
  (`nameKey`-style), never hardcoded display strings, matching `Subject`/`Competency` convention.
  Pass.
- **VIII. Free Core, Paid Convenience**: The advancement report remains part of the free core
  product; nothing here is gated. Pass.
- **Product Constraints (v1.5.0 exception)**: The whole-child chart's 19 non-mathematics axes are
  exactly the illustrative, no-computation, no-new-subject-data placeholders this exception
  permits — no new `Subject`/`Competency` records, no exercises, for any non-mathematics domain.
  Pass, by design.

No unjustified violations. One minor, explicitly justified addition tracked below (Complexity
Tracking).

## Project Structure

### Documentation (this feature)

```text
specs/012-progression-radar-chart/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
│   └── radar-data.md
└── tasks.md             # Phase 2 output (/speckit-tasks — not created by this command)
```

### Source Code (repository: `../app`, sibling to this `specs` repo)

```text
packages/core/profiles/src/
├── types.ts                 # ChildProfile gains `currentGrade: 1|2|3|4|5|null`
├── profiles.ts               # add setChildGrade(store, childId, grade)
└── profiles.test.ts           # (existing file, extended)

packages/core/child-export/src/
├── types.ts                  # ChildExportFileV1 -> add ChildExportFileV2 (schemaVersion: 2)
├── migrations.ts              # add { fromVersion: 1, migrate } step (currentGrade: null)
└── serialize.ts / parse.ts    # bump CURRENT_SCHEMA_VERSION to 2, carry currentGrade through

apps/web/src/
├── curriculum.ts              # add mathematicsAreas registry + full competency list +
│                               #   competency -> mathematics-area lookup
├── skillsFramework.ts         # NEW — static list of the 20 PRIMARY-SKILLS-FRAMEWORK domain
│                               #   labels (id + nameKey), display-only
├── radar/
│   ├── mathematicsRadar.ts    # NEW — pure fn: (competencies, signals, currentGrade) ->
│   │                           #   MathematicsAreaProgress[]
│   ├── wholeChildRadar.ts     # NEW — pure fn: (mathematicsRadarResult) -> WholeChildSkillMap[]
│   └── *.test.ts
├── hooks/
│   ├── useMastery.ts          # generalized to compute mastery for every known competency,
│   │                           #   not only mentalAdditionCompetency
│   └── useChildGrade.ts       # NEW — read/write the active child's currentGrade
└── components/parent/
    ├── RadarChart.tsx         # NEW — reusable inline-SVG radar chart (axes, current polygon,
    │                           #   target polygon, per-axis placeholder states)
    ├── GradeSelector.tsx      # NEW — prompt/control to set or change currentGrade (FR-001/002)
    ├── AdvancementReport.tsx  # extended to render GradeSelector (when unset) + both radar
    │                           #   charts (when set)
    └── *.test.tsx
```

**Structure Decision**: Extends the existing monorepo layout exactly as-is — two small,
backward-compatible core-package changes (`profiles`, `child-export`) plus new app-layer modules
under `apps/web/src` (`radar/`, two new components, one new hook, one new static data file). No
new package, no new top-level directory, no new external dependency.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|---------------------------------------|
| New `currentGrade` field on `ChildProfile`, not one of Principle IV's enumerated minimal-data fields (alias/country/age-band) | The radar's entire "target = current grade's expected competencies" concept has no meaning without knowing the child's grade, and no existing field carries it | Deriving grade from the deferred age/age-band field was rejected because that field doesn't exist yet (`specs/006-accounts-privacy` explicitly deferred it) and conflating two future decisions (when to add age-band, how to map age→grade) into this feature would block it entirely; a parent-set grade is simpler, smaller, and strictly additive |
