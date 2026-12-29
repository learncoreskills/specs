# Homepage, Documentation, Blog and Static Content

**Status**: implemented
**Domain**: first-visit homepage content, the documentation area and help centre (`/docs`), the blog (`/blog`), the
build-time intro texts (home / syllabus / activity lists) and the legal pages.
**Merged from**: 010, 040, 061, 075 (with behaviour from 058).
**Neighbouring domains** (not specified here): ad eligibility and consent (feature 058), URL scheme and
persistent menu (`navigation-and-urls`), SEO / prerender / deployment (`seo-and-deployment`), i18n mechanics
(`i18n`).

## 1. Purpose and scope

1. A visitor with no child profile lands on a home page that explains in plain language what the site is, that
   it is free with no signup, how it works and which real topics exist, before they must add a child.
2. Parents and teachers can read product documentation, the product's own specifications and a blog, in a calm
   "professional" area visually separate from the playful child screens, reachable at any time and without any
   child profile.
3. Parents and teachers find short practical help guides (en, fr), a blog split into guides vs project news,
   and a crawlable site where every page is clearly useful (AdSense-safe).
4. Parent-facing original text (home, syllabus lists, activity lists) and trust pages (Privacy, About, Contact,
   Terms) ship inside the app, in English and French.

Out of scope: the ad slot's internal behaviour, consent tool and analytics (feature 058); sitemap and prerender
mechanics; the syllabus and activity screens themselves.

## 2. Scenarios and acceptance criteria

**S1 First-time visitor understands the site.** Given no active child profile, when the home page loads, then a
headline, subheadline, an explicit "completely free, no signup, no payment" statement, a "Get started" button and
a sync/export note are visible, together with a How-it-works card and a topic teaser card. Independent of
interacting with the profile form.

**S2 Visitor previews coverage.** Given the same visitor, then a card lists at least five real, named syllabus
topics (target 7), each as `<grade label> · <topic name>`, in the page language.

**S3 Visitor jumps to the form.** When "Get started" is activated, the browser navigates to the alias input of
the Switch-Kid card (`#switch-kid-alias-input`); adding a child takes the same number of steps as before the
intro existed.

**S4 Returning visitor.** Given an active child, the home page shows the subjects list (and house banner), not
the intro; the marketing text/ad section stays last and the ad rules above apply. With the `#switch-kid` hash the Switch-Kid card shows but the intro
does not.

**S5 Parent browses documentation.** From the persistent menu, with no profile, `/<lang>/docs` lists entries in
three category groups; opening one renders its markdown; spec entries carry a status badge.

**S6 Parent reads the blog.** `/<lang>/blog` lists reviewed Articles (this language) and Project news (this
language, 5 per page, newest first); opening a post renders its markdown, fetched on demand.

**S7 Failures are contained.** If the docs or blog index cannot be fetched, the page still renders its shell and
(for docs) its spec entries, with an alert banner. If one document body cannot be fetched or rendered, only that
document shows an error message; the index, menu and child app are unaffected.

**S9 Parent reads home text and sees one ad.** Below the picker and intro the parent text (>= 300 words, en
and fr) appears, then at most one labelled ad; with ads off or the text too short there is no ad and no gap;
the picker stays first, usable on a 360 px phone and never shifted. In consent regions the consent message
shows on first visit and the footer "Privacy choices" link reopens it.

**S10 Parent finds help.** `/<lang>/docs` shows the help centre: guides grouped by category with search and
reading time; opening one shows breadcrumb and previous/next within its category; the internal specification
documents sit in a collapsed section. The blog separates guides from project news.

**S8 Trust and intro text.** `/<lang>/privacy|about|contact|terms` render from bundled markdown for the page
language; syllabus and activity-list screens and the logged-out home carry original intro text.

## 3. Functional requirements

### 3.1 First-visit homepage (`HomeIntro`)

- **FR-HOME-001** `HomePage` renders, in this order: language card (only on `#switch-language`), the Switch-Kid card (when no active child, or on
  `#switch-kid`), `HomeIntro` (only when `activeChildId === null`), house banner and subjects list (only with an
  active child), `HomeMarketing` (parent-facing text plus one ad slot, below all child content), build info. The
  child picker is always the first interactive element; marketing text and ad are never above or inside it.
- **FR-HOME-002** `HomeIntro` is stateless and presentational: no storage, no network. It is a `section` with
  (a) a hero, (b) a How-it-works card, (c) a topic teaser card.
- **FR-HOME-003 Hero**: `h1` headline, subheadline (what the site is: bite-sized practice of the core skills to
  master before middle school, mapped to a real syllabus, in the browser; mathematics now, more subjects
  coming), a free statement with a check icon ("completely free - no signup and no payment required"), a large
  CTA `<a href="#switch-kid-alias-input">` labelled "Get started ->" (arrow `aria-hidden`), a sync note
  (progress saved on this device; move to another with free export/import; automatic cross-device sync may be
  offered later as an optional paid extra), and a decorative SVG worksheet illustration (`aria-hidden`,
  not focusable).
- **FR-HOME-004 How it works**: `h2` heading, an ordered list of exactly three steps each with an icon (child,
  graduation cap, bar chart; all `aria-hidden`): "Add your child", "Pick a grade", "Practice and track
  progress"; then one body paragraph (add a child - just a name, no account - pick a grade, practise; activities
  track progress against a real syllabus; at home through the end of elementary school).
- **FR-HOME-005 Topic teaser**: `h2` heading ("A few of the math topics available now"); an unordered list
  built from this curated, ordered id list resolved against live curriculum data (`allCompetencies`):
  `math.number-sense.baseline-counting`, `math.number-sense.baseline-subitizing`,
  `math.addition.baseline-concrete`, `math.geometry.baseline-shapes`, `math.addition.mental`,
  `math.subtraction.mental`, `math.number-sense.skip-counting`. Each item: grade label, " · ", competency name.
  Grade label key = `skillsFramework.tier.K` for target grade `P` or `K`, else `skillsFramework.tier.G<n>`
  (resolved via `resolveContent`, fallback the raw grade); name = `resolveContent(competency.nameKey, lang,
  competency.id)`. Ids not (yet) present in `allCompetencies` are silently dropped (subject module loads in the
  background); the whole card is omitted when none resolve. Every curated id MUST have a name in the content
  table in both languages; no id is hand-authored text.
- **FR-HOME-006** The intro appears only when no child is active. It does not appear for `#switch-kid`
  requests, and nothing about it changes the add-child flow.
- **FR-HOME-007 Home marketing section** (`HomeMarketing`, last block of the page; supersedes the earlier
  `HomeAdSection` placement before the Switch-Kid card): renders `loadIntro("home", lang)` markdown in a
  `card list-intro` section (original parent-facing text, >= 300 readable words per language, covering what the
  site offers, grades/subjects, how a child practises, no account, where progress is stored, how the site is
  funded incl. the non-personalised ad, with links to About, Privacy and the parent area in the page language),
  followed by exactly one `AdSlot` of kind `home` (policy `home`, mode `list`; needs >= 300 readable words and
  the owner kill-switch on). With the kill-switch off or fewer than 300 words (e.g. a missing French text) no
  ad script, container or gap appears. The ad is labelled as an advertisement, non-personalised,
  child-directed treated; no auto/anchor/overlay formats. The ad must not shift the picker, and a blocked or
  slow ad leaves no broken placeholder.
- **FR-HOME-009 Ad amendment (supersedes 058 FR-012 for home)**: the home page is ad-eligible; ads and the ad
  script stay forbidden on splash, loading, 404/error, redirect, activities, settings, parent area, docs,
  guides, project news and legal/contact pages. Tests assert `AD_POLICY` for every kind (only `article`,
  `home` and `syllabusList` are non-`none`). Leaving home for an ad-forbidden screen is a full page load, so
  no ad code is carried over.
- **FR-HOME-010 Consent on home**: where home loads an ad, the certified consent message loads via `AdSlot` as
  on every ad page; in EEA/UK/CH (and Quebec, FR-GUIDE-007) no non-essential identifier is set before the
  visitor agrees; a returning visitor is not asked again; the footer "Privacy choices" control shows whenever
  the message is active and reopens it; with ads off no consent message loads. The message never permanently
  covers the picker. Analytics stay off on home (the child-entry screen).
- **FR-HOME-011 Privacy text**: the Privacy page (en, fr) states that the home page can show a
  non-personalised, child-directed-treated ad and a consent message; no document claims ads are limited to
  articles and lists.
- **FR-HOME-012 Crawlability**: the home marketing text is in the prerendered HTML for both languages; home
  title/description match the content.
- **FR-HOME-008** Home content never hides or displaces the Switch-Kid form beyond reasonable scrolling; the
  CTA is the shortcut.

### 3.2 Documentation area (`/<lang>/docs`, `/<lang>/docs/:id`)

- **FR-DOC-000 Help centre supersedes the plain docs list.** `/<lang>/docs` is the help centre
  (FR-GUIDE-*); the category lists of FR-DOC-002 live in a collapsed "Project records" `details` section at
  the bottom of the page. `/<lang>/docs/:id` first tries a guide slug and falls through to the document page.
- **FR-DOC-001** Both routes render inside `DocsLayout` (`docs-theme` > `main.docs-main` + `BuildInfo`) with the
  calm professional skin from `docs.css`. The top bar/back-to-app/Docs/Blog links come from the persistent
  `AppNav` (breadcrumb "Docs" / "Blog" with `skin: professional` for paths starting `/docs` or `/blog`), not
  from the layout. The area is reachable without any child profile.
- **FR-DOC-002** `DocsIndex` shows, inside the collapsed Project records section (after the help-centre hero
  and guide grid), category groups in fixed order **Specifications** (`spec`), **Product**
  (`product`), **Architecture** (`architecture`). Each group has an `h2` and a list of links
  `/<lang>/docs/<id>` (title text). Empty groups are not rendered.
- **FR-DOC-003 Sources of entries.**
  - *Specifications* are inlined at app build time by Vite `import.meta.glob(..., {query:"?raw", eager:true})`
    from the `specs` repo (`loadSpecs.ts`). Current behaviour: the always-shipped domain specs
    `specs/specs/domain/*/spec.md` and the feature specs `specs/specs/feature/*/spec.md`. The entry `id` is the
    spec's folder name; the title is the first `# ` heading of the markdown (fallback: the id).
  - *Product* and *Architecture* entries (`docs/product/*.md`, `docs/architecture/*.md`,
    `docs/architecture/decisions/*.md` of the `specs` repo) are published by
    `specs/scripts/buildDocsIndex.ts` to `/docs/index.json` plus `/docs/<id>.md`, and fetched at runtime. Id =
    `<category>-<lowercased filename without .md>` (e.g. `product-vision`, `architecture-architecture`,
    `architecture-0006-client-only-architecture`); category is read back from the id prefix
    (`architecture-` -> architecture, else product). Entries are emitted product first, then architecture
    (directory order); no date or summary.
- **FR-DOC-004 Status badge** (spec entries only; none for product/architecture): `docs-badge-<status>` with
  text **Shipped / In Progress / Planned** (FR: translated labels). Domain specs are always `shipped`. Feature
  specs derive status from the sibling `tasks.md`: absent -> `planned`; present with any line matching
  `^- \[ \] T` -> `in-progress`; present with none -> `shipped` (`deriveSpecStatus`). The spec's own `Status:`
  line is never used (it goes stale). Planned and in-progress specs stay visibly distinguishable.
- **FR-DOC-005 Loading model.** `documentationEntries` is a shared array that starts with the spec entries;
  `ensureNarrativeDocsLoaded()` (idempotent, one shared in-flight fetch) replaces it in place with
  `[...specEntries, ...fetched]` on success. `DocsIndex` reads the array directly (so spec entries are visible
  while loading or after failure) and uses `useNarrativeDocsIndex()` only for status. Status `unavailable`
  (network error, non-2xx, malformed payload per `isContentIndex`) shows `<p role="alert">` "Documentation is
  temporarily unavailable. Please try again later." Zero fetched entries is a valid `loaded` state, distinct
  from `unavailable`.
- **FR-DOC-006 `DocPage`.** Looks up `id` in `documentationEntries`.
  - Found, spec entry: render `entry.content` immediately.
  - Found, product/architecture: `useNarrativeDocContent(contentUrl)` fetches `/docs/<contentUrl>` on demand;
    while loading render an empty body (no flash); on failure show alert "This document is temporarily
    unavailable..." with link "Back to documentation" (`/<lang>/docs`).
  - Not found while the index is `not-yet-fetched`/`loading`: render nothing (no premature not-found).
  - Not found once `loaded`: "This document couldn't be found." + back link.
  - Not found and index `unavailable`: the unavailable alert + back link.
  - Body rendered in a card via `MarkdownContent`.
- **FR-DOC-007** Documentation markdown is English-only regardless of URL language; only the surrounding chrome
  is translated. Entry ids are language-independent.

### 3.2b Help centre and guides (`/<lang>/docs`, `/<lang>/docs/:slug`)

- **FR-GUIDE-001 Content.** Ten guides per language (en, fr) for parents and teachers, checked against the
  app's real behaviour: choosing a grade, first steps, how activities work, language settings, printable
  mental maths, privacy at home, reading progress, saving and moving progress, troubleshooting, using in
  class. Markdown with frontmatter (`title`, `summary`, `category`, `order`) in
  `content/guides/<lang>/<slug>.md`, bundled at build time (`import.meta.glob`, like legal pages) so they are
  prerendered with their text and need no network. Categories (fixed order): `start`, `practise`, `family`,
  `privacy`, `help`; sorted by category then `order`. `Guide` = `{slug, lang, title, summary, category, order,
  body, words}`.
- **FR-GUIDE-002 Help centre.** `DocsIndex` shows a hero (`h1`, intro, a client-side search over guides with a
  `<label>`), then one `section` per non-empty category (`h2`, card grid: category chip, title link
  `/<lang>/docs/<slug>`, summary, reading-time from `words`). No match -> `role="status"` "no results". An
  index-fetch failure still shows the `role="alert"` banner (FR-DOC-005).
- **FR-GUIDE-003 Guide page.** Breadcrumb `nav` (Help > category), title and body via `MarkdownContent`,
  previous/next links within the category, and a way back. Document title = guide title. Unknown slugs fall
  through to the document lookup (FR-DOC-006).
- **FR-GUIDE-004 SEO and ads.** Guide routes are prerendered and sitemap-included; internal documentation
  routes (spec/product/architecture documents) are classified `internal` (`seo/thinPages.ts`): noindex, absent
  from the sitemap. The `guide` route kind maps to ad policy `docs` (no ads).
- **FR-GUIDE-005 Design.** `docs-help.css`: phone-first (16 px gutter, no horizontal scroll), 44 px touch
  targets, visible focus, light and dark modes, `prefers-reduced-motion` respected. Applies to blog pages too.
- **FR-GUIDE-006 Languages.** Every `guides.*` / `guide.*` string and every guide ships in en and fr together.
- **FR-GUIDE-007 Quebec consent.** `CA` and `CA-QC` are in `CONSENT_REGIONS`, so Quebec denies analytics and
  ad storage by default like EEA/UK/CH (test in `ads/consent.test.ts`).
- Owner-only, not automated: setting `reviewed: true` on articles; deploying and the live smoke check;
  consent-tool choice and AdSense account settings (tracked in feature 077).

### 3.3 Blog (`/<lang>/blog`, `/<lang>/blog/:id`)

- **FR-BLOG-001 Publishing.** Posts live in the `blog` repo root as `<YYYY-MM-DD>-<slug>.<en|fr>.md`; other
  files (README, CLAUDE.md, scripts) are ignored. `blog/scripts/buildIndex.ts` writes `dist/index.json`
  (`ContentIndex`, see section 4) and `dist/<id>.md` for every **published** post, where published = `news`, or
  `article` with `reviewed: true`. Unreviewed articles are held back (not indexed, copied or sitemapped). The
  site fetches them at runtime from `/blog/index.json`; nothing is bundled into the app.
- **FR-BLOG-002 Front matter** (optional, minimal reader: `key: value`, quoted/bare strings, booleans, `[a, b]`
  lists): `title`, `summary`, `kind` (`article` default | `news`), `lang`, `slug`, `grade`, `topics`,
  `reviewed`, `reviewedBy`, `reviewedOn`. Title falls back to the first `# ` heading, then the slug; summary
  falls back to the first paragraph after the title, whitespace-collapsed, max 200 chars cut at a word boundary
  with an ellipsis. `words` = readable-word count (code blocks, inline code, HTML, link targets, URLs and
  markdown punctuation removed; tokens must contain a letter or digit; identical algorithm to
  `app/.../ads/readableWords.ts`). Published markdown gets `# <title>` prepended when the body has no `# `
  heading.
- **FR-BLOG-003 Build validation (publish fails, exit 1, all issues listed):** duplicate id; front-matter
  `lang`/`slug` differing from the file name; `kind` not article/news; for articles: missing grade, title or
  summary, fewer than 300 words, placeholder markers (`TODO`, `lorem ipsum`, `[…]`, `[...]`), a reviewed
  article lacking `reviewedBy`/`reviewedOn`, two articles with the same slug in the same language. 300-799
  words is a warning only (target >= 800).
- **FR-BLOG-004 Index page.** `BlogIndex` shows a header with `h1` (EN "Blog", FR "Blogue") and intro, then
  designed sections: "Guides for parents and teachers" (formerly `Articles`; reviewed articles) as an `Articles` section (`kind === article && reviewed && lang === page language`, shown only if
  non-empty) and a `Project news` section (`kind === news && lang === page language`). The news heading is
  shown only when articles also exist. Every item: link `/<lang>/blog/<id>`, meta line `date` (+ ` · grade` if
  present), and the summary paragraph if non-empty. Newest first (client sorts by `date` descending; the index
  carries no order guarantee). News is paginated 5 per page with Previous / "Page n of N" / Next buttons in a
  `nav` with aria-label "Blog pages"; shown only when more than one page; Previous disabled on the first page,
  Next on the last. Page state resets are local (not in the URL).
- **FR-BLOG-005 Loading.** The shell renders immediately; until `loaded` the lists are empty (no spinner).
  `unavailable` shows `<p role="alert">` "The blog is temporarily unavailable. Please try again later."
  Zero posts is valid. Entries without 058 fields default to `lang: en`, `kind: news`, `slug = id`,
  `topics: []`, `words: 0`, `reviewed: false`.
- **FR-BLOG-006 Post page.** `BlogPostPage` finds the post in the loaded index; its body is fetched on demand
  from `/blog/<contentUrl>`.
  - Index `unavailable`, or body fetch failed: alert + "Back to blog".
  - Index loaded, id unknown: if a news post exists whose `slug` equals the requested id, `Navigate` (replace)
    to `/en/blog/<that id>` (old bare-slug diary links keep working); otherwise "This post couldn't be found."
    + back link.
  - Index not yet resolved: render nothing.
  - Post language differs from URL language: show a `role="status"` notice ("This article is written in
    French/English.") and a link to `/<post.lang>/blog/<id>`, never the wrong-language text.
  - Otherwise: meta line (`date`, ` · grade`, and for articles ` · By the learnCoreSkills team`), the
    markdown, and one `AdSlot` of kind `article` or `news` (news is never ad-eligible).
- **FR-BLOG-008** Post pages also show reading time (from `words`) and the counterpart-language link.
- **FR-BLOG-007** A blog post is shown only under its own language; hreflang/alternates only link true
  counterparts (same slug and kind, other language).

### 3.4 Markdown rendering

- **FR-MD-001** `MarkdownContent` renders GitHub-flavoured markdown (`react-markdown` + `remark-gfm`) inside
  `div.docs-markdown` (table, inline-code styles in `docs.css`). Long documents scroll; unusual markdown
  degrades to plain text.
- **FR-MD-002** A rendering exception is caught by an error boundary scoped to that document, showing
  `<p role="alert">` "This document couldn't be displayed." (translated in the page language) instead of
  blanking the page.

### 3.5 Intro texts (`loadIntro`)

- **FR-INTRO-001** `content/intro/<lang>/<kind>[.<topic>].md`, `kind` in `home | syllabus | activities`.
  `loadIntro(kind, lang, topic?)` returns the topic-specific file when it exists (`syllabus.ns`, `syllabus.pv`,
  `activities.ns`, `activities.pv`; `ns` = number sense, `pv` = place value), otherwise the generic
  `<kind>.md`; a missing generic file throws (a build-time bug). Bundled eagerly via `import.meta.glob`.
- **FR-INTRO-002** Each shipped intro is original prose of about 300+ readable words per language (current
  English: home 369, syllabus 494 / ns 398 / pv 469, activities 482 / ns 350 / pv 422), so ad-eligible screens
  carry real publisher content. `ListIntro` renders it in a `card list-intro` section followed by an `AdSlot`
  of kind `syllabusList` (never inside a practice session).
- **FR-INTRO-003** The home text (en) is structured as `##` sections: what to look for in a practice site, how
  mastery works, built for a parent beside the child, family data stays local (no account; no ads while
  practising; any ads contextual, adult pages only), where to start (mathematics first; other subjects added
  as built). French mirrors it.

### 3.6 Legal pages

- **FR-LEGAL-001** Pages `privacy`, `about`, `contact`, `terms` (`LEGAL_PAGE_IDS`) are served at
  `/<lang>/<page>` (routes, plus `:page` param form), from `content/legal/<lang>/<page>.md` bundled at build
  time (no runtime fetch, so they work when distrib content is down). Rendered in `docs-theme` > `docs-main` >
  card with `MarkdownContent`. An unknown id renders the Not Found page.
- **FR-LEGAL-002** Placeholders `{{region}}` and `{{contactEmail}}` are replaced from `siteConfig`
  (`region`, `contactEmail`). A missing language file throws. The page title is its first `# ` heading
  (fallback: the page id) and its meta description the first paragraph (<= 200 chars), via `legalTitle` /
  `extractSummary` in `seo/pageMetadata.ts`.
- **FR-LEGAL-003** The footer (`SiteFooter`, on every page including 404) links Privacy, About, Contact, Terms
  in the page language. Legal pages never carry ads. Content of each page (privacy: data stored, third parties,
  cookies, children's data, retention, deletion; about: who runs it, purpose, approach, how articles are
  reviewed; contact: working email; terms) is owned by feature 058.

## 4. Content index contract (`/blog/index.json`, `/docs/index.json`)

```ts
interface ContentIndex { entries: ContentEntry[]; generatedAt: string /* ISO, diagnostic */ }
interface ContentEntry {
  id: string;            // stable URL segment (/blog/:id, /docs/:id)
  date?: string;         // YYYY-MM-DD; blog only
  title: string;
  summary?: string;      // blog only
  contentUrl: string;    // relative to /blog/ or /docs/, e.g. "2026-10-07-number-bonds.en.md"
  // blog only, additive:
  slug?: string; lang?: "en"|"fr"; kind?: "article"|"news"; grade?: string; topics?: string[];
  words?: number; reviewed?: boolean;
}
```

- `isContentIndex` / `isContentEntry` validate: `generatedAt` string, `entries` array, each entry has string
  `id`, `title`, `contentUrl`; optional fields, when present, have the right type (`lang` in en/fr, `kind` in
  article/news). Any violation (or network error, non-2xx, invalid JSON) -> `unavailable`; fetchers never
  throw.
- Blog id = `<date>-<slug>.<lang>`; `contentUrl` = `<id>.md`. Docs id = `<category>-<name>`; `contentUrl` =
  `<id>.md`.
- Client-side models: `BlogPost` = entry + `content` (empty until the detail fetch); `DocumentationEntry` =
  `{id, title, category: spec|product|architecture, status?, contentUrl?, content}`; `DocStatus` =
  `shipped | in-progress | planned`.
- Fetch states: `BlogIndexState` / `NarrativeDocsIndexState` = `not-yet-fetched | loading | loaded | unavailable`;
  body states = `loading | loaded | unavailable`. A body failure is scoped to that one entry.
- The browser uses relative URLs (same origin); the prerender step passes the deployed origin as `baseUrl` and
  also fetches every blog body and every product/architecture body eagerly (a reviewed article that cannot be
  fetched fails the build; news and docs failures are skipped with an empty body).
- Language of a post for display: `splitPosts(posts, lang)`; `counterpart(post, posts)` = other-language post
  with same slug and kind.

## 5. Page structure summary

| Route (`/:lang` prefix) | Content | Skin |
|---|---|---|
| `/` no active child | language card (hash), Switch-Kid card, `HomeIntro`, home text + ad slot | playful |
| `/` active child | house banner, subjects list, home text + ad slot | playful |
| `/docs` | help centre (guides, search, collapsed project records) | professional |
| `/docs/:slug` | guide, else document | professional |
| `/blog`, `/blog/:id` | index / post | professional |
| `/privacy /about /contact /terms` | legal markdown | professional |
| syllabus / activity lists | `ListIntro` text + ad slot | playful |

## 6. English / French rules

- Every `homeIntro.*`, `guides.*`, `guide.*`, `docsIndex.*`, `docPage.*`, `blogIndex.*`, `blogPostPage.*`, `blog.*`, `site.otherLanguage*`
  and `markdownContent.displayError` string exists in both languages (type-enforced by the `strings` table; no
  raw keys or placeholders visible). Competency names and tier labels come from the content-string table and
  fall back to English if a French entry is missing; the curated teaser ids must still carry both.
- Markdown content is language-specific files: intro and legal per `<lang>/` folder; blog posts per
  `.en.md`/`.fr.md` file; docs and specs are English only.
- Brand and wording: EN nav "Docs"/"Blog"; FR "Docs"/"Blogue". Author line "By the learnCoreSkills team" /
  "Par l'équipe learnCoreSkills". Section headings Articles / Project news (FR "Nouvelles du projet").
- New user-facing strings ship in both languages together.

## 7. Edge cases and accessibility

- Teaser ids resolving to nothing (subject still loading) -> fewer items or no card; never an error.
- The index fetch is non-blocking: the shell and spec entries render first; `not-yet-fetched`/`loading` never
  show "not found".
- Empty blog or docs index is a valid empty list, not an error banner.
- Language mismatch on a post shows the notice, not the text. Unknown `:lang` redirects to `/en/` (routing).
- SVG art and icons are decorative (`aria-hidden`, `focusable=false`); errors use `role="alert"`, the
  language notice `role="status"`; pagination is a labelled `nav`; sections use `aria-labelledby`; links and
  buttons have visible `:focus-visible` styles; Previous/Next use `disabled`.
- The docs/blog area is responsive (phone, tablet, desktop); long documents scroll and never truncate.
- Home: marketing text under 300 words in one language -> no ad there; small screens/large text reflow without
  horizontal scroll; an empty or loading profile list never lets content/ad shift the picker; Quebec under-13
  ad limits are the owner's call (the kill-switch turns ads off at once).
- Prerendered/SEO: docs pages and blog index are excluded from ads (`docs`/`news`/`legal` policy `none`);
  internal spec documents are never listed in the sitemap.
- Draft or unreviewed blog posts never reach the index, the sitemap or the client.

## 8. Key decisions and rationale

- **Spec status from `tasks.md`, not the `Status:` line**: the status line is never updated after planning;
  task completion is mechanical. Domain specs are always shipped by definition (they describe current
  behaviour).
- **Specs are build-time inlined; narrative docs and the blog are runtime-fetched**: spec text is needed
  synchronously (route metadata, tests) and is the app's own contract; blog and docs publish independently of
  the framework so content changes need no app deploy. Cost: needs the network for those parts (hence the
  `unavailable` states).
- **Only `spec.md` of each feature is shown** (not plan/research/tasks): business-level language for
  parents/teachers.
- **Shared mutable arrays** (`blogPosts`, `documentationEntries`) populated in place: synchronous consumers
  (routes, sitemap, page metadata) keep one reference; the UI tracks load state separately.
- **Real routes under `/:lang`** (react-router) so docs and posts are shareable, bookmarkable and
  back-button friendly.
- **Teaser uses curated ids from live curriculum data** rather than hand-written topic text, so names, grade
  labels and translations cannot drift from the syllabus.
- **Intro copy in `strings.ts`; names in the content table**: `strings.ts` is compiler-enforced en+fr; the
  content table already holds accurate competency names.
- **Legal pages and intro texts are bundled**, not fetched, so trust content survives a distrib outage.
- **Articles vs news**: reviewed parent guidance is ad-eligible and counts as publisher content; the project
  diary is never ad-eligible and does not count.
- **Old bare-slug diary links** redirect to the English news post with that slug.

## 9. Code map

- App (`C:\Dev\learnCoreSkills\app\apps\web\src`): `App.tsx` (`HomePage`, routes), `components/HomeIntro.tsx`,
  `components/HomeMarketing.tsx`, `components/ListIntro.tsx`, `components/LegalPage.tsx`,
  `components/SiteFooter.tsx`, `components/docs/{DocsLayout,DocsIndex,DocPage,BlogIndex,BlogPostPage,
  MarkdownContent,guideLabels}.tsx`, `docs-help.css`, `content/loadGuides.ts`, `content/guides/<lang>/*.md`, `components/nav/AppNav.tsx` (docs/blog links, professional skin), `docs.css`.
- Content: `content/{loadSpecs,loadNarrativeDocs,loadBlog,blogStore,index,contentIndex,deriveSpecStatus,
  extractTitle,extractSummary,loadIntro,loadLegal,types}.ts`, `content/intro/<lang>/*.md`,
  `content/legal/<lang>/*.md`; hooks `hooks/{useBlogIndex,useBlogPostContent,useNarrativeDocsIndex,
  useNarrativeDocContent}.ts`; strings `i18n/strings.ts` (+ `contentStrings.ts`); `config/siteConfig.ts`;
  `ads/adPolicy.ts`, `seo/{routes,sitemap,pageMetadata,prerenderBody,thinPages}.ts`, `ads/consent.ts`.
- Blog repo (`C:\Dev\learnCoreSkills\blog`): `*.en.md` / `*.fr.md` posts, `scripts/{buildIndex,frontMatter,
  readableWords}.ts`.
- Specs repo (`C:\Dev\learnCoreSkills\specs`): `specs/domain/*/spec.md`, `specs/feature/*/spec.md`,
  `docs/{product,architecture,architecture/decisions}/*.md`, `scripts/buildDocsIndex.ts`.

## 10. Sources

`specs/010-docs-and-blog`, `specs/040-homepage-firstvisit-content`, 061, 075; related behaviour from
`specs/058-adsense-compliance` (article/news kinds, intro text, legal pages, ad policy) and
`specs/061-home-marketing-ad` (home text, ad, consent on home; amends 058 FR-012) and
`specs/075-adsense-help-and-blog-design` (help guides, designed blog, Quebec consent); both folders
were deleted after this merge.
