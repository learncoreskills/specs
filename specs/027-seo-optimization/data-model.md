# Phase 1 Data Model: SEO Optimization

All entities below are new, build-time-only TypeScript types/values inside `apps/web/src/seo/` (and
`apps/web/src/i18n/` for the translation table). None of them are persisted, sent over a network, or
introduce a new runtime data model for the app itself — they describe the shape of static output
(HTML `<head>` tags, `sitemap.xml`, `robots.txt`) derived from data that already exists
(`curriculum.ts`, `skillsFramework*.ts`, `content/index.ts`'s `documentationEntries`/`blogPosts`).

## `Language`

Reused as-is from `@learncoreskills/preferences` (`"en" | "fr"`) — not redefined. Both this feature
and the existing localStorage preference share the same two-value type so a URL's `:lang` segment
and the stored preference stay interchangeable (research.md Decision 3).

## `RouteDescriptor`

One crawlable URL, before metadata is computed for it.

| Field | Type | Notes |
|---|---|---|
| `path` | `string` | Absolute site path, without language prefix, e.g. `/subjects/mathematics`, `/`, `/docs/017-baseline-mastery-tracking`. |
| `lang` | `Language` | Which language variant this descriptor is for. |
| `kind` | `"home" \| "subject" \| "docsIndex" \| "doc" \| "blogIndex" \| "blogPost" \| "parent"` | Drives which `pageMetadata.ts` derivation function runs. |
| `sourceId` | `string \| null` | The subject id / doc id / blog post id this route is derived from (`null` for home/docsIndex/blogIndex/parent, which aren't tied to one content item). |

**Validation rules**:
- Every `RouteDescriptor` MUST have a corresponding entry for both `"en"` and `"fr"` — `routes.ts`
  always produces descriptors in language-pairs, never a single-language one-off (FR-010, FR-014).
- `path` MUST NOT itself contain a language prefix — the prefix is added when a descriptor is turned
  into a concrete URL (`/${lang}${path}`), keeping `RouteDescriptor` language-agnostic about its own
  content while still being emitted once per language.
- `sourceId`, when non-null, MUST correspond to an id present in the same build's content arrays
  (`allSubjects`/`skillsFrameworkDomains`/`documentationEntries`/`blogPosts`) — `routes.ts` derives
  `RouteDescriptor[]` *from* those arrays, so this holds by construction, not by separate validation.

## `PageMetadata`

The full per-URL SEO payload baked into one prerendered page's `<head>` (spec's "Page Metadata" key
entity).

| Field | Type | Notes |
|---|---|---|
| `title` | `string` | Non-empty (FR-016). Distinct per URL (FR-005). |
| `description` | `string` | Non-empty (FR-016). Distinct per URL (FR-005). Target ~155-160 chars. |
| `canonicalUrl` | `string` | Absolute URL (`https://learncoreskills.com/...`) including the language segment (FR-006). |
| `hreflangAlternates` | `{ lang: Language; url: string }[]` | One entry per *other* supported language's equivalent URL (FR-011) — for a 2-language site this is always exactly one entry, but the shape supports more languages later without a reshape. |
| `openGraph` | `{ title: string; description: string; url: string; image: string; type: "website" \| "article" }` | FR-007. `image` is an absolute URL to a static asset (falls back to a site-wide default social image when the page has no dedicated image, e.g. subject pages). |
| `twitter` | `{ card: "summary_large_image"; title: string; description: string; image: string }` | FR-007, mirrors `openGraph`. |
| `structuredData` | `Record<string, unknown> \| null` | JSON-LD object (`Organization` or `Article`/`BlogPosting`) when applicable per research.md Decision 5, else `null` — never an empty/placeholder object. |

**Validation rules** (enforced by `pageMetadata.test.ts`, not runtime assertions):
- `title` and `description` MUST be non-empty for every `RouteDescriptor` produced by `routes.ts`
  (FR-016) — the fallback in research.md Decision 6 guarantees this even for sparse content.
- No two `RouteDescriptor`s in the same build MAY produce identical `(title, description)` pairs
  (SC-002) — checked by a dedicated cross-page uniqueness test iterating the full route list.
- `hreflangAlternates` MUST list every *other* supported language (not the page's own language).

## `SitemapEntry`

One `<url>` element in `sitemap.xml` (spec's "Sitemap Entry" key entity).

| Field | Type | Notes |
|---|---|---|
| `loc` | `string` | Absolute canonical URL, same value as that page's `PageMetadata.canonicalUrl`. |
| `lang` | `Language` | Used to emit `<xhtml:link rel="alternate" hreflang="...">` children alongside `<loc>`, keeping the sitemap itself hreflang-aware, not just each page's HTML. |
| `lastmod` | `string \| null` | `YYYY-MM-DD`. Known for blog posts (from the filename date) and derivable as "build date" for everything else (reusing the existing `__BUILD_DATE__` Vite define); `null` is acceptable per the sitemap spec (optional field) but the generator prefers the build date over omitting it. |

**Validation rules**:
- Exactly one `SitemapEntry` per `RouteDescriptor` produced by `routes.ts` (SC-001: 100% of public
  pages × both languages appear in the sitemap) — generated by mapping the same route list, not a
  separately maintained list.
- Bare/legacy redirect routes (research.md Decision 3) are NOT included as their own `SitemapEntry`
  — only the canonical `/:lang/...` URL is listed, so the sitemap never advertises a
  redirect-only/non-canonical URL (FR-015's "exclude... duplicate-content routes").

## `RobotsPolicy`

The single generated `robots.txt`'s content — not really an "entity" with multiple instances, but
modeled as a value so the generator is a pure function (`buildRobotsTxt(sitemapUrl: string): string`)
and unit-testable.

| Field | Type | Notes |
|---|---|---|
| `sitemapUrl` | `string` | Absolute URL to `sitemap.xml` (FR-001). |
| `disallowedPaths` | `string[]` | Empty today (no non-public routes exist per FR-015's "if any such routes exist" — the app has none), kept as a parameter (not hardcoded `Allow: /`-only) so a future transient/session-only route has a place to be excluded without changing the generator's shape. |

## `TranslationTable` (i18n)

The minimal chrome-text string table backing `useTranslation()` (research.md Decision 4).

| Field | Type | Notes |
|---|---|---|
| (module-level) `strings` | `Record<Language, Record<StringKey, string>>` | `StringKey` is a string-literal union generated/maintained by hand as chrome strings are added — TypeScript's structural typing means a missing key for one language is a compile error, not a runtime gap. |

**Validation rules**:
- Every `StringKey` MUST have both an `"en"` and `"fr"` entry — enforced at compile time by typing
  `strings` as `Record<Language, Record<StringKey, string>>` (a missing key fails `tsc`).
- `StringKey` covers chrome/UI text only (nav labels, headings, generic microcopy) — it MUST NOT be
  used as a substitute for `PageMetadata` content derivation (subject/doc/post text stays sourced
  from `curriculum.ts`/`content/index.ts`, per research.md Decision 4's scope boundary).

## Relationships

```text
allSubjects / skillsFrameworkDomains ─┐
documentationEntries / blogPosts ─────┼─► routes.ts ──► RouteDescriptor[] ──┬─► pageMetadata.ts ──► PageMetadata (per route)
                                       │                                    │        │
                                       │                                    │        └─► prerender.ts writes dist/<lang>/<path>/index.html
                                       │                                    │
                                       │                                    ├─► sitemap.ts ──► SitemapEntry[] ──► dist/sitemap.xml
                                       │                                    │
                                       │                                    └─► (bare-URL routes derived from the same list, minus lang prefix)
                                       │
                                       └─(unchanged; still drives the live SPA's own rendering)

robots.ts ──► RobotsPolicy ──► dist/robots.txt   (sitemapUrl points at the sitemap.xml above)

i18n/strings.ts ──► TranslationTable ──► useTranslation() ──► chrome text in components (independent
                                                                of PageMetadata/RouteDescriptor)
```

No state transitions apply — every entity here is a pure, build-time-computed value with no
lifecycle beyond "recomputed on each build."
