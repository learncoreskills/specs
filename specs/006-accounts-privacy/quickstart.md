# Quickstart: Accounts, Multiple Children & Privacy (V1 slice)

Validates the package end-to-end against the spec's V1-scoped acceptance scenarios (User Story 1 /
FR-001-002 only — see spec.md's V1 Scope section).

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.

## Setup

```bash
cd app
npm install
```

## Run the package's tests

```bash
npm test --workspace packages/core/profiles
npm run coverage --workspace packages/core/profiles   # must be >= 95% lines/branches (ADR-0004)
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — adding a second child requires no payment (User Story 1, AS-1)

```ts
import { createChildProfile } from "@learncoreskills/profiles";

const store = new InMemoryStore(); // test double implementing KeyValueStore

const first = createChildProfile(store, "Alex");
const second = createChildProfile(store, "Sam");
// Expect: both succeed with no payment/upgrade check anywhere — createChildProfile's
// implementation contains no such check at all (AS-1).
```

### Scenario 2 — switching profiles keeps progress fully separate (User Story 1, AS-2)

```ts
import { childStorageKey, listChildProfiles, switchActiveChild, getActiveChildId } from "@learncoreskills/profiles";

const alex = createChildProfile(store, "Alex");
const sam = createChildProfile(store, "Sam");

// Expect: getActiveChildId(store) === alex.id (first child auto-activated)

switchActiveChild(store, sam.id);
// Expect: getActiveChildId(store) === sam.id

// Expect: childStorageKey(alex.id, "mastery-signals") !== childStorageKey(sam.id, "mastery-signals")
// — a caller storing each child's MasterySignal log under its own childStorageKey can never mix
// the two, by construction (this package doesn't store the log itself — see contracts).

// Expect: listChildProfiles(store) has length 2, both Alex and Sam present regardless of which is active.
```

### Edge case — an empty alias is rejected

```ts
// Expect: createChildProfile(store, "") throws, and createChildProfile(store, "   ") throws.
```

### Edge case — switching to a non-existent profile is rejected

```ts
// Expect: switchActiveChild(store, "does-not-exist") throws — the active pointer never ends up
// referencing a profile that isn't in the list.
```

## Expected outcome

All scenarios above pass as Vitest unit tests in `packages/core/profiles/tests/`, with 95%+
line/branch coverage on `src/profiles.ts` and `src/namespace.ts` (ADR-0004 hard gate).
