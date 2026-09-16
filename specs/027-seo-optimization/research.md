# Phase 0 Research: SEO Optimization

## Decision 1: Prerender via a post-build Node script using `react-dom/server`, not a full SSR/SSG framework

**Decision**: Add `apps/web/scripts/prerender.ts`, run after `vite build` (chained in the `build`
npm script). It imports the app's existing content/route modules directly (no HTTP calls, no
headless browser), enumerates every crawlable route × language via `src/seo/routes.ts`, computes
each page's `PageMetadata` via `src/seo/pageMetadata.ts`, and writes one
`dist/<lang>/<route-path>/index.html` per route: a real `<html><head>` (title, meta description,
canonical, OG/Twitter, hreflang alternates, JSON-LD) followed by the built `dist/index.html`'s
`<body>` shell (so the SPA's JS still boots and re-renders client-side on top, exactly as today) —
optionally with `renderToStaticMarkup` used to inline a lightweight, crawlable text snapshot of the
page's main content into `<div id="root">` as a progressive-enhancement fallback for crawlers that
don't execute JS at all, per FR-004's "without executing JavaScript" requirement.

**Rationale**: The spec's actual requirement (FR-004, FR-006, FR-007, FR-011) is that the *raw
HTML* contain correct, unique `<head>` tags per URL — it does not require the full rendered UI to
be crawlable without JS (Assumption: "this feature covers metadata... not page content/layout").
A dedicated SSG framework (Next.js, vite-plugin-ssg, react-snap driving headless Chrome) would mean
either a framework migration (out of scope, high risk, contradicts "no backend/server" framing) or
adding a headless-browser dependency to CI just to snapshot HTML that a template string can produce
directly from data already available at build time (`curriculum.ts`, `content/index.ts`). Since the
app's content sources are already plain, synchronously-available TS/glob-imported data (not
runtime API calls), a template-based static-file writer is both simpler and fully within the
existing Vite+Node build environment.

**Alternatives considered**:
- **vite-plugin-ssg / vite-plugin-prerender-spa**: would need the whole route tree to render
  correctly server-side (jsdom or a real DOM), including every component tree (`ProfilesProvider`,
  `localStorage` reads that don't exist in Node, ad/GTM scripts) — much larger blast radius for a
  feature that only needs `<head>` tags to be real per URL.
- **react-snap (headless Chrome snapshot)**: adds a Chromium dependency to CI, slow, and snapshots
  the fully-hydrated DOM rather than deriving metadata from data — harder to unit-test
  deterministically (violates constitution Principle VI, which this plan explicitly wants the new
  code to uphold).
- **Full Next.js/Remix migration**: far exceeds this feature's scope; would touch routing, data
  fetching, and deployment (GitHub Pages static hosting) all at once — rejected as disproportionate.

## Decision 2: Route enumeration reuses existing content modules directly, no new content format

**Decision**: `src/seo/routes.ts` imports `allSubjects`/`subjectLabels` and
`skillsFrameworkDomains` from `src/domain/curriculum/*`, and `documentationEntries`/`blogPosts`
from `src/content/index.ts` — the same modules the live app already renders from — to build the
full list of `{ path, lang }` route descriptors. It does not introduce a separate "route registry"
or hand-maintained URL list.

**Rationale**: FR-003 requires the sitemap to regenerate automatically from current content
without manual editing; the existing `import.meta.glob(..., { eager: true })` calls in
`loadSpecs.ts`/`loadBlog.ts` already make every doc/post's existence knowable at build time as a
plain JS array. Reusing them means a new doc/post automatically gets a route, sitemap entry, and
prerendered page with zero additional wiring — satisfying the edge case "new content becomes
indexable at the next build" for free, and the edge case "removed content disappears from the
sitemap/prerendered set" for free (the array simply won't contain it).

**Alternatives considered**: A separate declarative route manifest (e.g. `routes.json`)
hand-listing every subject/doc/post — rejected because it duplicates state that's already derived
from the glob-imported content, reintroducing exactly the manual-sync risk FR-003 exists to avoid.

## Decision 3: Language segment is a leading URL path component (`/:lang/*`), default-language bare-URL redirect implemented as a prerendered redirect page, not a server rule

**Decision**: Routes move under a `/:lang(en|fr)` prefix, mirrored in both the client `react-router`
tree (`App.tsx`) and the prerender route list. Every bare (unprefixed) path that existed before this
feature (e.g. `/subjects/mathematics`) gets its own generated `dist/subjects/mathematics/index.html`
containing a client-side redirect (`<meta http-equiv="refresh">` + a tiny inline script, both
pointing at `/en/subjects/mathematics`) plus `rel="canonical"` pointing at the `en` URL — so search
engines treat the bare URL as non-canonical while still resolving for anyone with the old link
(FR-012, SC-005). This reuses the same static-file generation as every other page; no new
server/redirect-rules file is introduced (there is no server to configure — GitHub Pages serves
static files only).

**Rationale**: The app has no server to issue real HTTP 301s (Principle IV / ADR-0006, static
GitHub Pages hosting). A static HTML redirect page is the standard static-hosting pattern for this
exact situation and keeps every previously-shared/indexed bare URL loading a working page with zero
new infrastructure. The existing `dist/index.html → dist/404.html` copy (for arbitrary/unknown
paths) is preserved unchanged and continues to catch anything not explicitly enumerated.

**Alternatives considered**: A GitHub Pages `_redirects`/rewrite rule — GitHub Pages (classic,
non-Actions "deploy from a branch") has no such feature, unlike Netlify/Vercel; rejected as
unavailable on the current host. Client-only redirect via `react-router` `<Navigate>` was rejected
alone because it doesn't help a crawler that doesn't execute JS see the canonical relationship —
the static meta-refresh + canonical tag covers both audiences.

## Decision 4: Minimal custom string-table translation layer, not a full i18n library

**Decision**: Add `src/i18n/strings.ts` — a plain `Record<"en" | "fr", Record<StringKey, string>>`
— and `src/i18n/useTranslation.ts`, a thin hook that reads the `:lang` route param and returns a
`t(key)` lookup function, for the chrome/UI copy needed to make an `/fr/...` page genuinely
French rather than English text at a French URL (nav labels, page headings, "coming soon", doc/blog
index chrome, etc.). Domain data labels that are still English-only today (e.g. `subjectLabels`,
skills-framework skill text) are out of scope for translation in this feature — FR-005's "distinct,
content-derived" bar is met by having *different content* (per-subject/per-grade text) baked per
page, not by requiring every string to already have professionally translated French copy; where
no French translation of a data string exists yet, the French page reuses the same underlying
content in English rather than blocking the feature on a full content-translation effort (matches
spec Assumption: "does not change page content... underlying subject/curriculum data model").

**Rationale**: `react-i18next`/`i18next` would be reasonable in a mature multilingual app, but this
codebase has zero prior i18n usage (confirmed: no i18n library in any `package.json`, no
`t()`/`FormattedMessage` calls anywhere) — the `nameKey`/`descriptionKey` fields on `Competency`/
`Subject` are unresolved placeholders. Introducing a full i18n framework, its React context
provider, ICU message format, and a translation-file pipeline is disproportionate to this feature's
actual need (a bounded set of chrome strings) and would expand scope well beyond "SEO
optimization." A small, fully-typed string table is easy to unit-test for completeness (every key
has both an `en` and `fr` entry — enforced by a TS type, not just a lint rule) and is a strict
subset of what adopting `react-i18next` later would still need (the string table becomes its
translation resource bundle).

**Alternatives considered**: `react-i18next` — heavier dependency and API surface than needed now;
not rejected forever, just deferred until real multi-string, multi-subject translation is a
dedicated feature. Machine-translating all content at build time — rejected; spec explicitly wants
"genuinely distinct, content-derived" text, and unreviewed machine translation of curriculum/doc
content risks factual/pedagogical errors the constitution's mastery-trust bar (Principle II) would
not tolerate being silently introduced through an SEO side-feature.

## Decision 5: Structured data (JSON-LD) scoped to Organization (home) and Article (blog posts, docs)

**Decision**: Emit `schema.org` JSON-LD via a `<script type="application/ld+json">` tag baked into
the prerendered `<head>`: `Organization` on the home page (name, url, logo — reusing the new icon
asset), and `Article`/`BlogPosting` on each blog post and doc page (headline, datePublished where
known — blog posts have a real date from the filename; docs do not, so `datePublished` is omitted
rather than fabricated). No structured data is added for subject pages or the docs/blog index pages
— no `schema.org` type cleanly fits a "syllabus/subject" page or a plain listing page, and FR-008 /
the spec's Assumptions explicitly scope structured data to "where a well-established schema
applies," not every page type.

**Rationale**: Matches FR-008 and the spec's own assumption verbatim. `BlogPosting` is the
well-established schema for the blog; `Organization` is the standard home-page schema social
platforms and search engines already expect. Inventing a schema for subject pages (no close
`schema.org` fit — `Course`/`LearningResource` are possible but not a clean match for a syllabus
overview page with mixed tracked/reference content) is left out rather than forced.

**Alternatives considered**: `Course` schema for subject pages — considered but rejected for v1;
the fit is imperfect (a `Course` implies enrollment/instructor semantics this product doesn't have)
and the spec doesn't require it; can be added later as a narrow follow-up if desired, without
touching this feature's other decisions.

## Decision 6: Per-page description derivation — reuse `extractSummary`-style truncation, add subject/syllabus-specific derivation

**Decision**: `src/seo/pageMetadata.ts` gets one derivation function per page kind:
- Home: fixed, hand-written site-level title/description (there's no "content" to derive from) —
  this is the one legitimate use of static copy, since FR-016's "never fall back silently... when
  page-specific content is available" only binds when *page-specific content exists*, which for the
  home page's own identity, doesn't apply the way it does for content pages.
- Subject (tracked or reference): title = subject/domain label; description = a one-sentence
  synthesis naming the subject and its per-grade syllabus scope (e.g. lowest/highest grade the
  syllabus covers, competency/skill count), built from the same `subjectSyllabus.ts`/
  `skillsFramework*.ts` data the page itself renders — not a separate hand-written blurb per subject.
- Docs index / blog index: fixed but distinct-from-home-and-each-other title/description (these are
  legitimate listing pages, not content pages, so a stable description is acceptable) — still not
  literally identical text to the home page's or the parent area's.
- Doc / blog post: title = the entry's own title (`extractTitle`); description = `extractSummary`'s
  existing first-paragraph excerpt (already implemented, already unit-tested) truncated to ~155-160
  chars for search-result display (`extractSummary`'s existing 200-char cap is close but is
  re-checked against typical meta-description length guidance in `pageMetadata.test.ts`).
- Parent area: fixed title/description describing the parent-facing dashboard/reference area
  (distinct from every other fixed page).
- Fallback (FR-016, "too short to produce a meaningful description"): if a derived description
  would be empty (e.g. a near-empty doc with no first paragraph), fall back to
  `"<title> — <site name>"` rather than an empty string or the home page's own description verbatim.

**Rationale**: Directly satisfies FR-005 (content-derived, distinct per page) and FR-016 (never
silently empty/generic) using data and helper functions (`extractTitle`, `extractSummary`) that
already exist and are already tested — minimizing new surface area while meeting the "distinct,
non-templated" bar the spec repeatedly emphasizes.

**Alternatives considered**: An LLM-generated description per page at build time — rejected: adds a
network dependency and non-determinism to the build (violates Principle VI's spirit for build-time
generated, trust-relevant text, and the CI job has no LLM API credential today), and re-running the
build would produce different text for the same content, which is undesirable for a deterministic,
diffable static-generation step.

## Decision 7: Icon set — a small fixed set of purpose-made PNG/ICO sizes + `manifest.webmanifest`, generated once and checked in

**Decision**: Add `apps/web/public/{favicon.ico, favicon-16x16.png, favicon-32x32.png,
apple-touch-icon.png (180×180), icon-192.png, icon-512.png}` plus
`apps/web/public/manifest.webmanifest` (`name`, `short_name`, `icons`, `theme_color`,
`background_color`, `display`). `index.html` gets real `<link rel="icon">` /
`<link rel="apple-touch-icon">` / `<link rel="manifest">` tags, replacing the single emoji data-URI
`<link rel="icon">`, alongside the existing GTM/AdSense/font tags (unchanged).

**Rationale**: FR-009 requires a real icon set + manifest; this is a fixed, one-time asset addition
(not generated per build), so it belongs in `public/` like the existing `.nojekyll`, copied verbatim
into `dist/` by Vite's normal static-asset handling — no build-time generation code needed for this
part of the feature.

**Alternatives considered**: Generating icons at build time from a single source SVG (e.g. via
`sharp`) — rejected as unnecessary complexity for a one-time, rarely-changing asset; a design tool
run once during implementation and checked into `public/` is simpler and matches how static assets
already work in this repo.
