# Contract: Page Metadata Derivation

Module: `apps/web/src/seo/pageMetadata.ts` (types in `apps/web/src/seo/types.ts`)

## Purpose

Pure functions mapping one `RouteDescriptor` (data-model.md) to one `PageMetadata` value, with no
I/O — the seam between "what content exists" and "what a prerendered page's `<head>` says."
Consumed by `apps/web/scripts/prerender.ts` (writes HTML) and by `apps/web/src/seo/sitemap.ts`
(reads `canonicalUrl`/`hreflangAlternates` indirectly via the same route list).

## Interface

```ts
// apps/web/src/seo/types.ts
export interface PageMetadata {
  title: string;
  description: string;
  canonicalUrl: string;
  hreflangAlternates: { lang: Language; url: string }[];
  openGraph: {
    title: string;
    description: string;
    url: string;
    image: string;
    type: "website" | "article";
  };
  twitter: {
    card: "summary_large_image";
    title: string;
    description: string;
    image: string;
  };
  structuredData: Record<string, unknown> | null;
}

// apps/web/src/seo/pageMetadata.ts
export function pageMetadataFor(route: RouteDescriptor): PageMetadata;
```

## Behavioral contract

1. **Never empty** (FR-016): `title` and `description` MUST be non-empty strings for every
   `RouteDescriptor` `routes.ts` can produce, including a doc/post with no usable first paragraph
   (research.md Decision 6 fallback: `"<title> — Learn Core Skills"`).
2. **Distinct per page** (FR-005, SC-002): for the full set of routes in one build, no two
   `RouteDescriptor`s may produce the same `(title, description)` pair. This is a whole-build
   invariant, tested by iterating `routes.ts`'s full output, not a per-call contract `pageMetadataFor`
   can enforce alone — the test lives at the integration level (see quickstart.md).
3. **Canonical URL always includes the language segment** (FR-006, FR-011): `canonicalUrl` is
   `https://learncoreskills.com/${route.lang}${route.path === "/" ? "" : route.path}`, always
   absolute, never protocol-relative or path-only.
4. **`hreflangAlternates` lists every *other* language, never the page's own** (FR-011): for the
   current 2-language set, `hreflangAlternates.length === 1` always holds for every route; a test
   asserts this exact invariant so a future 3rd language is a deliberate, visible change (the test
   would need updating, not silently pass).
5. **`openGraph`/`twitter` mirror `title`/`description`** (FR-007) except `openGraph.type` is
   `"article"` for `doc`/`blogPost` kinds and `"website"` for every other kind; `image` falls back to
   a fixed site-wide social image (e.g. `/social-default.png`, added alongside the icon set) when
   the page kind has no dedicated image.
6. **`structuredData` is `null` unless the page kind is `home` (`Organization`) or `doc`/`blogPost`
   (`Article`/`BlogPosting`)** (FR-008, research.md Decision 5) — never a placeholder/empty object
   for kinds with no established schema.
7. **Purity**: `pageMetadataFor` MUST NOT read `Date.now()`, `Math.random()`, environment variables,
   or perform I/O — all inputs come from the `RouteDescriptor` and the already-imported content
   arrays it was built from, so repeated calls with the same route produce byte-identical output
   (constitution Principle VI).

## Test expectations (`pageMetadata.test.ts`)

- One test per page `kind` asserting the shape above holds for a representative route.
- One test asserting the FR-016 fallback fires for a synthetic near-empty doc/post fixture.
- One whole-route-list test asserting the SC-002 distinctness invariant across every route
  `routes.ts` currently produces (guards against a future content addition silently colliding).
