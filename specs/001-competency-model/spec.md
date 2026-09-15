# Feature Specification: Competency Model

**Feature Branch**: `001-competency-model`

**Created**: 2026-09-13

**Status**: Draft

**Input**: User description: "Define the core data model representing a 'competency' — the atomic unit of knowledge/skill that the mastery system tracks per child. This underlies every other system (exercises, mastery, levels, curriculum)."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Stable target for mastery tracking (Priority: P1)

As the mastery engine, I need a stable competency identifier and a shared difficulty-grade scale
to record and query a child's progress against, so mastery percentages are comparable and
consistent over time and across the exercise plugins that train the same competency.

**Why this priority**: Nothing else in the system (exercise plugins, mastery engine, daily
practice, curriculum content) can be built until competencies exist as an addressable, stable
concept. This is the foundation the whole build order depends on.

**Independent Test**: Can be fully tested by defining a handful of competencies with mock grades,
recording mock mastery signals against them, and confirming the records reference a competency +
grade pair unambiguously with no collisions.

**Acceptance Scenarios**:

1. **Given** a competency `math.addition.mental` with 5 grades, **When** a mastery signal is
   recorded against grade 3, **Then** it is stored against that exact competency+grade pair.
2. **Given** a competency with prerequisite competencies listed, **When** the recommendation
   logic reads it, **Then** it can use those prerequisites as a hint without being blocked from
   letting a child attempt the competency directly.

---

### User Story 2 - Subject- and language-agnostic authoring (Priority: P2)

As a curriculum author, I need to express a competency in a subject-agnostic, multilingual way,
so new subjects and languages can be added later without redesigning the model.

**Why this priority**: The product's long-term goal spans multiple subjects and languages; this
must be true from the first competency defined, or the model will need a breaking redesign later.

**Independent Test**: Can be tested by adding a competency for a hypothetical second subject
(e.g. "science") and a second language, and confirming no change to the model/schema is needed.

**Acceptance Scenarios**:

1. **Given** the competency model, **When** a new subject is introduced, **Then** no changes to
   the competency schema are required.
2. **Given** a competency's display name, **When** the UI locale changes, **Then** the name is
   resolved via translated content rather than being hardcoded to the identifier.

---

### Edge Cases

- What happens when two competencies list each other as mutual/circular prerequisites? The model
  must allow this to be detected and rejected at content-authoring time, not silently accepted.
- How does the system handle a competency with only 1 grade versus the typical 5? The model must
  not assume every competency has the same grade count.
- What happens if a competency has zero prerequisites? This is the normal case for foundational
  competencies (e.g. single-digit number sense) and must not require a placeholder value.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST assign every competency a unique, permanent, human-readable identifier
  (slug, e.g. `math.addition.mental`) that is never reused for a different meaning once assigned.
- **FR-002**: System MUST store a competency's human-readable name/description as translatable
  content, never as a hardcoded string baked into the identifier or data model.
- **FR-003**: System MUST associate every competency with exactly one subject (e.g.
  "mathematics").
- **FR-004**: System MUST associate every competency with a target Grade (1–5).
- **FR-005**: System MUST allow a competency to declare zero or more prerequisite competencies.
  Prerequisites are a soft recommendation signal only (consumed by
  `specs/005-daily-practice/spec.md`) and MUST NEVER hard-block a child from attempting a
  competency directly.
- **FR-006**: System MUST represent a competency's difficulty as a small, fixed integer grade
  scale (1..N, typically N=5), owned by the competency itself. Exercise plugins map their own
  question-generation logic onto this shared scale rather than inventing their own (see
  `specs/004-exercise-plugin-engine/spec.md`).
- **FR-007**: System MUST support competencies forming a tree/graph without assuming linear
  progression — a child MAY work on multiple competencies in parallel.
- **FR-008**: System MUST NOT be structurally limited to the mathematics subject.

### Key Entities

- **Competency**: unique id (permanent slug), translatable name/description, subject reference,
  target Grade (1–5), grade count (1..N), zero or more prerequisite competency ids.
- **Subject**: id, translatable name — the grouping a competency belongs to (mathematics is the
  first and only subject built).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A new competency can be added to the curriculum content without any code change to
  the mastery engine or exercise plugin engine.
- **SC-002**: Every competency in the mathematics curriculum defined so far can be expressed using
  this model with no schema change.
- **SC-003**: Prerequisite data can be read by recommendation logic with zero observed cases of it
  blocking direct access to a competency.

## Assumptions

- Competency ID stability across curriculum versions or national curricula is not a real
  constraint yet — only one subject and one curriculum currently exist. Revisit ID
  versioning only if/when a second curriculum or national variant is introduced.
- Prerequisites are informational/recommendation input only; see Constitution Principle III
  (Progressive, Non-Linear Difficulty) in `.specify/memory/constitution.md`.

## Execution Architecture

This spec defines the model contract, independent of implementation language. Per
`docs/architecture/decisions/0006-client-only-architecture.md`, it is implemented as an
independent TypeScript package (`packages/core/competency-model`) imported directly by the
React app — no network call, no separate backend. Competency names/descriptions are exposed as
translation keys, resolved client-side by react-i18next (ADR-0007).

## Out of Scope

- The actual mathematics competency tree content (tracked in `docs/product/CURRICULUM.md`).
- Mastery calculation logic (see `specs/003-mastery-engine/spec.md`).

## Related

- `docs/product/CURRICULUM.md`
- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
