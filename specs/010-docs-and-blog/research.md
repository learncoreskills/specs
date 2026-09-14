# Phase 0 Research: Documentation & Blog

## Decision 1: Content bundling via Vite's `import.meta.glob`, not a separate copy script

**Decision**: Use Vite's native `import.meta.glob(pattern, { query: "?raw", import: "default", eager: true })`
to read markdown directly from the sibling `specs` and `blog` repos at build time — no custom
build/copy script, no committed content snapshot inside `apps/web`.

**Rationale**: This is the resolved clarification (build-time bundling). `import.meta.glob` is a
first-class Vite feature that supports glob patterns outside the project root (Rollup's static
analysis walks the filesystem directly at build time — this is separate from the dev server's
`fs.allow` HTTP restriction, which only needs configuring for `npm run dev`, see Decision 4). It
also gives free HMR in dev: editing a sibling spec while `npm run dev` is running hot-reloads the
docs page. Adding a new spec/blog post later requires zero code changes — the glob picks it up
automatically on the next build.

**Alternatives considered**: A `prebuild` Node script that copies matched files into
`apps/web/src/content/generated/` (rejected — an extra moving part and a second, redundant copy
step for no benefit `import.meta.glob` doesn't already provide). Fetching content at runtime from
GitHub's raw-content API (rejected per the resolved clarification — breaks offline use and adds a
network dependency to a part of the app that should work without one).

## Decision 2: "Shipped vs Planned" is derived from `tasks.md` completion, not the spec's own `**Status**` line

**Decision**: A spec's documentation badge is computed mechanically from its `tasks.md`:
- **Planned** — no `tasks.md` file exists for that spec.
- **Shipped** — `tasks.md` exists and contains zero literal `- [ ]` (unchecked) task lines.
- **In Progress** — `tasks.md` exists and contains at least one `- [ ]` unchecked task line.

The spec's own `**Status**: Draft/...` line is NOT used for this.

**Rationale**: Audited every spec in this repo while planning this feature: all 9 existing specs'
`**Status**` lines still read "Draft" — including `001`–`006` and `009`, which are fully
implemented, tested, and deployed. The Status line is simply never updated after planning, so it's
stale/unreliable as a data source. `tasks.md` completion, by contrast, is mechanically accurate
today for every spec (verified: `001`–`006` and `009` all show fully-checked `tasks.md` files;
`007`/`008` have no `tasks.md` at all) and self-corrects automatically as features are actually
implemented, with no separate bookkeeping step for this feature to maintain.

**Alternatives considered**: Parsing the `**Status**` line text (rejected — proven unreliable by
the audit above; would mislabel 7 of 9 existing specs as "Draft"/unshipped). Cross-referencing
`specs/README.md`'s "V1 scope" prose (rejected — that's free-form prose describing only the V1
slice, not a general mechanism, and would need manual updates for every future non-V1 feature
like this one). Retroactively fixing all 9 specs' `**Status**` lines as part of this feature
(rejected — out of scope; this feature is "add a documentation UI," not "fix a stale-metadata
convention across 9 other specs." Flagged in Assumptions as a known, pre-existing gap worth its
own future cleanup, not blocking this feature).

## Decision 3: `spec.md` only per feature — not `plan.md`/`research.md`/`tasks.md`/`contracts/`

**Decision**: The documentation area's per-spec "document" is each feature's `spec.md` only. The
other Spec Kit artifacts (`plan.md`, `research.md`, `data-model.md`, `tasks.md`, `contracts/`,
`quickstart.md`) are not surfaced in the parent/teacher-facing documentation area.

**Rationale**: FR-010 says "every specification under `specs/`" — `spec.md` is written in
business/user-facing language (per the Spec Kit template's own "written for non-technical
stakeholders" quality bar) and is what this feature's target audience (parents/teachers, per the
spec's own framing) actually wants to read. The other artifacts are developer-facing
implementation detail (TypeScript signatures, task checklists, research rationale) that would
undercut the "professional, calm" reading experience FR-007 asks for, not support it.

**Alternatives considered**: Surfacing all artifacts per spec (rejected — wrong audience level,
and `contracts/*.api.md` files contain raw TypeScript that has no place in a parent-facing page).
Letting the user browse to any artifact via a secondary "advanced" toggle (rejected as scope creep
for v1 — not requested, and the spec's own Assumptions rule out new authoring/browsing tooling
beyond a straightforward index).

## Decision 4: Routing via `react-router-dom`, not the existing ad hoc `Screen` state

**Decision**: Add `react-router-dom` and use real URL routes (`/`, `/docs`, `/docs/:id`, `/blog`,
`/blog/:id`) rather than extending `App.tsx`'s existing internal `Screen` union state to cover
documentation/blog "screens" too.

**Rationale**: Documentation and blog content benefits specifically from shareable, bookmarkable,
deep-linkable URLs (a parent linking a specific spec page to another parent, or a blog post to
social media) — a capability the existing in-memory `Screen` state can't provide (refreshing the
page or sharing the URL always lands back on `{ name: "home" }`). Browser back/forward should also
work naturally when browsing documentation, which only a real router gives for free. The existing
practice-app route (`/`) keeps its current internal `Screen` state completely unchanged — routing
is additive, not a rewrite of `009`'s existing mechanism.

**Alternatives considered**: Extending the existing `Screen` union with `docs-index`/`doc`/
`blog-index`/`post` variants (rejected — no new dependency, but permanently loses shareable URLs
for content whose whole purpose is to be read and referenced, which is a real functional
regression relative to what a "documentation area" should provide, not just a style preference).

## Decision 5: `server.fs.allow` addition needed in *both* `vite.config.ts` and `vitest.config.ts`

**Decision**: Add `../../../specs` and `../../../blog` to `server.fs.allow` in `vite.config.ts`
**and** in `apps/web/vitest.config.ts` separately.

**Rationale**: Vite's dev server restricts which files it will serve over HTTP outside the
project root (a security feature) — without this, reading a sibling-repo file via
`import.meta.glob` gets denied with `Error: Denied ID .../blog/....md?raw`. This restriction is
dev-server-only: `vite build` (production) resolves `import.meta.glob` via Rollup's static
filesystem walk at build time, which isn't subject to `fs.allow` at all. **Confirmed during
implementation**: `apps/web` has a *separate* `vitest.config.ts` (not just a `test` block inside
`vite.config.ts`), and Vitest uses its own dev-server-like module graph — so it does not
automatically inherit `vite.config.ts`'s `server.fs.allow` and needs the identical setting
duplicated into `vitest.config.ts`. Adding it only to `vite.config.ts` (this decision's original,
pre-implementation text) left `npm test`/`npm run coverage` failing with the same denial error
that `npm run dev` would have hit. Both files need it; production builds still need neither.

**Alternatives considered**: None seriously — this is a required, minimal config addition with no
real alternative once Decision 1 (glob sibling repos) and Decision 4 (support local dev) are both
true.

## Decision 6: CI needs the `specs` and `blog` repos checked out as build-time inputs

**Decision**: `.github/workflows/ci-cd.yml`'s `quality` and `deploy` jobs add `actions/checkout`
steps for `learncoreskills/specs` and `learncoreskills/blog`, checked out into sibling paths
(`../specs`, `../blog` relative to the `app` checkout) before any `npm run build`/`npm test`
step that touches `apps/web`.

**Rationale**: This feature's build now reads those repos' content directly (Decision 1) — CI
must reproduce the same sibling-repo layout local development already has. This is a genuinely
new build-time dependency this feature introduces (documented in spec.md's Assumptions).

**Alternatives considered**: Vendoring/mirroring content into the `app` repo via a separate sync
job (rejected — reintroduces the "second, staleness-prone copy" problem Decision 1 was written to
avoid, just moved to a different repo). Using git submodules for `specs`/`blog` inside `app`
(rejected — submodules are a persistent, unpleasant-to-work-with addition to every contributor's
local clone for something CI only needs transiently at build time).
