# Phase 0 Research: Accounts, Multiple Children & Privacy (V1 slice)

## 1. Should this package call `window.localStorage` directly, or take an injected store?

**Decision**: Define a minimal `KeyValueStore` interface (`getItem(key): string | null`,
`setItem(key, value): void`) and have every function take one as a parameter. `window.localStorage`
satisfies this interface as-is in the browser; tests use a trivial in-memory object implementing
the same two methods.

**Rationale**: `packages/core/*` packages are plain TypeScript with no DOM dependency elsewhere
in this workspace (`competency-model`, `plugin-engine`, `mastery-engine` are all pure functions
over caller-supplied data) — this keeps `profiles` consistent with that pattern and testable under
plain Vitest (Node) with no `jsdom`/browser-environment dependency to add to the workspace.

**Alternatives considered**:
- Import `window.localStorage` directly — rejected: makes the package untestable outside a DOM
  environment, and this workspace has no `jsdom` dependency configured anywhere (adding one just
  for this package would be new tooling surface for a problem dependency injection solves for
  free).

## 2. Does V1 need a distinct `ParentProfile` entity?

**Decision**: No. V1 stores only a flat `ChildProfile[]` list plus an `activeChildId` pointer — no
separate `ParentProfile` record with its own id.

**Rationale**: The spec's own V1 Scope section defers "any distinct 'parent account' concept
beyond an implicit on-device profile list" to Phase 3 — the device itself, with no login (FR-001),
*is* the parent profile for V1. Modeling a `ParentProfile` object with its own identity now would
be exactly the kind of premature entity the spec explicitly says isn't needed yet.

**Alternatives considered**:
- A `ParentProfile { id, children: ChildProfile[] }` wrapper — rejected per the spec's own
  deferral; would also raise unanswered V1 questions (how is a `ParentProfile.id` created/
  persisted?) that the spec doesn't ask this feature to answer yet.

## 3. Does creating a child profile need to be deterministic (Constitution Principle VI)?

**Decision**: No — `id` (via `crypto.randomUUID()`) and `createdAt` (via `Date.now()`) are
intentionally non-deterministic, same as any other create-a-record operation.

**Rationale**: Principle VI's NON-NEGOTIABLE determinism requirement is scoped explicitly to
"question generation, answer validation, and mastery calculations" — profile creation is none of
those; it's closer to the "Visual/UX polish MAY be non-deterministic" carve-out in spirit (a
record's identity/creation time isn't a trust-critical, reproducible-by-design signal the way a
mastery percentage is). `crypto.randomUUID()` is available in the Node 20+ toolchain and every
target browser with no added dependency.

**Alternatives considered**:
- A caller-supplied id/timestamp (fully deterministic, test-injectable) — rejected as unnecessary
  ceremony for this feature: no acceptance scenario or success criterion requires reproducing a
  specific profile id, unlike `002`/`003`/`004`'s explicit same-seed/same-log reproducibility
  requirements.

**Implementation note**: the workspace's shared `tsconfig.base.json` targets `lib: ["ES2022"]`
only (no `"DOM"`), so the `crypto` global's type isn't visible by default. This package adds one
local `src/global.d.ts` declaring just `crypto.randomUUID(): string` rather than adding `"DOM"` to
the shared base config (which would pull in the entire browser type surface for every
`packages/core/*` package, not just this one call site).

## 4. What does "each child's mastery-signal log... scoped to the active profile only" (V1 Scope)
   actually require of *this* package, given `003-mastery-engine` is stateless and never persists
   anything itself?

**Decision**: This package exposes `childStorageKey(childId, key): string` — a pure string-
namespacing helper (e.g. `childStorageKey("abc123", "mastery-signals")` →
`"learncoreskills.child.abc123.mastery-signals"`) — and nothing more. Actually persisting a
child's mastery-signal log under that key is `apps/web`'s job (a later feature), the same way
`003-mastery-engine`'s contract already states storage is the caller's responsibility.

**Rationale**: `003-mastery-engine`'s contract (`contracts/mastery-engine.api.md`) already commits
to "no storage, no I/O... the caller owns reading the signal log from wherever it's persisted."
This package's job per the V1 Scope note is specifically "profile switching and per-profile data
isolation" — the isolation *scheme* (a namespace per child), not implementing a generic storage
layer for every kind of per-child data that will ever exist. A single, tested namespacing function
is the smallest thing that makes "no other package can accidentally mix two children's data"
provably true.

**Alternatives considered**:
- Have this package also read/write the mastery-signal log itself (e.g. `getChildMasterySignals`/
  `saveChildMasterySignal`) — rejected: would duplicate/leak `003-mastery-engine`'s already-decided
  "caller owns storage" boundary into this package, and would need this package to depend on
  `plugin-engine` for the `MasterySignal` type for no benefit `childStorageKey` doesn't already
  provide generically (it works identically for mastery signals or any other future per-child
  data, e.g. spec 007's saved worksheets).
