# Implementation Plan: Accounts, Multiple Children & Privacy (V1 slice)

**Branch**: `006-accounts-privacy` | **Date**: 2026-09-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/006-accounts-privacy/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow. Per the spec's own **V1 Scope** section, only **User Story 1 and
FR-001/FR-002** are in scope here — User Story 2 and FR-003/FR-006/FR-007 (minimal-data fields
beyond an alias, export/import, deletion) are Phase 3 and explicitly out of scope for this plan.

## Summary

Multiple named local child profiles on one device, with a switchable "active" profile and a
namespacing scheme so each child's data (starting with the mastery-signal log from
`003-mastery-engine`) is stored under its own key, never mixed with another child's. No parent
login/signup (FR-001 — the device itself is the implicit parent profile), no payment gate on
additional children (Constitution Principle VIII). Pure, storage-backend-agnostic TypeScript
package (`packages/core/profiles`) per ADR-0006: operates against an injected
`localStorage`-shaped interface rather than hardcoding `window.localStorage`, so it stays unit
-testable with a plain in-memory double and portable to the same `apps/web` runtime the other
`packages/core/*` packages already target.

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode (`strict: true`, no implicit `any`), Node 20+ toolchain

**Primary Dependencies**: none at runtime — zero-dependency data/CRUD package, like `001`. Vitest
for tests (ADR-0001/0004). No dependency on `plugin-engine`/`mastery-engine`/`competency-model`:
this package only manages profile identity and storage-key namespacing, generically — it never
reads or interprets a `MasterySignal` itself (that stays `003`'s and the app's concern).

**Storage**: A `KeyValueStore` interface (`getItem`/`setItem`, the subset of the DOM `Storage`
API this package needs) is the only storage touchpoint — `window.localStorage` satisfies it
directly in the browser with no adapter code; tests use a trivial in-memory double. This package
persists the profile list + active-profile pointer itself (small, structural data); it does
**not** persist mastery signals or any other per-child data — it only hands callers the namespaced
key to store those under (`childStorageKey`), per the spec's "no backend work implied by this
spec, entirely client-side" framing.

**Testing**: Vitest unit tests; 95%+ line/branch coverage hard gate (ADR-0004, core package).

**Target Platform**: Browser, via the React app shell (ADR-0006/0007) — plain TypeScript, no
DOM/React dependency (the `KeyValueStore` interface, not a hard `localStorage` import, is what
keeps it portable/testable).

**Project Type**: library — npm workspace package inside the single `learncoreskills/app` repo
(ADR-0006 package layout, `packages/core/*`).

**Performance Goals**: N/A — a handful of child profiles per device; no perf-sensitive path.

**Constraints**: zero network calls (FR-001, local-only); creating an additional child MUST NOT
require payment or any gating check (Constitution Principle VIII — satisfied by omission, there is
no such check anywhere in this package); an alias is required at profile-creation time for V1 (per
the spec's V1 Scope note — practically needed to label a profile in a switcher — even though
FR-003 itself, out of scope here, keeps personal-data fields optional in general); profile
identity/timestamps are not required to be deterministic (Constitution Principle VI targets
question generation, answer validation, and mastery calculations specifically — profile CRUD is
not scoring/mastery logic).

**Scale/Scope**: A real family — a handful of children per device (spec's own framing: "a real,
immediate case, not a hypothetical"), each with a fully independent mastery-signal log namespace.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| VIII. Free Core, Paid Convenience | `createChildProfile` has no payment/upgrade gate of any kind — multiple children are free by construction, not by a bypassed check (AS-1) | PASS |
| IV. Local-First Privacy | No network call anywhere in this package; all data stays in the caller-supplied `KeyValueStore` (`localStorage` in practice), never sent anywhere | PASS |
| VI. Determinism & Testability | N/A for profile CRUD specifically (see Constraints above) — this package still meets ADR-0004's 95% coverage bar via ordinary unit tests, just not same-seed-same-output tests, since there's no scoring/mastery logic here | N/A |
| V. Plugin Architecture for Exercises | N/A — no plugin/exercise concept in this package | N/A |
| III. Progressive, Non-Linear Difficulty | N/A — no competency/tier concept in this package | N/A |
| VII. Multilingual, Multi-Subject by Design | `alias` is a free-text string the parent chooses (a nickname, not a translation-keyed system string) — no hardcoded assumption about language or subject | PASS |
| II. Mastery Over Completion | N/A — this package holds no mastery data itself, only the namespacing key another package's stored mastery log would live under | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/006-accounts-privacy/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
# learncoreskills/app repo — npm workspace, per ADR-0006 package layout
packages/
  core/
    profiles/                      # This feature (V1 slice: User Story 1 / FR-001-002 only)
      package.json                  # zero runtime dependencies
      src/
        types.ts                    # ChildProfile, ProfilesState, KeyValueStore
        profiles.ts                  # createChildProfile, listChildProfiles, switchActiveChild, getActiveChildId
        namespace.ts                  # childStorageKey(childId, key)
        index.ts                       # public package entry point (barrel export)
      tests/
        profiles.test.ts
        namespace.test.ts
```

**Structure Decision**: New standalone npm workspace package `packages/core/profiles` in the
`learncoreskills/app` repo. No `apps/web` changes in this feature — per spec.md's Out of Scope,
profile-management UI is a later feature; this package only provides the logic/namespacing
`apps/web` will call into. No `contract/`/`integration/` test folders: internal library, no
process/network boundary.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (an injected `KeyValueStore` rather than a hardcoded `localStorage` import, no
payment/gating logic anywhere, `alias` as free-text with no other required field) matches every
gate from the pre-design check above with no new deviations introduced during design. Still PASS
across the board; no complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
