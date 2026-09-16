# Contract: Sitemap & Robots Generation

Modules: `apps/web/src/seo/sitemap.ts`, `apps/web/src/seo/robots.ts`

## Purpose

Turn the full `RouteDescriptor[]` (from `apps/web/src/seo/routes.ts`) into the two static files
crawlers fetch first: `sitemap.xml` and `robots.txt`. Invoked by `apps/web/scripts/prerender.ts`
after every per-page HTML file is written.

## Interface

```ts
// apps/web/src/seo/sitemap.ts
export interface SitemapEntry {
  loc: string;
  lang: Language;
  lastmod: string | null;
}

export function sitemapEntriesFrom(routes: RouteDescriptor[]): SitemapEntry[];
export function buildSitemapXml(entries: SitemapEntry[]): string;

// apps/web/src/seo/robots.ts
export function buildRobotsTxt(sitemapUrl: string, disallowedPaths?: string[]): string;
```

## Behavioral contract — sitemap

1. **Completeness** (FR-002, SC-001): `sitemapEntriesFrom(routes)` returns exactly one entry per
   `RouteDescriptor` passed in — home, every subject (tracked + reference), docs index, every doc,
   blog index, every blog post, parent area — × both languages. It MUST NOT special-case or drop any
   `kind`.
2. **No duplicate-content/bare URLs listed** (FR-015): bare/legacy redirect paths (research.md
   Decision 3) are represented as their own `RouteDescriptor`s with a distinct `kind` (or excluded
   from `routes.ts`'s sitemap-facing list entirely) so `sitemapEntriesFrom` never emits a `<loc>` for
   a redirect-only URL — only true canonical `/:lang/...` URLs appear.
3. **Absolute URLs only** (spec Acceptance Scenario 2): every `loc` is a fully-qualified
   `https://learncoreskills.com/...` URL, matching that route's `PageMetadata.canonicalUrl` exactly
   (same string, not independently recomputed — avoids the two ever drifting apart).
4. **hreflang cross-links inside the sitemap itself**: `buildSitemapXml` emits, for each `<url>`,
   an `<xhtml:link rel="alternate" hreflang="{lang}" href="{url}"/>` per language variant (including
   itself, per the sitemap-hreflang convention), using the `xhtml` namespace declared on `<urlset>`.
5. **Regenerated wholesale every build** (FR-003): no incremental/merge logic — the function is
   pure and always recomputes the full file from the current route list; there is no persisted
   "previous sitemap" state to reconcile.

## Behavioral contract — robots.txt

1. **Always permits public content, always points at the sitemap** (FR-001): `buildRobotsTxt`
   always emits `User-agent: *` / `Allow: /` (or explicit `Disallow:` lines only for
   `disallowedPaths`, empty by default per data-model.md) and a `Sitemap: {sitemapUrl}` line.
2. **`sitemapUrl` is absolute** — same value passed to/from `sitemap.ts`'s output location
   (`https://learncoreskills.com/sitemap.xml`), not a relative path.

## Test expectations (`sitemap.test.ts`, `robots.test.ts`)

- `sitemapEntriesFrom`: given a fixture `RouteDescriptor[]` covering every `kind`, asserts 1:1
  output length and correct `lang`/`loc` per entry.
- `buildSitemapXml`: snapshot/structural assertions that every entry appears, hreflang links are
  present and correct, and the XML is well-formed (parseable).
- `buildRobotsTxt`: asserts the `Sitemap:` line and default-allow behavior, plus a case with a
  non-empty `disallowedPaths` to exercise that branch even though it's unused today.
- Integration-level test (see quickstart.md) asserting `sitemapEntriesFrom(routes.ts's real output)`
  length equals `routes.ts`'s real output length exactly (closes the loop on SC-001 against real
  content, not just a fixture).
