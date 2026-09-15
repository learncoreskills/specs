# Implementation Plan: Parent Competency Reference

**Branch**: `013-competency-reference` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/013-competency-reference/spec.md`

## Summary

Add a collapsible "What your child will learn" reference to the parent area (`/parent`): every
domain from `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`, listed by subject, each subject expandable
to show its skills grouped by grade tier (Pre-school, Grade 1–5). Static, read-only reference
content — reuses the domain list already defined for the whole-child radar
(`skillsFrameworkDomains`, 012-progression-radar-chart) and adds the grade-tagged skill text beside
it as a new data file. Mathematics is marked as the one subject the app actually tracks; every
other subject is marked reference-only, per the constitution's v1.6.0 broadened exception.

## Technical Context

**Language/Version**: TypeScript, React 19 (matches existing `apps/web`)

**Primary Dependencies**: None new. Reuses `react-router-dom` (already a dependency, for the
`/parent` route) and the existing `docs.css` parent-facing theme. No charting/animation library
needed — this is expand/collapse `<details>`-style disclosure, not a visualization.

**Storage**: N/A — static, bundled reference data (a `.ts` module), no persistence, no user data
involved.

**Testing**: Vitest + React Testing Library, matching every existing component under
`apps/web/src/components/parent/*.test.tsx`.

**Target Platform**: Responsive web/PWA (phone, tablet, desktop), same as the rest of the product.

**Project Type**: Web application (existing `apps/web` React app inside the `app` repo's npm
workspaces).

**Performance Goals**: No specific target beyond normal SPA responsiveness — this is static content
rendered once; expand/collapse must feel instant (no network round-trip, no computation).

**Constraints**: Must not introduce a new competency/subject data model entry, mastery computation,
or exercise for any domain other than mathematics (constitution Product Constraints, v1.6.0
exception). Must stay legible at phone width per the project's existing responsive requirement.

**Scale/Scope**: 20 subjects, ~964 individual skill items total (verbatim from the framework
document) across up to 6 grade tiers each. All content is known and fixed at implementation time —
no pagination or lazy-loading is required, only progressive disclosure (collapsed by default).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **Product Constraints — mathematics-only exception (v1.6.0)**: PASS. This feature is exactly the
  case v1.6.0 was written to cover: a read-only, parent-facing textual reference showing the actual
  grade-tagged skill text for every domain, sourced verbatim from
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`, with mathematics distinguished as the only subject
  with real tracked data (FR-008/FR-009 in spec.md). No new `Subject`/`Competency` data-model
  entries, no mastery computation, and no exercises are introduced for any non-mathematics domain —
  confirmed by the Project Structure below, which adds only static display data and a display
  component, nothing under `packages/core/competency-model`.
- **Principle VII (Multilingual and Multi-Subject by Design)**: PASS with a noted pre-existing gap.
  No i18n layer exists in `apps/web` yet (see `curriculum.ts`'s `MathematicsArea.nameKey` comment);
  this feature follows the same established convention — a `nameKey`-shaped field is reserved but
  English `label`/skill text is what actually renders, consistent with everything else in the app
  today. Not a new violation, just the same pre-existing, already-accepted gap.
- **Product Constraints — playful vs. professional visual split**: PASS. The reference lives in
  `/parent` and reuses `docs.css`, the parent-facing calm/professional theme already used by
  `ParentArea.tsx` and `AdvancementReport.tsx` — it does not touch the child-facing playful UI.
- **Principle IV (Local-First Privacy)**: PASS. No new data collection, storage, or network
  dependency — the reference is bundled static content.
- **Development Workflow (three-repo sequence)**: PASS — this plan is being written in `specs`
  before any `app` change; a `blog` write-up will follow once the `app` change lands, per the
  existing feature-completion checklist.

No violations requiring Complexity Tracking.

## Project Structure

### Documentation (this feature)

```text
specs/013-competency-reference/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md         # Phase 1 output
├── quickstart.md         # Phase 1 output
└── tasks.md              # Phase 2 output (/speckit-tasks — not created by /speckit-plan)
```

No `contracts/` — this feature exposes no API/CLI/service surface; its only "contract" is the
shape of the static data module, documented in `data-model.md`.

### Source Code (repository root is the sibling `app` repo, not this `specs` repo)

```text
apps/web/src/
├── skillsFramework.ts                 # EXISTING — domain identity/order (reused, unchanged)
├── skillsFrameworkSkills.ts           # NEW — grade-tagged skill text per domain (static data)
└── components/parent/
    ├── ParentArea.tsx                 # EXISTING — gains a link/section to the new reference
    ├── CompetencyReference.tsx        # NEW — top-level collapsible-by-subject view
    ├── CompetencyReference.test.tsx   # NEW
    ├── CompetencySubjectSection.tsx   # NEW — one subject's expand/collapse + its grade tiers
    └── CompetencySubjectSection.test.tsx  # NEW
```

**Structure Decision**: Everything lives in the existing `apps/web` React app, alongside the other
parent-facing components (`AdvancementReport.tsx`, `WholeChildRadar.tsx`, etc.) it sits next to on
the `/parent` screen. No new package, no new app, no backend — consistent with the project's
existing client-only, single-web-app structure.
