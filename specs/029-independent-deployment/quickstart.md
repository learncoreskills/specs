# Quickstart: Validating Independent Deployment

Validation scenarios proving this feature works end-to-end, mapped to the spec's Success Criteria
(SC-001 through SC-007). See [data-model.md](./data-model.md) for entity shapes and
[contracts/](./contracts/) for the exact schemas referenced below.

## Prerequisites

- `app`, `subject-math` (new repo, research.md Decision 3), `blog`, and `specs` repos each
  buildable independently (`npm install && npm run build`, per their own `package.json`).
- Access to trigger each repo's own CI workflow (or run the equivalent build+publish steps
  locally against a scratch copy of `distrib`) to produce isolated deploy events per unit.
- No dev server / browser-automation step is used in any of the checks below during
  implementation validation (Constitution Development Workflow) — these are either automated-suite
  checks or explicitly marked as the user's own manual verification.

## Scenario 1 — Framework deploys with zero subjects (SC-001, User Story 1)

1. Build and publish only the framework (`app`'s workflow) to a `distrib` state with no entry
   under `distrib/subjects/`.
2. Automated check: an integration test asserts the framework shell renders (navigation,
   profile/child switching, parent area become usable) when `SubjectsIndex` fetch returns zero
   entries, and that this is *not* treated as an error state (data-model.md: zero subjects is
   valid).
3. Expected: shell interactive immediately; "no subjects available" communicated, no console
   error, no attempted subject fetch blocking shell render (FR-002).

## Scenario 2 — Subject deploys independently of the framework (SC-002, User Story 2)

1. With the framework already published (Scenario 1), independently build and publish
   `subject-math` (its own CI run) to `distrib/subjects/math/`.
2. Verify via deploy trail: the framework's own CI workflow did **not** run as part of this step
   (SC-002's explicit verification method — check the two repos' Actions run history, no
   corresponding `app` workflow run triggered by the `subject-math` publish).
3. Automated check: integration test navigates to `/subjects/math`, asserts `SubjectLoadState`
   transitions `loading` → `ready`, the loading state is visible before `ready` (FR-002a), and the
   resulting practice/mastery/syllabus behavior matches existing `apps/web` test expectations for
   mathematics (User Story 2, Acceptance Scenario 3) — reuse/port the existing mathematics
   practice-flow tests currently in `app`, now exercised against the runtime-loaded subject.
4. Redeploy `subject-math` alone (content update) and repeat step 2's verification — again no
   `app` workflow run (FR-005).
5. Manual (user's own responsibility, per Constitution): full practice session run-through,
   compared to pre-restructure behavior (SC-005).

## Scenario 3 — Incompatible or missing subject (Edge Cases, FR-009)

1. Automated check: integration test serves a `SubjectManifest` with a `contractVersion` outside
   the framework's accepted range (contracts/subject-contract.md §3) and asserts
   `SubjectLoadState = "unavailable"` is reached without attempting to execute the bundle.
2. Automated check: integration test serves a 404/network-error for the manifest and asserts the
   same `unavailable` state, with the loading state shown first (never a blank screen).
3. Automated check: integration test stalls the bundle fetch past the timeout (research.md
   Decision 4) and asserts a bounded transition to `unavailable` (not an indefinite `loading`).

## Scenario 4 — Blog and docs publish independently (SC-003, User Stories 3 & 4)

1. With the framework already published, independently publish `blog` (its own workflow) and
   `specs`/docs (its own workflow) to `distrib/blog/` and `distrib/docs/`.
2. Verify via deploy trail: neither publish triggered `app`'s or the other content repo's workflow
   (SC-003).
3. Automated check: integration test fetches each `ContentIndex`, asserts listing (title,
   summary/date for blog, ordering) matches today's `loadBlog`/`loadNarrativeDocs` output for the
   same source content (SC-004: existing test coverage/assertions preserved, not weakened).
4. Publish one new blog post as its own step (no `app`/`subject-math` rebuild); automated check
   confirms it appears in the listing and its own detail view (User Story 3, Acceptance Scenario
   1).

## Scenario 5 — Local progress data untouched (FR-011, Constitution Principle IV)

1. Automated check: existing `@learncoreskills/profiles`/mastery/storage unit tests continue to
   pass unmodified — this feature must not touch their storage-key shape or location. Treat any
   diff to those packages' storage code as a red flag requiring justification, not an expected
   part of this feature.
2. Manual (user's own responsibility): confirm a profile created before the restructure remains
   readable after deploying the restructured site (no export/import round-trip required — direct
   read).

## Scenario 6 — URL stability (SC-006, FR-012)

1. Automated check: a sampled list of pre-existing URLs (a subject practice route, a specific blog
   post route, a specific docs page route, parent-area routes, language-prefixed variants per
   027-seo-optimization) is asserted to resolve to equivalent content post-restructure — reuse/
   extend existing routing tests in `apps/web` (`App.tsx`'s route table is unchanged by this
   feature; only what backs `/subjects/:subjectId`, `/blog/:id`, `/docs/:id` changes from
   build-time-inlined to runtime-fetched).

## Scenario 7 — Documented publishing process (SC-007, FR-015)

1. Confirm each repo (`app`, `subject-math`, `blog`, `specs`) has a README/CI-comment describing
   its own independent publish step (mirroring the existing inline comments in
   `app/.github/workflows/ci-cd.yml` documenting the current deploy step) — this is the artifact
   SC-007 measures ("a maintainer unfamiliar with the process can follow the documented
   process... without consulting anyone else").

## Full acceptance pass (SC-004, SC-005)

Run the full automated suite (lint, typecheck, test, coverage) across all four repos via each
repo's own `validate.sh`-equivalent (per `validate-before-commit` skill/[testing_before_commit]
convention already used on `app`) before considering this feature implementation-complete; SC-004
requires 100% of existing end-user-facing coverage to keep passing with no weakened assertions.
