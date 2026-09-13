# Feature Specification: Accounts, Multiple Children & Privacy

**Feature Branch**: `006-accounts-privacy`

**Created**: 2026-09-13

**Status**: Draft — **User Story 1 and FR-001/FR-002 are required for V1** (see V1 Scope below);
the rest of this spec (minimal-data fields beyond a name, export/import, deletion) remains Phase 3
and is not V1-blocking.

**Input**: User description: "Defines parent/child account structure, support for multiple children per family, and the minimal-data/GDPR-aligned privacy approach."

## V1 Scope

Mixing two children's progress into one mastery log is a correctness bug, not a polish gap — a
family with more than one child (a real, immediate case, not a hypothetical) would get meaningless
mastery percentages on day one. So, unlike the rest of this spec, **multiple named local
profiles with fully separate per-child data is pulled forward into V1**:

* Required for V1: creating more than one local child profile on a device, switching between them,
  and each child's mastery-signal log (`specs/003-mastery-engine/spec.md`) and exercise sessions
  being scoped to the active profile only — User Story 1, FR-001, FR-002 below.
* A profile needs *some* label to distinguish it in the switcher — practically, an alias/name
  (which can be a nickname, not necessarily a real name) is required at creation for V1, even
  though FR-003 correctly keeps it an optional *personal-data* field (i.e. it need not be the
  child's real name, and no other field is required alongside it).
* Deferred past V1 (Phase 3, as originally scoped): country, age/age band, export/import,
  deletion flows, and any distinct "parent account" concept beyond an implicit on-device profile
  list — see FR-003, FR-006, FR-007 and User Story 2 below.
* **Architecture note**: per `docs/architecture/decisions/0006-client-only-architecture.md`,
  there is no backend at all — profile switching and per-profile data isolation are entirely a
  client-side concern (separate local-storage namespaces in the React app). This spec's
  requirements below are all about client-side/local behavior; there is no backend work implied by
  this spec.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Manage multiple children on one device for free (Priority: P1)

As a parent, I want to create and switch between profiles for each of my children on this device,
without paying extra per child, so my whole family can use the app.

**Why this priority**: Per Constitution Principle VIII (Free Core, Paid Convenience), multiple
children must be free; this is a direct product requirement, not a nice-to-have.

**Independent Test**: Can be fully tested by creating several child profiles under one local
parent profile and confirming each has independent progress with no payment gate.

**Acceptance Scenarios**:

1. **Given** a device with one parent profile, **When** the parent adds a second child, **Then**
   no payment or upgrade is required.
2. **Given** two child profiles on the same device, **When** switching between them, **Then**
   each child's progress remains fully separate.

---

### User Story 2 - Minimal personal data collected (Priority: P2)

As a parent, I want the app to ask for as little personal information about my child as possible,
so I'm comfortable letting them use it.

**Why this priority**: Direct GDPR-alignment and trust requirement (Constitution Principle IV);
secondary to first having profiles to apply the constraint to.

**Independent Test**: Can be tested by attempting to create a child profile with only the allowed
fields and confirming no other field is required.

**Acceptance Scenarios**:

1. **Given** the child profile creation flow, **When** a parent fills it in, **Then** only an
   optional username/alias, country, and age/age band (where appropriate) can be entered — no
   other personal data field exists to fill in.
2. **Given** a child profile, **When** it is exported, **Then** the export contains only that
   minimal data plus progress data, never anything else.

---

### Edge Cases

- What happens if a parent wants to delete a child profile? Deletion must remove that child's
  local data entirely, consistent with GDPR data-minimization/deletion principles.
- What happens to a child's data if the app/device is uninstalled without exporting first? Local
  data is lost — this is the expected tradeoff of local-first storage and must be communicated to
  the parent (export/backup UX), not a bug to fix in this spec.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST support a parent profile as a local, on-device profile — no
  signup/login flow in MVP (see Decisions below).
- **FR-002**: System MUST support multiple child profiles per parent profile, free of charge.
- **FR-003**: Child profile fields MUST be limited to: optional username/alias, country, and
  age/age band where appropriate — no other personal data field.
- **FR-004**: Any public-facing profile (if one exists) MUST NOT expose identifying information
  beyond what FR-003 allows.
- **FR-005**: Any future leaderboard/comparison feature MUST use aliases or generated identifiers,
  never a child's real name.
- **FR-006**: The data model MUST align with GDPR principles: data minimization, and the ability
  to export and delete a child's data.
- **FR-007**: Progress data MUST be exportable and importable per child, consistent with the
  local-first storage principle in `docs/architecture/ARCHITECTURE.md`.

### Key Entities

- **ParentProfile**: local, on-device profile; owns one or more ChildProfiles.
- **ChildProfile**: optional alias, country, age/age band, and a reference to that child's
  progress/mastery data (defined in `specs/003-mastery-engine/spec.md`).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent can create an additional child profile in under a defined number of steps
  [NEEDS CLARIFICATION: exact UX step budget not yet defined — this is a UI concern deferred past
  this spec] with zero payment prompts.
- **SC-002**: 100% of child profile fields collected match the FR-003 allowlist — no additional
  personal data field exists anywhere in the profile flow.
- **SC-003**: A child's exported data can be re-imported on another device and reproduce identical
  mastery percentages.

## Assumptions

- **No server/auth in MVP.** A "parent account" is purely a local, on-device profile
  (create/switch/manage children on this device) — no login, no backend. This matches
  Constitution Principle IV (Local-First Privacy). A real server-side account only arrives with
  premium cloud sync, later, and is out of scope for the MVP requirements above.

## Out of Scope

- Teacher/classroom accounts (see `specs/008-teacher-mode/spec.md`).
- Cloud sync implementation (premium feature, later).
- UI/visual design of profile management and any parent-facing dashboard — see
  `docs/product/vision.md` ("Look & feel") for the target design intent (calm, professional,
  distinct from the child-facing practice loop) once this is scoped.

## Related

- `docs/architecture/ARCHITECTURE.md`
- `docs/product/vision.md`
- `specs/008-teacher-mode/spec.md`
