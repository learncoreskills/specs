# Implementation Plan: Documentation & Blog

**Branch**: `010-docs-and-blog` | **Date**: 2026-09-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/010-docs-and-blog/spec.md`

## Summary

Add a professional, parent/teacher-facing documentation area (`/docs`, `/docs/:id`) and blog
(`/blog`, `/blog/:id`) to `apps/web`, reachable without creating a child profile first. Content is
bundled at build time — via Vite's `import.meta.glob` reading raw markdown directly from the
sibling `specs` and `blog` repos — rather than fetched at runtime or hand-copied, per the
resolved clarifications. Every spec under `specs/specs/*/spec.md` is shown, each labeled Shipped /
In Progress / Planned by mechanically checking its `tasks.md` completion (not the spec's own
`**Status**` line, which is stale/unmaintained across this project — see research.md Decision 2).
A dedicated CSS theme keeps this area visually distinct from the child-facing practice loop, per
the constitution's two-audience split.

## Technical Context

**Language/Version**: TypeScript ^7.0.2, React 19 (matches `apps/web` today)

**Primary Dependencies**: Two new `apps/web` dependencies — `react-router-dom` (routing for
`/`, `/docs`, `/docs/:id`, `/blog`, `/blog/:id`, needed since `apps/web` currently has no router
at all, just internal `Screen` state) and `react-markdown` + `remark-gfm` (rendering — this
project's own specs/tasks lean heavily on GFM tables and `- [ ]` task-list checkboxes, so plain
CommonMark support isn't enough).

**Storage**: N/A — content is bundled into the JS bundle at build time; no runtime storage, no
runtime network fetch.

**Testing**: Vitest + React Testing Library (already configured in `apps/web`), matching `009`'s
pattern; pure content-parsing helpers (status derivation, blog filename parsing) get direct unit
tests rather than only being exercised indirectly through component tests.

**Target Platform**: Browser, client-side only (ADR-0006) — this feature adds zero runtime network
dependency; the docs/blog area works fully offline once the app itself has loaded.

**Project Type**: Web frontend addition inside the existing `apps/web` workspace package — no new
`packages/*` package, since this is content wiring/presentation, not portable business logic.

**Performance Goals**: N/A — bundling ~10 specs + ~8 blog posts + ~10 narrative docs (all plain
markdown, well under 1MB total today) adds a small, fixed amount to the JS bundle; no specific
target needed at this content volume.

**Constraints**: Content-loading/parsing logic (spec-status derivation, blog filename→date/slug
parsing) MUST be pure functions, unit-tested directly (Constitution VI, applied here as general
engineering practice even though this feature has no mastery/exercise logic). A malformed or
unsupported markdown document MUST NOT crash the page (spec Edge Cases) — enforced via a
`MarkdownErrorBoundary` around each rendered document.

**Scale/Scope**: One dependency addition to `apps/web`, ~10 new source files under
`apps/web/src/content/` and `apps/web/src/components/docs/`, one new CSS theme file, a `vite.config.ts`
`server.fs.allow` addition (so `npm run dev` can read the sibling repos), and a CI workflow change
to check out the `specs` and `blog` repos alongside `app` before building.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | Documentation is reachable independent of the practice loop (FR-011) and never gates it — the existing `/` practice-app route and its profile gate are unchanged | PASS |
| II. Mastery Over Completion | No mastery computation or reporting in this feature | N/A |
| III. Progressive, Non-Linear Difficulty | No competency/tier logic in this feature | N/A |
| IV. Local-First Privacy | Content bundled at build time; zero runtime network calls; no personal/child data involved at all (this area is parent/teacher-facing, generic content) | PASS |
| V. Plugin Architecture for Exercises | No exercise plugin involved | N/A |
| VI. Determinism & Testability | Status-derivation and blog-filename-parsing helpers are pure, directly unit-tested; rendering delegates to a well-established, separately-tested library (`react-markdown`) | PASS |
| VII. Multilingual, Multi-Subject by Design | This feature's UI strings (nav labels, status badges) are hardcoded English, same as the rest of `apps/web` today (no i18n library exists yet anywhere in the app — a pre-existing, project-wide gap this feature doesn't newly introduce or worsen) | PASS (pre-existing gap, not scope of this feature) |
| VIII. Free Core, Paid Convenience | Documentation/blog viewing is free and ungated; doesn't touch monetization | N/A |
| Product Constraints — two-audience look-and-feel split | This feature is the first concrete implementation of the parent/teacher-facing "calm, professional" half of that constraint (the child-facing half already exists via `App.css`) | PASS |
| Product Constraints — no backend/API/DB for V1 | Build-time bundling keeps this fully static; no new backend surface | PASS |

No violations requiring justification. Complexity Tracking table is not needed.

*Post-Phase-1 re-check*: Design artifacts (research.md, data-model.md, contracts/) confirm the
same scope and dependency set assumed above — no new dependency, storage, or backend surface was
introduced during design. Gates above still pass unchanged.

## Project Structure

### Documentation (this feature)

```text
specs/010-docs-and-blog/
├── plan.md              # This file (/speckit-plan command output)
├── research.md           # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md         # Phase 1 output (/speckit-plan command)
├── contracts/            # Phase 1 output (/speckit-plan command)
│   └── screen-flow.md
└── tasks.md              # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root: `learncoreskills/app`)

```text
apps/web/
├── vite.config.ts                       # MODIFIED — server.fs.allow for ../../../specs, ../../../blog
├── vitest.config.ts                     # MODIFIED — same server.fs.allow (separate config, doesn't inherit vite.config.ts)
├── src/
│   ├── content/
│   │   ├── types.ts                     # DocumentationEntry, BlogPost, DocStatus
│   │   ├── extractTitle.ts              # pure: markdown -> first "# Heading" line, with fallback
│   │   ├── deriveSpecStatus.ts + .test.ts   # pure: tasks.md text -> DocStatus
│   │   ├── parseBlogFilename.ts + .test.ts  # pure: "YYYY-MM-DD-slug.md" -> { date, id }
│   │   ├── loadSpecs.ts + .test.ts      # import.meta.glob over ../../../../../specs/specs/*/{spec,tasks}.md
│   │   ├── loadNarrativeDocs.ts + .test.ts  # import.meta.glob over specs/docs/{product,architecture}
│   │   ├── loadBlog.ts + .test.ts       # import.meta.glob over ../../../../../blog/*.md
│   │   └── index.ts                     # barrel: documentationEntries[], blogPosts[]
│   ├── components/docs/
│   │   ├── DocsLayout.tsx + .test.tsx   # shared professional-theme shell + "Back to practice app"
│   │   ├── DocsIndex.tsx + .test.tsx    # /docs — grouped list with Shipped/In Progress/Planned badges
│   │   ├── DocPage.tsx + .test.tsx      # /docs/:id — single document
│   │   ├── BlogIndex.tsx + .test.tsx    # /blog — newest-first list
│   │   ├── BlogPostPage.tsx + .test.tsx # /blog/:id — single post
│   │   └── MarkdownContent.tsx + .test.tsx  # ReactMarkdown+remarkGfm wrapped in MarkdownErrorBoundary
│   ├── App.tsx + App.test.tsx           # MODIFIED — wrapped in a router; adds a "Documentation" nav link
│   └── App.css / docs.css               # docs.css is NEW — the professional/calm theme; tests are
│                                         # colocated *.test.ts(x) next to source, not a separate tests/
│                                         # directory (the actual 009 convention)

.github/workflows/ci-cd.yml               # MODIFIED — checkout specs + blog repos as siblings before build
```

**Structure Decision**: Everything lives inside the existing `apps/web` workspace package — this
is presentation/content-wiring, not portable business logic, so it doesn't warrant a new
`packages/*` package (same reasoning `009-v1-app-shell` used for its own app-only additions). The
only change outside `apps/web` is the CI workflow, which now needs the `specs` and `blog` repos
checked out as build-time inputs.

## Complexity Tracking

*No Constitution Check violations — this section is intentionally empty.*
