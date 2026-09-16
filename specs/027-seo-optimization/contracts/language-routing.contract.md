# Contract: URL-Based Language Routing

Modules: `apps/web/src/App.tsx` (route tree), `apps/web/src/components/nav/useLanguagePreference.ts`
(modified), `apps/web/src/i18n/useTranslation.ts` (new)

## Purpose

Make language part of the URL (`/en/...`, `/fr/...`) as the authoritative signal for both the
client SPA and the prerendered static output, while keeping every pre-existing bare URL working
(FR-010 through FR-013, FR-012's SC-005).

## Interface / route shape

```text
/:lang(en|fr)/                          → HomePage
/:lang(en|fr)/subjects/:subjectId       → SubjectPracticePage
/:lang(en|fr)/docs                      → DocsIndex
/:lang(en|fr)/docs/:id                  → DocPage
/:lang(en|fr)/blog                      → BlogIndex
/:lang(en|fr)/blog/:id                  → BlogPostPage
/:lang(en|fr)/parent                    → ParentArea

# Legacy bare paths (no :lang segment) — every one of the above, minus the prefix — each
# resolves to a working page in the default language (FR-012):
/                                       → redirect to /en/
/subjects/:subjectId                    → redirect to /en/subjects/:subjectId
/docs                                   → redirect to /en/docs
/docs/:id                               → redirect to /en/docs/:id
/blog                                   → redirect to /en/blog
/blog/:id                               → redirect to /en/blog/:id
/parent                                 → redirect to /en/parent
```

In the live (JS-executing) SPA, the bare-path routes render a `react-router` `<Navigate replace
to={`/en${path}`} />`. In prerendered static output, the same bare paths get their own
`dist/<path>/index.html` containing a `<meta http-equiv="refresh" content="0;url=/en<path>">` plus
`rel="canonical"` pointing at the `en` URL (research.md Decision 3) — both mechanisms exist because
a crawler fetching the static file never executes the `<Navigate>` component.

## Behavioral contract

1. **URL is authoritative for rendered language** (FR-010, FR-013): `useTranslation()` and any
   component needing the current language read it from the `:lang` route param (via
   `useParams<{ lang: Language }>()`), not from `localStorage`, as the single source of truth for
   what to render. `localStorage` (`@learncoreskills/preferences`) is still written on every
   language switch, but only as a *default-remembering* convenience for the next time a user lands
   on a bare/unprefixed URL (research.md Decision 4) — it must never override an explicit `:lang` in
   the current URL.
2. **Switching language navigates, not just sets state** (FR-013): the language switcher (currently
   `LanguageFlagControl.tsx` calling `setLanguage`) is modified to call `navigate()` to the
   equivalent path with the new `:lang` segment substituted, in addition to (not instead of) updating
   the stored preference.
3. **Every existing route gets both language variants** (FR-010): the route table above is
   structural — there is no route present for one language and absent for the other.
4. **hreflang round-trips with the route table**: for any concrete URL produced by this route table,
   `apps/web/src/seo/routes.ts` MUST be able to compute the same URL for the other language by
   substituting only the `:lang` segment — i.e. the path *after* the language segment is identical
   across languages for the same logical page. This is what makes `PageMetadata.hreflangAlternates`
   (page-metadata.contract.md) a pure string substitution rather than a separate lookup.
5. **No 404 for a same-shaped path in a different language** (spec Edge Case: "language with no
   dedicated content variant"): `/fr/subjects/mathematics` MUST render (in English-sourced content
   where no French translation exists yet, per research.md Decision 4), never 404, even though
   French chrome text is available via `useTranslation()`.
6. **Redirect pages are excluded from the sitemap** (FR-015) — see sitemap-robots.contract.md §2;
   they exist purely for FR-012/SC-005 continuity, not as indexable content.

## Test expectations

- `App.test.tsx` (existing file, extended): asserts `/en/subjects/mathematics` and
  `/fr/subjects/mathematics` both render `SubjectPracticePage`, and that a bare
  `/subjects/mathematics` redirects (via `<Navigate>`) to `/en/subjects/mathematics`.
- `useTranslation.test.ts`: asserts the hook returns the correct string per `:lang` value and that
  every `StringKey` used by a modified component resolves for both languages (compile-time guard
  per data-model.md, plus a runtime smoke test).
- `routes.test.ts`: asserts the "path after `:lang` is identical across languages" invariant (used
  by `pageMetadataFor`'s `hreflangAlternates`).
