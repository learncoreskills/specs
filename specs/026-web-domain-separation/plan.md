# Implementation Plan: Web App Domain/GUI Separation

**Branch**: `026-web-domain-separation` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/026-web-domain-separation/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Pure refactor of `apps/web` (no behavior change): (1) extract all business/orchestration logic
currently sitting as loose top-level files beside `components/` (`mixedSession.ts`, `exercises.ts`,
`registry.ts`, `curriculum.ts`, `syllabus.ts`, `subjectSyllabus.ts`, `skillsFramework.ts`,
`skillsFrameworkSkills.ts`) and inline in `PracticeSession.tsx` into a new `apps/web/src/domain/`
layer, exposed to components through thin hooks (primarily `usePracticeSession`); (2) add an
optional `toPresentation(question)` capability to the shared `Plugin` contract in
`packages/core/plugin-engine`, implement it in each of the 22 exercise packages currently living
under `packages/exercises/*` (the spec's "24" is a stale count — see research.md), and remove the
per-exercise presentation-mapping switch from the web app's question-normalization step; (3)
confirm (and where needed fix) that no component reaches into `apps/web/src/storage/*` directly and
that every component other than `MathematicsRadar.tsx` takes subject/exercise data as input. No new
UI, no new persistence format, no i18n work — every existing test's assertions are preserved,
moved/updated alongside the source they cover.

## Technical Context

**Language/Version**: TypeScript ~7.0 (strict), Node 24, ES modules throughout the monorepo.

**Primary Dependencies**: React 19 (`apps/web`), the existing `@learncoreskills/plugin-engine`
core package (Plugin/Registry contracts), the existing 22 `@learncoreskills/*` exercise packages
under `packages/exercises/*`, `@learncoreskills/competency-model`. No new dependency is introduced.

**Storage**: Browser `localStorage`, accessed only through the existing
`apps/web/src/storage/masterySignals.ts` functions (`readMasterySignals`, `appendMasterySignal`,
`writeMasterySignals`) — unchanged by this feature; only *who* is allowed to call them is
tightened (domain hooks/services, never components).

**Testing**: Vitest (`vitest run` / `vitest run --coverage`) with `@testing-library/react` for
component/hook tests, run per-workspace via npm workspaces (`npm run test --workspaces`). Coverage
gate: 70% lines/branches/functions/statements (enforced repo-wide today; must not regress).

**Target Platform**: Browser (responsive web app/PWA) — unchanged; this feature touches no
build/deploy configuration.

**Project Type**: Web application monorepo — `apps/web` (React SPA) + `packages/core/*` (framework-
free engine packages) + `packages/exercises/*` (framework-free plugin packages). This feature adds
one new sub-area (`apps/web/src/domain/`) to the existing `apps/web` structure; it does not add a
new top-level project.

**Performance Goals**: N/A (no performance requirement changes) — the refactor MUST NOT introduce
additional renders, timers, or storage calls beyond what `PracticeSession.tsx` already performs.

**Constraints**: No new behavior, no new UI, no new persistence format (FR-004/FR-008). Domain
modules MUST NOT import `react` except in the thin adapter hooks (FR-007). No file under
`packages/core/*` may change other than the `Plugin` contract in `packages/core/plugin-engine`
(FR-005). No exercise package's `generateQuestion`/`validateAnswer`/`toPrintable` behavior may
change (FR-005).

**Scale/Scope**: ~2,900 lines across 8 top-level files being relocated
(`mixedSession.ts` 97, `exercises.ts` 988, `registry.ts` 107, `curriculum.ts` 487, `syllabus.ts` 80,
`subjectSyllabus.ts` 110, `skillsFramework.ts` 64, `skillsFrameworkSkills.ts` 1282) plus one 218-line
component (`PracticeSession.tsx`) being detangled; one new optional method added to the `Plugin`
contract and implemented across 22 exercise packages; ~14 other component files
(`components/*.tsx` plus `components/parent/*.tsx`, `components/nav/*.tsx`) audited for FR-012.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First** — N/A, no change to the practice-first interaction model.
- **II. Mastery Over Completion** — PASS. Mastery calculation/formula is untouched; only *where*
  `appendMasterySignal` is called from moves (component → hook → storage), not what it computes.
- **III. Progressive, Non-Linear Difficulty** — N/A, no change to tiers/grades or progression rules.
- **IV. Local-First Privacy** — PASS. Storage remains on-device `localStorage` via the existing
  `apps/web/src/storage/*` functions; this feature narrows *who* may call them (FR-003), which
  strengthens rather than weakens this principle's boundary.
- **V. Plugin Architecture for Exercises** — PASS, and directly advanced. Adding `toPresentation` as
  an *optional* capability (mirroring the existing optional `toPrintable`) keeps "adding an exercise
  must not require modifying the core engine or any other plugin" true for presentation the same way
  it's already true for generation/validation — this closes the one place (the central
  `exercises.ts` switch) where that guarantee didn't yet hold.
- **VI. Determinism & Testability** — PASS, and reinforced. `generateQuestion`/`validateAnswer`
  determinism is explicitly out of scope for modification (FR-005); every moved test keeps its
  existing assertions (FR-006), and each package's new `toPresentation` gets an equivalence test
  against today's central-switch output before merge (spec User Story 2 edge case).
- **VII. Multilingual and Multi-Subject by Design** — PASS, and directly serves this principle's
  intent: this refactor is explicitly motivated by making the next feature (French UI) and future
  subject/topic work simpler, without introducing any i18n work itself (FR-008).
- **VIII. Free Core, Paid Convenience** — N/A, no monetization surface touched.
- **Development Workflow (three-repo sequence)** — this plan is Phase 2 of that sequence for feature
  026 (spec already written and reviewed in this `specs` repo); the `app` repo implementation must
  follow this plan, and a `blog` write-up is required once the `app` change lands (tracked outside
  this plan per `specs/CLAUDE.md`, not a plan artifact).

No violations. Complexity Tracking table is not needed.

## Project Structure

### Documentation (this feature)

```text
specs/026-web-domain-separation/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md         # Phase 1 output (/speckit-plan command)
├── contracts/            # Phase 1 output (/speckit-plan command)
│   ├── use-practice-session.hook.md
│   └── plugin-presentation.contract.md
└── tasks.md              # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root — in the sibling `app` repo/checkout)

```text
apps/web/src/
├── domain/                          # NEW — framework-free orchestration/business logic
│   ├── session/
│   │   ├── mixedSession.ts          # moved from apps/web/src/mixedSession.ts
│   │   ├── mixedSession.test.ts
│   │   ├── exerciseRegistry.ts      # moved from apps/web/src/exercises.ts (normalization/registry glue)
│   │   ├── exerciseRegistry.test.ts
│   │   ├── pluginRegistry.ts        # moved from apps/web/src/registry.ts
│   │   ├── practiceSession.ts       # NEW — extracted orchestration from PracticeSession.tsx
│   │   │                            #   (timer/countdown, submit/timeout, mastery-signal calls,
│   │   │                            #   session-advance/completion), framework-free
│   │   └── practiceSession.test.ts  # moved+extended from components/PracticeSession.test.tsx
│   │                                #   assertions for the extracted logic
│   └── curriculum/
│       ├── curriculum.ts            # moved from apps/web/src/curriculum.ts
│       ├── curriculum.test.ts
│       ├── syllabus.ts              # moved from apps/web/src/syllabus.ts
│       ├── syllabus.test.ts
│       ├── subjectSyllabus.ts       # moved from apps/web/src/subjectSyllabus.ts
│       ├── subjectSyllabus.test.ts
│       ├── skillsFramework.ts       # moved from apps/web/src/skillsFramework.ts
│       ├── skillsFrameworkSkills.ts # moved from apps/web/src/skillsFrameworkSkills.ts
│       └── skillsFrameworkSkills.test.ts
├── hooks/
│   ├── usePracticeSession.ts        # NEW — thin adapter: React state/effects wrapping
│   │                                #   domain/session/practiceSession.ts for PracticeSession.tsx
│   ├── usePracticeSession.test.tsx
│   ├── useProfiles.tsx              # unchanged
│   ├── useMastery.ts                # unchanged
│   ├── useChildGrade.ts             # unchanged
│   └── (existing files unchanged)
├── components/
│   ├── PracticeSession.tsx          # MODIFIED — calls usePracticeSession only, renders markup
│   └── (all other components audited per FR-012/SC-006, changed only if a violation is found)
└── storage/                         # unchanged — the one persistence seam (FR-003)

packages/core/plugin-engine/src/
└── types.ts                         # MODIFIED — add optional Plugin.toPresentation(question)

packages/exercises/<each-of-22>/src/
└── plugin.ts                        # MODIFIED (additive) — implement toPresentation per package
```

**Structure Decision**: Existing `apps/web` (React SPA) + `packages/core/*` + `packages/exercises/*`
monorepo layout is kept as-is; this feature adds one new sub-tree, `apps/web/src/domain/`
(`session/` and `curriculum/`), and one new hook, `apps/web/src/hooks/usePracticeSession.ts`. No new
top-level package/app is created. `exercises.ts` and `registry.ts` relocate into
`domain/session/` under clearer names (`exerciseRegistry.ts`, `pluginRegistry.ts`) since "registry"
already means something specific and different in `packages/core/plugin-engine` — see research.md
#4 for the renaming rationale. All file moves keep their paired `.test.ts`/`.test.tsx` files moving
with them (FR-006).

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table omitted.
