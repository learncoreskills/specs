# Implementation Plan: Independent Deployment of Framework, Subjects, Blog, and Docs

**Branch**: `029-independent-deployment` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/029-independent-deployment/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Split today's single-build site (framework shell + all 22 mathematics exercise packages + blog +
docs, all statically imported into one `apps/web` Vite build and pushed as one artifact to
`learncoreskills/distrib`) into four independently deployable units: **framework** (navigation,
practice-session engine, mastery tracking, profiles/preferences, parent area), **mathematics
subject** (the only subject in scope per FR-013), **blog**, and **docs**. The framework ships with
zero subjects compiled in and discovers subjects at runtime via a small JSON manifest + native
`import()` of a subject's own JS bundle (federated bundle approach), rendering its shell
immediately and fetching a subject's code only when a visitor navigates into it (per this
feature's only Clarification). Blog and docs move from build-time `import.meta.glob` content
inlining to their own independently published content, fetched by the framework at runtime the
same way subjects are. All four units continue to be served from the same `learncoreskills.com`
domain via the existing `learncoreskills/distrib` + GitHub Pages setup, now organized as separate
top-level paths each written by its own independent CI job/workflow, so a change to one path never
requires another path to be rebuilt or its deploy job to run.

## Technical Context

**Language/Version**: TypeScript (matching `app` repo's existing `tsconfig.base.json` target),
Node version pinned via `app/.nvmrc`.

**Primary Dependencies**: React 19 + react-router-dom 7 (framework shell, existing), Vite 8
(build tool for framework, subject, and content-manifest builds), native browser `import()` for
runtime subject/content loading (no module-federation runtime library — see research.md Decision
1), existing `@learncoreskills/plugin-engine` / `@learncoreskills/competency-model` /
`@learncoreskills/mastery-engine` contracts (versioned per FR-008, see research.md Decision 2).

**Storage**: N/A for this feature's own scope — Constitution Principle IV (Local-First Privacy)
and FR-011 require this restructure to leave family progress/profile storage (localStorage/
IndexedDB, unchanged shape) exactly as-is; no new storage is introduced.

**Testing**: Vitest (existing, per-workspace `npm run test`/`coverage`), plus new integration tests
for: runtime subject-manifest discovery, subject-bundle loading success/failure/incompatible-
version paths, and blog/docs runtime content fetch. Per Constitution Development Workflow, no
dev-server/browser-automation validation during implementation — automated suite only.

**Target Platform**: Static hosting via GitHub Pages behind `learncoreskills.com` (existing,
unchanged), browser targets unchanged (responsive web/PWA per Constitution Product Constraints).

**Project Type**: Web application — monorepo workspace (`app`) split across multiple independently
built/deployed units; see Project Structure below and research.md Decision 3 for the new
sibling-repo layout for the mathematics subject.

**Performance Goals**: No perceptible regression in framework shell interactivity vs. today's
single-build load time (SC-001a); subject navigation shows a loading state and completes
comparably to a same-origin static-asset fetch (no specific ms budget mandated by the spec beyond
"not perceptible regression" and "never indefinite" — see research.md Decision 4 for the fetch
timeout chosen to satisfy the edge case in spec.md).

**Constraints**: Zero subject code/content compiled into the framework build (FR-001); framework
shell must render and become usable before any subject fetch (FR-002); every existing URL must
keep resolving (FR-012); no change to where/how local progress data is stored (FR-011); no visible
product change (FR-010); mathematics is the only subject introduced by this feature (FR-013).

**Scale/Scope**: 1 framework deployment, 1 subject deployment (mathematics, 22 exercise plugins),
1 blog deployment, 1 docs deployment — all served from one custom domain, each independently
publishable per Success Criteria SC-002/SC-003.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First** — N/A to this feature; no change to the practice loop's
  own behavior (FR-010). PASS.
- **II. Mastery Over Completion** — N/A; mastery formula/behavior unchanged, only how its code is
  packaged and shipped changes. PASS.
- **III. Progressive, Non-Linear Difficulty** — N/A; grade/tier model unchanged. PASS.
- **IV. Local-First Privacy** — Directly engaged by FR-011 and an Edge Case. This feature MUST NOT
  change where/how progress data is stored on-device, and does not: subject-loading becomes
  runtime rather than build-time, but mastery computation and storage remain client-side, unchanged
  in shape or location. PASS, with FR-011 tracked as an explicit verification item in
  quickstart.md.
- **V. Plugin Architecture for Exercises** — Directly extended, not violated: exercises already
  implement one stable `Plugin` contract (`packages/core/plugin-engine/src/types.ts`); this feature
  adds a second, coarser-grained plugin boundary (whole *subjects*, versioned per FR-008) on top of
  the same principle, without requiring the exercise-level `Plugin` contract itself to change.
  PASS.
- **VI. Determinism & Testability** — Question generation/answer validation/mastery calculation
  remain deterministic and unit-tested exactly as today; this feature changes deployment topology,
  not those algorithms. PASS.
- **VII. Multilingual and Multi-Subject by Design** — Directly advanced: this feature is the
  concrete infrastructure step that makes "multi-subject" a runtime/deployment reality instead of
  only a data-model aspiration. The subject contract (FR-008) MUST remain string-id/data-driven,
  with no hardcoded subject list in the framework build (FR-002). PASS.
- **VIII. Free Core, Paid Convenience** — N/A; no monetization surface touched. PASS.
- **Product Constraints (mathematics-only)** — FR-013 explicitly keeps mathematics as the only
  subject with real tracked content; this feature migrates its packaging, introduces no second
  subject. PASS.
- **Development Workflow (three-repo sequence + no GUI validation)** — This plan itself is written
  under that workflow; the mathematics-subject migration introduces a *fourth* sibling repo
  (`subject-math`, research.md Decision 3) alongside `specs`/`app`/`blog`, which is a scope
  decision for *how the product is deployed*, not a substitute for the constitution's specs → app
  → blog sequence governing *how this feature itself* is built (per spec.md Assumptions, this
  three-repo workflow is explicitly unaffected). No dev-server/GUI validation will be used during
  implementation (Constitution Development Workflow, latest amendment). PASS.

No violations requiring Complexity Tracking justification.

## Project Structure

### Documentation (this feature)

```text
specs/[###-feature]/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
# learncoreskills/app (framework — this feature strips subject packages out of here)
app/
├── packages/core/            # unchanged: competency-model, plugin-engine, mastery-engine,
│                              # profiles, preferences, daily-practice, child-export
├── packages/subject-contract/  # NEW: the versioned framework<->subject runtime contract
│                                # (manifest shape, loader, compatibility check — FR-008/FR-009)
├── apps/web/                 # framework shell: nav, practice-session engine wiring, parent area
│   ├── src/domain/session/   # exerciseRegistry.ts becomes a RUNTIME subject loader instead of
│   │                          # 22 static imports (research.md Decision 1)
│   ├── src/content/          # loadBlog.ts/loadNarrativeDocs.ts become runtime fetchers against
│   │                          # the blog/docs deployments' own published content manifests,
│   │                          # replacing today's import.meta.glob build-time inlining
│   └── ...                   # routing (App.tsx), i18n, storage — unchanged shape (FR-010/FR-011)
└── .github/workflows/
    └── ci-cd.yml              # split into independent path-triggered jobs (research.md Decision 5):
                                 # framework build/deploy no longer checks out specs/blog for
                                 # content inlining, no longer depends on subject packages

# learncoreskills/subject-math (NEW sibling repo — mathematics as an independent subject deployment)
subject-math/
├── packages/                 # the 22 exercise packages, moved as-is from app/packages/exercises/*
├── src/                      # subject entry point implementing the subject contract: registers
│                              # its plugins/competencies, exposes createSession et al. to the
│                              # framework loader, builds to one federated JS bundle
├── manifest.json              # id, subject-contract version, entry bundle URL, competency list
│                              # (Key Entities: Subject deployment, Subject contract)
└── .github/workflows/
    └── ci-cd.yml               # independent build+publish of subject-math's bundle/manifest to
                                 # its own path in learncoreskills/distrib

# learncoreskills/blog and learncoreskills/specs (docs source) — unchanged repos, but each grows
# its own publish step producing a runtime-fetchable content manifest instead of being checked out
# by the framework's build:
blog/.github/workflows/ci-cd.yml   # NEW: publish blog/*.md + generated index to distrib/blog/
specs/.github/workflows/ci-cd.yml  # NEW: publish docs content + generated index to distrib/docs/

# learncoreskills/distrib (deploy target — same repo, now multiple independent publishers)
distrib/
├── (framework build output, published by app's workflow — unchanged root paths/URLs, FR-012)
├── subjects/math/             # NEW: subject-math's manifest.json + JS bundle, published by
│                                # subject-math's own workflow
├── blog/                      # content + index published by blog's own workflow
└── docs/                      # content + index published by specs' own workflow
```

**Structure Decision**: Web application monorepo (`app`), extended with one new sibling repo
(`subject-math`) so mathematics becomes an independently built/deployed unit, and new independent
publish workflows for `blog` and `specs` (docs). All four units continue to be served from the
single `learncoreskills/distrib` GitHub Pages deployment behind `learncoreskills.com`, now as
separate top-level paths each written by its own CI job — this preserves every existing URL
(FR-012) while making each path's publish step independent of the others (FR-004/FR-005/FR-006/
FR-007). See research.md Decisions 1, 3, and 5 for why a federated-bundle + manifest approach, a
new sibling repo, and per-unit CI jobs (respectively) were chosen over the alternatives considered.

## Complexity Tracking

*No Constitution Check violations — this section is not applicable.*

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (data-model.md, contracts/, quickstart.md).*

Design artifacts introduce two new packages/entities (`@learncoreskills/subject-contract`,
`SubjectManifest`/`ContentIndex` runtime-fetch shapes) and one new sibling repo (`subject-math`).
Re-checked against each gate from the pre-design Constitution Check above:

- **IV. Local-First Privacy / FR-011**: data-model.md's Relationships diagram confirms no new
  entity touches `@learncoreskills/profiles`/mastery storage; quickstart.md Scenario 5 makes this
  an explicit, separately-verified check. Still PASS.
- **V. Plugin Architecture for Exercises**: contracts/subject-contract.md's `SubjectModule.plugins`
  field is typed directly as `Plugin[]` from the existing `@learncoreskills/plugin-engine` — the
  design reuses `createRegistry`/`validatePluginRegistry` unchanged rather than inventing a
  parallel validation path. Still PASS, and confirms the "extended, not violated" read from the
  pre-design check.
- **VII. Multilingual and Multi-Subject by Design**: `SubjectManifest.subjectId` is a plain string
  the framework never hardcodes (data-model.md SubjectsIndex is populated entirely at runtime);
  the design has no subject-specific branch anywhere in framework code. Still PASS.
- **FR-008/FR-009 (contract stability/detectability)**: contracts/subject-contract.md §3-4 gives a
  concrete, testable compatibility check and versioning policy — this is now a verifiable design
  commitment, not just a spec requirement. Still PASS.
- **Development Workflow (three-repo sequence)**: no artifact in this Phase changes how *this*
  feature itself is specified/implemented/written up; `subject-math` is a product-runtime
  deployment unit, not a substitute leg of the specs→app→blog sequence. Still PASS.

No new violations. Complexity Tracking remains not applicable.
