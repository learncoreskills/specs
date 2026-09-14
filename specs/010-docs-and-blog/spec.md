# Feature Specification: Documentation & Blog

**Feature Branch**: `010-docs-and-blog`

**Created**: 2026-09-14

**Status**: Draft

**Input**: User description: "Add a documentation section to the app, aimed at parents and
teachers rather than children. It has two parts: (1) a specs/docs area that displays the
project's specifications and documentation, and (2) a blog page that displays the project's blog
posts. It needs a professional, calm visual style distinct from the playful child-facing practice
loop, per the constitution's existing two-audience look-and-feel split."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Understand what the product does and how mastery is tracked (Priority: P1)

As a parent or teacher, I want to read the project's specifications and documentation from within
the app, so I can understand how the practice loop and mastery tracking actually work before
trusting it with my child's practice time.

**Why this priority**: This is the feature's core reason to exist — without a way to read the
underlying documentation, a parent/teacher has no way to evaluate the product's substance beyond
the marketing surface. It's the trust-building layer the constitution's two-audience split exists
for.

**Independent Test**: Can be tested by opening the documentation area and confirming the
project's specs/docs content renders legibly, is navigable (e.g. a list/index leading to
individual documents), and visually reads as calm/professional rather than playful.

**Acceptance Scenarios**:

1. **Given** a parent/teacher opens the documentation area, **When** the page loads, **Then**
   they see an index of the available specifications/documentation, distinguishable by topic.
2. **Given** a parent/teacher selects one document from the index, **When** it opens, **Then**
   its full content renders readably (headings, lists, code/requirement blocks preserved) in the
   professional visual style, not the child-facing playful one.
3. **Given** a specification describes a feature that is still planned/not yet built (a "Draft"
   status document), **When** it's displayed, **Then** it is clearly marked as such rather than
   presented as if it already exists in the product.

---

### User Story 2 - Follow development progress via the blog (Priority: P2)

As a parent or teacher, I want to read the project's blog posts from within the app, so I can see
how the product is progressing and what's recently changed.

**Why this priority**: Secondary to the core documentation trust-building goal — valuable for
engaged parents/teachers who want an ongoing view of progress, but not required for a first
evaluation of the product.

**Independent Test**: Can be tested by opening the blog page and confirming posts are listed
(most recent first) and each is individually readable.

**Acceptance Scenarios**:

1. **Given** a parent/teacher opens the blog page, **When** it loads, **Then** they see a list of
   posts ordered newest first, each showing at least a title and date.
2. **Given** a parent/teacher selects one post, **When** it opens, **Then** its full content
   renders readably in the professional visual style.

---

### User Story 3 - Move between documentation and the child's practice app without confusion (Priority: P3)

As a parent or teacher, I want a clear, obvious way to get from the documentation/blog area back
to (or into) the child-facing practice app, so the two audiences and their two visual styles never
blur together into one confusing screen.

**Why this priority**: A polish/wayfinding concern layered on top of User Stories 1 and 2 — the
documentation content is useful even with imperfect navigation, but poor wayfinding would
undermine the calm/professional impression the whole feature exists to create.

**Independent Test**: Can be tested by navigating from the documentation/blog area into the
practice app and back, confirming the visual style switches cleanly at the boundary with no
mixed-style intermediate state.

**Acceptance Scenarios**:

1. **Given** a parent/teacher is anywhere in the documentation or blog area, **When** they look
   for a way back to the practice app, **Then** a clearly-labeled way to do so is always visible.
2. **Given** a parent/teacher is in the child-facing practice app, **When** they look for the
   documentation/blog area, **Then** a way to reach it is discoverable without disrupting the
   child-facing screen's playful style.

---

### Edge Cases

- What happens when a specification or blog post is very long? Content must remain readable
  (e.g. scrollable, not truncated or clipped) rather than breaking the page layout.
- What happens when a document contains formatting the renderer doesn't recognize (unusual
  Markdown, broken links)? The renderer MUST NOT crash the page; unsupported content degrades to
  plain readable text rather than blocking the rest of the document.
- What happens when a specification has no plan/tasks yet (spec-only, per this project's own
  Draft-status specs)? It MUST still display with whatever sections it has, clearly marked as not
  yet planned/built (see User Story 1, AS-3).
- What happens if a specific piece of documentation/blog content fails to render (e.g. malformed
  source content bundled at build time)? That individual document MUST show a clear "couldn't be
  displayed" message rather than a blank page or a silent failure, and MUST NOT block the rest of
  the index or access to the child-facing practice app.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a documentation area, separate from the child-facing practice
  screens, that displays the project's specifications and documentation content.
- **FR-002**: System MUST provide an index/listing of available documentation content that lets a
  parent/teacher browse to an individual document.
- **FR-003**: System MUST render an individual document's full content in a readable form
  (headings, lists, emphasis, and requirement/code-style blocks preserved).
- **FR-004**: System MUST visually distinguish documentation describing a not-yet-built/planned
  feature from documentation describing a shipped one.
- **FR-005**: System MUST provide a separate blog page listing the project's blog posts ordered
  newest first, each showing at minimum a title and publish date.
- **FR-006**: System MUST let a parent/teacher open an individual blog post and read its full
  content in the same readable, professional style as the documentation area.
- **FR-007**: The documentation and blog area MUST use a visually calm, professional style,
  distinct from the child-facing practice loop's playful, game-like style (per the constitution's
  Product Constraints on the two-audience look-and-feel split).
- **FR-008**: System MUST provide a clearly-labeled way to navigate between the
  documentation/blog area and the child-facing practice app in both directions.
- **FR-009**: System MUST source its documentation and blog content by bundling it into the app
  at build time from the `specs` and `blog` repos' existing content — not by fetching it at
  runtime from a live source, and not by hand-duplicating it into the app repo. This keeps the
  documentation area working fully offline, consistent with this project's client-only
  architecture (ADR-0006), at the cost of content only updating on the next app deploy.
- **FR-010**: The documentation area MUST display every specification under `specs/`, regardless
  of status — including Draft/future-phase specs (e.g. `007-printable-worksheets`,
  `008-teacher-mode`) — each clearly marked shipped vs planned (per FR-004), plus every narrative
  document under `docs/product/` (vision and curriculum) and `docs/architecture/` (architecture
  overview and individual decision records) as supporting context.
- **FR-011**: The documentation/blog area MUST be reachable independent of, and before, the
  existing child-profile gate that the practice app requires (per `009-v1-app-shell`) — a
  prospective parent/teacher can read it without first creating a child profile.

### Key Entities

- **DocumentationEntry**: one piece of specs/docs content displayed in the documentation area —
  a title, a status (e.g. shipped vs planned/draft), and its renderable content.
- **BlogPost**: one blog entry — a title, a publish date, and its renderable content.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent/teacher can locate and open any given specification or blog post from the
  documentation/blog entry point in 3 clicks or fewer.
- **SC-002**: 100% of Draft/not-yet-built specifications shown in the documentation area are
  visibly marked as such, verifiable without reading the full document.
- **SC-003**: In a side-by-side comparison, the documentation/blog area and the child-facing
  practice screens are visually distinguishable as belonging to two different audiences (calm/
  professional vs playful/game-like) without needing to read any text.
- **SC-004**: A parent/teacher can navigate from the documentation/blog area into the practice app
  and back at least once without landing on a broken or blank page.

## Assumptions

- The documentation/blog area targets parents/teachers only; it is not translated into a
  child-friendly reading level and is not part of the child-facing practice loop's own navigation
  flow (Constitution Principle I: the core loop stays exercise-first, not documentation-gated).
- Markdown (or an equivalent lightweight markup already used by the `specs`/`blog` repos) is the
  source format for documentation/blog content, since that's what both repos already use.
- This feature displays existing `specs`/`blog` repo content as-is; it does not add new
  authoring/editing tools for that content inside the app itself.
- No search functionality is required for v1 of this feature — a browsable index is sufficient at
  the current, modest content volume.
- Because content is bundled at build time (FR-009), the `app` repo's CI build needs read access
  to the `specs` and `blog` repos' content at build time; this is a new build-time dependency this
  feature introduces, not something any prior V1 feature required.
- Reaching the documentation/blog area before the child-profile gate (FR-011) means the app's
  entry screen gains a landing/navigation layer above `009-v1-app-shell`'s existing
  profile-gated shell, rather than the profile gate remaining the very first thing every visitor
  sees.
