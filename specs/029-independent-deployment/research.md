# Phase 0 Research: Independent Deployment of Framework, Subjects, Blog, and Docs

Input: Technical Context "NEEDS CLARIFICATION" items from [plan.md](./plan.md) and the spec's own
deferred implementation decisions (spec.md Assumptions: "hosting technology, repo layout, or build
tool ... are implementation decisions for the planning phase"). All open items below were resolved
with the user during planning (see decisions marked "User decision") or by inspecting the existing
codebase (`app/apps/web`, `app/packages/*`, `app/.github/workflows/ci-cd.yml`).

## Decision 1: Runtime subject loading mechanism

**Decision**: Each subject builds to a standalone JS bundle (Vite library mode) plus a small
`manifest.json` (subject id, subject-contract version, entry bundle URL, competency list, display
metadata). The framework fetches a subjects index at runtime and, only when a visitor navigates
into a given subject, loads that subject's manifest and dynamically `import()`s its bundle over
HTTPS (native ES dynamic import, same-origin since all units are served from
`learncoreskills.com`).

**Rationale**: This is the most direct implementation of the spec's own Clarification (Session
2026-09-16): "the framework shell loads first and renders immediately; each subject's
bundle/content is then fetched by the browser at runtime ... with a visible brief loading state
and a visible 'unavailable' state on failure." Native dynamic `import()` needs no additional
runtime library, keeps the framework's own bundle free of subject code (FR-001), and gives a
natural place to hang the loading/error/incompatible states required by FR-002a and FR-009: the
fetch promise's pending/resolved/rejected states map directly to those three UI states. A manifest
separate from the bundle lets the framework check contract-version compatibility (FR-008/FR-009)
*before* attempting to execute untrusted/mismatched subject code.

**Alternatives considered**:
- *Web Components + manifest*: stronger runtime isolation (shadow DOM), but adds a web-components
  interop layer on top of the existing all-React component tree (practice session UI, mastery
  display, parent area) for no requirement the spec actually asks for — FR-010 requires *zero*
  visible/behavioral change, and a components-interop rewrite risks exactly that. Rejected as
  disproportionate to the actual need.
- *iframe-based subject isolation*: maximum deploy/runtime isolation, but the spec's own Acceptance
  Scenarios (User Story 2, #3) require the mathematics experience — practice session, mastery
  tracking, syllabus reference, parent-area advancement report — to be "identical to today's
  single-build site." An iframe boundary would need cross-frame plumbing for shared profile/mastery
  state and would visibly change navigation/styling behavior. Rejected: too heavy a UX/state cost
  for the isolation it buys, which this product doesn't need (subjects are first-party code from
  the same maintainer, not third-party/untrusted at the security level iframes exist to contain).
- *(User decision, confirmed 2026-09-16)*: federated JS bundle + manifest, as above.

## Decision 2: The subject contract (FR-008)

**Decision**: A new package, `@learncoreskills/subject-contract`, defines the versioned runtime
boundary between framework and subject: (a) what a subject's entry module must export (a
registration function returning its `Plugin[]` per the existing `@learncoreskills/plugin-engine`
`Plugin` interface, its `Competency[]` per `@learncoreskills/competency-model`, and subject display
metadata), and (b) the manifest schema (`subjectId`, `contractVersion`, `entryUrl`, `competencyIds`
summary for pre-fetch listing). The framework depends on this package; each subject repo
(`subject-math` today) also depends on it, so both sides compile against the same types without
the framework needing to import any subject's own code.

**Rationale**: FR-008 requires the contract to be "stable and versioned, so the framework can
detect whether a deployed subject is compatible with it." A separate, independently-versioned
package is the natural TypeScript-monorepo expression of "stable and versioned boundary" — bumping
its major version is the explicit signal an incompatible change occurred, and the framework's
runtime compatibility check (FR-009, Edge Cases: "built against an older version of the framework
contract") is simply "does this subject's declared `contractVersion` satisfy what the deployed
framework's loader accepts." This directly reuses the existing `Plugin` contract
(`packages/core/plugin-engine/src/types.ts`) rather than inventing a second, parallel
exercise-level contract — subjects register plugins into the same plugin-engine abstraction that
already exists and is validated by `createRegistry`/`validatePluginRegistry`.

**Alternatives considered**:
- *No separate package — version the manifest schema only (a bare integer/semver field with no
  shared types)*: simpler, but leaves the actual TypeScript shape of "what a subject must export"
  undocumented and unenforced at compile time for whoever builds a future second subject. Rejected:
  weaker guarantee for the same FR-008 requirement, at marginal savings.
- *Extend `@learncoreskills/plugin-engine` itself to also define the subject-level contract*:
  keeps one fewer package, but conflates two different-grained contracts (exercise-plugin-to-engine
  vs. subject-to-framework) in one package, and would force every subject to depend on
  plugin-engine's exercise internals just to get the subject-level manifest types. Rejected in
  favor of a small dedicated package with a clear single responsibility.

## Decision 3: Where mathematics subject source code lives

**Decision**: *(User decision, confirmed 2026-09-16)* Move the 22 exercise packages and
mathematics-specific subject-entry code out of `app/packages/exercises/*` into a new sibling repo,
`learncoreskills/subject-math`, mirroring the existing `specs`/`app`/`blog` sibling-repo pattern.
`subject-math` depends on `@learncoreskills/subject-contract`, `@learncoreskills/competency-model`,
`@learncoreskills/plugin-engine`, and `@learncoreskills/mastery-engine` as published/versioned
dependencies (not path-relative monorepo workspace packages, since it's no longer in the same
npm workspace) and has its own CI workflow that builds and publishes its bundle+manifest to
`learncoreskills/distrib` independently of `app`'s own workflow.

**Rationale**: Repo-level separation gives the strongest, least error-prone form of "deploying a
new subject MUST NOT require rebuilding or redeploying the framework" (FR-004): there is no shared
CI workflow, no shared `npm install`/workspace graph, and no path-trigger logic that could
accidentally couple the two builds. It's also the pattern this project already trusts for
independent-repo publishing (`specs` → `app` → `blog`), so the mental model and CI conventions
(secrets, checkout, deploy-token scoping) carry over directly instead of needing to be invented for
a same-repo alternative.

**Alternatives considered**:
- *Stay inside `app` repo as a separate npm workspace + path-triggered CI job*: less repo sprawl,
  but a single repo still mixes framework and subject source in one place (harder to reason about
  "does this PR touch the framework" at a glance), and GitHub Actions path-filter triggers
  (`paths:`) are a known source of subtle bugs (a shared file touched by both changes, a workflow
  edit that silently changes what triggers what) that a full repo boundary avoids entirely.
  Rejected per explicit user preference for the stronger boundary.

## Decision 4: Subject-fetch loading/timeout/incompatibility UI states

**Decision**: The subject loader exposes three states consumed by `SubjectPracticePage` (today's
existing route, `App.tsx:53`): `loading` (fetch in flight — shown immediately, no delay, per
FR-002a), `unavailable` (fetch failed, HTTP error, manifest parse failure, or `contractVersion`
incompatible with what the framework's loader accepts — FR-009), and `ready` (bundle loaded,
subject's session/plugin data available). A client-side fetch timeout of 10 seconds converts an
unresolved fetch into the `unavailable` state (satisfying the Edge Case: "MUST eventually see an
unavailable state rather than waiting indefinitely").

**Rationale**: 10 seconds is well beyond a normal same-origin static-asset fetch (the manifest and
bundle are small, cached-friendly static files on the same domain, not a cold external API) so it
never fires in the healthy path, while still giving a hard upper bound on "how long can a visitor
be shown the loading state" per the Edge Case's requirement that the wait not be indefinite. The
three-state model maps directly onto FR-002a (loading), FR-009 (unavailable, including the
incompatible-contract-version sub-case), and the "ready" acceptance criteria across User Story 2's
scenarios (practice UI shown after a brief loading state).

**Alternatives considered**:
- *No explicit timeout, rely on browser's own default fetch behavior*: simpler, but browsers do not
  guarantee a bounded hang time for a stalled connection, which directly conflicts with the Edge
  Case's explicit requirement ("MUST eventually see an unavailable state"). Rejected as
  non-compliant with the spec.
- *A much shorter timeout (e.g. 2s)*: tighter bound, but risks false "unavailable" reports on a
  slow connection for what both SC-001a and the Acceptance Scenarios describe as merely a "brief
  loading state," which is a worse visitor experience than the spec asks for. Rejected as
  overly aggressive relative to the actual failure mode being guarded against (a genuine stall, not
  ordinary latency).

## Decision 5: CI/deploy topology for independent publishing

**Decision**: `learncoreskills/distrib` remains the single GitHub Pages deploy target behind
`learncoreskills.com` (User decision, confirmed 2026-09-16: "same distrib repo, separate paths"),
but is now written by four independent CI workflows, one per repo/unit:
- `app`'s workflow builds and publishes the framework shell to `distrib`'s existing root paths
  (`/`, `/en/`, `/fr/`, etc. — unchanged, preserving FR-012), and **no longer checks out
  `specs`/`blog`** for build-time content inlining (that coupling is removed by Decision 6 below).
- `subject-math`'s new workflow builds and publishes its manifest+bundle to `distrib/subjects/
  math/`.
- `blog`'s new workflow publishes its content + a generated index to `distrib/blog/`.
- `specs`' (docs source) new workflow publishes docs content + a generated index to
  `distrib/docs/`.

Each workflow pushes to `distrib` independently (its own `peaceiris/actions-gh-pages` step, its
own deploy-scoped token, mirroring the existing `DISTRIB_DEPLOY_TOKEN` pattern), so a push to any
one source repo triggers only that repo's own workflow — there is no shared "build everything"
job left to accidentally couple them.

**Rationale**: This is the direct expression of FR-004/FR-005/FR-006/FR-007 ("MUST NOT require
rebuilding or redeploying the framework or any other subject/the blog") at the CI level, and is
verifiable exactly as SC-002 requires ("a deploy log/trail showing subject-only deploys with no
corresponding framework deploy") — with four separate workflows, that's simply "check which
workflow ran," no log-parsing heuristics needed. Keeping one `distrib` repo/domain (rather than
per-unit domains) satisfies FR-012 (URL stability) essentially for free, since every existing path
can keep its current URL, just written by a different workflow than before.

**Alternatives considered**:
- *Separate repos per unit, each with its own GitHub Pages deployment*: (considered and declined by
  the user in favor of the chosen option) would give even stronger infra isolation, but multiplies
  custom-domain/DNS configuration (subdomains or path-routing at a CDN layer) and breaks the
  "one visible site" URL structure the spec explicitly requires to stay unchanged (FR-012) without
  extra routing infrastructure this feature has no need to introduce. Rejected per user preference
  and because it solves a problem (cross-domain isolation) this product doesn't have.

## Decision 6: Blog and docs content — from build-time inlining to runtime fetch

**Decision**: `loadBlog.ts` and `loadNarrativeDocs.ts` (`apps/web/src/content/`) currently use
`import.meta.glob` to inline `../../../specs` and `../../../blog` markdown content at build time
(`vite.config.ts`'s `server.fs.allow` comment documents this explicitly). This feature replaces
that with a runtime fetch: `blog`'s and `specs`' own new publish workflows (Decision 5) generate a
small JSON index (id, date, title, summary — everything `parseBlogFilename`/`extractTitle`/
`extractSummary` compute today) alongside the raw markdown files at `distrib/blog/` and
`distrib/docs/`; the framework fetches that index (and, per post/page, the markdown body) at
runtime the same way it fetches a subject manifest, reusing the loading/unavailable state pattern
from Decision 4 for "blog/docs momentarily unavailable" (per the spec's Edge Case on rollout
ordering).

**Rationale**: This is the only way to satisfy FR-006/FR-007 (publishing a blog post or docs
update must not require a framework rebuild) given that today's mechanism is literally build-time
file inlining into the framework's own bundle — the coupling FR-006/FR-007 exist to remove. Moving
the *parsing* (extractTitle/extractSummary/parseBlogFilename — pure functions, already unit-tested)
into each content repo's own publish step, rather than duplicating it as a second runtime-only
implementation, keeps one implementation of "how to derive a title/summary from a markdown file,"
just relocated from framework build-time to content-repo publish-time.

**Alternatives considered**:
- *Keep content parsing in the framework, but have it fetch raw markdown files directly at runtime
  and parse them client-side*: avoids adding a publish-time index-generation step, but means
  shipping every post/page's full markdown to the browser just to render a listing's title/summary/
  date, and repeats today's coupling in a different form — the framework's parsing logic would
  still need to understand the blog/docs filename and frontmatter conventions. Rejected: a
  generated index is a small, natural artifact for a content repo's own publish step to own, and
  avoids over-fetching for list views.

## Summary of resolved NEEDS CLARIFICATION items

All Technical Context fields in plan.md are resolved — no remaining `NEEDS CLARIFICATION` markers.
