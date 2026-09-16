# Implementation Plan: SEO Optimization

**Branch**: `027-seo-optimization` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/027-seo-optimization/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Turn `apps/web` from a pure client-rendered SPA with one static title/description into a
build-time-prerendered, URL-language-routed, crawlable site, without introducing a server. Four
parts: (1) a post-`vite build` prerender step that renders every known route (home, each subject —
tracked Mathematics + the ~19 reference-only skills-framework domains, docs index + every doc, blog
index + every post, parent area) × both languages (`en`, `fr`) to its own static
`dist/<lang>/<route>/index.html` using the existing content sources (`curriculum.ts`,
`skillsFramework*.ts`, `content/index.ts`'s `documentationEntries`/`blogPosts`), baking in a unique
`<title>`, meta description, canonical link, OG/Twitter tags, hreflang alternates, and JSON-LD where
applicable — all derived from that page's own content, never boilerplate; (2) a
`sitemap.xml`/`robots.txt` generator run from the same route list, in the same step; (3) URL-based
language routing added to `react-router` (`/:lang/...` paths, English implicit-default legacy
redirect for bare URLs, language switcher now navigates instead of only writing localStorage) plus
a minimal string-lookup translation layer for the page chrome text needed to make `/fr/...` pages
genuinely distinct, not English-with-a-different-URL; (4) replacing the emoji data-URI favicon with
a real icon set + `manifest.webmanifest`. No backend is introduced — prerendering runs entirely at
CI build time, and the output is still plain static files pushed to `distrib`/GitHub Pages, with the
existing `dist/index.html → 404.html` SPA-fallback copy preserved for any route the prerender step
doesn't cover.

## Technical Context

**Language/Version**: TypeScript ~7.0 (strict), Node 24, ES modules throughout the monorepo.

**Primary Dependencies**: React 19 + `react-router-dom` ^7.1.1 (`apps/web`), Vite ^8.3.0 +
`@vitejs/plugin-react` (existing build). New: a small Node/TS prerender script invoked after
`vite build` that imports the already-built route/content modules to enumerate pages and renders
each to a static HTML string (candidates: React's own `react-dom/server` `renderToStaticMarkup`
for the per-route document shell, no full SSR framework needed since only `<head>`+minimal
crawlable body markup must be real HTML — see research.md Decision 1 for the render-approach
choice). No new i18n library is assumed by default; research.md Decision 4 evaluates a minimal
custom string-table vs. adding `react-i18next`/`i18next`.

**Storage**: N/A — no persistence change. Existing browser `localStorage` language preference
(`@learncoreskills/preferences`) is kept as a fallback/default-remembering mechanism but no longer
the sole source of language; the URL becomes authoritative (FR-013).

**Testing**: Vitest (`vitest run` / `vitest run --coverage`), co-located `*.test.ts(x)` files in
`apps/web`, run via `npm run coverage` (70% line/branch/function/statement gate on `apps/web`,
non-blocking per ADR-0004; 95%+ hard gate unaffected since this feature does not touch
`packages/core/*`/`packages/exercises/*`). New prerender/sitemap/robots generation logic gets its
own unit tests (route enumeration, per-page metadata derivation, sitemap XML shape) using the same
Vitest setup — no new test runner.

**Target Platform**: Static hosting on GitHub Pages via the public `learncoreskills/distrib` repo,
served from `https://learncoreskills.com/` (custom domain, `base: "/"`, no subpath) — unchanged.
No server-side rendering at request time; "build time" means the existing CI `deploy` job
(`.github/workflows/ci-cd.yml`), which already checks out `specs` and `blog` as siblings before
`npm run build --workspace apps/web`.

**Project Type**: Web application monorepo — single SPA (`apps/web`) inside the existing
`packages/core/*` + `packages/exercises/*` + `apps/*` npm-workspaces layout. This feature adds a
build-time prerender/sitemap script under `apps/web` and a language-routing/translation layer
inside `apps/web/src`; it does not add a new top-level project or package.

**Performance Goals**: Prerender step must complete within CI's existing time budget — it renders a
bounded, enumerable page count (1 home + ~20 subjects + N docs + M blog posts + 1 parent area,
×2 languages; N/M are small, double-digit at most per `content/index.ts`'s current glob results)
to static strings, no browser/headless-Chrome rendering required, so this is expected to add low
single-digit seconds to the build, not minutes.

**Constraints**: No server/backend introduced (constitution Principle IV / ADR-0006 unaffected —
prerendering is a build-time static-generation step, not a runtime service). Must not regress the
existing SPA behavior for a JS-executing browser (client-side navigation, `SwitchPanels`,
`ProfilesProvider` state, etc. all keep working exactly as today once the SPA's JS boots on top of
the prerendered HTML shell). Must preserve the existing GTM/AdSense script tags and
`dist/index.html → 404.html` SPA-fallback copy in CI (FR-012's bare-URL fallback rides on the same
mechanism, extended per research.md Decision 3). Every pre-existing bare URL (e.g.
`/subjects/mathematics`) must keep resolving (FR-012) — implemented as a redirect into the `en`-
prefixed equivalent, not a second copy of the content.

**Scale/Scope**: New: one prerender/sitemap/robots build script (~apps/web/scripts or
apps/web/src/prerender/), per-page metadata-derivation functions for each of the 5 page kinds
(home, subject, docs index, doc, blog index, blog post, parent — 7 kinds total), a language-routing
layer (`/:lang/*` route wrapping the existing `Routes` tree + redirect route for bare paths), a
minimal translation string table for chrome copy, a real icon/manifest asset set. Existing: no
change to the mastery engine, plugin architecture, or any `packages/*` package.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First** — N/A. No change to the practice loop; prerendering only
  affects the static shell/metadata around existing pages, including the practice page.
- **II. Mastery Over Completion** — N/A. No mastery calculation, storage, or display is touched.
- **III. Progressive, Non-Linear Difficulty** — N/A. Subject/tier data is read (for per-grade
  syllabus descriptions, FR-005) but not modified; no change to tier/grade logic.
- **IV. Local-First Privacy** — PASS. No server or account is introduced; prerendering is a
  build-time static-generation step producing plain HTML files, not a runtime backend. The
  `localStorage` language preference remains on-device and is now a *default-remembering*
  convenience layered under the URL-authoritative language, not removed.
- **V. Plugin Architecture for Exercises** — N/A. No exercise plugin contract or package is touched;
  per-subject SEO descriptions read existing `curriculum.ts`/`skillsFramework*.ts` data, they don't
  add new per-plugin metadata requirements.
- **VI. Determinism & Testability** — PASS, and applies directly to the new code: per-page metadata
  derivation (title/description from content), sitemap generation, and route enumeration are all
  pure functions of build-time content and MUST be unit-tested (mirrors this principle's existing
  bar for scoring/mastery logic, applied to the new build-time logic). Prerendered HTML output
  itself is deterministic given the same content inputs.
- **VII. Multilingual and Multi-Subject by Design** — PASS, and this feature is the first to actually
  exercise the multilingual half of this principle: introducing `/:lang/` URL routing and a real
  (if initially minimal) translation layer for chrome text is required groundwork this principle
  already anticipated ("retrofitting i18n later is far more expensive"). No hardcoded
  identifier/data-model string is introduced; new chrome strings go through the new translation
  lookup, not literals.
- **VIII. Free Core, Paid Convenience** — N/A. No monetization surface touched (existing
  GTM/AdSense tags are preserved as-is, not extended).
- **Development Workflow (three-repo sequence)** — this plan is Phase 2 of that sequence for feature
  027 (spec already written, clarified, and checklist-passed in this `specs` repo per
  `specs/027-seo-optimization/spec.md` and `checklists/requirements.md`); the `app` repo
  implementation must follow this plan, and a `blog` write-up is required once the `app` change
  lands (tracked outside this plan per `specs/CLAUDE.md`, not a plan artifact).
- **Workflow — no GUI-driving during implementation** — noted for the implementation phase, not this
  plan: validating prerendered output during `/speckit-implement` MUST rely on the automated suite
  (Vitest assertions on generated HTML/sitemap strings, `validate-before-commit`) — never a launched
  dev server or browser automation tool, per the Development Workflow amendment (constitution
  v1.8.0).

No violations. Complexity Tracking table is not needed.

## Project Structure

### Documentation (this feature)

```text
specs/027-seo-optimization/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md         # Phase 1 output (/speckit-plan command)
├── contracts/            # Phase 1 output (/speckit-plan command)
│   ├── page-metadata.contract.md
│   ├── sitemap-robots.contract.md
│   └── language-routing.contract.md
└── tasks.md              # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root — in the sibling `app` repo/checkout)

```text
apps/web/
├── index.html                         # MODIFIED — real favicon links + <link rel="manifest">,
│                                       #   GTM/AdSense/font tags preserved as-is
├── public/
│   ├── .nojekyll                      # unchanged
│   ├── favicon.ico                    # NEW
│   ├── favicon-16x16.png              # NEW
│   ├── favicon-32x32.png              # NEW
│   ├── apple-touch-icon.png           # NEW
│   ├── icon-192.png                   # NEW
│   ├── icon-512.png                   # NEW
│   └── manifest.webmanifest           # NEW — name, icons, theme_color
├── vite.config.ts                     # MODIFIED — invoke the prerender step as a post-build hook
│                                       #   (closeBundle or a chained `vite build && node ...`)
├── src/
│   ├── App.tsx                        # MODIFIED — routes nested under `/:lang`, bare-URL redirect
│   │                                   #   route added, language switcher navigates
│   ├── i18n/                          # NEW — minimal translation layer (research.md Decision 4)
│   │   ├── strings.ts                 #   chrome-text string table, en/fr
│   │   ├── strings.test.ts
│   │   ├── useTranslation.ts          #   thin hook reading :lang param
│   │   └── useTranslation.test.ts
│   ├── seo/                           # NEW — pure, testable per-page metadata derivation
│   │   ├── types.ts                   #   PageMetadata shape (title, description, canonical,
│   │   │                              #   og/twitter, jsonLd?, hreflangAlternates)
│   │   ├── routes.ts                  #   enumerates every crawlable route × language from
│   │   │                              #   existing content sources (curriculum.ts,
│   │   │                              #   skillsFramework*.ts, content/index.ts)
│   │   ├── routes.test.ts
│   │   ├── pageMetadata.ts            #   route -> PageMetadata (one function per page kind)
│   │   ├── pageMetadata.test.ts
│   │   ├── sitemap.ts                 #   route list -> sitemap.xml string
│   │   ├── sitemap.test.ts
│   │   ├── robots.ts                  #   -> robots.txt string
│   │   └── robots.test.ts
│   └── components/                    # existing page components, unchanged in behavior; only
│                                       #   consume useTranslation()/:lang param where they render
│                                       #   chrome text or build internal links
├── scripts/
│   └── prerender.ts                   # NEW — Node script: for each seo/routes.ts entry, render
│       # (invoked after `vite build`)  #   the route element tree with react-dom/server, wrap with
│                                       #   seo/pageMetadata.ts output in a full <html> document,
│                                       #   write to dist/<lang>/<route>/index.html; also writes
│                                       #   dist/sitemap.xml, dist/robots.txt, and keeps the
│                                       #   dist/index.html -> dist/404.html SPA-fallback copy
│   └── prerender.test.ts              #   (or co-located under src/seo/ if pulled into a testable
│                                       #    module with a thin script entrypoint — see research.md)
└── package.json                       # MODIFIED — "build": "tsc --noEmit && vite build && node
                                       #   scripts/prerender.ts" (or equivalent)
```

**Structure Decision**: Existing `apps/web` SPA structure is kept as-is; this feature adds two new
sub-trees under `apps/web/src` (`seo/` for pure metadata/sitemap/robots derivation, `i18n/` for the
minimal translation layer) plus one new build script (`apps/web/scripts/prerender.ts`) chained onto
the existing `vite build` command, and a `public/` icon/manifest asset set. No new top-level
package or app is created, and no `packages/*` package is touched — this is entirely inside
`apps/web`, matching how `apps/web` already owns its own content-loading (`src/content/`) and
domain (`src/domain/`) layers.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table omitted.
