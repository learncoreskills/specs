# Implementation Plan: Per-Subject Syllabus Pages

**Branch**: `025-subject-syllabus-pages` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/025-subject-syllabus-pages/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Move the parent page's expandable "what your child will learn" subject/grade list out of
`ParentArea`/`CompetencyReference` and onto each subject's own page, reusing the existing
`/subjects/:id` route and the Mathematics syllabus view's row/header presentation. Every one of
the 20 skills-framework domains gets a reachable subject page with a Syllabus tab; Mathematics's
tab keeps its existing competency-backed data source and Passed/Not-yet logic unchanged, while the
other 19 domains get a new, simpler syllabus rendering sourced from the existing
`skillsFrameworkSkillsByDomain` static text (same wording, same per-subject/grade item counts),
each item shown with a "Coming soon" placeholder since no real activities exist for them yet. The
parent page keeps its intro paragraph and gains a plain subject-link list in place of the
expandable content.

## Technical Context

**Language/Version**: TypeScript (existing monorepo toolchain; no version change)

**Primary Dependencies**: React (web app), react-router-dom (`/subjects/:id` route); no new
external dependencies

**Storage**: N/A — this feature only reads existing static data (`skillsFrameworkDomains`,
`skillsFrameworkSkillsByDomain`, `curriculum.ts`); no new persisted/stored data

**Testing**: Vitest, existing per-package `tests/` (core packages) and colocated `*.test.ts(x)`
(web app) conventions, 95% coverage thresholds

**Target Platform**: Web (responsive PWA), existing platform — no change

**Project Type**: Web application monorepo (existing `apps/web`) — this feature is confined to
`apps/web`; no core package changes needed since it introduces no new mastery/scoring logic

**Performance Goals**: No explicit new goal; a subject page renders at most a few dozen syllabus
rows per grade (same order of magnitude as today's Mathematics syllabus and the parent page's
existing per-domain bullet lists) — must stay imperceptibly fast, consistent with existing
`SyllabusView` rendering

**Constraints**: Must remain fully client-side/local-first (Constitution Principle IV) — no
backend; MUST NOT add real `Competency`/`Subject`/exercise data for any non-Mathematics domain
(constitution's illustrative-only exception, spec FR-013); MUST NOT change Mathematics's existing
syllabus behavior (spec FR-007); per-subject/grade item counts MUST match today's parent-page
reference exactly (spec FR-004)

**Scale/Scope**: All 20 skills-framework domains gain a subject page; one new generic syllabus
rendering path for the 19 non-Mathematics domains; Mathematics's existing `SyllabusView`/
`syllabus.ts` untouched; `ParentArea`/`CompetencyReference` restructured to drop the expandable
list and add subject links

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First** — PASS. No lesson content introduced; non-Mathematics
  syllabus rows are reference text with "Coming soon" in place of any exercise, identical in
  spirit to how Mathematics already renders competencies with no matching activity.
- **II. Mastery Over Completion** — PASS, not applicable. No new mastery computation or formula is
  introduced; non-Mathematics rows carry no pass/fail or score concept at all (deliberately, per
  spec FR-013), and Mathematics's existing Competency Grade Score logic is unchanged.
- **III. Progressive, Non-Linear Difficulty** — PASS. No competency/tier model change; non-Mathematics
  domains continue to use the existing baseline-through-grade-5 tier labels
  (`skillsFrameworkTierLabels`) purely for display grouping, exactly as the parent page does today.
- **IV. Local-First Privacy** — PASS. Everything renders from existing static, bundled data and
  existing local `MasterySignal` reads (Mathematics only); no new network dependency or server
  component.
- **V. Plugin Architecture for Exercises** — PASS. No exercise/plugin contract change; non-Mathematics
  subjects have zero exercises by design, matched via the same `exercises.some(e => e.competencies…)`-
  style lookup pattern (returning empty) rather than a special case.
- **VI. Determinism & Testability** — PASS. The new per-domain/tier/index item ids and their
  rendering are pure functions of static source data (`skillsFrameworkSkillsByDomain`), fully
  deterministic and unit-testable; no randomness beyond the existing Random-activity-chip behavior
  (Mathematics only, unchanged).
- **VII. Multilingual and Multi-Subject by Design** — PASS, and this is the principle most directly
  advanced by the feature: today only Mathematics has its own subject page; after this feature the
  `/subjects/:id` pattern is exercised by all 20 domains, reinforcing (not weakening) the
  architecture's non-mathematics-only shape. Display strings remain hardcoded English pending
  i18n, consistent with the codebase's existing, already-documented pre-i18n gap (not a new
  regression).
- **VIII. Free Core, Paid Convenience** — PASS. Purely core navigation/reference content, no
  monetization surface touched.
- **Product Constraints — mathematics-only exception** — PASS, this is the controlling constraint
  for the feature. FR-013 and the plan's data-model design keep every non-Mathematics syllabus item
  as static display data resolved from `skillsFrameworkDomains`/`skillsFrameworkSkillsByDomain`,
  never a real `Subject`/`Competency` record, matching the constitution's explicit "read-only
  display only, relocated not expanded" scope.
- **Development Workflow (3-repo sequence)** — IN PROGRESS. `specs` step satisfied by this
  spec/plan; `app` implementation and `blog` write-up remain outstanding and must both land before
  this feature is considered complete (tracked outside this plan, per CLAUDE.md).

No violations requiring Complexity Tracking justification.

### Post-Phase-1 re-check

Re-evaluated after data-model.md, contracts/, and quickstart.md were written:

- All principles remain PASS. Phase 1 design introduces one new pure derivation module
  (`subjectSyllabus.ts`) plus route-resolution logic that explicitly branches by "real Subject" vs
  "reference-only domain" — this branch is exactly what keeps FR-013/the constitution's exception
  auditable in code rather than blurring the two data sources together.
- `data-model.md`'s `ReferenceSyllabusItem` id scheme (`{domainKey}.{tier}.{index}`) is derived
  purely from existing array order in `skillsFrameworkSkillsByDomain`, so it satisfies Principle VI
  without adding any new authored data.
- Development Workflow item remains IN PROGRESS by design (this command only produces the
  `specs`-repo planning artifacts); unchanged from the pre-Phase-0 check.

No new violations. Complexity Tracking remains empty.

## Project Structure

### Documentation (this feature)

```text
specs/025-subject-syllabus-pages/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
app/
└── apps/web/
    └── src/
        ├── subjectSyllabus.ts             # NEW: resolves a subjectId to either the real Mathematics
        │                                  #   Competency source or a ReferenceSyllabusItem[] built
        │                                  #   from skillsFrameworkDomains/skillsFrameworkSkillsByDomain
        │                                  #   (FR-001, FR-003, FR-004, FR-014)
        ├── subjectSyllabus.test.ts        # NEW
        ├── components/
        │   ├── SubjectPracticePage.tsx    # resolve non-Mathematics subjectId via subjectSyllabus.ts
        │   │                              #   instead of redirecting to "/"; Practice tab shows a
        │   │                              #   "coming soon" placeholder when the subject has zero
        │   │                              #   exercises (FR-009)
        │   ├── SyllabusView.tsx           # Mathematics path unchanged; extended (or a small sibling
        │   │                              #   component reusing its row markup/CSS classes) to also
        │   │                              #   render ReferenceSyllabusItem rows with "Coming soon"
        │   │                              #   (FR-002, FR-005, FR-006)
        │   ├── SyllabusView.test.tsx      # extend for non-Mathematics rendering path
        │   ├── SubjectsList.tsx           # extend to list all 20 domains (real Subject +
        │   │                              #   reference-only domains), not just allSubjects
        │   └── parent/
        │       ├── ParentArea.tsx          # unchanged structurally (still renders CompetencyReference)
        │       ├── CompetencyReference.tsx # drop the expandable per-domain list; keep heading + intro
        │       │                          #   paragraph; add a subject-link list (FR-010, FR-011, FR-012)
        │       └── CompetencySubjectSection.tsx  # removed (no longer used once the expandable list is gone)
        └── skillsFramework.ts             # unchanged (still the domain source both parent page links
                                            #   and subject pages resolve against)

specs/025-subject-syllabus-pages/    # this feature's design docs (current repo)
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
└── contracts/
```

**Structure Decision**: Existing monorepo layout, no new packages — this feature is confined to
`apps/web`. A single new module, `subjectSyllabus.ts`, is the seam between "real Mathematics data"
and "static reference data": `SubjectPracticePage` calls it once to decide what a given
`subjectId` resolves to (existing `allSubjects` entry vs. a `skillsFrameworkDomains` entry with no
real competency data), keeping that branch in one place rather than scattering
`domainKey === "mathematics"`-style checks across components (mirroring how `CompetencyReference`
already centralizes its own `isTracked` check today). `SyllabusView`'s existing row markup and CSS
classes (`syllabus-entry`, `syllabus-entry-summary`, `syllabus-activity-chip`,
`syllabus-entry-coming-soon`, etc. — see `App.css` under "Syllabus view (024-syllabus-competency-
score)") are reused as-is for non-Mathematics rows so the two look identical without duplicating
styles, satisfying the spec's "same header/row presentation" requirement. `CompetencySubjectSection.tsx`
is deleted rather than kept unused, since nothing else references it after `CompetencyReference.tsx`
drops the expandable list (verify with a repo-wide reference check before deleting, per general
practice — not spec-mandated, just hygiene).

## Complexity Tracking

*No violations — Constitution Check is a full PASS (Development Workflow item is in-progress,
not a violation; see above). This section is intentionally empty.*
