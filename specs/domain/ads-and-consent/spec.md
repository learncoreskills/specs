# No advertisements; analytics

**Status**: implemented
**Merged from**: 058-adsense-compliance, 061-home-marketing-ad, 099 US1, US3
**Code**: `app/apps/web/src/analytics/`, `apps/community-api/src/count.ts`, `apps/web/public/_headers`, `src/config/siteConfig.ts`, `src/components/parent/ParentArea.tsx`, `src/content/legal/{en,fr}`, `src/content/loadBlog.ts`, `src/seo/{thinPages,readableWords}.ts`, `scripts/{prerender,checkProductionConfig,zeroArticleGuard,smokeLive}`, blog `scripts/buildIndex.ts`.
**Related domains**: `homepage-and-content`, `seo-and-deployment`, `i18n`, `parent-area-and-reports`.

## 1. No advertisements

The site shows no advertisement, loads no advertising script or consent message, publishes no `ads.txt`, and has no
paid feature (constitution VIII). Every public text in en and fr says so. A "support the project" link to
`siteConfig.donationUrl` appears in the parent area only, and only when that address is set.

## 2. Analytics

No cookie, no persistent identifier, no consent message; never an alias, birth year or answer.

- **Visits**: Cloudflare Web Analytics (`siteConfig.analyticsToken`; empty = never loads) on adult-facing routes only:
  home while no child is selected, parent area (not the backup page), docs, blog and legal pages. In-app navigation is
  not reported; leaving a measured route for a child's screen does a full page load.
- **Game counts**: `POST /api/count` with exactly `{event: game_start|game_end|error, subject, activity}`, stored in
  Workers Analytics Engine (`lcs_counts`). Unknown fields are refused.
- Cookies and stored values left by the former Google tags are removed on the next visit.
- **Headers**: content policy (report-only for one release), `frame-ancestors 'self'`, `nosniff`, `Referrer-Policy`.

## 3. Site configuration (`config/siteConfig.ts`)

`publisherName`, `region`, `contactEmail`, `donationUrl`, `analyticsToken`. `scripts/checkProductionConfig.ts` fails a
production build while `region` or `contactEmail` hold placeholders.

## 4. Content and trust pages

- **Legal pages** (`content/legal/{en,fr}`): Privacy, About, Contact, per language, prerendered with full text, listed in the sitemap. Privacy states: data stored, progress on-device unless an account is used, every third party (analytics, fonts, hosting), cookies/identifiers, that there is no advertising, children's data and Quebec (Law 25), retention, deletion requests. About: who runs the site, purpose, educational approach, how articles are written and reviewed. Contact: a working contact method.
- **Articles**: blog index entries carry `lang` (en|fr), `kind` (`article` | `news`), `grade` band, `topics`, `slug` (shared by true counterparts), `words`, and `reviewed` + `reviewedBy` + `reviewedOn`. Rules (blog `buildIndex.ts`, fail the build): articles need lang, grade, title, summary, reviewed; >= 800 words (warning 300-799, error < 300); unique ids (`<date>-<slug>.<lang>`); counterparts must differ in language; no placeholder markers (TODO, lorem). Unreviewed articles are excluded from lists and sitemap.
- **Target**: >= 12 original, owner-reviewed, grade-aware parent/teacher articles per language, 800+ readable words, natively written (not literally translated), linking to in-app activities, accurate against the competency reference. AI-assisted drafts must be reviewed, fact-checked and edited by the owner; mass-produced unreviewed text is unacceptable. Topics drawn from number sense, add/subtract, place value, mental maths, times tables, fractions, time, money, measurement, geometry/position, word problems, decimals, data, patterns, plus mastery-at-home and cross-country grade naming.
- **Language integrity**: a route under `/<lang>/` serves only that language; a missing translation is announced with an offer of the existing version, never duplicated under the other address; hreflang links only true counterparts.
- **Project news**: dev-diary posts are labelled project news, never counted toward the article target.
- **Text without scripts**: legal pages and every published article are prerendered with body text; a zero-article build fails (`zeroArticleGuard.ts`; `PRERENDER_ALLOW_NO_ARTICLES=1` only for offline local builds).
- **Thin pages**: generated pages (subject, grade, syllabus entry, activity) under 300 readable words (`seo/thinPages.ts`, `THIN_PAGE_WORDS`) are `noindex` and excluded from the sitemap until enriched with genuinely per-page content (meaning, worked examples, common mistakes, activity links; no repeated boilerplate). The build reports thin totals per subject and writes `dist/thin-pages.json`. Internal spec documents are not indexed. Enrichment is phased (mathematics first; most reference-only subjects remain thin); shipping is not blocked on it.

## 5. Crawlability and checks

`robots.txt` allows all content; the sitemap lists all articles and legal pages per language and excludes thin pages,
internal specs, redirects and 404s. Live smoke (`node app/apps/web/scripts/smokeLive.mjs`): C1 index files, C2
sitemap, articles and legal pages, C3 text without scripts, C4 no ad code, C5 robots, C6 counterparts, C7 footer
links. Expect `ALL PASS`.
