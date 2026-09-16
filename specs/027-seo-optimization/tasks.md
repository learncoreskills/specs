---

description: "Task list for SEO Optimization"
---

# Tasks: SEO Optimization

**Input**: Design documents from `/specs/027-seo-optimization/` (spec.md, plan.md, research.md,
data-model.md, contracts/, quickstart.md)

**Prerequisites**: plan.md (required), spec.md (required for user stories)

**Tests**: Not explicitly requested as a separate TDD mandate, but the constitution's Principle VI
("Determinism & Testability") and the plan/contracts explicitly require unit tests for all new
build-time logic (route enumeration, metadata derivation, sitemap/robots generation) — these test
tasks are therefore included as first-class implementation tasks, not optional extras.

**Organization**: Tasks are grouped by user story (spec.md priorities) to enable independent
implementation and testing of each story. All file paths are inside the sibling `app` repo
(`apps/web/...`), per plan.md's Project Structure.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g. US1, US2, US3, US4)

## Path Conventions

All paths are relative to the `app` repo root (sibling checkout to this `specs` repo), rooted at
`apps/web/` per plan.md's Project Structure and the existing monorepo layout.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffolding shared by every phase below — new directories, shared types, and the
`Language` re-export the rest of the feature builds on.

- [X] T001 Create `apps/web/src/seo/` and `apps/web/src/i18n/` directories with an empty
  `apps/web/src/seo/types.ts` and `apps/web/src/i18n/strings.ts` placeholder so subsequent tasks
  have a home (no logic yet).
- [X] T002 [P] In `apps/web/src/seo/types.ts`, define the `RouteDescriptor` interface per
  data-model.md: `{ path: string; lang: Language; kind: "home" | "subject" | "docsIndex" | "doc" |
  "blogIndex" | "blogPost" | "parent" | "legacyRedirect"; sourceId: string | null }`, importing
  `Language` from `@learncoreskills/preferences` (reused as-is, not redefined, per data-model.md's
  `Language` entity). Note: `"legacyRedirect"` kind added here (beyond data-model.md's listed kinds)
  to give bare/unprefixed paths (research.md Decision 3) their own `RouteDescriptor` kind so
  `routes.ts` (T010) and the sitemap exclusion rule (T014) have something concrete to filter on.
- [X] T003 [P] In `apps/web/src/seo/types.ts`, define the `PageMetadata` interface exactly as
  specified in `contracts/page-metadata.contract.md`'s Interface section (`title`, `description`,
  `canonicalUrl`, `hreflangAlternates: { lang: Language; url: string }[]`, `openGraph: { title,
  description, url, image, type: "website" | "article" }`, `twitter: { card:
  "summary_large_image", title, description, image }`, `structuredData: Record<string, unknown> |
  null`).
- [X] T004 [P] In `apps/web/src/seo/types.ts`, define the `SitemapEntry` interface per
  `contracts/sitemap-robots.contract.md`: `{ loc: string; lang: Language; lastmod: string | null }`.

**Checkpoint**: Shared types exist; all subsequent phases can import from `apps/web/src/seo/types.ts`.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure — route enumeration and the language-routing groundwork — that
every user story phase below depends on. Route enumeration is foundational because User Story 1
(metadata), User Story 2 (language routing/hreflang), and the sitemap (also US1) all consume the
exact same `RouteDescriptor[]`.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

- [X] T005 In `apps/web/src/seo/routes.ts`, implement route enumeration for the `home` and `parent`
  kinds: import nothing content-specific yet, produce a `RouteDescriptor` pair (`en`+`fr`) for
  `path: "/"` (`kind: "home"`, `sourceId: null`) and `path: "/parent"` (`kind: "parent"`,
  `sourceId: null`). Establish the module's exported shape: `export function allRoutes():
  RouteDescriptor[]`.
- [X] T006 [P] In `apps/web/src/seo/routes.ts`, extend `allRoutes()` to enumerate `subject`-kind
  routes: import `allSubjects`/tracked subject ids from `apps/web/src/domain/curriculum/curriculum.ts`
  and the ~19 reference-only skills-framework domain ids from
  `apps/web/src/domain/curriculum/skillsFramework.ts`, and produce one `RouteDescriptor` pair
  (`en`+`fr`) per subject/domain id at `path: "/subjects/${id}"`, `kind: "subject"`, `sourceId: id`
  — covering both tracked (Mathematics) and reference-only domains per spec's User Story 1 ("every
  subject's page").
- [X] T007 [P] In `apps/web/src/seo/routes.ts`, extend `allRoutes()` to enumerate `docsIndex`/`doc`
  routes: add one `docsIndex` pair at `path: "/docs"` (`sourceId: null`), plus one `doc` pair per
  entry in `documentationEntries` (from `apps/web/src/content/index.ts`) at `path: "/docs/${entry.id}"`,
  `sourceId: entry.id`.
- [X] T008 [P] In `apps/web/src/seo/routes.ts`, extend `allRoutes()` to enumerate `blogIndex`/
  `blogPost` routes: add one `blogIndex` pair at `path: "/blog"` (`sourceId: null`), plus one
  `blogPost` pair per entry in `blogPosts` (from `apps/web/src/content/index.ts`) at `path:
  "/blog/${post.id}"`, `sourceId: post.id`.
- [X] T009 In `apps/web/src/seo/routes.ts`, add `legacyRedirect`-kind routes: for every distinct
  `path` produced by T005–T008 (deduplicated, English-language-agnostic — one `path` regardless of
  how many language pairs reference it), produce a single `RouteDescriptor` with `kind:
  "legacyRedirect"`, `lang: "en"` (the redirect target language), `sourceId` copied from the
  canonical route's `sourceId`. This is the "bare URL" list FR-012/SC-005 needs and MUST NOT be
  emitted by `sitemapEntriesFrom` (T014) or `pageMetadataFor` in its normal per-language form —
  it's consumed only by the prerender script's redirect-page writer (T024).
- [X] T010 [US-shared] In `apps/web/src/seo/routes.test.ts`, write unit tests asserting: (a) every
  `path` produced by non-`legacyRedirect` kinds appears in both an `en` and an `fr`
  `RouteDescriptor` (data-model.md validation rule); (b) the total non-`legacyRedirect` route count
  equals `(1 home + subjectCount + 1 docsIndex + docCount + 1 blogIndex + blogPostCount + 1
  parent) × 2`, computed from the real `allSubjects`/`skillsFrameworkDomains`/
  `documentationEntries`/`blogPosts` arrays (quickstart.md's "Count check", closes the loop against
  real content, not a fixture); (c) exactly one `legacyRedirect` descriptor exists per distinct
  `path` (language-agnostic); (d) the "path after `:lang` is identical across languages for the
  same logical page" invariant from `contracts/language-routing.contract.md` §4 holds for every
  route pair.
- [X] T011 In `apps/web/src/i18n/strings.ts`, define `StringKey` (string-literal union) and
  `strings: Record<Language, Record<StringKey, string>>` per data-model.md's `TranslationTable`
  entity, seeded with the chrome strings needed by components touched in T029–T031 (nav labels,
  "coming soon", docs/blog index headings, language-switcher labels) — both `en` and `fr` values
  for every key (missing key is a `tsc` compile error by construction, per data-model.md's
  validation rule).
- [X] T012 [P] In `apps/web/src/i18n/useTranslation.ts`, implement `useTranslation()`: reads
  `:lang` via `useParams<{ lang: Language }>()` (falling back to `"en"` when no `:lang` param is in
  scope, e.g. legacy bare routes before the redirect fires) and returns `{ lang, t: (key:
  StringKey) => string }` looking up `strings[lang][key]`.
- [X] T013 [P] [US-shared] In `apps/web/src/i18n/useTranslation.test.ts`, write unit tests
  asserting: `t(key)` returns the correct string for both `"en"` and `"fr"` `:lang` values, and
  every `StringKey` currently defined resolves (non-empty) for both languages — the runtime smoke
  test `contracts/language-routing.contract.md`'s Test Expectations calls for, on top of the
  compile-time guard T011 already provides.

**Checkpoint**: `allRoutes()` and `useTranslation()` exist and are tested — every user story phase
below can now consume the shared route list and translation layer.

---

## Phase 3: User Story 1 - Search engines discover and correctly describe every content page (Priority: P1) 🎯 MVP

**Goal**: Every public page (home, subjects, docs, blog, parent), in both languages, gets a
build-time-prerendered static HTML file with a unique, content-derived `<title>`/description/
canonical, and is listed in a generated `sitemap.xml`/`robots.txt`.

**Independent Test**: Run `npm run build --workspace apps/web`; fetch/open `dist/robots.txt` and
`dist/sitemap.xml` and confirm every expected URL (both languages) is listed; open a sample of
generated `dist/<lang>/.../index.html` files with a plain text editor (no JS execution) and confirm
each has a distinct, page-accurate `<title>` and meta description.

### Implementation for User Story 1

- [X] T014 [US1] In `apps/web/src/seo/sitemap.ts`, implement `sitemapEntriesFrom(routes:
  RouteDescriptor[]): SitemapEntry[]` per `contracts/sitemap-robots.contract.md` §"Behavioral
  contract — sitemap": one `SitemapEntry` per non-`legacyRedirect` `RouteDescriptor` (excludes
  `legacyRedirect`-kind entries per FR-015/data-model.md's `SitemapEntry` validation rule), `loc`
  computed the same way `pageMetadataFor`'s `canonicalUrl` will be (T017) so the two never drift
  apart, `lastmod` = the blog post's filename-derived date for `blogPost` kind, else the build date
  (reusing the existing `__BUILD_DATE__` Vite define per data-model.md).
- [X] T015 [US1] In `apps/web/src/seo/sitemap.ts`, implement `buildSitemapXml(entries:
  SitemapEntry[]): string` per the contract: valid, parseable `<urlset>` XML with the `xhtml`
  namespace declared, one `<url>` per entry containing `<loc>`, optional `<lastmod>`, and an
  `<xhtml:link rel="alternate" hreflang="{lang}" href="{url}"/>` per language variant of that same
  logical page (including itself, per sitemap-hreflang convention).
- [X] T016 [P] [US1] In `apps/web/src/seo/robots.ts`, implement `buildRobotsTxt(sitemapUrl: string,
  disallowedPaths?: string[]): string` per the contract: `User-agent: *`, `Allow: /` by default (or
  `Disallow:` lines for any `disallowedPaths`, empty array by default per data-model.md's
  `RobotsPolicy`), and a `Sitemap: {sitemapUrl}` line, `sitemapUrl` always absolute
  (`https://learncoreskills.com/sitemap.xml`).
- [X] T017 [US1] In `apps/web/src/seo/pageMetadata.ts`, implement the `home` and `parent` kind
  branches of `pageMetadataFor(route: RouteDescriptor): PageMetadata` per research.md Decision 6:
  fixed, hand-written, language-appropriate (`en`/`fr`) site-level title/description for each (home
  and parent get distinct fixed copy from each other and from every other fixed page).
  `canonicalUrl` = `` `https://learncoreskills.com/${route.lang}${route.path === "/" ? "" :
  route.path}` `` per `contracts/page-metadata.contract.md` §3. `hreflangAlternates` = exactly one
  entry (the other language's equivalent URL) per §4. `structuredData` = `Organization` JSON-LD
  (name, url, logo referencing the new icon asset from T034) for `home`, `null` for `parent`
  (research.md Decision 5 — no schema fits a parent dashboard page). `openGraph.type = "website"`
  for both; `image` falls back to `/social-default.png` (site-wide default, added in T034) since
  neither kind has a dedicated image.
- [X] T018 [P] [US1] In `apps/web/src/seo/pageMetadata.ts`, implement the `subject` kind branch:
  `title` = the subject/domain label (from `curriculum.ts`/`skillsFramework.ts`); `description` = a
  one-sentence synthesis built from `subjectSyllabus.ts`/`skillsFramework*.ts` data naming the
  subject and its per-grade syllabus scope (lowest/highest grade covered, competency/skill count)
  per research.md Decision 6 — never a separate hand-written per-subject blurb. `structuredData =
  null` (research.md Decision 5 — no clean schema.org fit for a syllabus page). `openGraph.type =
  "website"`.
- [X] T019 [P] [US1] In `apps/web/src/seo/pageMetadata.ts`, implement the `docsIndex`/`blogIndex`
  kind branches: fixed but distinct-from-home/parent/each-other title/description per research.md
  Decision 6 ("legitimate listing pages"). `structuredData = null`, `openGraph.type = "website"`.
- [X] T020 [US1] In `apps/web/src/seo/pageMetadata.ts`, implement the `doc`/`blogPost` kind
  branches: `title` = the entry's own title via the existing `extractTitle` helper
  (`apps/web/src/content/extractTitle.ts`); `description` = the existing `extractSummary` helper's
  (`apps/web/src/content/extractSummary.ts`) first-paragraph excerpt, re-checked/truncated to
  ~155–160 chars for meta-description length (contract's "target ~155-160 chars", re-verified
  against `extractSummary`'s existing 200-char cap). `structuredData` = `Article`/`BlogPosting`
  JSON-LD (headline, `datePublished` from the filename date for `blogPost`, omitted — not
  fabricated — for `doc`, per research.md Decision 5). `openGraph.type = "article"` per contract §5.
- [X] T021 [US1] In `apps/web/src/seo/pageMetadata.ts`, implement the FR-016 fallback: when a
  `doc`/`blogPost`'s `extractSummary` result would be empty (near-empty content, no usable first
  paragraph), fall back to `` `${title} — Learn Core Skills` `` per research.md Decision 6 — never
  an empty string, never the home page's description verbatim.
- [X] T022 [US1] In `apps/web/src/seo/pageMetadata.test.ts`, write unit tests per
  `contracts/page-metadata.contract.md`'s Test Expectations: (a) one test per page `kind` asserting
  the full shape (non-empty title/description, correct `canonicalUrl` format, exactly one
  `hreflangAlternates` entry, correct `openGraph.type`, correct `structuredData` presence/absence
  per kind); (b) a synthetic near-empty doc/post fixture asserting the T021 fallback fires; (c) a
  whole-route-list test iterating `allRoutes()`'s real (non-`legacyRedirect`) output asserting the
  SC-002/FR-005 distinctness invariant — no two routes produce the same `(title, description)`
  pair; (d) purity assertion — two calls with the same route produce byte-identical output.
- [X] T023 [US1] In `apps/web/src/seo/sitemap.test.ts` and `apps/web/src/seo/robots.test.ts`, write
  unit tests per `contracts/sitemap-robots.contract.md`'s Test Expectations: `sitemapEntriesFrom`
  given a fixture covering every `kind` asserts 1:1 output length (excluding `legacyRedirect`) and
  correct `lang`/`loc` per entry; `buildSitemapXml` asserts every entry appears, hreflang links are
  correct, and the XML is well-formed/parseable; `buildRobotsTxt` asserts the `Sitemap:` line,
  default-allow behavior, and the `disallowedPaths`-populated branch; an integration-level test
  asserts `sitemapEntriesFrom(allRoutes())`'s length exactly matches `allRoutes()`'s real
  non-`legacyRedirect` output length (SC-001 against real content).
- [X] T024 [US1] Create `apps/web/scripts/prerender.ts`: a Node script (run after `vite build`)
  that imports `allRoutes()` (T005–T009), `pageMetadataFor()` (T017–T021), `sitemapEntriesFrom()`/
  `buildSitemapXml()` (T014–T015), and `buildRobotsTxt()` (T016). For every non-`legacyRedirect`
  route, writes `dist/<lang>/<path>/index.html`: a real `<html><head>` (title, meta description,
  canonical, OG/Twitter tags, hreflang alternates, JSON-LD `<script type="application/ld+json">`
  when `structuredData` is non-null) followed by the built `dist/index.html`'s `<body>` shell, per
  research.md Decision 1 (SPA JS still boots and re-renders client-side on top). Writes
  `dist/sitemap.xml` and `dist/robots.txt` from the same route list. Preserves the existing
  `dist/index.html → dist/404.html` copy step unchanged.
- [X] T025 [US1] In `apps/web/package.json`, change the `"build"` script from `"tsc --noEmit &&
  vite build"` to `"tsc --noEmit && vite build && node scripts/prerender.ts"` (or equivalent
  chained invocation matching whatever module-loader setup `prerender.ts` needs, e.g. `tsx`/`node
  --experimental-strip-types` — match the existing Node 24 toolchain per plan.md's Technical
  Context, no new runtime dependency for TS execution if Node 24's native stripping suffices).

**Checkpoint**: User Story 1 is fully functional and independently testable — `npm run build
--workspace apps/web` produces a complete `dist/` with per-page metadata, sitemap, and robots.txt,
all covered by unit tests.

---

## Phase 4: User Story 2 - Each language variant of a page is independently discoverable and correctly cross-linked (Priority: P1)

**Goal**: Language becomes part of the URL (`/en/...`, `/fr/...`); the language switcher navigates
instead of only writing `localStorage`; every bare/legacy URL keeps resolving; every page
cross-links its other-language equivalent via hreflang (already emitted per-page by Phase 3, now
made reachable by real routes).

**Independent Test**: Visit a page's `/en/...` URL and its `/fr/...` URL directly in the built app;
confirm both render the equivalent content in the right language; confirm a bare legacy URL (e.g.
`/subjects/mathematics`) still resolves to a working page.

### Implementation for User Story 2

- [X] T026 [US2] In `apps/web/src/App.tsx`, nest the existing `<Routes>` tree under a `/:lang`
  parent route (route shape exactly per `contracts/language-routing.contract.md`'s Interface
  section: `/:lang(en|fr)/`, `/:lang(en|fr)/subjects/:subjectId`, `/:lang(en|fr)/docs`,
  `/:lang(en|fr)/docs/:id`, `/:lang(en|fr)/blog`, `/:lang(en|fr)/blog/:id`,
  `/:lang(en|fr)/parent`), keeping every existing page component (`HomePage`,
  `SubjectPracticePage`, `DocsIndex`, `DocPage`, `BlogIndex`, `BlogPostPage`, `ParentArea`)
  unchanged in behavior.
- [X] T027 [US2] In `apps/web/src/App.tsx`, add legacy bare-path routes (the unprefixed equivalent
  of every route in T026) that each render `<Navigate replace to={`/en${path}`} />` per the
  contract's "Legacy bare paths" section — `/` → `/en/`, `/subjects/:subjectId` →
  `/en/subjects/:subjectId`, `/docs` → `/en/docs`, `/docs/:id` → `/en/docs/:id`, `/blog` →
  `/en/blog`, `/blog/:id` → `/en/blog/:id`, `/parent` → `/en/parent` (FR-012).
- [X] T028 [US2] In `apps/web/src/components/nav/useLanguagePreference.ts`, keep writing
  `localStorage` (`@learncoreskills/preferences`) on every language switch as a *default-remembering*
  convenience only (research.md Decision 4) — it must never override an explicit `:lang` already in
  the URL (`contracts/language-routing.contract.md` §1).
- [X] T029 [US2] In `apps/web/src/components/nav/LanguageFlagControl.tsx`, change the language
  switcher to call `navigate()` to the equivalent path with the `:lang` segment substituted (using
  `useParams`/`useLocation` to compute the target path), in addition to (not instead of) calling
  `setLanguage()` for the `localStorage` convenience write (FR-013,
  `contracts/language-routing.contract.md` §2).
- [X] T030 [US2] In components that render chrome text needing translation (at minimum `AppNav.tsx`,
  `DocsIndex`, `BlogIndex`, and any "coming soon" subject-page copy identified while implementing
  T018), replace hardcoded English chrome strings with `useTranslation()` (T012) lookups against the
  `StringKey`s defined in T011, so `/fr/...` pages are genuinely French chrome, not English text at
  a French URL (research.md Decision 4's scope: chrome/UI text only, not domain content).
- [X] T031 [US2] In `apps/web/src/App.test.tsx` (existing file, extended), add assertions per
  `contracts/language-routing.contract.md`'s Test Expectations: `/en/subjects/mathematics` and
  `/fr/subjects/mathematics` both render `SubjectPracticePage`; a bare `/subjects/mathematics`
  redirects (via `<Navigate>`) to `/en/subjects/mathematics`; `/fr/subjects/mathematics` renders
  successfully even where no French translation of the underlying subject content exists yet (no
  404, per the contract's §5 / spec Edge Case).
- [X] T032 [US2] In `apps/web/scripts/prerender.ts` (extends T024), add generation of the legacy
  redirect pages: for every `legacyRedirect`-kind route from `allRoutes()` (T009), write
  `dist/<path>/index.html` containing `<meta http-equiv="refresh" content="0;url=/en<path>">` plus
  `<link rel="canonical" href="https://learncoreskills.com/en<path>">` (research.md Decision 3),
  reusing the same static-file-writing code path as the canonical pages.

**Checkpoint**: User Stories 1 AND 2 both work independently — the app is fully URL-language-routed,
every prerendered page cross-links hreflang correctly, and every legacy bare URL keeps resolving.

---

## Phase 5: User Story 3 - Sharing a page produces a rich, accurate preview (Priority: P2)

**Goal**: Open Graph and Twitter Card tags on every page reflect that page's own title,
description, and an image — already computed by Phase 3's `pageMetadataFor` (`openGraph`/`twitter`
fields); this phase verifies and closes any remaining gap (the default social image asset itself).

**Independent Test**: Open a generated `dist/<lang>/.../index.html` file for a subject page and a
blog post; confirm the `og:title`/`og:description`/`og:image`/`twitter:*` tags contain that page's
own values, not placeholder or home-page values.

### Implementation for User Story 3

- [X] T033 [US3] [P] Add `apps/web/public/social-default.png` — the fixed site-wide fallback social
  image referenced by `pageMetadataFor`'s `openGraph.image`/`twitter.image` (T017–T020) for page
  kinds with no dedicated image (subjects, docs, blog index, docs index, parent) — a static asset
  addition, copied verbatim into `dist/` by Vite's existing static-asset handling (mirrors
  research.md Decision 7's treatment of the icon set).
- [X] T034 [US3] In `apps/web/scripts/prerender.ts`'s HTML-writing logic (extends T024), confirm/
  assert that `og:title`, `og:description`, `og:url`, `og:image`, `og:type`, `twitter:card`,
  `twitter:title`, `twitter:description`, `twitter:image` are all emitted into each generated
  page's `<head>` from that page's own `PageMetadata.openGraph`/`.twitter` values (no hardcoded
  fallback text in the script itself — all values flow from `pageMetadataFor`).
- [X] T035 [US3] [P] Add a test in `apps/web/src/seo/pageMetadata.test.ts` (extends T022)
  specifically asserting `openGraph.image`/`twitter.image` resolve to `/social-default.png` (an
  absolute URL) for every kind without a dedicated image, and are non-empty absolute URLs for every
  kind.

**Checkpoint**: All user stories 1–3 are independently functional — shared links unfurl with
page-specific rich previews.

---

## Phase 6: User Story 4 - The site presents a proper, recognizable icon everywhere it appears (Priority: P3)

**Goal**: Replace the placeholder emoji data-URI favicon with a real icon set and
`manifest.webmanifest`.

**Independent Test**: Load the built app; inspect the browser tab icon; request
`dist/manifest.webmanifest` and each declared icon path directly and confirm each is a real image
asset (not a 404).

### Implementation for User Story 4

- [X] T036 [US4] Add the icon asset set to `apps/web/public/`: `favicon.ico`, `favicon-16x16.png`,
  `favicon-32x32.png`, `apple-touch-icon.png` (180×180), `icon-192.png`, `icon-512.png` — a small
  fixed set of purpose-made PNG/ICO sizes per research.md Decision 7, generated once and checked
  in (not build-time generated).
- [X] T037 [US4] [P] Add `apps/web/public/manifest.webmanifest` declaring `name` ("Learn Core
  Skills"), `short_name`, `icons` (referencing `icon-192.png`/`icon-512.png` from T036),
  `theme_color`, `background_color`, and `display` per FR-009 and research.md Decision 7.
- [X] T038 [US4] In `apps/web/index.html`, replace the single emoji data-URI `<link rel="icon">`
  with real `<link rel="icon" href="/favicon.ico">`, `<link rel="icon" type="image/png"
  sizes="16x16" href="/favicon-16x16.png">`, `<link rel="icon" type="image/png" sizes="32x32"
  href="/favicon-32x32.png">`, `<link rel="apple-touch-icon" href="/apple-touch-icon.png">`, and
  `<link rel="manifest" href="/manifest.webmanifest">` tags — preserving the existing GTM/AdSense/
  font `<link>`/`<script>` tags unchanged (plan.md's Project Structure: "GTM/AdSense/font tags
  preserved as-is").

**Checkpoint**: All four user stories are independently functional.

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Final validation and cleanup spanning all stories.

- [X] T039 [P] Run `npm run lint`, `npm run typecheck`, `npm run test --workspace apps/web`, and
  `npm run coverage --workspace apps/web` in the `app` repo (or via the `validate-before-commit`
  skill's `app/scripts/validate.sh`) to confirm every new/modified file passes the existing quality
  gates (70% line/branch/function/statement coverage gate on `apps/web` per plan.md's Testing
  section).
- [X] T040 Run `npm run build --workspace apps/web` and walk quickstart.md's "Inspect prerendered
  output" checklist: confirm `dist/` has the exact shape quickstart.md documents (`en/`, `fr/`,
  bare legacy paths, `sitemap.xml`, `robots.txt`, unchanged `index.html`/`404.html`); spot-check two
  different subject pages' and two different blog posts' `<title>`/description for distinctness
  (SC-002); spot-check one page's `hreflang` round-trip (FR-006/FR-011); spot-check one legacy bare
  path's meta-refresh + canonical (FR-012/SC-005).
- [X] T041 [P] Run quickstart.md's step 3 sitemap/robots count check: `cat
  apps/web/dist/robots.txt` (expect `Allow` rules + `Sitemap:` line) and `cat
  apps/web/dist/sitemap.xml`, cross-referencing the `<loc>` count against `routes.test.ts`'s (T010)
  real-content count assertion (SC-001).
- [X] T042 Confirm no regression to existing SPA behavior for a JS-executing browser per plan.md's
  Constraints: client-side navigation, `SwitchPanels`, `ProfilesProvider` state all continue working
  once the SPA's JS boots on top of the prerendered HTML shell — verified via the existing
  Vitest/RTL component tests (not a launched dev server or browser automation tool, per the
  constitution's no-GUI-driving rule / [[no_gui_testing_in_implement]]).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup (needs `apps/web/src/seo/types.ts`'s
  `RouteDescriptor`) — BLOCKS all user stories (every story consumes `allRoutes()` and/or
  `useTranslation()`).
- **User Story 1 (Phase 3)**: Depends on Foundational. No dependency on US2/US3/US4.
- **User Story 2 (Phase 4)**: Depends on Foundational. Reuses `pageMetadataFor`'s
  `hreflangAlternates` (Phase 3 output) to be meaningful once routes are real, but its own
  route-tree/redirect/translation work (T026–T031) has no hard code dependency on Phase 3 — listed
  after Phase 3 because both are P1 and Phase 3's `prerender.ts` (T024) is extended by T032.
- **User Story 3 (Phase 5)**: Depends on Foundational + Phase 3 (`pageMetadataFor`'s
  `openGraph`/`twitter` fields already exist; this phase adds the missing default image asset and
  verifies emission).
- **User Story 4 (Phase 6)**: Depends on Setup only — fully independent of every other phase (pure
  static assets + `index.html` tags). Can run in parallel with any other phase.
- **Polish (Phase 7)**: Depends on all desired user story phases being complete.

### User Story Dependencies

- **User Story 1 (P1)**: No dependency on other stories.
- **User Story 2 (P1)**: No hard dependency on US1's code, but T032 extends `prerender.ts` (T024
  from US1), so implement after Phase 3 in practice.
- **User Story 3 (P2)**: Builds on US1's `pageMetadataFor` structure (adds the image asset it
  references).
- **User Story 4 (P3)**: Fully independent — can be done first, last, or in parallel.

### Within Each User Story

- Types (Phase 1) before route enumeration (Phase 2).
- Route enumeration (Phase 2) before metadata/sitemap/robots derivation (Phase 3).
- Pure derivation functions (T014–T021) before the script that calls them (T024).
- Route tree changes (T026–T027) before the language-switcher navigation change that depends on the
  new path shape (T029).

### Parallel Opportunities

- T002, T003, T004 (type definitions, Phase 1) — different sections of the same new file but
  logically independent; mark [P] only if split across files, otherwise do sequentially in one file.
- T006, T007, T008 (route enumeration for different content kinds, Phase 2) — different logical
  sections; can be parallelized by different contributors if `routes.ts` is structured as
  independent exported helper functions merged in T005's `allRoutes()`.
- T012, T013 (i18n hook + its test) can run parallel to T014–T023 (sitemap/robots/metadata + tests)
  since they're different files with no cross-dependency.
- T016 (robots.ts) is parallel to T014–T015 (sitemap.ts) — different files.
- T018, T019 (subject / docsIndex+blogIndex metadata branches) are parallel to each other — same
  file (`pageMetadata.ts`) but independent branches; treat as sequential edits to one file in
  practice despite conceptual independence, OR split into per-kind files if true parallelism is
  needed.
- T033 (social-default.png) and T036–T038 (icon set, Phase 6) are parallel to every other phase —
  pure static assets.

---

## Parallel Example: Phase 2 (Foundational)

```bash
# Launch independent route-enumeration slices together (all extend the same allRoutes() in
# routes.ts, but touch distinct content sources with no shared state):
Task: "Enumerate subject routes from curriculum.ts/skillsFramework.ts in apps/web/src/seo/routes.ts"
Task: "Enumerate docs routes from content/index.ts's documentationEntries in apps/web/src/seo/routes.ts"
Task: "Enumerate blog routes from content/index.ts's blogPosts in apps/web/src/seo/routes.ts"

# Launch the i18n layer in parallel with route enumeration (different files):
Task: "Define StringKey and strings table in apps/web/src/i18n/strings.ts"
Task: "Implement useTranslation() in apps/web/src/i18n/useTranslation.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup (types).
2. Complete Phase 2: Foundational (route enumeration + i18n scaffold — CRITICAL, blocks all
   stories).
3. Complete Phase 3: User Story 1 (metadata derivation, sitemap, robots, prerender script).
4. **STOP and VALIDATE**: Run `npm run build --workspace apps/web`, inspect `dist/` per
   quickstart.md steps 2–3. This alone satisfies SC-001 and SC-002 even before URL-based language
   routing lands (routes still resolve at `/en/...`/`/fr/...` paths computed by `pageMetadataFor`,
   just not yet reachable via the live SPA's route table until Phase 4).
5. Deploy/demo if ready — note US1's prerendered files reference `/en/...`/`/fr/...` URLs that only
   become live-navigable once Phase 4 lands, so in practice ship Phase 3 + Phase 4 together for a
   working MVP.

### Incremental Delivery

1. Setup + Foundational → route list and translation layer ready.
2. Add User Story 1 → static files with correct per-page metadata exist in `dist/`.
3. Add User Story 2 → those URLs become live-navigable in the SPA, language switcher works, legacy
   URLs redirect → **first real deployable increment** (both P1 stories complete).
4. Add User Story 3 → richer social previews (small increment on top of US1).
5. Add User Story 4 → icon/manifest polish (fully independent, can land anytime).
6. Polish → full validation pass.

### Parallel Team Strategy

With multiple developers, after Foundational (Phase 2) completes:

- Developer A: User Story 1 (Phase 3).
- Developer B: User Story 4 (Phase 6) — fully independent, no blocking on A.
- Developer C: starts User Story 2's route-tree work (T026–T027) once Phase 1's types exist, joins
  T032 once Developer A's T024 (`prerender.ts`) exists.
- User Story 3 (Phase 5) is best done by whoever finishes Phase 3 first, since it's a small
  extension of the same file.

---

## Post-Implementation Reminder

Per `specs/CLAUDE.md`'s Development Workflow (three-repo sequence): this feature is **not
complete** once `app`-repo implementation and tests pass. A short paragraph must be added to (or a
new post created for) today's `../blog/YYYY-MM-DD-<slug>.md` post before reporting the feature done
— see [[blog_writeup_completion_check]]. This is outside `/speckit-implement`'s scope; track it as
the final step after all phases above are verified working.
