# Feature Specification: SEO Optimization

**Feature Branch**: `027-seo-optimization`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "SEO optimization for the web app: favicon set (proper multi-size
favicon/apple-touch-icon/manifest replacing today's placeholder emoji data-URI icon), an
auto-generated sitemap.xml and robots.txt, and unique optimized per-page metadata (title, meta
description, canonical URL, Open Graph/Twitter tags, and structured data/JSON-LD where applicable)
for every crawlable route: home (/), subject pages (/subjects/:id, one per subject including
per-grade syllabus content), docs index and each doc (/docs, /docs/:id), blog index and each post
(/blog, /blog/:id), and the parent area (/parent). Since the app is a client-rendered SPA with no
server, per-page metadata must be baked into the static HTML at build time via a prerendering step
(not just set via JS after mount), so crawlers and social-media unfurlers that don't execute JS
still see correct, unique tags per URL. The goal is maximizing the number of quality-indexed pages
— descriptions must be genuinely distinct and content-derived per page (e.g. per-subject/per-grade
syllabus summaries, per-doc/per-post excerpts), not templated boilerplate repeated across pages.
Language is also URL-based (e.g. `/fr/subjects/mathematics`), so each language variant of a page is
its own crawlable, indexable URL, cross-linked via hreflang."

## Clarifications

### Session 2026-09-16

- Q: Which pages need unique SEO treatment (title/description/canonical/OG tags, sitemap entries)?
  → A: All crawlable pages — home, subject pages (incl. per-grade syllabus content), docs
  index/each doc, blog index/each post, and the parent area.
- Q: How should per-page metadata reach crawlers, given the app is a pure client-rendered SPA with
  no server? → A: Build-time prerendering — generate a static HTML file per known route (subjects,
  docs, blog posts, etc.) with real tags baked in, plus a sitemap.xml generated from the same route
  list. Client-side tag-swapping alone is insufficient because crawlers/unfurlers that don't
  execute JS would see identical boilerplate for every URL.
- Q: Is language part of the page URL? → A: Yes — language becomes URL-based (e.g.
  `/fr/subjects/mathematics`), not only a client-stored preference as today. Each language variant
  of a page is its own distinct, indexable URL, and language variants of the same content are
  cross-linked via hreflang so search engines serve the right language to the right searcher
  instead of treating variants as duplicate content.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Search engines discover and correctly describe every content page (Priority: P1)

A search engine crawler visits the site's robots.txt and sitemap.xml, then fetches each listed
URL — the home page, every subject's page (with its per-grade syllabus content), the docs index
and every individual doc, the blog index and every individual post, and the parent area — in both
supported languages. For every URL, the crawler receives a complete HTML document containing a
unique, content-accurate `<title>`, meta description, and canonical URL without needing to execute
any JavaScript.

**Why this priority**: This is the foundation the entire feature exists for. If crawlers can't
discover URLs (no sitemap/robots.txt) or can't read real per-page metadata without running JS, no
other SEO work matters — pages simply won't be indexed, or will be indexed with generic/duplicate
descriptions that suppress ranking and click-through.

**Independent Test**: Fetch robots.txt and sitemap.xml directly, confirm every expected URL (both
language variants) is listed; then fetch a sample of listed URLs with plain HTTP (no JS execution)
and confirm each returns a distinct, page-accurate title and description in its raw HTML.

**Acceptance Scenarios**:

1. **Given** the deployed site, **When** a crawler requests `/robots.txt`, **Then** it receives a
   robots policy that allows indexing of public content pages and points to the sitemap's URL.
2. **Given** the deployed site, **When** a crawler requests `/sitemap.xml`, **Then** it receives a
   list of every public page URL in both languages, each with a valid absolute URL.
3. **Given** any subject page URL from the sitemap, **When** fetched without executing JavaScript,
   **Then** the raw HTML contains a `<title>` and meta description naming that specific subject
   (not a generic site-wide title) and, where the subject has per-grade syllabus content, text
   reflecting that content.
4. **Given** any two different pages (e.g. two different subjects, or two different blog posts),
   **When** their raw HTML is compared, **Then** their titles and descriptions are different from
   each other and from every other page's.

---

### User Story 2 - Each language variant of a page is independently discoverable and correctly cross-linked (Priority: P1)

A parent or child can reach any page (home, a subject, a doc, a blog post, the parent area) at a
URL that encodes the chosen language (e.g. `/fr/subjects/mathematics`), and a search engine
crawling one language variant of a page can discover and correctly attribute the other language
variant via a language cross-reference in the page, rather than treating the two as duplicate or
unrelated content.

**Why this priority**: Without URL-based language, a French-speaking searcher and an
English-speaking searcher can only ever be shown the same URL with the same baked-in metadata,
defeating per-language quality descriptions and halving the effective number of indexable, correctly
targeted pages. This is foundational to the "maximum quality-indexed pages" goal, equally as
important as User Story 1.

**Independent Test**: Visit a page's English URL and its French URL directly; confirm both render
the equivalent content in the right language, both appear in the sitemap, and each one's HTML
references the other as its language alternate.

**Acceptance Scenarios**:

1. **Given** a subject page, **When** a user switches language, **Then** the URL changes to reflect
   the new language and remains a shareable, directly-loadable link.
2. **Given** a page's HTML for one language, **When** inspected, **Then** it contains a reference
   identifying the equivalent URL for the other supported language.
3. **Given** the sitemap, **When** inspected, **Then** it lists both language variants of every
   page as separate entries.
4. **Given** a URL with no language segment (a legacy/bare link such as one shared before this
   feature), **When** requested, **Then** the user reaches a working page in a well-defined default
   language rather than a broken or missing route.

---

### User Story 3 - Sharing a page produces a rich, accurate preview (Priority: P2)

A parent shares a subject page or a blog post link in a messaging app or social network. The link
unfurls into a preview card showing that specific page's title, description, and an image, instead
of a generic site-wide preview or no preview at all.

**Why this priority**: Rich previews increase click-through from shared links, which is valuable
but secondary to the base discoverability and per-language correctness established by User Stories
1 and 2.

**Independent Test**: Paste a specific page's URL into a link-unfurling tool and confirm the
preview shows that page's own title/description/image, not the home page's.

**Acceptance Scenarios**:

1. **Given** any public page URL, **When** its raw HTML is inspected for Open Graph and Twitter
   card tags, **Then** those tags contain that page's own title, description, and an image
   reference, not placeholder or home-page values.

---

### User Story 4 - The site presents a proper, recognizable icon everywhere it appears (Priority: P3)

A user who bookmarks the site, pins it to a phone home screen, or sees it in a browser tab sees a
crisp, purpose-made icon rather than today's placeholder emoji rendered from an inline data URI.

**Why this priority**: Visual polish and brand recognition; lowest priority because it does not
affect indexing or search ranking, only presentation once a user already has the site open or
saved.

**Independent Test**: Load the site in a browser and inspect the tab icon, then request the
manifest and each declared icon size directly and confirm each loads as a real image asset.

**Acceptance Scenarios**:

1. **Given** the deployed site, **When** loaded in a browser, **Then** the browser tab shows a
   dedicated icon (not the previous emoji placeholder).
2. **Given** a mobile device, **When** the site is added to the home screen, **Then** it uses a
   dedicated touch icon and displays the site's proper name.

---

### Edge Cases

- What happens when a doc or blog post is later removed from the source content? The sitemap
  generated at the next build MUST no longer list it, and its prerendered page MUST no longer be
  published, so the site does not advertise dead links to crawlers.
- What happens when a subject has no real activities yet (a "coming soon" subject)? It still gets
  its own page, sitemap entry, and unique metadata describing its syllabus/reference content —
  "coming soon" for practice does not mean "excluded from indexing," since the syllabus content
  itself is real and valuable to index.
- What happens when new content is added (a new blog post, a new doc) between builds? It becomes
  indexable only after the next build's prerender/sitemap generation runs — this feature does not
  require real-time sitemap updates.
- What happens if a piece of content is too short to produce a meaningful, distinct description
  (e.g. a near-empty doc)? The system MUST still produce a non-empty, non-generic description
  (falling back to at least the page's own title/heading context) rather than leaving the
  description blank or copying the site-wide default verbatim.
- What happens when a user requests a page URL in a language that has no dedicated content
  variant (if any content is ever language-specific)? The page still renders using the best
  available content with the correct URL/language shell, rather than 404ing.
- What happens with the existing bare (non-language-prefixed) URLs already shared/indexed from
  before this feature (e.g. today's `/subjects/mathematics`)? They MUST continue to resolve to a
  working page (redirecting into the default language's prefixed URL or equivalent) rather than
  breaking previously shared or indexed links.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST serve a `robots.txt` that permits crawling of all public content pages
  and declares the location of the sitemap.
- **FR-002**: System MUST generate a `sitemap.xml` listing every public page URL — home, each
  subject page, the docs index and every individual doc, the blog index and every individual post,
  and the parent area — in every supported language, as of each build.
- **FR-003**: System MUST regenerate the sitemap automatically at build time so it stays in sync
  with current content (subjects, docs, blog posts) without manual editing.
- **FR-004**: System MUST bake unique, page-specific `<title>` and meta description tags into the
  static HTML for every public page at build time, such that they are present without executing
  JavaScript.
- **FR-005**: Every page's title and description MUST be derived from that page's own content
  (subject name and syllabus/grade content for subject pages; doc heading/summary for docs; post
  title/excerpt for blog posts) and MUST be distinct from every other page's title and description.
- **FR-006**: System MUST bake a canonical URL tag into every page's static HTML, pointing to that
  page's own preferred URL (including its language segment).
- **FR-007**: System MUST bake Open Graph and Twitter Card meta tags (title, description, image,
  URL) into every public page's static HTML, using that page's own content.
- **FR-008**: System MUST include structured data (e.g. describing the site/organization on the
  home page, and article-style structured data on blog posts and docs) where the page type has a
  well-established structured-data representation.
- **FR-009**: System MUST replace the current placeholder emoji favicon with a proper icon set
  (standard favicon, apple-touch-icon, and other sizes needed for common browsers/devices) and a
  web app manifest declaring the site name, icons, and theme color.
- **FR-010**: System MUST support a language segment in the URL (e.g. `/fr/...`, `/en/...`) for
  every route that currently exists, so that each route has one URL per supported language.
- **FR-011**: System MUST bake a language-alternate cross-reference (hreflang or equivalent) into
  each page's static HTML, pointing to the equivalent URL of every other supported language for
  that same page.
- **FR-012**: System MUST continue to resolve existing bare, non-language-prefixed URLs (as
  indexed/shared before this feature) to a working page in a well-defined default language, so
  previously shared or indexed links do not break.
- **FR-013**: Changing the language selector within the app MUST navigate to the equivalent
  language-prefixed URL for the current page rather than only changing in-memory/stored state.
- **FR-014**: The sitemap MUST list each language variant of a page as its own entry with its own
  URL.
- **FR-015**: System MUST exclude non-public or duplicate-content routes (e.g. any
  transient/session-only view) from the sitemap and from crawling, if any such routes exist.
- **FR-016**: A page's baked-in metadata MUST never be empty or fall back silently to the
  site-wide default when page-specific content is available; when content is too sparse to
  produce a rich description, the system MUST still produce a non-generic description derived
  from at least the page's own title/heading.

### Key Entities

- **Page Metadata**: The per-URL SEO payload — title, description, canonical URL, Open Graph/
  Twitter tags, structured data, and language-alternate links — derived from that page's own
  content (subject/syllabus data, doc content, blog post content) rather than hand-maintained
  separately from it.
- **Sitemap Entry**: One public URL, its language, and its last-modified indicator, generated from
  the current set of subjects, docs, and blog posts at build time.
- **Language Route Segment**: The URL prefix identifying which supported language a given page
  request/response is in; every existing route gains one entry per supported language.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of public pages (home, every subject, docs index and every doc, blog index and
  every post, parent area) across both supported languages appear in the generated sitemap.
- **SC-002**: 100% of sitemap URLs, when fetched without executing JavaScript, return a title and
  meta description unique to that page (no two pages share identical title+description text).
- **SC-003**: A sample of shared page links unfurl in common messaging/social tools with that
  page's own title, description, and image, not a generic fallback — verified for at least one
  page of each page type (subject, doc, blog post, home, parent).
- **SC-004**: Every page available in one language is reachable at an equivalent URL in the other
  supported language, and each such pair cross-references the other in its page markup.
- **SC-005**: Every pre-existing bare URL continues to load a working page after the change, with
  zero broken links among previously indexed/shared URLs.
- **SC-006**: The site's tab icon and home-screen icon are dedicated image assets (not a text/emoji
  placeholder) on first load, verified across at least the two most common desktop and mobile
  browsers.

## Assumptions

- The two supported languages are English (`en`, default) and French (`fr`), matching the
  languages already supported by the app's existing language preference.
- "Build time" prerendering means the existing static-site build process is extended to emit one
  fully-formed HTML file per known route/language combination (home, each subject, each doc, each
  blog post, docs/blog indexes, parent area); it does not require a persistent server or
  request-time rendering, consistent with the site's current static-hosting deployment.
- The full list of routes to prerender (subjects, docs, blog posts) is knowable at build time from
  the same content sources the app already reads at runtime (subject/curriculum data, the specs
  repo's docs, the blog repo's posts).
- Default/bare URLs (no language prefix) redirect to or serve the English (`en`) variant, since
  English is the existing implicit default today.
- Structured data is added only where a well-established schema applies (e.g. article-style data
  for blog posts/docs); it is not required for every page type if no suitable schema fits.
- This feature covers metadata, discoverability, and icon presentation only; it does not change
  page content, layout, or the underlying subject/curriculum data model.
- Performance/ranking outcomes that depend on external search engine behavior (actual indexing
  timelines, ranking position) are outside this feature's control and are not claimed as success
  criteria — only what the site itself serves and declares is measured.
