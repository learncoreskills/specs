# Ads, Consent and Publisher Compliance

**Status**: implemented (code and tests shipped; owner-gated launch steps listed in section 10 remain open)
**Merged from**: 058-adsense-compliance (home eligibility amended by 061-home-marketing-ad)
**Code**: `app/apps/web/src/ads/` (`adPolicy.ts`, `AdSlot.tsx`, `adScript.ts`, `consent.ts`, `analytics.ts`, `HouseBanner.tsx`, `readableWords.ts`), `src/config/siteConfig.ts`, `src/components/SiteFooter.tsx`, `src/content/legal/{en,fr}`, `src/content/loadBlog.ts`, `src/seo/thinPages.ts`, `scripts/{prerender,checkProductionConfig,zeroArticleGuard,smokeLive}`, blog `scripts/buildIndex.ts`.
**Related domains**: `homepage-and-content` (articles, project news, intro text), `seo-and-deployment` (sitemap, prerender, deploy), `i18n`, `parent-area-and-reports`.

## 1. Purpose

AdSense rejected the site for "ads on screens without publisher content". The product is directed at children, so it
may carry only contextual, non-personalised, child-tagged ads, with consent tooling in Europe and an owner kill-switch
(relevant to Quebec's limits on advertising to under-13s). This domain defines where ads may appear, how children and
consent are handled, the publisher content and trust pages that justify ads, and the checks that prove the live site
is ready for (re)submission.

## 2. Scenarios

| # | Scenario | Acceptance |
|---|---|---|
| S1 | Reviewer opens any article, doc or activity live | Content loads; the sitemap lists every published article. A build or publish that cannot read article content fails loudly. |
| S2 | Reviewer or parent looks for who runs the site | Footer on every page (incl. 404) links to Privacy, About, Contact in the current language; full text present without scripts. |
| S3 | Parent reads an article | Article has title, date, author line, summary, grade band, activity links; one labelled ad below the content when it has >= 300 readable words. |
| S4 | Child plays an activity | Never an ad, no ad script, no ad container; a dismissible house banner may appear instead. |
| S5 | Visitor navigates from an eligible page to an ineligible one | No ad follows (no auto/anchor/overlay formats). |
| S6 | Visitor in EEA/UK/CH (and Canada/Quebec) first visits | Certified consent message precedes any non-essential identifier; choice can be reopened from the footer. |
| S7 | Owner sets `adsEnabled=false` | No ad script, container, placeholder or consent loader anywhere. |
| S8 | Publisher prepares resubmission | Runs the live smoke checks and the checklist (section 9). |

## 3. Ad placement rules

- **Policy** (`ads/adPolicy.ts`, `AD_POLICY`): route kind -> `article | list | none`. Eligible: `article` (reviewed parent articles; mode `article`), `home` (since 061, mode `list`, only when no child is selected and the marketing text clears the threshold), and `syllabusList` (a subject's and a grade's syllabus pages, with intro text). Everything else is `none`: activities, parent area, docs, legal, project news, deep syllabus screens (`syllabusDeep`: topic lists, topic-level syllabus, activity lists), 404, redirect, loading. The map is a full `Record` over route kinds, so a new route kind fails to compile until classified; a drift test guards this.
- **Threshold**: `MIN_AD_CONTENT_WORDS = 300` readable words (prose only: markup, code and link targets excluded; `readableWords.ts`, the same function the blog index builder uses). Loading, error and under-threshold states never show an ad. An article edited below the threshold loses its ad automatically.
- **Slot** (`AdSlot.tsx`): exactly one per page, after the content, labelled "Advertisement"/"Publicité" (`adCard.label`), visually separated from content and navigation, never above the fold. Collapses with no gap if the script is blocked or fails.
- **Script loading** (`adScript.ts`): `adsbygoogle.js` is injected only when an eligible slot mounts, never when `adsEnabled` is false, and is NOT in `index.html`. Auto ads, anchor, vignette and overlay formats must be off in the AdSense account (the script stays loaded for the SPA session once injected).
- **Child tag**: every `<ins>` carries `data-tag-for-age-treatment="1"` (Google's current mechanism; TFCD/TFUA are deprecated, and an undocumented attribute once left ads untagged). Asserted by unit test. Ads are always tagged regardless of page.
- **House banner** (`HouseBanner.tsx`): small, dismissible (per session), never blocks play, links to About and `donationUrl`; hidden when `donationUrl` is empty. Shown on activities and child screens where ads are absent.

## 4. Consent and analytics

- **CMP**: Google's certified message (AdSense Privacy & messaging, Funding Choices) loaded by `consent.ts::loadConsentManager` from the app shell on every route, never when ads are off. Consent-mode defaults are set before any Google tag: ad storage, ad user data and personalisation denied everywhere (contextual only); analytics storage denied in `CONSENT_REGIONS` (EEA, UK, CH, Canada/CA-QC) until the visitor agrees, granted elsewhere.
- The footer "Privacy choices" link (visible while the consent manager is active) calls `reopenConsent()` (`googlefc.showRevocationMessage`).
- **Analytics**: GTM (`gtmId`; empty = never loads) respects the consent defaults and is disclosed on the Privacy page.
- **Kill-switch**: `siteConfig.adsEnabled` is the single switch for all ads and the consent loader; the owner uses it if ads must be off (for example Quebec, under-13 advertising limits).

## 5. Site configuration (`config/siteConfig.ts`)

`adsEnabled`, `publisherName` ("learnCoreSkills"), `region` ("Europe / France"), `contactEmail` (public contact address), `donationUrl` (empty -> banner hidden), `adClient` (`ca-pub-2503112416832365`), `adSlot`, `gtmId`. `scripts/checkProductionConfig.ts` fails a production build while `region` or `contactEmail` hold the `__REGION__` / `__CONTACT_EMAIL__` placeholders (it cannot detect sample values, so the owner must set real ones). The account email is never published without confirmation.

## 6. Publisher content and trust pages

- **Legal pages** (`content/legal/{en,fr}`): Privacy, About, Contact, per language, prerendered with full text, never ad-eligible, listed in the sitemap. Privacy states: data stored, progress on-device unless an account is used, every third party (ads, analytics, fonts, hosting), cookies/identifiers and how to refuse them, non-personalised child-tagged ads, children's data and Quebec (Law 25), retention, deletion requests. About: who runs the site, purpose, educational approach, how articles are written and reviewed. Contact: a working contact method.
- **Articles**: blog index entries carry `lang` (en|fr), `kind` (`article` | `news`), `grade` band, `topics`, `slug` (shared by true counterparts), `words`, and `reviewed` + `reviewedBy` + `reviewedOn`. Rules (blog `buildIndex.ts`, fail the build): articles need lang, grade, title, summary, reviewed; >= 800 words (warning 300-799, error < 300); unique ids (`<date>-<slug>.<lang>`); counterparts must differ in language; no placeholder markers (TODO, lorem). Unreviewed articles are excluded from lists, sitemap and ads.
- **Target**: >= 12 original, owner-reviewed, grade-aware parent/teacher articles per language, 800+ readable words, natively written (not literally translated), linking to in-app activities, accurate against the competency reference. AI-assisted drafts must be reviewed, fact-checked and edited by the owner; mass-produced unreviewed text is unacceptable. Topics drawn from number sense, add/subtract, place value, mental maths, times tables, fractions, time, money, measurement, geometry/position, word problems, decimals, data, patterns, plus mastery-at-home and cross-country grade naming.
- **Language integrity**: a route under `/<lang>/` serves only that language; a missing translation is announced with an offer of the existing version, never duplicated under the other address; hreflang links only true counterparts.
- **Project news**: dev-diary posts are labelled project news, never ad-eligible, never counted toward the article target.
- **Text without scripts**: legal pages and every published article are prerendered with body text; a zero-article build fails (`zeroArticleGuard.ts`; `PRERENDER_ALLOW_NO_ARTICLES=1` only for offline local builds).
- **Thin pages**: generated pages (subject, grade, syllabus entry, activity) under 300 readable words (`seo/thinPages.ts`, `THIN_PAGE_WORDS`) are `noindex` and excluded from the sitemap until enriched with genuinely per-page content (meaning, worked examples, common mistakes, activity links; no repeated boilerplate). The build reports thin totals per subject and writes `dist/thin-pages.json`. Internal spec documents are not indexed. Enrichment is phased (mathematics first; most reference-only subjects remain thin); shipping is not blocked on it.

## 7. Edge cases

Article mostly code/tables/links counts only prose; ad service down or blocked -> article fully usable, no gap; consent declined -> no empty placeholder; donation URL unset -> banner hidden rather than a dead link; content service down at build -> build fails instead of publishing a zero-article sitemap; 404 and redirect pages never eligible or in the sitemap; every string ships in en and fr together.

## 8. Crawlability and release

`public/ads.txt` = `google.com, pub-2503112416832365, DIRECT, f08c47fec0942fa0` (no stray copies); `robots.txt` allows all content and the ad crawler (Mediapartners-Google); sitemap lists all articles and legal pages per language and excludes thin pages, internal specs, redirects and 404s. Blog, docs and subject content must be published to the served distribution so runtime fetches succeed; every publish is followed by the live reachability check. Resubmit only from a rebuilt, redeployed site (a stale build was the reason the previous review saw empty pages).

## 9. Validation

- Automated: `scripts/validate.ps1 -Repo app|blog|mathematics` (word counter, ad-slot matrix, age attribute, route-classification drift guard, sitemap thin exclusion, per-language blog routes, index validation).
- Build inspection: `../app/scripts/build.ps1`; expect >= 12 articles per language, thin totals, no `adsbygoogle` in `dist/en/index.html`, an activity page or `dist/404.html`, and `dist/thin-pages.json` present.
- Live smoke: `node app/apps/web/scripts/smokeLive.mjs https://learncoreskills.com`; checks C1 index files reachable, C2 sitemap/articles/legal pages, C3 text without scripts (>= 300 words), C4 no ad code on ineligible pages, C5 ads.txt and robots, C6 counterparts, C7 footer links. Expect `ALL PASS`.
- Resubmission checklist (live; record pass/fail and date): 1 articles load and sitemap lists them; 2 no ad script/container on activity, parent, docs, 404, legal (direct load and after navigation); 3 eligible page shows exactly one labelled ad, a short page none; 4 child-treatment signal on ad requests; 5 EEA/UK/CH consent message before identifiers; 6 footer links on every page type in both languages and contact answered; 7 >= 12 reviewed articles per language, no cross-language duplicates; 8 text present with scripts disabled; 9 ads.txt, robots, sitemap, thin count; 10 no site-wide ad script in deployed output; 11 AdSense account (owner): Auto ads and overlays off, child-directed setting recorded, consent message published, ownership verified; 12 Search Console sitemap resubmitted, then request the AdSense review.

## 10. Open owner-gated items (tracked in feature 077-remaining-tasks)

Owner review of the draft articles (`reviewed: true` for >= 12 pairs, T045); live redeploy and `smokeLive` run plus manual checklist items 3-6 and 11-12 (T070, T027, T028, T029); choose `donationUrl`; confirm real `region`/`contactEmail`; decide Quebec handling via `adsEnabled`. At the last live run (2026-10-07, pre-deploy) C1-C4, C6 and C7 failed because the old build was still deployed.
