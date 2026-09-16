# Quickstart: Validating SEO Optimization

This is a validation guide for a human (or the automated test suite) to confirm the feature works
end-to-end once implemented — not implementation code. See `contracts/*.md` for exact interfaces
and `data-model.md` for the entities referenced below.

## Prerequisites

- Repo layout as today: `app`, `specs`, `blog` checked out as sibling directories (already required
  by the existing `content/loadSpecs.ts`/`loadBlog.ts` glob imports — unchanged by this feature).
- Node version per `app/.nvmrc`, dependencies installed (`npm install` at the `app` repo root).

## 1. Automated checks (run during implementation, per constitution's no-GUI-driving rule)

```bash
cd app
npm run lint
npm run typecheck
npm run test --workspace apps/web        # includes seo/, i18n/, routing tests
npm run coverage --workspace apps/web
npm run build --workspace apps/web       # runs `vite build` then the new prerender step
```

Or simply the existing gate script: `app/scripts/validate.sh` (via the `validate-before-commit`
skill) — no separate invocation needed for this feature's tests since they're co-located Vitest
files picked up by the existing `npm run test`/`coverage` scripts.

## 2. Inspect prerendered output (build artifacts, no server needed)

After `npm run build --workspace apps/web`, `apps/web/dist/` should contain (per data-model.md /
the plan's Project Structure):

```text
dist/
├── en/                     # every route's English variant, one folder per path
│   ├── index.html
│   ├── subjects/mathematics/index.html
│   ├── subjects/<each other domain>/index.html
│   ├── docs/index.html
│   ├── docs/<each doc id>/index.html
│   ├── blog/index.html
│   ├── blog/<each post id>/index.html
│   └── parent/index.html
├── fr/                     # same shape, French variant
│   └── ...
├── subjects/mathematics/index.html   # bare legacy path — meta-refresh redirect to /en/...
├── docs/index.html                    # (and so on for every bare legacy path)
├── sitemap.xml
├── robots.txt
├── index.html                         # unchanged SPA shell (built by vite build)
└── 404.html                           # SPA-fallback copy, unchanged mechanism
```

**Check (User Story 1 / SC-002)**: open two different `dist/en/.../index.html` files (e.g. two
different subjects, or two blog posts) in a text editor — confirm `<title>` and the meta description
differ between them and are specific to that page's own content, not generic site copy.

**Check (FR-006/FR-011)**: in one page's HTML, confirm a `<link rel="canonical" href="https://learncoreskills.com/en/...">`
tag and a `<link rel="alternate" hreflang="fr" href="https://learncoreskills.com/fr/...">` tag are
both present, and that following the `fr` URL to its own generated file shows the mirrored
`hreflang="en"` link back.

**Check (FR-012/SC-005)**: open a bare legacy path's generated file (e.g.
`dist/subjects/mathematics/index.html`) — confirm it contains a meta-refresh/redirect to the `en`
URL and a canonical tag pointing at that same `en` URL.

## 3. Inspect `sitemap.xml` / `robots.txt` (SC-001, FR-001, FR-002)

```bash
cat apps/web/dist/robots.txt        # expect: Allow rules + `Sitemap: https://learncoreskills.com/sitemap.xml`
cat apps/web/dist/sitemap.xml       # expect: one <url> per RouteDescriptor, both languages, absolute URLs
```

Count check: number of `<loc>` entries should equal (1 home + subject count + 1 docs index + doc
count + 1 blog index + blog post count + 1 parent) × 2 languages — cross-reference against
`routes.test.ts`'s assertion of the same count against real content.

## 4. Social-preview spot check (User Story 3, SC-003) — manual, post-deploy

Not automatable in CI (requires a live deployed URL and a third-party unfurler). Once deployed to
`learncoreskills.com`, paste one URL of each page kind (home, one subject, one doc, one blog post,
parent) into a link-unfurling tool (e.g. the debuggers Facebook/Twitter/LinkedIn provide, or any
generic Open Graph preview tool) and confirm each shows that page's own title/description/image —
this is the user's own manual verification step per the constitution's no-GUI-driving-in-automation
rule; it is not an implementation task.

## 5. Icon/manifest spot check (User Story 4, SC-006) — manual, post-deploy

Load the deployed site in a browser; confirm the tab icon is the new dedicated icon, not the emoji.
Request `https://learncoreskills.com/manifest.webmanifest` and each icon URL directly and confirm
each returns a real image (not a 404) — can be scripted with `curl -I` for a build-time smoke check,
but the "does it look right in a real browser/phone home screen" part is manual per the same rule
as step 4.

## Expected outcome

All of SC-001 through SC-006 verifiable via steps 2-3 (automatable, checked by `routes.test.ts` /
`pageMetadata.test.ts` / `sitemap.test.ts` plus a manual spot-check) and steps 4-5 (manual,
post-deploy, user's own responsibility per constitution).
