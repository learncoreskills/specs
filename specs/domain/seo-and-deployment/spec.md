# SEO, Prerendering and Independent Deployment

**Status**: implemented
**Sources**: specs/027-seo-optimization, 029-independent-deployment, 042-module-version-footer (deployment-facing parts of 010-docs-and-blog, 030-math-skills-reference-migration, 041/047/053/057 URL shapes as they affect routes). Indexability of thin pages, ads, consent and `ads.txt` belong to the adsense-compliance domain (058); only their hooks into this domain are described here.

## 1. Purpose and scope

The product is a client-rendered React SPA (Vite, react-router) hosted on GitHub Pages, which has no server router and no server rendering. This domain makes it:

1. **Discoverable**: every public page exists as a static HTML file with a real, unique, per-language `<head>` (title, description, canonical, hreflang, Open Graph, Twitter, JSON-LD), plus `sitemap.xml`, `robots.txt`, `llms.txt`, icons and a manifest.
2. **Bilingual by URL**: all pages live under `/en/...` or `/fr/...`; bare legacy paths still resolve.
3. **Independently deployable**: the framework (app), each subject module, the blog and the docs are built and published by separate repos/pipelines into one public static host repo, with the shell working when any of the others is absent or unavailable.
4. **Traceable**: the footer shows the shell build date and, when a subject module is loaded, that module's build date.

Out of scope: page content/UX itself, URL structure of subjects (see navigation/URL domain), thin-page rule thresholds and ads (058), child data storage (unchanged by deployment).

## 2. Deployment topology

One public GitHub repository, `learncoreskills/distrib` (branch `main`, "deploy from a branch" Pages), is served at the custom domain `https://learncoreskills.com/` (site root; Vite `base: "/"`). Source repos stay private; only built output is pushed. Four independent units:

| Unit | Repo | Build command | Published to (in distrib) | Push mode |
|---|---|---|---|---|
| Framework (shell, engine, mastery, prerendered pages, assets) | `app` | `npm run build --workspace apps/web` | root: `/`, `/en/`, `/fr/`, legacy redirect dirs, `assets/`, `404.html`, `sitemap.xml`, `robots.txt`, `llms.txt`, `ads.txt`, icons, `manifest.webmanifest`, `thin-pages.json`, `CNAME` | `keep_files: true`, `cname: learncoreskills.com` |
| Mathematics subject | `subjects/mathematics` | `npm run build` (`tsc --noEmit && vite build && build manifest`) | `subjects/mathematics/` (`subject-math.js`, `manifest.json`) and its entry merged into `subjects/index.json` | `destination_dir: subjects/mathematics`, `keep_files: true`; second push of the merged index to `destination_dir: subjects` |
| Blog | `blog` | `npm run build` (`scripts/buildIndex.ts`) | `blog/` (`index.json` + a copy of each markdown post) | `destination_dir: blog`, `keep_files: false` (the path is fully replaced) |
| Docs | `specs` | `npm run build` (`scripts/buildDocsIndex.ts`) | `docs/` (`index.json` + markdown copies) | `destination_dir: docs`, `keep_files: false` |

Rules:

- **FR-DEP-001** Each pipeline writes only its own path; none triggers or is triggered by another's push. Exceptions that only request a rebuild: the blog pipeline ends with a best-effort `gh workflow run ci-cd.yml --repo learncoreskills/app` (`workflow_dispatch`; token `APP_DISPATCH_TOKEN`, falling back to `DISTRIB_DEPLOY_TOKEN`; failure ignored) so the new post reaches the prerendered sitemap.
- **FR-DEP-002** Pushes to distrib use `peaceiris/actions-gh-pages@v4` with secret `DISTRIB_DEPLOY_TOKEN`. Because several repos push to the same branch and cross-repo concurrency groups do not exist, every push step retries up to 3 attempts total (waits 20 s, then 45 s; first two attempts `continue-on-error`) so a non-fast-forward rejection re-clones and retries.
- **FR-DEP-003** Each workflow has a `quality` job (checkout, `setup-node` from `.nvmrc`, `npm install`, `lint`, `typecheck`, tests; coverage in blog/specs/mathematics) and a `deploy` job that `needs: quality` and runs only on `push` to `main` (app additionally on `workflow_dispatch`). Concurrency group `workflow-ref` with `cancel-in-progress: true`. PRs run quality only.
- **FR-DEP-004** App CI also checks out the private `specs` repo (token `READ_TOKEN`) beside `app`, solely because `apps/web/src/content/loadSpecs.ts` build-time globs `specs/*/spec.md`/`tasks.md` for the spec-status listing. The mathematics CI checks out `app` (vendored core packages are rebuilt from it with `scripts/refresh-vendor.mjs`) and `specs` (`syllabus` check reads the competency reference).
- **FR-DEP-005** App `schedule` (cron `0 6 * * *`) runs only the coverage job (gate: 95% on `packages/core/*`, 70% on `apps/web`); `quality` and `deploy` do not run on schedule. A schedule does NOT rebuild the site.
- **FR-DEP-006** After the app deploy, `node apps/web/scripts/smokeLive.mjs` runs (`continue-on-error`): checks of the live site (sitemap, raw-HTML word counts of home/legal pages, `ads.txt` line, minimum 12 articles per language, etc.), retrying for up to ~5 minutes while Pages propagates; prints `PASS|FAIL <id>` lines and `ALL PASS`/`FAIL: ids`. It warns, never blocks.
- **FR-DEP-007** SPA fallback: `dist/404.html` is the pristine built shell (prerender writes it, with only the footer added and no canonical/description so unknown URLs do not inherit a canonical); CI copies `index.html` to `404.html` only if the file is missing. A hard refresh on an unprefixed client route therefore loads the SPA, which redirects.
- **FR-DEP-008** The build script of `apps/web` is: `node --experimental-strip-types scripts/checkProductionConfig.ts && tsc --noEmit && vite build && node --experimental-strip-types scripts/prerender.ts`. `checkProductionConfig` fails the build while `siteConfig` still holds owner placeholders (`__REGION__`, `__CONTACT_EMAIL__`, lines annotated `SAMPLE`) or ads are enabled without a publisher id. Docs publishing walks `docs/product`, `docs/architecture` and `docs/architecture/decisions` only.
- **FR-DEP-009** The framework builds and runs with zero subjects present; the user-visible URLs, child-data location (browser-local) and mastery behaviour are unaffected by the split.

## 3. Scenarios and acceptance criteria

**S1 Crawler fetch without JavaScript.** Fetching any URL in `sitemap.xml` returns HTML whose `<head>` has a unique non-empty `<title>` and meta description, a canonical equal to the sitemap `loc`, OG/Twitter tags, and hreflang alternates. Home, legal pages, blog index and blog posts also carry readable body text and the site footer in `<div id="root">`. Acceptance: no two pages share both title and description; none is empty or the site default.

**S2 Language alternates.** Page `/en/x` has `<link rel="alternate" hreflang="fr" href=".../fr/x">` and vice versa; the sitemap lists both language entries with `xhtml:link` for each variant. Acceptance: every public path exists in both languages (except blog posts, S3).

**S3 Blog post in one language.** A post exists only under its own language. With a counterpart (same `slug` and `kind`, other language) hreflang lists the counterpart and `x-default` = English; without one, no hreflang alternates are emitted.

**S4 Social share.** Sharing a page URL shows its own title, description and an image (`/social-default.png` unless a page supplies one).

**S5 Old links.** A bare URL (`/docs`, `/docs/:id`, `/blog`, `/blog/:id`, `/parent`, `/`, and other pre-language paths) redirects (client side) to the same path under the stored language preference (default `en`); an unknown `:lang` redirects to `/en/`; static meta-refresh pages with a canonical to the `/en` equivalent exist for bare directory-style paths so crawlers following old links get the right target.

**S6 Shell with no subjects.** With `/subjects/index.json` missing or empty the shell renders and shows no subjects; with the subject bundle missing, incompatible, mismatched or slower than 10 s, only that subject shows "unavailable".

**S7 Publishing.** Pushing a new subject build, blog post or docs change updates only its path; the framework is not rebuilt. Blog/docs changes reach `sitemap.xml` and prerendered post/doc pages only on the next app build (triggered by the blog dispatch or any app push/manual dispatch).

**S8 Footer.** See section 8.

## 4. Language routing (FR-SEO)

- **FR-SEO-001** Every page is under `/:lang/...`, `lang` in `{en, fr}`. Route tree: `/:lang/*` -> `LanguageRoutes`; if `lang` is not `en`/`fr` -> `Navigate to="/en/"`. Bare `/`, `/docs`, `/docs/:id`, `/blog`, `/blog/:id`, `/parent` redirect to `/<preferred lang>...`, where the preference is read synchronously from `localStorage` via `getLanguagePreference` (default `en`). Any other unmatched path renders the not-found page. Old `subjects/...` URLs are not served (404; see the URL domain).
- **FR-SEO-002** Changing language (flag control, `LanguageFlagControl`) navigates to the equivalent URL in the other language via `pathWithLanguage(pathname, lang, code)`; the stored preference updates with it.
- **FR-SEO-003** The client keeps head tags in step after client-side navigation (`useRouteMetadata`): on each pathname change after the first render it fetches the prerendered static page for that path (cached per path), parses it, and copies `<title>`, `meta[name=description]` and `link[rel=canonical]` into `document.head`. A missing page or one without a title leaves the head untouched. The first render is skipped (a hard load already has the prerendered head).

## 5. Route enumeration (FR-SEO-1xx)

`src/seo/routes.ts` `allRoutes()` builds `RouteDescriptor { path (no language prefix), lang, kind, sourceId, redirectTo? }` from existing content, never a hand-kept list. `kind` is one of `home | subject | subjectGrade | syllabusEntry | activity | docsIndex | doc | blogIndex | blogPost | parent | legal | legacyRedirect`. `syllabusEntry`/`activity` descriptors add `subjectId`, `itemLabel` (English display text), `grade`, optional `skillId`; `subjectGrade` adds `subjectId`, `grade`, `tab` (`syllabus|activity`), optional `topic`.

- **FR-SEO-101** Every canonical route has both an `en` and an `fr` descriptor, except `blogPost` (one route, under the post's own language). No two routes share `(lang, path)`. Languages: `en`, `fr`. Grade tiers: `K, G1..G6`.
- **FR-SEO-102** Routes emitted: `/` (home); `/parent`; legal pages (`LEGAL_PAGE_IDS`: privacy, about, contact, terms); one `/<subjectId>` per subject (tracked subjects from the curriculum plus reference-only skills-framework domains; a tracked subject wins over a same-id reference domain so each id yields one pair); `/docs` and `/docs/<entryId>` per documentation entry; `/blog` and `/blog/<postId>`.
- **FR-SEO-103** Subject grade pages: for each subject and each tier that has syllabus bullets, a Syllabus page and an Activity page, at `subjectSectionPath(subjectId, tier, topic?, tab)`. Mathematics (when topics are known) emits the grade overview (syllabus) plus a Syllabus and an Activity page per topic present at that grade; other subjects one Syllabus and one Activity page per grade.
- **FR-SEO-104** Syllabus entry pages: one crawlable file per syllabus row: `<subjectSkillPath(subject, tier, topic?, slug)>` ending in `.html`. Mathematics with the detailed syllabus (057) emits one per skill (`syllabusSkillsForTier`, slug `skillUrlSlug(skill)`, `skillId` set); otherwise one per bullet using a unique slug (`uniqueSlugFor`), merged skill groups (`mathSkillGroupForBullet`) emitting one page under the group's slug, and bullets that belong to no topic having no page.
- **FR-SEO-105** Activity pages (Mathematics only): one `<subjectActivityPath("mathematics", tier, topic, skillSlug, activityUrlSlug(exercise.key))>` `.html` page per (grade, topic, skill) an exercise backs, deduped per exercise key and placement. With the detailed syllabus, placements are the skills that list the exercise as built (`skillsBackedBy`); otherwise derived from each competency's `frameworkSkillId` (`mathematics.<tier>.<index>`) or `targetGrade`. A competency with no resolvable topic yields no page. The exercise list, skill reference ids and syllabus come from the **deployed** mathematics subject, fetched at prerender time (`ensureMathExercisesLoadedForPrerender`); a failed fetch yields zero activity routes and does not fail the build.
- **FR-SEO-106** Legacy redirect routes (kind `legacyRedirect`, `redirectTo` required, always `lang: en`): for every distinct canonical `path` except `/`, `.html` paths, and kinds `subjectGrade`, `syllabusEntry`, `activity`, `blogPost`: a bare path redirecting to `/en<path>`. Plus legacy diary posts: every English `news` post dated before `2026-10-08` yields `/blog/<slug>`, `/en/blog/<slug>` and `/fr/blog/<slug>` redirecting to `/en/blog/<postId>` (so the French URL no longer carries duplicate English text). The old flat `subjects/...` shapes get no redirect (their `subjects` segment must 404).
- **FR-SEO-107** Reserved ids: a subject id equal to `docs, blog, parent, privacy, about, contact, terms` fails the build (`assertNoReservedSubjectIds`), since these top-level segments outrank `/:lang/:subjectId` in react-router scoring.

## 6. Prerender (FR-SEO-2xx)

Entry `apps/web/scripts/prerender.ts` runs after `vite build`. Because `src/content/*` uses Vite-only `import.meta.glob`, it first bundles `prerenderEntry.ts` with Vite's SSR build (into `node_modules/.cache/lcs-prerender-*`, inside the package so react and friends resolve; removed afterwards), imports the bundle and calls `runPrerender(distDir)`. The same `__BUILD_DATE__` define as the app build is applied. Steps of `runPrerender`:

1. Read `dist/index.html` (the shell; error if absent).
2. Load runtime content from the **deployed** site `https://learncoreskills.com`: blog index and post bodies (`ensureBlogPostsLoaded`, `fetchBlogBodiesForPrerender`), narrative docs index and contents (`ensureNarrativeDocsLoadedForPrerender`), mathematics exercises/syllabus (FR-SEO-105). Any failure resolves to empty content for that area instead of failing the build; spec-status documents come from the local `specs` checkout at build time.
3. Optionally (unless `PRERENDER_ALLOW_NO_ARTICLES=1`) `guardArticles`: fetch `/blog/index.json` and count entries with `kind: "article"` per language; zero in a language, or an unreachable index, only logs a CI `::warning::` (never fails the build).
4. `allRoutes()`; reserved-id assertion; split into canonical vs legacy.
5. For every canonical route write `outputPathFor`: `dist/<lang>/<path>/index.html` (home: `dist/<lang>/index.html`), or for `.html` paths exactly `dist/<lang><path>`. Page HTML = the shell with its static `<title>` removed and the route's head block inserted before `</head>`; body = the shell's `<div id="root">` filled with: static home copy (home), `LegalPage` markup (legal), post text + byline (blogPost), blog index listing (blogIndex), nothing else (the SPA renders the rest), always followed by `SiteFooter` (Privacy/About/Contact links), rendered with `renderToStaticMarkup` inside a `MemoryRouter`. The SPA boots over it.
6. `dist/404.html` = pristine shell + footer (FR-DEP-007). `dist/index.html` (bare root) is rewritten as the English home page (head, static home body, footer) plus `<link rel="alternate" hreflang="x-default" href="<canonical of /en>">`; the SPA then redirects to the preferred language. (The root canonical points at `/en`.)
7. For every legacy route write a static redirect page (`redirectHtmlFor(redirectTo)`): `<meta http-equiv="refresh" content="0;url=TARGET">`, `<link rel="canonical" href="https://learncoreskills.com TARGET">`, title "Redirecting...", a visible link. Path `X` is written to `dist/X/index.html`, or to `dist/X` literally when it ends in `.html`.
8. Write `dist/thin-pages.json` (per generated page: `path, lang, readableWords, thin, subject`) and log the thin count and the top 25 subjects by thin pages.
9. Write `dist/sitemap.xml`, `dist/robots.txt`, `dist/llms.txt`.

**Head block** (`headHtmlFor`), in order: `<title>`, `<meta name="description">`, `<meta name="robots" content="noindex">` only when `noindex`, `<link rel="canonical">`, one `<link rel="alternate" hreflang>` per alternate, `og:title/description/url/image/type`, `twitter:card` (`summary_large_image`), `twitter:title/description/image`, then an optional `<script type="application/ld+json">`. All values HTML-escaped (`& < > "`).

**Static assets** (`apps/web/public`, copied to dist root): `favicon.ico`, `favicon-16x16.png`, `favicon-32x32.png`, `apple-touch-icon.png`, `icon-192.png`, `icon-512.png`, `social-default.png`, `manifest.webmanifest` (name "Learn Core Skills", short_name "LearnCoreSkills", icons 192/512, theme `#7c4dff`, background `#ffffff`, display `standalone`), `ads.txt`. `index.html` links the favicons, apple-touch-icon and manifest, loads Google Fonts non-blocking (`media="print"` then `all`), and deliberately carries no analytics or ad loader script (consent-gated at runtime, 058).

**Static home copy** (EN and FR, written as real HTML in `#root` for crawlers that do not run JS): header nav (Mathematics, Parent area, Docs, Blog), `<main><article>` with h1, byline, the meta description, then h2 sections: what the child can practise, subjects (list of links to every subject page, label from `subjectLabelFor`), how it works, why mastery, for parents, what a session looks like, privacy and advertising, who it is for, FAQ (h3 per question: free, account, mastery, what can be practised, who writes content), about this site. It must contain well over 300 readable words.

**`llms.txt`** (llmstxt.org markdown): title, one-paragraph description, main pages (home EN/FR, mathematics, parent), documentation index, blog, sitemap URL.

## 7. Page metadata rules (FR-SEO-3xx)

`pageMetadataFor(route)` in `src/seo/pageMetadata.ts` is a pure function (no I/O, clock or randomness; identical output for identical input). Constants: `SITE_ORIGIN=https://learncoreskills.com`, `SITE_NAME="Learn Core Skills"`, default image `<origin>/social-default.png`, organisation logo `<origin>/icon-512.png`.

- **FR-SEO-301** Canonical = `<origin>/<lang><path>` (path `/` becomes empty). The sitemap uses the same computation.
- **FR-SEO-302** hreflang alternates: for a normal route, the single other-language URL of the same path (the page's own language is not repeated in the head). For `blogPost`: only a true counterpart (`counterpart(post, posts)`) plus `x-default` = the English version; none when there is no counterpart. The bare root additionally carries `x-default` to `/en`.
- **FR-SEO-303** Titles and descriptions per kind (EN/FR strings exist for all; descriptions truncated to <= 160 chars at a word boundary with an ellipsis, `truncateForMeta`):
  - home: title "Learn Core Skills - Mastery-based practice for children" (FR equivalent in site copy); fixed description per language. parent, docsIndex, blogIndex: fixed titles `<Area> - Learn Core Skills` and fixed descriptions per language.
  - legal: `<legal title> - Learn Core Skills`; description = summary of the legal page text.
  - subject: title = subject label; description from syllabus scope: "The {label} syllabus, from {lowest tier} through {highest tier}, covering {n} competencies in total." (single tier variant "... for {tier} ..."; FR equivalent), counted from the same data the page renders; without syllabus data, `"{title} - Learn Core Skills"`.
  - subjectGrade: title `{subject[ · topic]} - {grade label} ({Syllabus|Activities})` (FR "Programme"/"Activites"); description "{subject} syllabus|activities for {grade} on Learn Core Skills."
  - syllabusEntry: title `{item} - {subject} ({grade})`; description "{subject} syllabus skill ({grade}): {item}"; type `article`.
  - activity: title `{item} - {subject} Activity ({grade})`; description 'A mastery-tracked "{item}" practice activity in {subject} ({grade}).'; type `article`.
  - doc: title = entry title; description = summary of the doc (extracted, truncated) prefixed in French by "En anglais : " because docs are English-only (keeps EN/FR metadata distinct); empty summary falls back to `"{title} - Learn Core Skills"`.
  - blogPost: title = post title, description = post summary (no lead-in, posts are single-language) or the title fallback.
  - For `fr` syllabus/activity routes `itemLabel` (English) is translated by matching the English bullet in the parallel French bullet table, else via the exercise label key `exercise.<key>.label`, else left English.
- **FR-SEO-304** Never empty: any empty derived description falls back to `"{title} - Learn Core Skills"` (never the site default verbatim).
- **FR-SEO-305** Open Graph: title/description/url mirror the page; `og:type` `website` (home, parent, legal, indexes, subject, subjectGrade) or `article` (syllabusEntry, activity, doc, blogPost); `og:image` and `twitter:image` are the default social image. Twitter card is always `summary_large_image`.
- **FR-SEO-306** Structured data (JSON-LD, `schema.org`): home -> `Organization {name, url, logo, description, inLanguage}`; syllabusEntry -> `LearningResource {name, about}`; activity -> `LearningResource {name, about, learningResourceType: "Exercise"}`; doc -> `Article {headline}`; blogPost -> `BlogPosting {headline, inLanguage, datePublished}`; all other kinds `null`.
- **FR-SEO-307** `noindex`: any route for which `isIndexable(route)` is false gets `<meta name="robots" content="noindex">`.

## 8. Indexability (hook into 058)

`src/seo/thinPages.ts` classifies each route `ok | thin | internal` (`pageIndexability`):

- `doc`: `internal` when the entry is missing or has category `spec` (specification documents are never indexed); otherwise `thin` below `THIN_PAGE_WORDS` readable words (= `MIN_AD_CONTENT_WORDS`), else `ok`.
- `subject`, `subjectGrade`, `syllabusEntry`, `activity` (generated from syllabus data): readable-word count of the generated text (detailed-syllabus titles/descriptions, plus enrichment markdown for syllabus entries; activity = its label); `thin` below the threshold.
- all other kinds: `ok`.

`isIndexable` = not a legacy redirect and status `ok`. Thin/internal pages are still prerendered (with `noindex`) but are excluded from the sitemap.

## 9. Sitemap and robots (FR-SEO-4xx)

- **FR-SEO-401** `sitemap.xml` (`buildSitemapXml`): `<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">`, one `<url>` per indexable non-redirect route and language, each `<loc>` = canonical URL, optional `<lastmod>`, and one `<xhtml:link rel="alternate" hreflang href>` per variant of that logical page (including itself). Variants are grouped by the `loc` after the language segment. Blog posts use an explicit group from the true counterpart plus `x-default` = English (with no counterpart the entry is still listed, with no `xhtml:link` elements). All text XML-escaped.
- **FR-SEO-402** `lastmod`: the post's `date` for blog posts, otherwise the build date as `YYYY-MM-DD` (from `__BUILD_DATE__`).
- **FR-SEO-403** Excluded: legacy redirects, thin and internal pages. A removed doc/post/subject disappears from the sitemap and from the published pages on the next build.
- **FR-SEO-404** `robots.txt` = `User-agent: *`, `Allow: /` (or one `Disallow:` per supplied path; none supplied in production), blank line, `Sitemap: https://learncoreskills.com/sitemap.xml`.

## 10. Runtime content indexes (FR-CON)

- **FR-CON-001** `ContentIndex = { entries: ContentEntry[], generatedAt }`, `ContentEntry = { id, title, contentUrl, date?, summary?, ...blog metadata }`. Blog entries add `slug, lang, kind ("article"|"news"), grade?, topics[], words, reviewed`; entries from before 058 lacking these default to `slug=id, lang=en, kind=news, topics=[], words=0, reviewed=false`. Docs entries carry no date/summary. The framework validates the payload (`isContentIndex`); a non-OK response, network error or malformed JSON gives state `unavailable` for that area only (states `not-yet-fetched | loading | loaded | unavailable`; zero entries is valid).
- **FR-CON-002** The framework sorts blog posts newest first by `date` itself; the published index has no ordering guarantee. The blog index page splits posts per language into reviewed `article` posts and `news`.
- **FR-CON-003** `/docs/:id` and `/blog/:id` URLs are stable. Doc ids are `<category>-<lowercased filename without .md>` with category `product` or `architecture`; each repo publishes `index.json` plus a copy of each markdown file at the `contentUrl`. Content bodies are fetched on demand when a detail page opens.
- **FR-CON-004** Blog tooling (`blog/scripts/buildIndex.ts`) and docs tooling (`specs/scripts/buildDocsIndex.ts`) generate these indexes at publish time; titles come from the first `# ` heading with a filename fallback.

## 11. Subject module contract (FR-SUB)

Package `@learncoreskills/subject-contract` (`app/packages/core/subject-contract`), semver, currently `0.1.0`. Exports `SubjectManifest`, `SubjectModule`, `SubjectEntry`, `isCompatible`.

- **FR-SUB-001** `SubjectManifest` (published at `/subjects/<folder>/manifest.json`): `{ subjectId, contractVersion, entryUrl, displayName, competencyIds[], builtAt }`. `contractVersion` is read from the installed contract package at subject build time; `builtAt` is an ISO timestamp of the build (diagnostic and footer). For mathematics: `subjectId: "math"`, `entryUrl: "/subjects/mathematics/subject-math.js"`, `displayName: "Mathematics"`, `competencyIds` = all competency ids. Published folder `mathematics`; the loader maps subject id `math` to folder `mathematics` through `SUBJECT_PUBLISH_FOLDER`.
- **FR-SUB-002** `SubjectEntry = () => SubjectModule | Promise<SubjectModule>` is the bundle's default export. `SubjectModule = { subjectId, competencies: Competency[], plugins: Plugin[], register(): void | Promise<void> }`. `subjectId` must equal the manifest's. `register()` runs once per successful load, must be idempotent (retries happen), settle quickly and do no network calls (all assets are co-located in the bundle). The mathematics module extends it with `exercises`, `mathematicsAreas`, `getMathematicsAreaForCompetency`, `skillsReference`, `skillReferenceIds`, `skillsTitles` and optional `syllabus` (older published builds may lack it). Plugins and competencies are validated by the same registry code as before.
- **FR-SUB-003** Compatibility: `isCompatible(subjectVersion, frameworkVersion)` requires plain `MAJOR.MINOR.PATCH` on both sides (anything else, including empty, is incompatible), the same major, and the framework's minor/patch >= the subject's (higher minor wins; equal minor compares patch). The framework's accepted version is the literal `FRAMEWORK_ACCEPTED_SUBJECT_CONTRACT_VERSION` in `subjectLoader.ts`; bump it whenever `apps/web`'s contract dependency changes.
- **FR-SUB-004** Build: Vite library mode, ES format, entry `src/index.ts`, file `subject-math.js`, `emptyOutDir: false`. The contract, competency-model, plugin-engine and mastery-engine packages are bundled inline (no shared module registry exists across the boundary), so the bundle is self-contained. The manifest is written to `dist/manifest.json` by `scripts/build-manifest.ts`. The core packages arrive as vendored tarballs (`vendor/*.tgz`) refreshed from the app checkout by `refresh-vendor.mjs`.
- **FR-SUB-005** `subjects/index.json` is `{ subjects: [{ subjectId, displayName, competencyIds }], generatedAt }`, shared by all subjects. Each subject deploy checks out the current `subjects/index.json` of distrib (sparse), runs `buildSubjectsIndex.ts <current> dist/manifest.json merged-index/index.json`, which replaces only that subject's entry (matched by `subjectId`) and keeps others, then pushes the merged file to `subjects/` with `keep_files: true`.
- **FR-SUB-006** Reference data (mathematics skills reference, syllabus, titles) travels inside the subject bundle; moving data between repos needs no packaging change in distrib.

## 12. Subject loading (FR-SUB-1xx)

- **FR-SUB-101** At shell startup the framework fetches `/subjects/index.json` once, non-blocking (`fetchSubjectsIndex`); the shell is interactive without waiting. The index state is `not-yet-fetched | loading | loaded{index} | unavailable`; it never throws; zero subjects is valid, shell renders with no subject list.
- **FR-SUB-102** `loadSubject(subjectId)`: fetch the manifest (non-OK -> failure); check `isCompatible`; dynamic `import(manifest.entryUrl)`; call the default export; require `module.subjectId === manifest.subjectId`; `await register()`; record module and manifest and set `ready`. The whole sequence races a **10 000 ms** timeout. Any failure sets `unavailable` (module and manifest cleared).
- **FR-SUB-103** States per subject: `loading` (also reported for unknown ids), `ready`, `unavailable`. Concurrent calls share one in-flight promise; `ready` returns the cached module; an `unavailable` subject is retried on the next call (a later navigation recovers it). Subscribers are notified on every state change (`subscribeToSubjectLoader`, used by `useSubjectLoadState`). Accessors `getLoadedSubjectModule` and `getLoadedSubjectManifest` return values only when `ready`.
- **FR-SUB-104** A missing, incompatible, mismatched or slow subject shows a clear "unavailable" state on its own screens; the shell, other subjects and non-math areas (docs, blog, parent, profile) are unaffected.

## 13. Version footer (FR-DEP-020)

- **FR-DEP-020** `BuildInfo` (`components/BuildInfo.tsx`, optional prop `subjectId`) always renders `Build <__BUILD_DATE__>` (`YYYYMMDD`, the app build date injected by Vite `define`). If `subjectId` is given and that subject is `ready`, a second line `module: <displayName> <date>` follows, where `<date>` = `formatBuildDate(manifest.builtAt)` (ISO parsed, formatted `YYYYMMDD`, same as the shell). A missing, empty or unparseable `builtAt` gives `module: <displayName>` with no date. No `subjectId`, or the module not loaded/failed -> only the shell line. Any subject works, not just mathematics (the home and subject practice screens pass `"math"`). The date comes from the module's own manifest, never from the shell or the current date. Only one module line exists per page today.

## 14. Edge cases

- Content added between builds becomes indexable only on the next app build; removed content leaves the sitemap and published pages on the next build.
- A "coming soon" subject still gets a page and sitemap entry if its syllabus text meets the readable-word threshold; otherwise it is `noindex` and unlisted.
- French pages reuse English doc text; metadata stays distinct via the "En anglais : " lead-in. Blog posts are never duplicated across languages.
- Blog index unreachable at prerender time: build succeeds with no blog routes (and a warning); the sitemap lacks posts until the next successful build.
- Mathematics exercise fetch failure at prerender: no activity pages, syllabus pages fall back to reference bullets; build still succeeds.
- A subject id colliding with a reserved top-level segment aborts the build.
- A bare site root `/` is a real indexable English home page (with x-default), not a bare redirect, and the 404 page deliberately has no canonical.
- `.html` page paths are written as literal files, never nested under another `index.html`.
- The vendored core tarballs in `subjects/mathematics/vendor` can lag the app's packages; CI refreshes them from the app checkout.
- A transient push rejection on distrib is retried (FR-DEP-002); an exhausted retry fails that deploy job only.

## 15. Key decisions and rationale

- **Post-build Node prerender with `react-dom/server`, not an SSR/SSG framework**: keeps the existing Vite SPA, adds no runtime dependency; the SPA boots over the static page. Vite's SSR build bundles the entry so `import.meta.glob` works under Node.
- **Routes derived from content modules**: sitemap, redirects and pages cannot drift from the product; one function (`allRoutes`) feeds prerender and sitemap.
- **Language as the first path segment, static redirect pages instead of server rules**: GitHub Pages cannot do redirects; meta-refresh plus canonical serves crawlers, the SPA serves browsers.
- **Minimal string tables, not an i18n library** for UI strings (`src/i18n`).
- **JSON-LD limited to types with real data** (Organization, LearningResource, Article, BlogPosting).
- **Runtime fetch instead of build-time inlining for subjects, blog and docs**: lets each ship alone; failures degrade one area. Prerender fetches the same deployed indexes so SEO output reflects published content.
- **Federated ES bundle with core packages inlined, loaded by `import()` of a URL from the manifest**: no module registry or import map across repos is needed; versioned only by the contract version.
- **One public deploy repo behind a custom domain**: Pages needs a public repo on the Free plan while sources stay private; `keep_files` / `destination_dir` partition ownership per path; blog and docs replace their folder entirely.
- **Smoke checks and article guard warn, never fail**: they depend on other repos' deploys and on human review.
- **Static home copy in `#root` rather than `<noscript>`**: crawlers that skip noscript or JS count real words and links.

## 16. Code map

- App SEO: `app/apps/web/src/seo/{routes,pageMetadata,sitemap,robots,thinPages,prerenderBody,types}.ts`; prerender: `app/apps/web/scripts/{prerender,prerenderEntry,zeroArticleGuard,checkProductionConfig,smokeLive}.{ts,mjs}`; client head sync: `src/hooks/useRouteMetadata.ts`; language routing: `src/App.tsx`, `src/components/nav/LanguageFlagControl.tsx`; content indexes: `src/content/{index,loadBlog,loadNarrativeDocs,contentIndex,prerenderMathExercises,loadMathExercisesForPrerender,loadLegal}.ts`; subject loading: `src/domain/session/{subjectLoader,subjectsIndex,subjectLoadState}.ts`; footer: `src/components/{BuildInfo.tsx,formatBuildDate.ts,SiteFooter.tsx}`; static assets: `app/apps/web/public/`; build config: `app/apps/web/vite.config.ts`, `app/apps/web/package.json`; legacy redirect table generator: `app/scripts/generate-legacy-redirects.mjs`.
- Contract: `app/packages/core/subject-contract/src/{manifest,module,compatibility,index}.ts`.
- Subject: `subjects/mathematics/src/index.ts`, `vite.config.ts`, `scripts/{build-manifest,runBuildManifest,buildSubjectsIndex,refresh-vendor}.*`.
- Pipelines: `app/.github/workflows/ci-cd.yml`, `subjects/mathematics/.github/workflows/*.yml`, `blog/.github/workflows/*.yml`, `specs/.github/workflows/*.yml`; indexes: `blog/scripts/buildIndex.ts`, `specs/scripts/buildDocsIndex.ts`.
- Published tree: `distrib/` (and a local mirror `distrib-local/`).

## 17. Sources

- specs/027-seo-optimization
- specs/029-independent-deployment
- specs/042-module-version-footer
- Deployment-facing parts of specs/010-docs-and-blog and 030-math-skills-reference-migration; URL-shape inputs from 041, 047, 053, 057
- Hooks owned elsewhere: 058-adsense-compliance (indexability thresholds, ads, consent, `ads.txt`)
