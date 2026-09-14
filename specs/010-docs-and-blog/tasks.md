---

description: "Task list template for feature implementation"
---

# Tasks: Documentation & Blog

**Input**: Design documents from `/specs/010-docs-and-blog/` (spec.md, plan.md, research.md,
data-model.md, contracts/screen-flow.md, quickstart.md)

**Tests**: Included. `apps/web` already carries a 70% coverage bar (ADR-0004) and an established
Vitest + React Testing Library convention (`009-v1-app-shell`) that this feature follows.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1, User Story 2 = P2,
User Story 3 = P3). All paths are relative to the `learncoreskills/app` repo (not this `specs`
repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Everything lives inside the existing `apps/web` workspace package (no new `packages/*` package —
plan.md Structure Decision). New content-loading code under `apps/web/src/content/`, new UI under
`apps/web/src/components/docs/`, tests colocated as `*.test.ts(x)` next to their source file —
the actual `009` convention, not a separate `tests/` directory. `apps/web` reads sibling repos at
`../../../specs` and `../../../blog` (relative to
`apps/web/`) — both must be checked out alongside `app` for build/dev/test to work
(quickstart.md Prerequisites).

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Add the two new dependencies this feature needs and permit local dev to read the
sibling repos.

- [x] T001 Add `react-router-dom` (^7), `react-markdown` (^9), and `remark-gfm` (^4) to
  `apps/web/package.json` dependencies; run `npm install` at the workspace root
- [x] T002 [P] Add `server.fs.allow` including `"../../../specs"` and `"../../../blog"` to
  **both** `apps/web/vite.config.ts` and `apps/web/vitest.config.ts` (research.md Decision 5 —
  `apps/web` has a separate `vitest.config.ts` that does not inherit `vite.config.ts`'s settings,
  confirmed during implementation) — needed for `npm run dev` and `npm test`/`npm run coverage`,
  not for `npm run build` (Rollup's static glob resolution at build time isn't subject to this)

**Checkpoint**: `npm install` succeeds; `npm run dev --workspace apps/web` can read sibling-repo
files without a 403.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The router, shared type definitions, and shared rendering/layout chrome both user
stories build on.

**⚠️ CRITICAL**: US1 and US2 both render through the same layout and markdown component, and
both produce entries typed here — this must exist first.

- [x] T003 [P] Define `DocumentationEntry` (`id: string`, `title: string`, `category: "spec" |
  "product" | "architecture"`, `status?: DocStatus`, `content: string`), `DocStatus` (`"shipped" |
  "in-progress" | "planned"`), and `BlogPost` (`id: string`, `date: string`, `title: string`,
  `content: string`) interfaces in `apps/web/src/content/types.ts`, exactly per data-model.md's
  field tables
- [x] T004 [P] Implement `MarkdownContent` in `apps/web/src/components/docs/MarkdownContent.tsx`
  — renders a `content: string` prop via `react-markdown` + `remark-gfm` (GFM tables and `- [ ]`
  task-list checkboxes must render, since this project's own specs/tasks rely on both), wrapped in
  a class-based `MarkdownErrorBoundary` that catches a rendering error and shows a
  "This document couldn't be displayed." message instead of crashing (spec Edge Cases,
  contracts/screen-flow.md consumer guarantee)
- [x] T005 [P] Create `apps/web/src/docs.css` — a calm/professional theme (neutral background,
  dark slate text, a muted accent color, restrained typography, no mascot/playful imagery) that is
  visually distinct from `App.css` at a glance (FR-007, SC-003). Two directions of leakage must
  both be prevented: (1) `.docs-theme` rules must not apply outside that wrapper, and (2)
  `App.css`'s global `body`/`*` selectors — confirmed to set a playful radial-gradient
  `background`, `--font-body` (Nunito), and `color: var(--color-ink)` (purple), all inherited/
  cascading properties — must NOT bleed into `.docs-theme` content. `.docs-theme` (or a
  full-viewport wrapper immediately inside it) MUST explicitly reset `background`,
  `background-attachment`, `font-family`, and `color` rather than merely adding new rules
  alongside `body`'s. Verify by inspecting computed styles inside `.docs-theme` in a test or by
  hand, not by visual impression alone (`/speckit-analyze` finding C1)
- [x] T006 Implement `DocsLayout` in `apps/web/src/components/docs/DocsLayout.tsx` — wraps its
  children in the `.docs-theme` class (T005), renders a small top nav with "Documentation" and
  "Blog" links (`/docs`, `/blog`) and an always-visible "Back to practice app" link to `/` (FR-008,
  User Story 3 AS-1) (depends on T005)
- [x] T007 Modify `apps/web/src/App.tsx`: wrap the existing app content in `<BrowserRouter>` +
  `<Routes>`, with a `/` route rendering the existing (unchanged) practice-app JSX exactly as
  before, and add a "Documentation" link to `/docs` in the practice-app header (FR-008, User
  Story 3 AS-2) — do not change any existing `Screen`-state behavior under `/` (depends on T006
  only for a consistent link target; the `/docs` and `/blog` route entries themselves are added by
  US1/US2). The link MUST render even before any child profile exists (FR-011) — keep it in the
  header markup that already sits outside the `activeChildId !== null` conditional block; do not
  move it inside that gated section (`/speckit-analyze` finding E2)

**Checkpoint**: App boots with routing in place; `/` behaves exactly as `009` left it; shared
layout/rendering primitives exist for both stories to build on independently.

---

## Phase 3: User Story 1 - Understand what the product does and how mastery is tracked (Priority: P1) 🎯 MVP

**Goal**: A parent/teacher can browse an index of every spec (shipped + planned, clearly marked)
plus the narrative product/architecture docs, and read any one of them in full.

**Independent Test**: Open `/docs`, confirm every `specs/specs/*` folder plus the narrative docs
appear with correct status badges; open one, confirm full readable content — matches
quickstart.md Scenarios 1-3.

### Tests for User Story 1

- [x] T008 [P] [US1] Write unit tests in `apps/web/src/content/deriveSpecStatus.test.ts` for
  data-model.md's `DocStatus` table: `null` input → `"planned"`; text with zero `- [ ]` lines →
  `"shipped"`; text with at least one `- [ ]` line → `"in-progress"`
- [x] T009 [P] [US1] Write unit tests in `apps/web/src/content/loadSpecs.test.ts` asserting
  `documentationEntries` (from `../index.js`) contains at least one entry with
  `status: "shipped"` and at least one with `status: "planned"` — proves the real sibling-repo
  glob resolves correctly end-to-end, not just via mocks. Prefer this weaker invariant over
  pinning specific spec ids/statuses (e.g. "005 is shipped," "007 is planned"): those will
  correctly-but-confusingly break the day that spec's real implementation state changes, which
  has nothing to do with a regression in this test (`/speckit-analyze` finding F1). If a specific
  id is still useful for the test's clarity, add a comment noting it needs updating if that spec's
  status changes.
- [x] T010 [P] [US1] Write a component test in `apps/web/src/components/docs/DocsIndex.test.tsx`
  for: every category renders with a visible status badge on `"spec"` entries only (never on
  `"product"`/`"architecture"` entries, which have no `status` — data-model.md); each entry links
  to `/docs/:id`
- [x] T011 [P] [US1] Write a component test in `apps/web/src/components/docs/DocPage.test.tsx`
  for: a known id (e.g. `"003-mastery-engine"`) renders its content via `MarkdownContent`; an
  unknown id renders a "not found" message with a link back to `/docs` (contracts/screen-flow.md)

### Implementation for User Story 1

- [x] T012 [US1] Implement `deriveSpecStatus(tasksMdContent: string | null): DocStatus` in
  `apps/web/src/content/deriveSpecStatus.ts` per data-model.md's table (depends on T003; makes
  T008 pass)
- [x] T013 [US1] Implement `apps/web/src/content/loadSpecs.ts` — `import.meta.glob("../../../../../specs/specs/*/spec.md",
  { query: "?raw", import: "default", eager: true })` and the matching `tasks.md` glob; for each
  spec folder, build a `DocumentationEntry` with `category: "spec"`, `id` = the folder name,
  `title` = the `spec.md` content's first `# ` heading line (fallback to `id` if absent, per
  data-model.md Validation rules), `status` via `deriveSpecStatus` (T012) applied to that spec's
  `tasks.md` content or `null` if no match exists (depends on T012)
- [x] T014 [US1] Implement `apps/web/src/content/loadNarrativeDocs.ts` — `import.meta.glob` over
  `../../../../../specs/docs/product/*.md` (→ `category: "product"`) and
  `../../../../../specs/docs/architecture/**/*.md` (→ `category: "architecture"`, excludes the
  `.gitkeep` file, which the `*.md` glob pattern already naturally excludes); `id` =
  `<category>-<filename-without-extension, lowercased>` (e.g. `"product-vision"`,
  `"architecture-architecture"` for the top-level `ARCHITECTURE.md`,
  `"architecture-0006-client-only-architecture"` for a `decisions/` file — data-model.md), `title`
  from the first `# ` heading line (depends on T003)
- [x] T015 [US1] Implement `apps/web/src/content/index.ts` barrel — exports `documentationEntries:
  DocumentationEntry[]` combining T013 and T014's results (depends on T013, T014)
- [x] T016 [US1] Implement `DocsIndex` in `apps/web/src/components/docs/DocsIndex.tsx` — lists
  `documentationEntries` grouped by `category`, with a "Shipped"/"In Progress"/"Planned" badge on
  each `"spec"` entry (FR-004), each linking to `/docs/:id` (depends on T015; makes T010 pass)
- [x] T017 [US1] Implement `DocPage` in `apps/web/src/components/docs/DocPage.tsx` — reads `:id`
  via `useParams`, looks it up in `documentationEntries`, renders via `MarkdownContent` (T004), or
  a "not found" state linking back to `/docs` if no match (depends on T015, T004; makes T011 pass)
- [x] T018 [US1] Wire `/docs` → `<DocsLayout><DocsIndex /></DocsLayout>` and `/docs/:id` →
  `<DocsLayout><DocPage /></DocsLayout>` into `apps/web/src/App.tsx`'s `<Routes>` (depends on
  T007, T016, T017)

**Checkpoint**: User Story 1 is fully functional and testable independently — every spec is
browsable and readable, correctly marked shipped/planned.

---

## Phase 4: User Story 2 - Follow development progress via the blog (Priority: P2)

**Goal**: A parent/teacher can see every blog post listed newest-first and read any one in full.

**Independent Test**: Open `/blog`, confirm posts are ordered newest-first with title+date; open
one, confirm full readable content — matches quickstart.md Scenarios 4-5.

### Tests for User Story 2

- [x] T019 [P] [US2] Write unit tests in `apps/web/src/content/parseBlogFilename.test.ts` for
  data-model.md's Validation rules: `"2026-09-14-daily-practice-plan-and-implementation.md"` →
  `{ date: "2026-09-14", id: "daily-practice-plan-and-implementation" }`; `"README.md"` → `null`;
  `"CLAUDE.md"` → `null`
- [x] T020 [P] [US2] Write a component test in `apps/web/src/components/docs/BlogIndex.test.tsx`
  for: posts render ordered newest-first by `date`; neither `README.md` nor `CLAUDE.md` appears as
  a post (FR-005, data-model.md)
- [x] T021 [P] [US2] Write a component test in
  `apps/web/src/components/docs/BlogPostPage.test.tsx` for: a known post id renders its title,
  date, and content via `MarkdownContent`; an unknown id renders a "not found" message with a link
  back to `/blog`

### Implementation for User Story 2

- [x] T022 [US2] Implement `parseBlogFilename(filename: string): { date: string; id: string } |
  null` in `apps/web/src/content/parseBlogFilename.ts` — matches `^\d{4}-\d{2}-\d{2}-.+\.md$`,
  returns `null` (never throws) otherwise (depends on T003; makes T019 pass)
- [x] T023 [US2] Implement `apps/web/src/content/loadBlog.ts` — `import.meta.glob("../../../../../blog/*.md",
  { query: "?raw", import: "default", eager: true })`, filters/parses each filename via T022
  (dropping `null` results), builds a `BlogPost` per match (`title` from the first `# ` heading
  line), sorted descending by `date` (depends on T022)
- [x] T024 [US2] Extend `apps/web/src/content/index.ts` to also export `blogPosts: BlogPost[]`
  from T023 (depends on T023, T015)
- [x] T025 [US2] Implement `BlogIndex` in `apps/web/src/components/docs/BlogIndex.tsx` — lists
  `blogPosts` with title + date, each linking to `/blog/:id` (depends on T024; makes T020 pass)
- [x] T026 [US2] Implement `BlogPostPage` in `apps/web/src/components/docs/BlogPostPage.tsx` —
  reads `:id` via `useParams`, looks it up in `blogPosts`, renders via `MarkdownContent` (T004), or
  a "not found" state linking back to `/blog` (depends on T024, T004; makes T021 pass)
- [x] T027 [US2] Wire `/blog` → `<DocsLayout><BlogIndex /></DocsLayout>` and `/blog/:id` →
  `<DocsLayout><BlogPostPage /></DocsLayout>` into `apps/web/src/App.tsx`'s `<Routes>` (depends on
  T007, T025, T026)

**Checkpoint**: Both User Story 1 and User Story 2 are independently functional.

---

## Phase 5: User Story 3 - Move between documentation and the child's practice app without confusion (Priority: P3)

**Goal**: Confirm the navigation links already built in Foundational (T006, T007) actually work
and that the two visual themes never mix.

**Independent Test**: From `/docs` or `/blog`, the "Back to practice app" link is visible and
works; from `/`, the "Documentation" link is visible and works — matches quickstart.md Scenario 6.

### Tests for User Story 3

- [x] T028 [P] [US3] Write a component test in
  `apps/web/src/components/docs/DocsLayout.test.tsx` for: a "Back to practice app" link to `/`
  is always rendered, and "Documentation"/"Blog" links to `/docs`/`/blog` are always rendered
  (contracts/screen-flow.md)
- [x] T029 [P] [US3] Extend `apps/web/src/App.test.tsx` (or add a new test file) for: the
  practice-app view at `/` renders a "Documentation" link to `/docs`, and following it navigates
  away from the profile-gated practice UI without error

### Implementation for User Story 3

No new implementation — the navigation links already exist from Foundational (T006's `DocsLayout`
top nav + "Back to practice app" link, T007's "Documentation" link in the practice-app header).
This phase is test-only, closing the loop on FR-008/SC-004 as an explicitly verified property.

**Checkpoint**: All three user stories are independently functional — documentation browsing
(US1), blog browsing (US2), and verified two-way navigation between the two visual worlds (US3).

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the feature meets the project's quality bar end-to-end and that CI can
actually build it.

- [x] T030 Run `npm test --workspace apps/web` and confirm all new and existing tests pass
- [x] T031 [P] Run `npm run coverage --workspace apps/web` and confirm the 70% line/branch bar
  (ADR-0004) still holds across `src/content/` and `src/components/docs/`; add any missing
  edge-case test to close a gap
- [x] T032 [P] Run `npx eslint apps/web` and `npx tsc --noEmit -p apps/web/tsconfig.json`; fix any
  lint or strict-mode type error
- [x] T033 Run `npm run build --workspace apps/web` and confirm it succeeds with the sibling
  `specs`/`blog` repos present, and that the built `dist/` output contains the bundled
  documentation/blog content (no runtime fetch)
- [x] T034 Modify `.github/workflows/ci-cd.yml` (research.md Decision 6). Confirmed:
  `learncoreskills/specs` is a **private** repo (needs an auth token to check out, like the
  existing `DISTRIB_DEPLOY_TOKEN` pattern — reuse that secret or add a new one scoped to read
  `specs`), `learncoreskills/blog` is **public** (no token needed). In both the `quality` and
  `deploy` jobs:
  1. Give the existing `app` checkout step an explicit `path: app`.
  2. Add an `actions/checkout` step for `learncoreskills/specs` with `path: specs` and a `token:`
     input (a repo-scoped PAT with read access, via secrets — same pattern as
     `DISTRIB_DEPLOY_TOKEN`).
  3. Add an `actions/checkout` step for `learncoreskills/blog` with `path: blog` (no token needed
     — public repo).
  4. All three checkout steps MUST come before any `npm install`/`lint`/`typecheck`/`coverage`/
     `build` step, since those now read sibling-repo content.
  5. Add `defaults: run: working-directory: app` at each job level (`quality` and `deploy`) so
     every existing `npm ...` step keeps running from the right directory without editing each
     one individually.
  6. In the `deploy` job's `peaceiris/actions-gh-pages` step, update `publish_dir` from
     `apps/web/dist` to `app/apps/web/dist` — missing this silently breaks the live deploy, since
     the action would look for the build output in the wrong place (`/speckit-analyze` finding C2;
     this is the same class of path-assumption bug already hit once this session with the
     custom-domain `base` path issue)
- [x] T035 Walk through every scenario in `quickstart.md` (Scenarios 1-6 plus the 3 edge cases)
  against the finished feature and confirm each expected outcome holds

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS all three user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational only. No dependency on US2/US3.
- **User Story 2 (Phase 4)**: Depends on Foundational only. No dependency on US1's specific
  content-loading code — its own `content/index.ts` export (T024) is additive to T015, not
  blocked by T013/T014.
- **User Story 3 (Phase 5)**: Depends on Foundational (T006, T007) only — its tests can run as
  soon as those land, even before US1/US2 are complete, since the links themselves don't depend
  on either story's content.
- **Polish (Phase 6)**: Depends on all three user stories being complete (T034 in particular needs
  the full feature working to be meaningfully verified).

### Parallel Opportunities

- T001, T002 (Setup) can run in parallel.
- T003, T004, T005 (Foundational) can run in parallel (different files); T006 depends on T005,
  T007 depends on T006.
- T008-T011 (US1 tests, different files) can be drafted in parallel once Foundational completes.
- T019-T021 (US2 tests, different files) can be drafted in parallel once Foundational completes —
  and in parallel with all of US1's work, per the Phase Dependencies note above.
- T028, T029 (US3 tests) can be drafted in parallel with each other, and with US1/US2, once
  Foundational completes.
- T031, T032 (Polish) can run in parallel with each other.

---

## Parallel Example: User Story 1

```bash
# After Phase 2 (Foundational) completes:
Task: "Write deriveSpecStatus unit tests in tests/content/deriveSpecStatus.test.ts"
Task: "Write loadSpecs integration tests in tests/content/loadSpecs.test.ts"
Task: "Write DocsIndex component tests in tests/components/docs/DocsIndex.test.tsx"
Task: "Write DocPage component tests in tests/components/docs/DocPage.test.tsx"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — a browsable, correctly-status-marked specs/docs area is
   already independently useful and delivers the feature's primary trust-building value.
3. **STOP and VALIDATE**: run quickstart.md Scenarios 1-3.
4. Proceed to Phase 4 (User Story 2) for the blog, Phase 5 (User Story 3) to verify navigation,
   then Phase 6 Polish — including the CI workflow change, which only matters once the whole
   feature works locally.

### Incremental Delivery

1. Setup + Foundational → router mounted, shared shell/rendering ready, `/` unchanged.
2. User Story 1 → documentation browsing works, mergeable on its own as the MVP.
3. User Story 2 → blog browsing works, no US1 code touched.
4. User Story 3 → navigation formally verified, no new code.
5. Polish → coverage/lint/build gates green, CI updated to check out sibling repos, quickstart
   fully walked.
