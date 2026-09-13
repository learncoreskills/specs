# Feature Specification: Teacher Mode (One-Shot Classroom Sessions)

**Feature Branch**: `008-teacher-mode`

**Created**: 2026-09-13

**Status**: Draft (Phase 6 — not MVP-blocking)

**Input**: User description: "Supports a teacher generating and printing the same exercise for a whole class, then entering or scanning results for a class report."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Run a one-shot classroom exercise session (Priority: P1)

As a teacher, I want to generate the same exercise for my whole class, print worksheets for every
child, and get a simple class report once results are in, without setting up a persistent
classroom/roster system.

**Why this priority**: This is the entire feature scope — a lightweight, one-shot session, not
ongoing classroom management.

**Independent Test**: Can be fully tested by creating a session for N mock students, generating N
worksheets from one plugin, entering results for each, and confirming a class report is produced.

**Acceptance Scenarios**:

1. **Given** a teacher creates a session for N children, **When** worksheets are generated,
   **Then** N printable worksheets are produced from the same exercise plugin/tier (via
   `specs/007-printable-worksheets/spec.md`).
2. **Given** results entered for each child in the session, **When** the session is finalized,
   **Then** a class report summarizing per-child and aggregate results is produced.

---

### Edge Cases

- What happens if results are entered for only some of the N children? The class report must
  reflect only the children with entered results, clearly distinguishing them from children with
  no results yet, rather than treating missing results as zero/incorrect.
- What happens after the session ends — is any roster retained? No persistent
  classroom/roster system is in scope; the session and its children exist only for that one-shot
  use (see Out of Scope).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST let a teacher create a one-shot session — not a persistent
  classroom/roster system.
- **FR-002**: System MUST generate the same exercise (via
  `specs/004-exercise-plugin-engine/spec.md`) for N children in a session.
- **FR-003**: System MUST produce printable worksheets for the session, via
  `specs/007-printable-worksheets/spec.md`.
- **FR-004**: System MUST support entering results per child in the session.
- **FR-005**: System MUST produce a simple class report summarizing per-child and aggregate
  results once results are entered.

### Key Entities

- **ClassSession**: one-shot, non-persistent grouping of N children, one exercise/tier, and their
  entered results.
- **ClassReport**: per-child and aggregate summary derived from a ClassSession's entered results.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A teacher can go from creating a session to a printed worksheet set for N children
  without configuring a roster or classroom entity.
- **SC-002**: A class report accurately reflects entered results for every child who has them, and
  clearly flags any child in the session without results yet.

## Assumptions

- N (class size) has no enforced upper bound in this spec; any practical limit is a UI/printing
  concern, not a requirement here.

## Out of Scope

- Full school/classroom management (rosters, ongoing class tracking).
- Automatic photo-based scanning (future, shared with `specs/007-printable-worksheets/spec.md`).

## Related

- `specs/004-exercise-plugin-engine/spec.md`
- `specs/007-printable-worksheets/spec.md`
- `specs/006-accounts-privacy/spec.md`
