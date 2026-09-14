# Phase 0 Research: Parent Area — Advancement Report & Data Export/Import

No `NEEDS CLARIFICATION` markers remain in the Technical Context — this feature reuses the
existing app's stack end to end. The decisions below record the choices made while turning the
spec's requirements into a concrete design, for the same reason `010-docs-and-blog`'s research.md
did: so a later reader can see why, not just what.

## Decision 1: File format — JSON

**Decision**: The export file is a single JSON document.

**Rationale**: Every piece of data this feature serializes (`ChildProfile`, `MasterySignal[]`) is
already stored as `JSON.stringify`-d objects in localStorage today (`packages/core/profiles`,
`apps/web/src/storage/masterySignals.ts`). Reusing JSON means zero new parsing dependency, the
format stays human-inspectable (a parent can open the file and see roughly what's in it, which
matters for a privacy-sensitive, minimal-data feature per Constitution IV), and versioning a JSON
document (a top-level field) is a well-understood, simple pattern.

**Alternatives considered**: A binary/custom format was rejected — no performance or size need
justifies the added complexity, and it would work against the "kinda compatible... not change too
often" goal by making the format harder to hand-inspect or hand-patch if something ever goes
wrong.

## Decision 2: Schema versioning — top-level integer, forward migration chain

**Decision**: The export file carries a top-level `schemaVersion: number` field, starting at `1`.
`packages/core/child-export` defines `CURRENT_SCHEMA_VERSION` and an ordered list of migration
steps, each one taking the previous version's shape and producing the next version's shape. `parse`
reads the file's declared version, and:
- if it equals `CURRENT_SCHEMA_VERSION`, uses the data as-is;
- if it's older and still supported, applies every migration step from that version up to
  `CURRENT_SCHEMA_VERSION` in order;
- if it's older than the oldest supported version, or newer than `CURRENT_SCHEMA_VERSION`, or
  missing/non-numeric, returns a typed parse error (never a thrown exception, never a best-effort
  partial parse).

**Rationale**: This directly implements spec FR-005 and User Story 3. A monotonically increasing
integer (rather than semver) keeps "is this version supported" a single, unambiguous numeric
comparison — appropriate for a format with one producer (this app) and one consumer (this app),
unlike a semver-style public API meant for many independent implementers. Chaining migrations
(rather than one big per-version-pair function) keeps each step small, independently testable, and
means adding schema version N+1 later never requires touching the N-1→N migration.

**Alternatives considered**: A `major.minor` string was considered (to distinguish
backward-compatible additions from breaking changes) but rejected as unnecessary — this project
has one consumer of the format (the app importing its own exports), so the "is it still readable"
question the version field exists to answer is already binary (supported vs not), and a plain
integer says that with less ceremony.

## Decision 3: Pure logic lives in a new `packages/core/child-export` package

**Decision**: `serialize`, `parse`, and the migration chain are pure functions in a new
`packages/core/child-export` package, taking/returning plain data — no localStorage access, no
`File`/`Blob` browser APIs.

**Rationale**: This is the one part of the feature with a real long-term compatibility contract
(spec User Story 3) — exactly the kind of logic Constitution VI requires be deterministic and
heavily unit-tested, and exactly the pattern `mastery-engine`/`profiles` already establish: pure,
portable computation in `packages/core/*`, with `apps/web` doing only the I/O (reading
localStorage, triggering a file download, reading an uploaded `File`) around it. Keeping it out of
`apps/web` also means a fixture-based "does an old export still parse" test doesn't need a DOM/
browser environment at all.

**Alternatives considered**: Writing serialize/parse inline in `apps/web/src/io/` was considered
(this feature's total surface is small) but rejected — it would blur the one part of this feature
that most needs isolated, dependency-free unit tests with the rest of the UI wiring, and would
break the established core/app split for no benefit.

## Decision 4: Browser download/upload — native APIs, no new dependency

**Decision**: Export builds a `Blob` from the serialized JSON, creates an object URL, and triggers
it via a programmatically-clicked `<a download="...">`. Import uses a hidden `<input type="file"
accept="application/json">` and reads the selected file with `File.text()`.

**Rationale**: This is a one-shot, one-file operation with no progress bar, chunking, or
drag-and-drop requirement — the native APIs cover it completely. Every browser this project
targets (per the constitution's "responsive web app/PWA" platform target) supports both without a
polyfill.

**Alternatives considered**: A helper library (e.g. `file-saver`) was considered and rejected as
an unnecessary dependency for what the native `Blob`/`<a download>` pair already does directly.

## Decision 5: "Same child" detection for import conflicts (FR-008) — match by profile id

**Decision**: On import, the system checks whether the file's `ChildProfile.id` matches an
existing local profile's id. Only an id match triggers the conflict-resolution choice (FR-008,
"new profile" vs "replace"); a shared `alias` alone does not.

**Rationale**: `ChildProfile.id` (`crypto.randomUUID()`, per `packages/core/profiles/src/profiles.ts`)
is already the system's sole stable identifier for a profile; alias is optional and explicitly
non-unique by design (`specs/006-accounts-privacy`). Matching on id means "re-importing a backup of
a profile that still exists on this device" is reliably detected, while two unrelated children who
happen to share an alias are correctly treated as different profiles — consistent with the
Assumption already recorded in `spec.md`.

**Alternatives considered**: Matching on alias, or prompting on every import regardless of
collision, were both rejected — the former would produce false-positive "is this the same child?"
prompts for unrelated children sharing a nickname, and the latter would make the common case
(restoring to a fresh device with no matching profile) needlessly ask a question with only one
sensible answer.
