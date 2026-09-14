# Feature Specification: Parent Area — Advancement Report & Data Export/Import

**Feature Branch**: `011-parent-area-export-import`

**Created**: 2026-09-14

**Status**: Draft

**Input**: User description: "next feature i would like is maybe a parent area where we can see
the advancement report (a place holder maybe now) and also something so we can export / import
all the info regarding a child (and reimport in another device). note the format should not
change to often so that when we export, if there is a new version its kinda compatible and can
import."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See the active child's advancement at a glance (Priority: P1)

As a parent, I want a parent-facing area that shows the active child's current mastery
per competency, so I can check how they're progressing without digging through the
child-facing practice screens.

**Why this priority**: This is the feature's core reason to exist — a dedicated,
calm/professional home for parent-facing information (per the constitution's two-audience
look-and-feel split), distinct from the playful practice loop. Without it, mastery data
computed by the existing mastery engine (`specs/003-mastery-engine`) has nowhere parent-facing
to surface.

**Independent Test**: Can be tested by opening the parent area for a child with existing mastery
signals and confirming real per-competency mastery percentages are shown, sourced from the same
mastery engine used elsewhere in the app.

**Acceptance Scenarios**:

1. **Given** a parent opens the parent area for the active child, **When** the advancement report
   loads, **Then** it shows that child's current mastery percentage for each competency they have
   recorded signals for, computed by the existing mastery engine.
2. **Given** the active child has no recorded mastery signals yet, **When** the advancement report
   loads, **Then** it shows a clear "no progress yet" state rather than an error or blank screen.
3. **Given** a parent is in the child-facing practice app, **When** they look for the parent area,
   **Then** a clearly-labeled way to reach it is discoverable without disrupting the child-facing
   screen's playful style.

---

### User Story 2 - Move a child's progress to another device (Priority: P1)

As a parent, I want to export a child's profile and progress to a file and import it on another
device, so switching devices (or reinstalling) doesn't lose that child's mastery history.

**Why this priority**: Directly fulfills FR-006/FR-007 and SC-003 of
`specs/006-accounts-privacy/spec.md`, which explicitly deferred export/import to a later spec.
Per Constitution Principle IV (Local-First Privacy), export/backup/restore of a child's progress
is a required capability, not optional polish — losing all progress on device loss is otherwise
the only outcome for a local-first product.

**Independent Test**: Can be fully tested by exporting a child with recorded mastery signals from
one browser profile, importing the resulting file into a fresh browser profile, and confirming
the imported child's mastery percentages exactly match the source child's.

**Acceptance Scenarios**:

1. **Given** a child profile with recorded mastery signals, **When** a parent exports that child,
   **Then** they receive a single file containing that child's profile information and its full
   mastery-signal history.
2. **Given** an exported child file and a device with zero or more existing child profiles,
   **When** a parent imports that file, **Then** a child profile is created (or updated, per FR-008)
   on the importing device whose mastery percentages exactly match the exported child's.
3. **Given** a file that is not a valid export (wrong format, corrupted, or unrelated content),
   **When** a parent attempts to import it, **Then** the import is rejected with a clear
   explanation and no partial/corrupted child profile is created.

---

### User Story 3 - Trust that an exported file still imports after the app has updated (Priority: P2)

As a parent, I want a file I exported today to still import correctly after the app has been
updated in the future (and vice versa, within reason), so I don't lose the ability to restore a
backup just because time has passed between export and import.

**Why this priority**: The user's explicit requirement — the export format "should not change too
often" and new versions should stay "kinda compatible." This is what separates a trustworthy
backup feature from a fragile one; without it, User Story 2 degrades over time as the app evolves.

**Independent Test**: Can be tested by taking a file matching an older, previously-defined export
shape, importing it against the current app version, and confirming it still imports correctly
(or, for a shape newer than the current app understands, confirming a clear rejection message
rather than silent data corruption).

**Acceptance Scenarios**:

1. **Given** an export file written by an older version of the app, **When** a parent imports it
   into a current version of the app, **Then** the import succeeds and produces correct mastery
   data, unless that old version has been explicitly dropped from support (per FR-005).
2. **Given** an export file written by a newer version of the app than the one currently
   installed, **When** a parent attempts to import it, **Then** the import is refused with a
   message explaining the file requires a newer app version, rather than silently importing
   partial or misinterpreted data.
3. **Given** an export file with no recognizable version marker at all, **When** a parent attempts
   to import it, **Then** it is treated as invalid (per User Story 2, AS-3), not guessed at.

---

### Edge Cases

- What happens when a parent imports a file for a child whose alias matches an existing profile on
  the importing device? Both profiles are treated as independent local profiles (per
  `specs/006-accounts-privacy/spec.md`, profiles are identified by an internal id, not by alias) —
  the import MUST NOT silently merge or overwrite an existing profile unless the parent explicitly
  confirms that intent (see FR-008).
- What happens when the advancement report is opened for a child with mastery signals recorded
  under a competency that no longer exists in the current competency model (e.g. after a content
  change)? That competency's data is omitted from the report rather than causing an error.
- What happens if an export is interrupted or the resulting file is only partially written? An
  import of a truncated/malformed file MUST be rejected per User Story 2, AS-3, not partially
  applied.
- What happens when a parent tries to export a child with no recorded mastery signals yet? Export
  still succeeds, producing a valid file with an empty progress history, so the profile itself
  (alias, etc.) isn't stranded on one device.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a parent area, separate from the child-facing practice screens,
  reachable with a clearly-labeled navigation path in both directions (per the constitution's
  two-audience look-and-feel split — calm/professional, not playful).
- **FR-002**: The parent area MUST include an advancement report for the active child, showing
  that child's current per-competency mastery percentages as computed by the existing mastery
  engine (`specs/003-mastery-engine`) — real data, not placeholder/fake content. The report's
  visual layout MAY be minimal for V1 (no charts, trends, or historical views required); those are
  future enhancements out of scope here.
- **FR-003**: The parent area MUST show a clear "no progress yet" state for a child with no
  recorded mastery signals, instead of an empty or error state.
- **FR-004**: System MUST let a parent export a single child's data (profile fields defined in
  `specs/006-accounts-privacy/spec.md` plus that child's full mastery-signal history) to a single
  file the parent can save and transfer to another device.
- **FR-005**: The export file format MUST carry an explicit, machine-readable schema version
  marker. System MUST document, for every released schema version, whether it is still supported
  for import. A given app version's importer MUST accept files at its own schema version and MUST
  accept every older supported schema version, migrating older shapes forward to the current
  in-app representation. Dropping support for a given old schema version is a deliberate,
  documented decision (an explicit compatibility break), never an accidental side effect of adding
  a new field.
- **FR-006**: System MUST let a parent import a previously-exported file, recreating an equivalent
  child profile with matching mastery-signal history on the importing device.
- **FR-007**: System MUST reject import of a file that is unreadable, malformed, or carries a
  schema version newer than the current app version supports, with a clear explanation to the
  parent — never partially importing or silently corrupting data (per User Story 3, AS-2).
- **FR-008**: When an import targets a device that already has a local profile that appears to
  correspond to the same child (see Assumptions for how "same child" is determined for V1), the
  system MUST require the parent to explicitly choose how to proceed (e.g. import as a new,
  separate profile, or replace the existing one), rather than silently merging or overwriting.
- **FR-009**: The exported file MUST contain only the data already permitted under
  `specs/006-accounts-privacy/spec.md` (FR-003's minimal-data allowlist plus mastery-signal
  history) — no additional personal data beyond what that spec permits collecting in the first
  place.
- **FR-010**: Export and import MUST both work entirely on-device, without requiring a network
  connection or any server-side component (per Constitution Principle IV).

### Key Entities

- **AdvancementReport**: a read-only, per-child view derived from existing mastery data (per
  `specs/003-mastery-engine`) — not a new data store of its own; it reflects one child's current
  per-competency mastery percentages at the time it's viewed.
- **ChildExportFile**: the versioned, portable representation of one child's data — a schema
  version marker, that child's profile fields (`specs/006-accounts-privacy`), and its full
  mastery-signal history (`specs/003-mastery-engine`). This is the unit of export/import; its
  shape is the compatibility contract described in FR-005.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent can reach the active child's advancement report from anywhere in the app in
  3 clicks or fewer.
- **SC-002**: An exported child's mastery percentages match exactly (100% of competencies, exact
  percentage values) after being imported on a different device/browser profile.
- **SC-003**: 100% of import attempts on malformed, corrupted, or unsupported-newer-version files
  are rejected with an explanatory message, with zero instances of partial or silently incorrect
  data being created.
- **SC-004**: An export file produced by the first released version of this feature still imports
  correctly against every subsequent app release that has not explicitly announced dropping
  support for that version (per FR-005).

## Assumptions

- **"Same child" detection for FR-008 is best-effort, not identity-verified.** For V1, the system
  treats an imported file as "possibly the same child" as an existing local profile only when
  their internal profile ids match (e.g. re-importing a backup of a profile that still exists on
  this device); two profiles that merely share an alias are treated as different children, since
  alias is optional/non-unique by design (`specs/006-accounts-privacy`). A more sophisticated
  duplicate-detection UX is a future enhancement, not required here.
- **The advancement report is single-child, not multi-child, for V1.** It shows the currently
  active child (per `specs/009-v1-app-shell`'s active-profile concept); comparing multiple
  children side by side is out of scope for this spec.
- **Export produces a file, not a cloud-synced/live-linked copy.** The parent is responsible for
  moving the file between devices themselves (e.g. via their own file transfer method); this spec
  does not introduce any transport mechanism, account system, or cloud storage — that remains a
  distinct, later premium feature (cloud sync) per `specs/006-accounts-privacy/spec.md`.
- **Schema versioning uses a simple incrementing marker** (e.g. an integer or `major.minor`
  string) rather than a full content-negotiation protocol; the "kinda compatible" requirement from
  the feature request is interpreted as: old files always import (until support is explicitly
  dropped and documented), newer-than-supported files are refused outright rather than
  best-effort-parsed.
- This feature does not change how mastery is computed, how profiles are created, or how sessions
  are generated — it only adds a parent-facing read view and a portable serialization of data that
  already exists per `specs/003-mastery-engine` and `specs/006-accounts-privacy`.

## Out of Scope

- Charts, trend lines, or historical views in the advancement report (future enhancement).
- Multi-child comparison views in the parent area.
- Cloud sync or any account/server-backed transport for moving data between devices.
- Teacher/classroom-facing reporting (see `specs/008-teacher-mode/spec.md`).
- Deleting a child profile (remains covered by `specs/006-accounts-privacy/spec.md`'s deletion
  requirement, not re-specified here).

## Related

- `specs/003-mastery-engine/spec.md` — source of the mastery percentages shown in the advancement
  report.
- `specs/006-accounts-privacy/spec.md` — defines the child profile fields carried in export, and
  the FR-006/FR-007/SC-003 requirements this spec fulfills.
- `specs/009-v1-app-shell/spec.md` — defines the active-child-profile concept this spec's
  advancement report is scoped to.
- `docs/product/vision.md` — "Look & feel" section, for the parent-facing calm/professional visual
  intent.
