---

description: "Task list template for feature implementation"
---

# Tasks: Independent Deployment of Framework, Subjects, Blog, and Docs

**Input**: Design documents from `/specs/029-independent-deployment/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, quickstart.md (all present)

**Tests**: Not explicitly requested as TDD in the spec, but the spec's own Success Criteria
(SC-004) require 100% of existing automated coverage to keep passing with no weakened assertions,
and quickstart.md defines specific new integration-test scenarios this feature must add. Test
tasks are therefore included per user story, sourced directly from quickstart.md's scenarios.

**Repos touched**: `app` (framework, this feature strips subjects out of it), `subject-math` (NEW
sibling repo), `blog` (existing, gains a publish workflow), `specs`/docs source (existing, gains a
publish workflow). Per CLAUDE.md/constitution, `specs` changes for *this feature's own spec/plan/
tasks* are already done (this file); the `specs`-repo tasks below are about the **docs publishing
pipeline**, a product feature, not the meta-workflow.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing
of each story, per spec.md priorities (US1/US2 both P1, US3/US4 both P2).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3, US4)
- Exact file paths are given relative to each repo's own root (`app/`, `subject-math/`, `blog/`,
  `specs/`)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffolding needed before any framework/subject/content work can begin.

- [ ] T001 Create the new sibling repo `learncoreskills/subject-math` locally at
  `../subject-math/` with `package.json`, `tsconfig.json` (matching `app/tsconfig.base.json`
  target), `.nvmrc` pinned to the same Node version as `app/.nvmrc` (`24`), and `vitest.config.ts`
  at the repo root, mirroring the existing `specs`/`app`/`blog` sibling-repo scaffolding
  conventions.
- [ ] T002 [P] Create `app/packages/core/subject-contract/` package scaffold: `package.json`
  (name `@learncoreskills/subject-contract`), `tsconfig.json`, `src/index.ts` (empty export
  barrel), `vitest.config.ts`, matching the existing structure of
  `app/packages/core/plugin-engine/`.
- [ ] T003 [P] Add `@learncoreskills/subject-contract` as an npm workspace member in
  `app/package.json` (`workspaces` array) alongside the other `packages/core/*` entries.
- [ ] T004 [P] In `subject-math/package.json`, declare `@learncoreskills/subject-contract`,
  `@learncoreskills/competency-model`, `@learncoreskills/plugin-engine`, and
  `@learncoreskills/mastery-engine` as published/versioned dependencies (not workspace-relative
  paths), per research.md Decision 3.
- [ ] T005 [P] Configure linting/formatting in `subject-math/` (ESLint/Prettier config copied from
  `app/`'s root config) so `subject-math` has its own independent `npm run lint`.

**Checkpoint**: Both new package/repo skeletons exist and install cleanly; no functional code yet.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The subject contract package and the framework's runtime-loader plumbing that every
user story depends on. No user story's acceptance scenarios can pass until this phase is done.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

- [ ] T006 [US-shared] Define `SubjectManifest` interface in
  `app/packages/core/subject-contract/src/manifest.ts` exactly per contracts/subject-contract.md
  §1: `subjectId: string`, `contractVersion: string`, `entryUrl: string`, `displayName: string`,
  `competencyIds: string[]`, `builtAt: string`.
- [ ] T007 [US-shared] Define `SubjectModule` and `SubjectEntry` types in
  `app/packages/core/subject-contract/src/module.ts` exactly per contracts/subject-contract.md §2:
  `SubjectModule` has `subjectId: string`, `competencies: Competency[]` (from
  `@learncoreskills/competency-model`), `plugins: Plugin[]` (from
  `@learncoreskills/plugin-engine`), and `register(): void | Promise<void>`; `SubjectEntry = () =>
  SubjectModule | Promise<SubjectModule>`.
- [ ] T008 [US-shared] Implement `isCompatible(subjectContractVersion: string, frameworkAcceptsRange:
  string): boolean` in `app/packages/core/subject-contract/src/compatibility.ts` per
  contracts/subject-contract.md §3 and §4 versioning policy (same major required; framework's
  minor/patch must be `>=` subject's within that major; an unparseable `subjectContractVersion`
  MUST return `false`).
- [ ] T009 [P] [US-shared] Unit tests for `isCompatible` in
  `app/packages/core/subject-contract/tests/compatibility.test.ts` covering: same major/compatible
  minor, subject-newer-minor-than-framework (incompatible), different major (incompatible),
  unparseable semver string (incompatible), and exact-version match.
- [ ] T010 [US-shared] Export `SubjectManifest`, `SubjectModule`, `SubjectEntry`, and `isCompatible`
  from `app/packages/core/subject-contract/src/index.ts` as the package's public API (research.md
  Decision 2: this barrel is the semver-versioned contract surface).
- [ ] T011 [US-shared] Define `SubjectsIndex` type (`subjects: SubjectManifestSummary[]`,
  `generatedAt: string`, where `SubjectManifestSummary` is the `subjectId`/`displayName`/
  `competencyIds` subset per data-model.md) in
  `app/apps/web/src/domain/session/subjectsIndex.ts`.
- [ ] T012 [US-shared] Define `SubjectLoadState` union type (`"loading" | "ready" | "unavailable"`)
  and its transition rules (`loading` → `ready` or `loading` → `unavailable` only; no path back to
  `loading` without a fresh navigation) in `app/apps/web/src/domain/session/subjectLoadState.ts`,
  per data-model.md.
- [ ] T013 Implement the runtime subject loader in
  `app/apps/web/src/domain/session/subjectLoader.ts`, replacing `exerciseRegistry.ts`'s 22 static
  imports: (a) fetch `SubjectsIndex` from `/subjects/index.json` on shell startup, non-blocking
  (FR-002); (b) on navigation to `/subjects/:subjectId`, fetch that subject's `manifest.json`, run
  `isCompatible(manifest.contractVersion, <framework's own accepted range>)`, and — only if
  compatible — dynamically `import(manifest.entryUrl)`, call its default-exported `SubjectEntry`,
  and verify the resolved `SubjectModule.subjectId` matches the manifest's `subjectId` (reject as
  `unavailable` on any mismatch, per contracts/subject-contract.md §2); (c) apply a 10-second fetch
  timeout (research.md Decision 4) that forces an in-flight `loading` state to `unavailable` if
  unresolved; (d) on success, feed the module's `plugins` through the existing
  `createRegistry`/`validatePluginRegistry` (`app/apps/web/src/domain/session/pluginRegistry.ts`)
  unchanged, per contracts/subject-contract.md §3 and constitution Principle V.
- [ ] T014 [P] Unit/integration tests for the subject loader in
  `app/apps/web/src/domain/session/subjectLoader.test.ts` covering the three states from
  data-model.md (`loading`→`ready`, `loading`→`unavailable` on fetch failure, `loading`→
  `unavailable` on incompatible `contractVersion`, `loading`→`unavailable` on `subjectId`
  mismatch, `loading`→`unavailable` on the 10s timeout) — this is quickstart.md Scenario 3's
  automated checks.
- [ ] T015 Delete `app/apps/web/src/domain/session/exerciseRegistry.ts`'s 22 static
  `@learncoreskills/<exercise>` imports (baseline-calendar-time-basics through
  place-value-understanding) and replace its public API with calls into the new
  `subjectLoader.ts`, preserving the existing function signatures consumed by
  `mixedSession.ts`/`practiceSession.ts` so those files need no changes (FR-010: no visible
  behavior change).
- [ ] T016 [P] Update `app/apps/web/src/domain/session/exerciseRegistry.test.ts` to test against
  the new runtime-loader-backed implementation instead of the 22 statically-imported packages,
  preserving existing assertions' intent (SC-004: no weakened assertions).
- [ ] T017 Remove `packages/exercises/*` from `app/package.json`'s `workspaces` array now that
  `exerciseRegistry.ts` no longer imports them directly (T015 is a prerequisite; the packages'
  files themselves are moved out in Phase for US2, T0xx below, to keep this a mechanical,
  independently-revertible step).
- [ ] T018 [US-shared] Define shared `ContentIndex`/`ContentEntry` types in
  `app/apps/web/src/content/contentIndex.ts` exactly per contracts/content-index-contract.md §1:
  `ContentIndex { entries: ContentEntry[]; generatedAt: string }`, `ContentEntry { id: string; date?:
  string; title: string; summary?: string; contentUrl: string }`.
- [ ] T019 [P] [US-shared] Unit test for `contentIndex.ts` type guards/parsing helpers (if any) in
  `app/apps/web/src/content/contentIndex.test.ts`.

**Checkpoint**: Subject contract, runtime loader, and content-index types exist and are unit
tested. User story implementation can now begin.

---

## Phase 3: User Story 1 - Publish the framework without any subject baked in (Priority: P1) 🎯 MVP

**Goal**: The framework builds and deploys with zero subject code compiled in, renders its shell,
and reports "no subjects available" without error when no subjects are deployed.

**Independent Test**: Build/deploy the framework alone (no `distrib/subjects/` entries); confirm
shell renders, becomes usable, and shows "no subjects available" without error or a subject fetch
blocking render.

### Tests for User Story 1

- [ ] T020 [P] [US1] Integration test in `app/apps/web/src/domain/session/subjectsIndex.test.ts`
  (or existing shell-render test file) asserting: when `SubjectsIndex` fetch returns `{ subjects:
  [], generatedAt }`, the framework shell (navigation, profile/child switching, parent area)
  renders and becomes usable, and zero subjects is treated as valid (not an error state) — per
  quickstart.md Scenario 1 and data-model.md's explicit "zero entries is valid and expected."
- [ ] T021 [P] [US1] Integration test asserting the framework shell never blocks its own render on
  the `SubjectsIndex` fetch (fetch pending indefinitely → shell still interactive), in
  `app/apps/web/src/domain/session/subjectsIndex.test.ts`.

### Implementation for User Story 1

- [ ] T022 [US1] Implement `fetchSubjectsIndex()` in
  `app/apps/web/src/domain/session/subjectsIndex.ts` (extends T011's type definitions): fetches
  `/subjects/index.json` at shell startup, non-blocking, with states `not-yet-fetched` → `loading`
  → `loaded` (zero or more subjects) | `unavailable` (index fetch failed), per data-model.md's
  SubjectsIndex state-transition table.
- [ ] T023 [US1] Wire `fetchSubjectsIndex()` into the subjects-listing UI (wherever
  `app/apps/web/src/domain/session/exerciseRegistry.ts` today statically enumerates subjects for
  display — e.g. a `HomePage`/subject-picker component) so it renders "no subjects available"
  when `SubjectsIndex.subjects` is empty, without treating that as an error.
- [ ] T024 [US1] Verify (add assertions if missing) that `app/apps/web/src/App.tsx`'s shell
  routes (navigation, profile/child switching, parent area) render independently of any subject
  data being present — no import-time dependency remains on `packages/exercises/*` after T015/T017.
- [ ] T025 [US1] Remove the `learncoreskills/specs` and `learncoreskills/blog` checkout steps from
  the `quality` job in `app/.github/workflows/ci-cd.yml` (they exist today only for build-time
  content inlining per the existing inline comment, which this feature removes — Decision 6).
- [ ] T026 [US1] Remove the `learncoreskills/specs` and `learncoreskills/blog` checkout steps from
  the `deploy` job in `app/.github/workflows/ci-cd.yml`, and remove the now-unused `READ_TOKEN`
  secret reference (framework build/deploy no longer depends on either sibling repo, per
  research.md Decision 5).
- [ ] T027 [US1] Confirm `app/.github/workflows/ci-cd.yml`'s `deploy` job still publishes to
  `learncoreskills/distrib`'s existing root paths (`/`, `/en/`, `/fr/`) unchanged, preserving
  FR-012 URL stability, and add an inline comment documenting that this workflow now only builds
  framework code (SC-007/FR-015 documentation requirement).

**Checkpoint**: Framework builds/deploys standalone; shell renders correctly with zero subjects;
`app`'s CI workflow no longer checks out `specs`/`blog`.

---

## Phase 4: User Story 2 - Publish a subject without redeploying the framework (Priority: P1)

**Goal**: Mathematics deploys as a self-contained unit the already-deployed framework discovers
and loads at runtime, with no framework rebuild required to add, update, or (implicitly) remove it.

**Independent Test**: With the framework already published, publish `subject-math` as a separate
step; confirm no framework rebuild occurred, mathematics practice works identically to today, and
a subsequent `subject-math`-only update again requires no framework rebuild.

### Tests for User Story 2

- [ ] T028 [P] [US2] Port the existing mathematics practice-flow integration tests (currently
  exercising `app/apps/web/src/domain/session/exerciseRegistry.ts`'s static imports) to run against
  the runtime-loaded subject via `subjectLoader.ts`, in
  `app/apps/web/src/domain/session/subjectLoader.integration.test.ts` — asserts `SubjectLoadState`
  transitions `loading` → `ready`, the loading state is visibly shown first (FR-002a), and
  resulting practice/mastery/syllabus behavior matches pre-restructure `apps/web` expectations
  (quickstart.md Scenario 2, step 3).
- [ ] T029 [P] [US2] Unit tests in `subject-math/tests/manifest.test.ts` asserting the built
  `manifest.json` conforms to `SubjectManifest` (subjectId `"math"`, valid semver
  `contractVersion`, non-empty `competencyIds` matching the union of all 22 exercise packages'
  competencies).
- [ ] T030 [P] [US2] Unit test in `subject-math/tests/subjectEntry.test.ts` asserting the subject
  entry module's default export resolves to a `SubjectModule` whose `subjectId` equals
  `"math"`(matching the manifest), whose `competencies` is a superset consistent with the
  manifest's `competencyIds` summary, and whose `register()` is idempotent (calling it twice
  produces no duplicate/erroring plugin registration).

### Implementation for User Story 2

- [ ] T031 [US2] Move all 22 exercise packages (`baseline-calendar-time-basics`,
  `baseline-concrete-addition-subtraction`, `baseline-counting-quantities`,
  `baseline-direct-comparison`, `baseline-positional-language`, `baseline-shape-recognition`,
  `mental-addition`, `mental-division`, `mental-multiplication`, `mental-subtraction`,
  `number-sense-counting-range`, `number-sense-negative-numbers`, `number-sense-odd-even`,
  `number-sense-ordinals`, `number-sense-primes-factors`, `number-sense-roman-numerals`,
  `number-sense-skip-counting`, `number-sense-squares`, `place-value-multiply-divide-ten`,
  `place-value-powers-of-ten`, `place-value-rounding`, `place-value-understanding`) as-is from
  `app/packages/exercises/*` to `subject-math/packages/*`, preserving each package's internal
  structure (`src/generate.ts`, `src/index.ts`, `src/plugin.ts`, `src/rng.ts`, `src/types.ts`,
  `tests/`, `vitest.config.ts`), per research.md Decision 3.
- [ ] T032 [US2] Delete `app/packages/exercises/` from the `app` repo once T031's copy is verified
  (each moved package's tests pass in `subject-math`), and remove any remaining references to
  `packages/exercises/*` from `app/package.json`/`app/tsconfig.base.json` project references.
- [ ] T033 [US2] Implement the subject entry point in `subject-math/src/index.ts`: a default-
  exported `SubjectEntry` function that returns a `SubjectModule` with `subjectId: "math"`,
  `competencies` aggregating every competency across the 22 moved packages (mirrors today's
  `curriculum.ts` exports), `plugins` aggregating every exported plugin from the 22 moved packages
  via `createRegistry`/`validatePluginRegistry` (reused unchanged, per Constitution Principle V),
  and a `register()` function that performs this aggregation and is safe to call more than once.
- [ ] T034 [US2] Configure `subject-math`'s Vite build (`subject-math/vite.config.ts`) in library
  mode to produce one federated JS bundle (research.md Decision 1) from `src/index.ts`.
- [ ] T035 [US2] Implement `subject-math`'s manifest-generation step (`subject-math/scripts/
  build-manifest.ts` or equivalent build hook) that emits `manifest.json` with `subjectId: "math"`,
  `contractVersion` set to the installed `@learncoreskills/subject-contract` package version,
  `entryUrl` pointing at the built bundle's published path, `displayName: "Mathematics"`,
  `competencyIds` (every competency id from T033's aggregation), and `builtAt` (ISO timestamp at
  build time).
- [ ] T036 [US2] Create `subject-math/.github/workflows/ci-cd.yml`: a `quality` job (install, lint,
  typecheck, test with coverage, build — mirroring `app`'s existing job shape) and a `deploy` job
  that publishes the built bundle + `manifest.json` to `learncoreskills/distrib`'s
  `subjects/math/` path via its own `peaceiris/actions-gh-pages` step and its own deploy-scoped
  token (research.md Decision 5), with an inline comment documenting this as `subject-math`'s
  independent publish step (SC-007/FR-015).
- [ ] T037 [US2] Implement the top-level `distrib/subjects/index.json` (`SubjectsIndex`)
  generation as part of `subject-math`'s deploy job — this is the summary index T022's
  `fetchSubjectsIndex()` reads; regenerate/merge it (rather than overwrite) so a future second
  subject's entry would not be clobbered by a mathematics-only redeploy, per FR-002's "any number
  of independently deployed subjects."
- [ ] T038 [US2] Update `app/apps/web/src/domain/session/subjectLoader.ts` (or wherever the
  framework's accepted `contractVersion` range is declared) to declare its accepted range against
  the same `@learncoreskills/subject-contract` version the framework's own `package.json`
  pins, so T008's `isCompatible` check has a concrete range to check against.
- [ ] T039 [P] [US2] Add/port integration tests confirming end-to-end mathematics behavior parity
  (practice session, mastery tracking, syllabus/competency reference, parent-area advancement
  report) is unchanged when mathematics is loaded via `subjectLoader.ts` instead of static import,
  in `app/apps/web/src/components/parent/AdvancementReport.test.tsx` and
  `app/apps/web/src/components/parent/CompetencyReference.test.tsx` (extend existing test files;
  do not weaken existing assertions, per SC-004).

**Checkpoint**: `subject-math` is an independent repo/deploy producing a `SubjectManifest` +
bundle; the framework loads it at runtime with parity to pre-restructure behavior; neither
redeploying `subject-math` nor updating it touches `app`'s own workflow.

---

## Phase 5: User Story 3 - Publish the blog independently (Priority: P2)

**Goal**: The blog publishes its own content + generated index at `distrib/blog/`, and the
framework fetches it at runtime instead of inlining it at framework build time.

**Independent Test**: Publish a new blog post as its own deployment step (no framework/subject
rebuild); confirm it appears in the listing and its detail view exactly as today.

### Tests for User Story 3

- [ ] T040 [P] [US3] Unit tests for the blog index-generation script in
  `blog/tests/buildIndex.test.ts`, asserting the generated `index.json` entries match
  `ContentEntry` (contracts/content-index-contract.md §1) with `title`/`summary` computed
  identically to today's `extractTitle`/`extractSummary` output for the same fixture markdown
  files (SC-004: parsing logic ported, not reimplemented differently).
- [ ] T041 [P] [US3] Integration test in `app/apps/web/src/content/loadBlog.test.ts` (rewritten)
  asserting the framework's runtime `ContentIndex` fetch for `/blog/index.json` produces the same
  listing (title, summary, date, ordering) as today's build-time `loadBlog()` did for the same
  fixture content, and that entries are sorted by `date` descending client-side regardless of
  publish-time ordering (contracts/content-index-contract.md §2).
- [ ] T042 [P] [US3] Integration test asserting a `ContentIndex` fetch failure for `/blog/
  index.json` produces a visible "blog unavailable" state rather than a crash or stale content, in
  `app/apps/web/src/content/loadBlog.test.ts`.

### Implementation for User Story 3

- [ ] T043 [US3] Move `parseBlogFilename`, `extractTitle`, `extractSummary` (currently
  `app/apps/web/src/content/parseBlogFilename.ts`, `extractTitle.ts`, `extractSummary.ts`) into a
  new `blog/scripts/buildIndex.ts` publish-time script, preserving their existing pure-function
  logic unchanged (research.md Decision 6: relocate, don't reimplement).
- [ ] T044 [US3] `blog/scripts/buildIndex.ts` walks `blog/*.md`, emits `dist/index.json`
  conforming to `ContentIndex`/`ContentEntry` (id, date, title, summary, `contentUrl` pointing at
  each post's own published markdown path) and copies each source `.md` file into `dist/` so
  `contentUrl` resolves.
- [ ] T045 [US3] Create `blog/.github/workflows/ci-cd.yml`: install/lint/test (T040) job, then a
  deploy job running `buildIndex.ts` and publishing `dist/` to `learncoreskills/distrib`'s
  `blog/` path via its own `peaceiris/actions-gh-pages` step and deploy-scoped token, with an
  inline comment documenting this as `blog`'s independent publish step (SC-007/FR-015).
- [ ] T046 [US3] Rewrite `app/apps/web/src/content/loadBlog.ts` to fetch `/blog/index.json` at
  runtime (replacing the `import.meta.glob("../../../../../blog/*.md", ...)` call) and fetch a
  given post's `contentUrl` on demand for the detail view, applying the same loading/unavailable
  state pattern as `subjectLoader.ts` (T013) per contracts/content-index-contract.md §3.
- [ ] T047 [US3] Delete `app/apps/web/src/content/parseBlogFilename.ts`, `extractTitle.ts`
  (blog-specific usage), and `extractSummary.ts` from `app/apps/web/src/content/` once T043 has
  relocated their logic and T046 no longer calls them directly (retain `extractTitle.ts` if
  `loadNarrativeDocs.ts`/docs pipeline (US4) still needs the shared function — verify before
  deleting).
- [ ] T048 [US3] Remove the `server.fs.allow` entry and comment in `app/apps/web/vite.config.ts`
  that permitted build-time access to `../../../blog` (no longer needed once T046 lands).

**Checkpoint**: Blog publishes independently to `distrib/blog/`; framework fetches it at runtime
with identical listing/detail behavior; `app`'s workflow no longer touches `blog` content.

---

## Phase 6: User Story 4 - Publish the docs / parent-facing documentation area independently (Priority: P2)

**Goal**: Docs content publishes its own content + generated index at `distrib/docs/` from the
`specs` repo, fetched by the framework at runtime instead of build-time inlining.

**Independent Test**: Publish a docs update as its own deployment step (no framework/subject/blog
rebuild); confirm it appears in the docs area exactly as today.

### Tests for User Story 4

- [ ] T049 [P] [US4] Unit tests for the docs index-generation script in
  `specs/scripts/buildDocsIndex.test.ts`, asserting generated `index.json` entries match
  `ContentEntry` (no `date`/`summary`, per contracts/content-index-contract.md §1: "Absent for docs
  entries") with `title` computed identically to today's `extractTitle` output, for both
  `docs/product/*.md` and `docs/architecture/*.md` (including `docs/architecture/decisions/*.md`)
  fixture files.
- [ ] T050 [P] [US4] Integration test in `app/apps/web/src/content/loadNarrativeDocs.test.ts`
  (rewritten) asserting the framework's runtime `ContentIndex` fetch for `/docs/index.json`
  produces the same entries (id, title, category grouping product vs. architecture) as today's
  build-time `loadNarrativeDocs()` did for the same fixture content.
- [ ] T051 [P] [US4] Integration test asserting a `ContentIndex` fetch failure for `/docs/
  index.json` produces a visible "docs unavailable" state rather than a crash or stale content, in
  `app/apps/web/src/content/loadNarrativeDocs.test.ts`.

### Implementation for User Story 4

- [ ] T052 [US4] Create `specs/scripts/buildDocsIndex.ts`: walks `specs/docs/product/*.md`,
  `specs/docs/architecture/*.md`, and `specs/docs/architecture/decisions/*.md` (the same two
  explicit patterns `loadNarrativeDocs.ts` uses today, per its own comment about globstar
  ambiguity), reusing `idFromPath`'s category-prefixing logic (`product-<slug>` /
  `architecture-<slug>`) and `extractTitle`, emitting `dist/index.json` conforming to
  `ContentIndex`/`ContentEntry` (`contentUrl` per entry, no `date`/`summary` fields) and copying
  each source `.md` into `dist/`.
- [ ] T053 [US4] Create `specs/.github/workflows/ci-cd.yml`: install/lint/test (T049) job, then a
  deploy job running `buildDocsIndex.ts` and publishing `dist/` to `learncoreskills/distrib`'s
  `docs/` path via its own `peaceiris/actions-gh-pages` step and deploy-scoped token, with an
  inline comment documenting this as `specs`'s independent docs-publish step (SC-007/FR-015) —
  distinct from and unrelated to the `specs`→`app`→`blog` feature-workflow sequence in CLAUDE.md.
- [ ] T054 [US4] Rewrite `app/apps/web/src/content/loadNarrativeDocs.ts` to fetch `/docs/
  index.json` at runtime (replacing both `import.meta.glob` calls) and fetch a given page's
  `contentUrl` on demand, applying the same loading/unavailable state pattern as T046.
- [ ] T055 [US4] Delete the now-unused `productModules`/`architectureTopLevelModules`/
  `architectureDecisionModules` `import.meta.glob` calls and `idFromPath`/`toEntries` helpers from
  `app/apps/web/src/content/loadNarrativeDocs.ts` once T054 lands (move any still-needed logic into
  `specs/scripts/buildDocsIndex.ts` per T052, don't duplicate).
- [ ] T056 [US4] Remove the `server.fs.allow` entries/comments in `app/apps/web/vite.config.ts`
  that permitted build-time access to `../../../specs/docs/*` (no longer needed once T054 lands),
  and remove the `learncoreskills/specs` checkout + `READ_TOKEN` secret from `app/.github/
  workflows/ci-cd.yml` entirely if T025/T026 (US1) had not already fully removed it.

**Checkpoint**: All four units (framework, mathematics subject, blog, docs) publish and deploy
independently; every existing URL still resolves; no unit's CI workflow checks out another unit's
source for build-time inlining.

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Verification and documentation spanning all four user stories, per quickstart.md's
"Full acceptance pass" and remaining Success Criteria not covered story-by-story.

- [ ] T057 [P] Verify FR-011/Constitution Principle IV: run existing
  `@learncoreskills/profiles`/mastery/storage unit tests unmodified and confirm no diff touches
  their storage-key shape or location (quickstart.md Scenario 5, automated half).
- [ ] T058 [P] Add/extend routing tests in `app/apps/web/src/App.tsx`'s test suite sampling
  pre-existing URLs (a subject practice route, a specific blog post route, a specific docs page
  route, parent-area routes, language-prefixed variants per 027-seo-optimization) to assert they
  still resolve to equivalent content post-restructure (quickstart.md Scenario 6, SC-006).
- [ ] T059 [P] Add a README section (or inline CI comment, mirroring `app`'s existing style) to
  each of `app/README.md`, `subject-math/README.md`, `blog/README.md`, and `specs/README.md`
  describing that repo's own independent publish step, satisfying SC-007/FR-015's "documented
  clearly enough that the maintainer can carry it out ... without consulting anyone else"
  (quickstart.md Scenario 7).
- [ ] T060 Run each repo's own full validation suite (lint, typecheck, test, coverage) —
  `app` via the existing `validate-before-commit` skill/`app/scripts/validate.sh`, and the
  equivalent for `subject-math`, `blog`, and `specs` — confirming SC-004 (100% of existing
  end-user-facing coverage passes, no weakened assertions) before considering implementation
  complete.
- [ ] T061 Manual verification (user's own responsibility, per Constitution Development Workflow —
  no dev-server/browser-automation during implementation): full mathematics practice
  run-through, parent area (advancement report, competency reference, export/import), blog, and
  docs area, compared to pre-restructure behavior (SC-005), plus confirming a profile created
  before the restructure remains readable after deploying it (quickstart.md Scenario 5, manual
  half).

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — can start immediately.
- **Foundational (Phase 2)**: Depends on Setup (T001-T005) completion — BLOCKS all user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational (Phase 2). Independent of US2/US3/US4's own
  implementation tasks, but T015/T017 (deleting static imports) are shared prerequisites that
  US2's T031-T032 (moving the actual package files) build on.
- **User Story 2 (Phase 4)**: Depends on Foundational (Phase 2) and on US1's T015/T017 (framework
  no longer statically importing exercise packages) before T031-T032 can cleanly move those
  packages out of `app`.
- **User Story 3 (Phase 5)**: Depends on Foundational (Phase 2, specifically T018 ContentIndex
  types). Independent of US1/US2/US4.
- **User Story 4 (Phase 6)**: Depends on Foundational (Phase 2, specifically T018 ContentIndex
  types). Independent of US1/US2/US3, but T047 (US3) notes a shared-function check against
  `extractTitle.ts` that US4 also uses — resolve order: land US3's T043-T048 before US4's T055 if
  both are in flight simultaneously, to avoid two stories editing the same deletion.
- **Polish (Phase 7)**: Depends on all four user stories being complete.

### User Story Dependencies

- **User Story 1 (P1)**: No dependencies on other stories' implementation, but is the load-bearing
  first slice (spec.md: "this is the load-bearing change") — US2's package-move tasks depend on
  US1's import-removal tasks landing first.
- **User Story 2 (P1)**: Depends on US1's T015/T017 landing first (see above); otherwise
  independently testable per its own Independent Test criteria.
- **User Story 3 (P2)**: No dependency on US1/US2/US4 — can be implemented in parallel with either.
- **User Story 4 (P2)**: No dependency on US1/US2/US3 — can be implemented in parallel with either,
  modulo the shared-file note above.

### Within Each User Story

- Tests before implementation where both exist for a story.
- Types/contracts before services/loaders.
- Loaders before UI wiring.
- Story complete before moving to next priority (if working sequentially).

### Parallel Opportunities

- All Setup tasks marked [P] (T002-T005) can run in parallel once T001 exists.
- T009, T014, T016, T019 (foundational tests) can run in parallel with each other once their
  respective implementation tasks land.
- Once Foundational (Phase 2) completes: US3 (Phase 5) and US4 (Phase 6) can be worked fully in
  parallel with each other and with US1/US2, since neither touches subject-loading code.
- Within US2: T028-T030 (tests) can run in parallel; T039 can run in parallel with T036-T038.
- Within US3: T040-T042 (tests) can run in parallel; T043 and T045 touch different files and can
  overlap once T040 exists.
- Within US4: T049-T051 (tests) can run in parallel.

---

## Parallel Example: User Story 2

```bash
# Launch US2's test-writing tasks together:
Task: "Port mathematics practice-flow integration tests to subjectLoader.integration.test.ts"
Task: "Unit tests for built manifest.json in subject-math/tests/manifest.test.ts"
Task: "Unit test for subject entry module in subject-math/tests/subjectEntry.test.ts"

# Launch US2's parity-verification tasks together once T038 lands:
Task: "Extend AdvancementReport.test.tsx for runtime-loaded mathematics parity"
Task: "Extend CompetencyReference.test.tsx for runtime-loaded mathematics parity"
```

---

## Implementation Strategy

### MVP First (User Story 1 + User Story 2 together)

Per spec.md: "Tied at P1 ... neither is independently valuable without the other; together they
are the minimum slice that proves 'framework and subject deploy independently.'"

1. Complete Phase 1: Setup.
2. Complete Phase 2: Foundational (CRITICAL — blocks everything).
3. Complete Phase 3: User Story 1 (framework builds/deploys standalone).
4. Complete Phase 4: User Story 2 (mathematics deploys standalone, framework loads it at runtime).
5. **STOP and VALIDATE**: Run quickstart.md Scenarios 1-3 and 5-6; confirm SC-001, SC-001a, SC-002.
6. This is the MVP: "deploy the framework, deploy subjects as plugins" now works end-to-end.

### Incremental Delivery

1. Setup + Foundational → shared contract/loader infrastructure ready.
2. US1 + US2 together → MVP: framework and mathematics subject deploy independently.
3. Add US3 (blog) → validate independently (quickstart.md Scenario 4, blog half) → deploy.
4. Add US4 (docs) → validate independently (quickstart.md Scenario 4, docs half) → deploy.
5. Phase 7 Polish → full SC-004/SC-005/SC-006/SC-007 pass across all four units.

### Parallel Team Strategy

With multiple people:

1. Everyone completes Setup + Foundational together (small, tightly-coupled phase).
2. Once Foundational is done:
   - Person A: User Story 1 → then User Story 2 (sequential dependency noted above).
   - Person B: User Story 3 (blog) — fully independent.
   - Person C: User Story 4 (docs) — fully independent, coordinate with Person B only on the
     shared `extractTitle.ts` deletion timing (T047/T055).
3. Reconvene for Phase 7 Polish once all four stories land.

---

## Notes

- Per CLAUDE.md's feature-completion checklist: this `tasks.md` is the `specs`-repo artifact for
  this feature. Implementation (the `app`/`subject-math`/`blog`/`specs`-pipeline changes above)
  and the required blog write-up in the sibling `blog` repo remain to be done before this feature
  can be reported complete — `/speckit-tasks` does not itself satisfy either.
- [P] tasks = different files, no dependencies.
- [Story] label maps task to specific user story for traceability; Foundational tasks are labeled
  [US-shared] since every story depends on them but they are not themselves a user story.
- Every field-constraint quoted from data-model.md/contracts/ above is copied verbatim from those
  documents, per this feature's own data model (e.g. `SubjectManifest.contractVersion` "MUST be a
  valid semver string," `ContentEntry.id` "MUST be unique within one `ContentIndex`").
- Commit after each task or logical group; stop at any checkpoint to validate a story
  independently.
- Avoid: vague tasks, same-file conflicts across parallel stories, cross-story dependencies that
  break independence beyond the two explicitly noted above (US2→US1, US4↔US3 shared-file note).
