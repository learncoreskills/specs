# Feature Specification: Parent Competency Reference

**Feature Branch**: `013-competency-reference`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "Add a read-only 'What your child will learn' competency reference to the parent area (/parent), sourced from docs/product/PRIMARY-SKILLS-FRAMEWORK.md: all competencies a child is expected to master, grouped by subject/domain (all domains A-T in the framework, not just mathematics), and within each subject broken down by grade (P, G1-G5). Purely informational/reference content for parents to browse. Per constitution v1.6.0's broadened exception, this may show the actual grade-tagged skill text for every domain, sourced verbatim from PRIMARY-SKILLS-FRAMEWORK.md as static reference content — but it must not be presented as this child's tracked progress, must not introduce new trackable competency/subject data model entries, mastery computation, or exercises for any non-mathematics domain. Only mathematics corresponds to competencies the app actually tracks elsewhere in the product. Must fit the parent screen without becoming overwhelming — collapsed/expandable per subject (and likely per grade within a subject) rather than a giant wall of text, so a parent can scan subjects at a glance and drill into grade-level detail only for what they care about. Matches the existing calm/professional parent-facing visual language (docs.css theme), not the playful child-facing one."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Browse what's expected, subject by subject (Priority: P1)

A parent in the parent area wants a plain answer to "what is my child supposed to be able to do
by their grade?" across every subject, not only mathematics. They open a new reference section,
see every subject listed by name, and can tell at a glance that this is a big list without being
confronted with all of it at once.

**Why this priority**: This is the entire feature — without it there is nothing to test or
deliver. Everything else is refinement of this core browsing experience.

**Independent Test**: Open the parent area, locate the competency reference, and confirm every
domain from `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` (Language & Literacy through General
Knowledge & Cultural Literacy) appears as a collapsed subject heading with no grade-level detail
visible yet.

**Acceptance Scenarios**:

1. **Given** a parent has opened the parent area, **When** they open the competency reference,
   **Then** they see a list of subject headings covering every domain in the framework, collapsed
   by default.
2. **Given** the reference is showing collapsed subject headings, **When** the parent counts what
   is on screen, **Then** no grade-level skill text is visible until a subject is expanded.

---

### User Story 2 - Drill into one subject's grade-by-grade skills (Priority: P1)

A parent wants to know specifically what a Grade 3 child is expected to be able to do in, say,
Geography. They find the Geography subject, expand it, and see the skills grouped under each
grade tier (Pre-school, Grade 1 … Grade 5), so they can read just the tier they care about instead
of an undifferentiated list.

**Why this priority**: Grouping by grade within a subject is what makes the reference usable
rather than just a long alphabetical dump — it is the second half of the core value proposition,
equally essential to a minimum viable version of this feature.

**Independent Test**: Expand any one subject and confirm its skills are presented under separate,
labeled grade tiers matching the framework's own tags (P, G1, G2, G3, G4, G5), with tiers that
have no items for that subject omitted rather than shown empty.

**Acceptance Scenarios**:

1. **Given** a collapsed subject heading, **When** the parent expands it, **Then** the subject's
   skills appear grouped under labeled grade tiers, in grade order.
2. **Given** an expanded subject, **When** the parent looks for a grade tier that the framework
   has no items for in that subject, **Then** no empty tier heading is shown for it.
3. **Given** one subject is expanded, **When** the parent expands a second subject, **Then** the
   first subject's detail does not need to be forced fully closed — both may be open — but the
   screen must remain scannable rather than turning into a continuous wall of text (see Success
   Criteria).

---

### User Story 3 - Tell reference content apart from real tracked progress (Priority: P2)

A parent who has already seen the mathematics advancement report and mastery percentages needs to
understand that the new reference's mathematics section reflects the same subject the app
actually tracks, while every other subject in the reference is general context only — not
something the app is measuring for their child yet.

**Why this priority**: Without this distinction, a parent could reasonably conclude the app is
tracking reading, science, money, etc., which is false and could mislead a parent about their
child's actual measured progress. It matters, but the reference is still useful without it being
pixel-perfect on day one, so it ranks below the two core browsing stories.

**Independent Test**: With the reference open, confirm the mathematics subject carries a visible
indication that it corresponds to what the app tracks elsewhere, while every other subject carries
a visible "reference only / not tracked" indication, and that this distinction is understandable
without needing to read a help article.

**Acceptance Scenarios**:

1. **Given** the reference is open, **When** the parent looks at the mathematics subject, **Then**
   it is visibly marked as connected to the app's real tracked progress.
2. **Given** the reference is open, **When** the parent looks at any non-mathematics subject,
   **Then** it is visibly marked as reference/context only, not tracked by the app.

---

### Edge Cases

- What happens when a parent has no active child profile? The reference is general knowledge, not
  child-specific, so it MUST remain reachable and useful even in the zero-profile state described
  in the existing parent area (see `ParentArea.tsx`'s "no active child profile" branch).
- What happens when a subject has very long skill text at some grade tiers (e.g. Mathematics or
  Language & Literacy, the two largest domains)? The layout MUST stay readable — wrapping text
  rather than truncating or horizontally scrolling — without the expanded section overwhelming the
  rest of the screen.
- What happens when the framework's pre-school ("P") tier has no items for a given subject? That
  tier is simply omitted for that subject, same as any other grade tier with nothing to show.
- What happens if a parent expands every subject at once? The screen becomes long (scrolling is
  expected and acceptable) but must not become disorganized — each subject and grade tier must stay
  clearly delimited so the parent can still tell where one ends and the next begins.
- What happens on a narrow (phone-width) viewport? Subject and grade groupings must still collapse
  and expand correctly and remain readable without horizontal scrolling.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The parent area MUST provide a "what your child will learn" competency reference,
  reachable from `/parent` without navigating away from the parent-facing area.
- **FR-002**: The reference MUST cover every subject/domain defined in
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` (all of domains A through T), not only mathematics.
- **FR-003**: The reference MUST group content first by subject, then within each subject by grade
  tier, using the framework's own tier tags (Pre-school baseline, Grade 1 through Grade 5).
- **FR-004**: Within a subject and grade tier, the reference MUST list the specific skill
  descriptions the framework assigns to that subject at that tier.
- **FR-005**: Subjects MUST be collapsed by default, showing only the subject name, so the initial
  view lists every subject without exposing grade-level detail until a parent chooses to see it.
- **FR-006**: A parent MUST be able to expand and collapse each subject independently to reveal or
  hide its grade-tier breakdown.
- **FR-007**: A grade tier with no skills defined for a given subject MUST NOT be displayed as an
  empty section for that subject.
- **FR-008**: The reference MUST visibly distinguish the mathematics subject (which corresponds to
  competencies the app actually tracks) from every other subject (which is reference/context only
  and not tracked by the app for any child).
- **FR-009**: The reference MUST be presented as general, child-independent reference material — it
  MUST NOT be framed as, mixed with, or imply a specific child's actual progress, mastery, or
  completion against any non-mathematics subject.
- **FR-010**: The reference MUST remain reachable and fully usable when no child profile is active,
  consistent with the parent area's existing no-profile state.
- **FR-011**: The reference content is read-only: it MUST NOT expose any control that records,
  checks off, saves, or otherwise persists a parent's or child's interaction with individual skill
  items.
- **FR-012**: The reference MUST use the parent area's existing calm/professional visual language,
  not the playful child-facing style.
- **FR-013**: The reference MUST remain legible and usable across phone, tablet, and desktop
  viewport widths, consistent with the product's responsive web/PWA target.

### Key Entities

- **Subject/Domain**: One top-level area of the competency reference (e.g. Mathematics, Language &
  Literacy, Money & Financial Literacy). Has a name and an ordered list of grade tiers.
- **Grade Tier**: A mastery-by-when grouping within a subject (Pre-school baseline, Grade 1 …
  Grade 5). Has a label and an ordered list of skill descriptions belonging to that subject at that
  tier. A subject may have no skills at a given tier.
- **Skill Description**: A single, concrete, observable statement of something a child can do,
  belonging to exactly one subject and one grade tier. Static reference text — not a trackable
  progress record.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent can reach the competency reference from the parent area in one navigation
  action (a single click/tap from `/parent`).
- **SC-002**: With the reference freshly opened and nothing expanded, a parent can see the full
  list of subject names without expanding anything — the collapsed view is not itself a wall of
  unlabeled text.
- **SC-003**: A parent looking for a specific subject and grade (e.g. "Geography, Grade 3") can
  find and read that subject's Grade 3 skills, and only that tier's skills, without also having to
  read unrelated subjects' or unrelated grades' full skill text.
- **SC-004**: Every domain and every grade-tagged skill item present in
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` is represented somewhere in the reference — no domain
  or tagged item is silently dropped.
- **SC-005**: In a short, unprompted look at the reference, a parent can correctly state which
  subject is the one the app actually tracks progress for, versus which are reference-only.

## Assumptions

- The reference content is a static snapshot derived from the current text of
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` at implementation time. Keeping it automatically in
  sync with future edits to that document is out of scope for this feature.
- "Collapsed by default, expand per subject" (and grade tiers visible once a subject is expanded)
  satisfies the "not too messy" requirement; a search/filter control is not required for this
  feature and can be considered a later enhancement if browsing alone proves insufficient.
- The reference is not child-specific: it does not read or depend on a specific child's currently
  selected grade (`useChildGrade`) or mastery data. A future enhancement could highlight a child's
  current grade tier, but this feature does not require it.
- The reference lives only in the parent area; it is not exposed anywhere in the child-facing
  practice loop.
- No printing or export capability is required for this feature, distinct from the existing
  advancement-report data export/import feature (011-parent-area-export-import).
