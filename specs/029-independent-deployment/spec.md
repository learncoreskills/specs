# Feature Specification: Independent Deployment of Framework, Subjects, Blog, and Docs

**Feature Branch**: `029-independent-deployment`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "now i have a main site, with subjects. each subject will start to
become pretty big. the easier would be to see each subject as its own project. we should be able
to deploy the framework and then deploy new subjects as plugins (the framework should not be
deployed to take into account new subjects). blog, parent area, and documentation can also be
seen as independent projects."

## Clarifications

### Session 2026-09-16

- Q: When the deployed framework discovers a subject at runtime (FR-002), should a visitor's
  browser ever need to fetch that subject's code/content live over the network as a separate
  step (with a possible loading/unavailable state), or should the framework always end up
  serving a fully self-contained, pre-composed site so a visitor never sees a subject-loading
  step? → A: Live client-side fetch — the framework shell loads first and renders immediately;
  each subject's bundle/content is then fetched by the browser at runtime (e.g. on navigating to
  that subject), with a visible brief loading state and a visible "unavailable" state on
  failure, consistent with the edge cases already in this spec.

## User Scenarios & Testing *(mandatory)*

<!--
  This is a foundational/infrastructure feature: no new end-user-facing behavior is required
  beyond what already works today (mathematics practice, the parent area, the blog, the docs
  area). Its "users" are the people who ship this product going forward — the maintainer
  publishing a subject, a blog post, or a docs update — and, transitively, the site visitors who
  must see no regression in what already works. Each story is independently testable and
  independently valuable groundwork toward "add a subject without touching the framework".
-->

### User Story 1 - Publish the framework without any subject baked in (Priority: P1)

As the maintainer, I want to build and deploy the core framework (navigation, practice-session
engine, mastery tracking, profiles/preferences, parent-area chrome) on its own, with no specific
subject's code compiled into that build, so that the framework's own release cadence is
independent of any subject's release cadence.

**Why this priority**: Every other story depends on the framework being able to exist, and be
deployed, without a subject compiled in. Until this is true, "deploy a subject independently"
and "deploy the framework independently" are both impossible — this is the load-bearing change.

**Independent Test**: Can be fully tested by producing a framework build/deployment containing
zero subject-specific code, and confirming the deployed framework starts, renders its shell
(navigation, profile switching, parent area) without error, and correctly reports "no subjects
available" rather than crashing or showing stale/hardcoded subject content.

**Acceptance Scenarios**:

1. **Given** the framework is built and deployed with no subjects deployed alongside it, **When**
   a visitor loads the site, **Then** the framework shell (navigation, profile/child switching,
   parent area) renders and becomes usable immediately, without waiting on or attempting any
   subject fetch, and communicates that no subjects are currently available, without error.
2. **Given** a change made only inside the framework's own code, **When** it is deployed,
   **Then** no subject's own code, content, or deployed artifact needs to be rebuilt or
   redeployed for that change to take effect.

---

### User Story 2 - Publish a subject without redeploying the framework (Priority: P1)

As the maintainer, I want to deploy the mathematics subject (and, later, any additional subject)
as a self-contained addition to an already-deployed framework, so that adding, updating, or
eventually removing a subject never requires rebuilding or redeploying the framework itself.

**Why this priority**: This is the concrete capability the user asked for — "deploy new subjects
as plugins" — and the reason this feature exists: subjects are expected to grow large, and
today's coupling means every subject change forces a full site rebuild/redeploy. Tied at P1 with
Story 1 because neither is independently valuable without the other; together they are the
minimum slice that proves "framework and subject deploy independently."

**Independent Test**: Can be fully tested by deploying the already-published framework once, then
publishing the mathematics subject as a separate deployment step, and confirming: (a) the
framework did not need to be rebuilt or redeployed to pick it up, (b) a visitor loading the site
after both steps sees mathematics practice working exactly as it does today (same subjects list
entry, same practice session behavior, same mastery tracking, same syllabus/competency reference
content), and (c) publishing an update to the mathematics subject alone (e.g. new practice
content) again requires no framework rebuild/redeploy.

**Acceptance Scenarios**:

1. **Given** the framework is already deployed with no subjects present, **When** the mathematics
   subject is deployed as a separate step, **Then** it becomes available to visitors without any
   framework rebuild or redeploy: the framework shell continues to render immediately, and
   navigating into mathematics triggers a live fetch of its bundle/content, showing a brief
   loading state and then the practice UI.
2. **Given** the mathematics subject is deployed and in use, **When** it is updated and
   redeployed on its own, **Then** a visitor sees the update and the framework's own deployed
   version/build is untouched.
3. **Given** mathematics is deployed as a subject, **When** a visitor practices mathematics
   end-to-end (selecting the subject, completing a practice session, viewing syllabus/competency
   reference and the parent-area advancement report), **Then** the experience and recorded
   mastery data are identical to today's single-build site.
4. **Given** a hypothetical second subject were deployed alongside mathematics, **When** both are
   present, **Then** the framework requires no code change to list, route to, and run either one
   — only the act of deploying that subject's own artifact.

---

### User Story 3 - Publish the blog independently (Priority: P2)

As the maintainer, I want to publish the blog as its own deployable unit, so that adding or
editing a blog post never requires rebuilding or redeploying the framework or any subject.

**Why this priority**: Lower risk than Stories 1-2 (the blog is read-only content, not executable
plugin code), but still one of the four areas the site's coupling problem names explicitly, and
the blog already updates on a near-daily cadence today, making it the area where the current
"rebuild everything for one new post" cost is most frequently paid.

**Independent Test**: Can be fully tested by publishing a new blog post as its own deployment
step, without rebuilding or redeploying the framework or the mathematics subject, and confirming
the new post appears (title, summary, full content, publish-date ordering) alongside all existing
posts exactly as today's single-build blog listing/detail views do.

**Acceptance Scenarios**:

1. **Given** the framework and blog are both already deployed, **When** a new blog post is
   published, **Then** it appears in the blog listing and its own detail view without any
   framework rebuild/redeploy.
2. **Given** the blog's existing content and behavior (listing, summaries, per-post view,
   ordering by date), **When** the blog becomes its own deployable unit, **Then** none of that
   observable behavior changes for a visitor.

---

### User Story 4 - Publish the docs / parent-facing documentation area independently (Priority: P2)

As the maintainer, I want to publish the docs / parent-facing product documentation area as its
own deployable unit, so that documentation updates never require rebuilding or redeploying the
framework, a subject, or the blog.

**Why this priority**: Same category of value as Story 3 (independent content publishing) and
grouped at the same priority; ranked after the subject stories because docs update less
frequently today than either the subject or the blog, so the coupling cost, while real, is paid
least often.

**Independent Test**: Can be fully tested by publishing a documentation update as its own
deployment step, without rebuilding or redeploying the framework, any subject, or the blog, and
confirming the updated docs content appears in the docs area exactly as today's single-build docs
views show it.

**Acceptance Scenarios**:

1. **Given** the framework and docs area are both already deployed, **When** a docs update is
   published, **Then** it appears in the docs area without any framework, subject, or blog
   rebuild/redeploy.
2. **Given** the docs area's existing content and behavior, **When** it becomes its own
   deployable unit, **Then** none of that observable behavior changes for a visitor.

---

### Edge Cases

- What does a visitor see if the framework is deployed but a subject fails to deploy or is
  temporarily unavailable (e.g. a stale or broken subject artifact)? The framework MUST show the
  loading state (per FR-002a) while the fetch is in flight, then degrade to reporting that
  subject as unavailable rather than crashing the whole site or showing another subject's or
  stale content in its place.
- What happens if a subject's live fetch (per FR-002) is slow or never resolves (e.g. a network
  stall)? The visitor MUST continue to see the loading state (never a blank screen or a frozen
  framework shell) and MUST eventually see an unavailable state rather than waiting indefinitely
  with no feedback; the specific timeout threshold is a planning-phase decision.
- What happens if two independently-deployed pieces (e.g. the framework and a subject) are built
  from incompatible versions of whatever contract connects them? This MUST be detectable (the
  framework MUST recognize an incompatible subject and refuse to load it with a clear
  unavailable/incompatible signal) rather than silently misbehaving at runtime.
- What happens to a family's already-recorded mastery/profile data (local-first, per Constitution
  Principle IV) when the site moves from one deployed artifact to several? It MUST remain
  intact and readable exactly as before — this restructure MUST NOT change where or how progress
  data is stored on the visitor's device.
- What happens if the blog or docs area is deployed but the framework is not yet deployed (or vice
  versa), e.g. during a rollout? Each independently-deployed area MUST fail gracefully on its own
  (e.g. blog/docs remain reachable and functional even if a framework deploy is mid-rollout, and
  the framework's own shell does not hard-fail merely because blog or docs content is momentarily
  unavailable).
- What happens to a direct/bookmarked/shared link into a subject's practice session, a specific
  blog post, or a docs page once these are split into independent deployments? Every such link
  that works today MUST continue to resolve to the same content after the restructure — this
  feature MUST NOT break existing URLs.
- How does the system handle a subject that is deployed but was built against an older version of
  the framework contract than what the live framework currently implements? Same as the
  version-incompatibility case above: it MUST be a detected, reported "unavailable/incompatible"
  state, not undefined runtime behavior.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The framework (navigation, practice-session engine, mastery tracking,
  profiles/preferences, parent-area chrome) MUST be independently buildable and deployable
  without any specific subject's code or content included in that build.
- **FR-002**: The framework MUST be able to discover and load any number of independently
  deployed subjects (zero, one, or more) at runtime without requiring the framework's own build
  to enumerate or reference them in advance. The framework shell (navigation, profile/child
  switching, parent area) MUST render and become usable before any subject's own code/content is
  fetched; a subject's code/content MUST be fetched by the visitor's browser as a separate,
  visible step (e.g. on navigating into that subject), not pre-composed into the framework's own
  delivered artifact.
- **FR-002a**: While a subject's code/content is being fetched, the visitor MUST see a clear
  loading state for that subject rather than a blank screen, a frozen framework shell, or another
  subject's content.
- **FR-003**: Each subject (mathematics today) MUST be independently buildable and deployable as
  a self-contained unit, separately from the framework and from any other subject.
- **FR-004**: Deploying a new subject MUST NOT require rebuilding or redeploying the framework or
  any other already-deployed subject.
- **FR-005**: Updating an already-deployed subject MUST NOT require rebuilding or redeploying the
  framework or any other subject.
- **FR-006**: The blog MUST be independently buildable and deployable as its own unit, separate
  from the framework and from any subject; publishing a blog post MUST NOT require rebuilding or
  redeploying the framework or any subject.
- **FR-007**: The docs / parent-facing product documentation area MUST be independently buildable
  and deployable as its own unit, separate from the framework, any subject, and the blog;
  publishing a docs update MUST NOT require rebuilding or redeploying the framework, any subject,
  or the blog.
- **FR-008**: The contract connecting the framework to a subject (what a subject exposes, and
  what the framework provides to it) MUST be stable and versioned, so the framework can detect
  whether a deployed subject is compatible with it.
- **FR-009**: When the framework encounters a subject it cannot load (missing, unavailable, or
  built against an incompatible contract version), it MUST report that subject as unavailable to
  the visitor rather than crash, silently omit it without explanation, or show another subject's
  content in its place.
- **FR-010**: This restructure MUST NOT change any already-shipped end-user-facing behavior of
  the framework shell, the mathematics subject's practice/mastery/syllabus experience, the parent
  area, the blog, or the docs area — the visible product after this feature ships MUST match the
  visible product before it, subject to FR-011.
- **FR-011**: This restructure MUST NOT change where or how a family's local progress/profile
  data is stored on the visitor's device (Constitution Principle IV, Local-First Privacy);
  existing locally-stored data MUST remain valid and readable after the restructure.
- **FR-012**: Every URL that resolves to a specific piece of content today (a subject's practice
  session or syllabus page, a specific blog post, a specific docs page) MUST continue to resolve
  to the same content after the restructure.
- **FR-013**: The mathematics subject MUST be migrated to the new independently-deployable subject
  packaging as this feature's proof that the architecture works end-to-end; no new subject beyond
  mathematics MUST be introduced by this feature (Constitution Product Constraints: mathematics
  remains the only subject with real tracked content and data until deliberately brought into
  scope by its own feature).
- **FR-014**: The existing blog and docs content (as already published in the sibling `blog` and
  `specs` repos) MUST be the content used to prove independent blog/docs deployment; this feature
  MUST NOT require rewriting or restructuring that content beyond what independent deployability
  itself demands (e.g. a build/publish step), consistent with this being an infrastructure
  feature, not a content redesign.
- **FR-015**: The process for publishing a new subject, a blog post, or a docs update after this
  feature ships MUST be documented clearly enough that the maintainer can carry it out as a
  repeatable, independent deployment step, distinct from a framework release.

### Key Entities

- **Framework deployment**: The independently deployed core shell — navigation, practice-session
  engine, mastery tracking, profiles/preferences, and parent-area chrome — with no subject
  compiled in, capable of discovering subjects at runtime.
- **Subject deployment**: An independently built and deployed self-contained unit (mathematics
  today) exposing itself to the framework through the stable subject contract (FR-008); the unit
  a "new subject as a plugin" refers to.
- **Subject contract**: The stable, versioned boundary between the framework and a subject
  deployment — what a subject must expose for the framework to discover, load, route to, and run
  it, and what the framework guarantees a subject can rely on.
- **Blog deployment**: The independently built and deployed blog area (listing and per-post
  views) sourced from the existing `blog` repo's content.
- **Docs deployment**: The independently built and deployed docs / parent-facing documentation
  area sourced from the existing documentation content.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: The framework can be built and deployed with zero subjects present and renders a
  working, error-free shell reporting no subjects available.
- **SC-001a**: The framework shell becomes interactive without waiting on any subject fetch, and
  navigating into a deployed subject shows a visible loading state followed by that subject's
  content, measured against the existing single-build site's own load time as the baseline (no
  perceptible regression in shell interactivity).
- **SC-002**: After the framework is deployed once, the mathematics subject can be deployed,
  updated, and redeployed any number of times without a single framework rebuild or redeploy —
  verified by a deploy log/trail showing subject-only deploys with no corresponding framework
  deploy.
- **SC-003**: A blog post and a docs update can each be published through their own deployment
  step with zero framework, subject, or (for docs) blog rebuilds/redeploys involved.
- **SC-004**: 100% of existing automated end-user-facing test coverage for the framework shell,
  mathematics practice/mastery/syllabus, the parent area, the blog, and the docs area continues
  to pass after the restructure with no weakened assertions attributable to this feature.
- **SC-005**: A manual run-through of the full mathematics practice experience, the parent area
  (advancement report, competency reference, export/import), the blog, and the docs area shows
  behavior and displayed content identical to before the restructure.
- **SC-006**: Every pre-existing URL sampled from the subjects, blog, and docs areas resolves to
  the same content after the restructure as before it.
- **SC-007**: A maintainer unfamiliar with the pre-restructure deploy process can follow the
  documented publishing process (FR-015) to deploy a subject-only change, a blog-only change, and
  a docs-only change, each without consulting anyone else.

## Assumptions

- This feature is architectural/infrastructural: it changes how the framework, subjects, blog,
  and docs are built and deployed, not what any of them look like or do today. "Done" means the
  same product, split into independently deployable pieces, not a new product.
- Per Constitution Product Constraints, mathematics remains the only subject carrying real
  tracked content and mastery data; this feature proves the subject-plugin architecture using
  mathematics as the one real example, and does not itself introduce a second subject.
- The parent area (advancement report, competency reference, export/import, profile/child
  switching) is treated as part of the framework deployment (Key Entities: "Framework
  deployment"), not as a fifth independently-deployed unit, since it is generic chrome over
  subject data rather than subject-specific content — consistent with the existing componentry
  investigated in `specs/026-web-domain-separation`, where everything under
  `components/parent/` except one file is already subject-agnostic. If a future need arises to
  deploy the parent area separately from framework navigation/practice chrome, that would be a
  new feature.
- Local-first data storage and privacy guarantees (Constitution Principle IV) are unaffected:
  this feature is about how code/content is built and served, not about where or whether progress
  data is stored on-device.
- The existing three-repo `specs` → `app` → `blog` feature workflow (Constitution, Development
  Workflow) continues to govern how this feature itself is specified, implemented, and written up
  — it is not superseded by the deployable-units split it introduces into the product's runtime
  architecture.
- "Independently deployable" is judged by observable deploy behavior (a change to one area does
  not require rebuilding/redeploying another) and by the automated/manual verification named in
  Success Criteria, not by any specific hosting technology, repo layout, or build tool — those are
  implementation decisions for the planning phase, not this spec.
- The existing mathematics content, blog posts, and docs content already published today are
  reused as-is (FR-014); no content rewrite is in scope.
