# Quickstart: Parent Area — Advancement Report & Data Export/Import

Validates the feature end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` checked out, npm installed at the workspace root. No sibling-repo content
  dependency (unlike `010-docs-and-blog`) — this feature is self-contained within `app`.

## Setup

```bash
cd app
npm install
```

## Run

```bash
npm run dev --workspace apps/web
# then open http://localhost:5173/ and create a child profile if none exists yet
```

## Run the new unit tests

```bash
npm test --workspace apps/web
npm test --workspace packages/core/child-export
npm run coverage --workspace apps/web   # ADR-0004's 70% bar
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — advancement report shows real mastery (User Story 1, AS-1/AS-2)

With an active child who has completed at least one practice session, open `/parent`. Expect: the
same per-competency mastery percentage `MasteryDisplay` shows on `/`, rendered inside the
`docs.css` professional theme. Switch to a freshly-created child with no sessions yet and reopen
`/parent`: expect a "no progress yet" state, not an error or blank screen.

### Scenario 2 — parent area is reachable both ways (User Story 1, AS-3)

From `/`, click "Parent Area" → lands on `/parent`. From `/parent`, click "Back to practice app" →
lands on `/`. Neither transition shows a mixed-style intermediate state (playful + professional
CSS both visibly present at once).

### Scenario 3 — export then import round-trips mastery exactly (User Story 2, AS-1/AS-2)

1. On a child with several recorded practice sessions, click Export on `/parent`. A `.json` file
   downloads.
2. Open the app in a second browser profile (or clear `localStorage` and reload — simulates "a
   different device").
3. Click Import, select the downloaded file.
4. Open `/parent` for the newly-imported child. Expect: the mastery percentage shown matches the
   source child's exactly, per SC-002.

### Scenario 4 — invalid files are rejected cleanly (User Story 2, AS-3)

Attempt to import: (a) a renamed unrelated `.json` file, (b) a `.json` file with `schemaVersion`
missing entirely, (c) a hand-edited copy of a real export with `schemaVersion` set to a very large
number (e.g. `999`). Expect: each is rejected with a specific, readable message (not a generic
failure, not a partially-created profile) — per `contracts/child-export-file.md`'s four `reason`
values.

### Scenario 5 — re-importing the same file twice offers a real choice (Edge Cases, FR-008)

Import the same export file twice in a row on the same device. Expect: the first import creates
the profile with no dialog (no existing id to collide with); the second shows
`ImportConflictDialog` ("import as new" vs "replace"), since the profile's `id` now matches an
existing local profile.

### Scenario 6 — an old schema version still imports (User Story 3, AS-1)

Import `packages/core/child-export/tests/fixtures/v1.json` directly (this is also asserted by the
package's own automated fixture test, described in `contracts/child-export-file.md`) — confirms
the quickstart path and the automated test path agree, not just that CI is green.
