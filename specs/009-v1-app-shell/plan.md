# Implementation Plan: V1 App Shell (Practice Loop Integration)

**Branch**: `009-v1-app-shell` | **Date**: 2026-09-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/009-v1-app-shell/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Wire the five already-implemented V1 packages into `apps/web` so the core loop is actually usable:
author the one V1 `Competency` as real data (replacing `App.tsx`'s placeholder), build a static
plugin registry with the one mental-addition plugin, add a thin per-child
`MasterySignal[]` localStorage persistence helper (the only genuinely new code — none of the five
packages persist a signal log themselves), and build the React screens for profile
creation/switching, tier selection, a 10-question session with immediate feedback, and a plain
mastery-percentage display. No new business-logic package — everything here is `apps/web`
application code calling already-published package contracts.

## Technical Context

**Language/Version**: TypeScript 5.x, React 19, Vite 8 — matches the existing `apps/web` scaffold.

**Primary Dependencies**: `@learncoreskills/competency-model`, `@learncoreskills/plugin-engine`,
`@learncoreskills/mental-addition`, `@learncoreskills/mastery-engine`,
`@learncoreskills/profiles` — all five already-implemented workspace packages, added as
dependencies of `apps/web`. No new external dependency (no router, no state-management library,
no CSS framework, no i18n library) — the flow is one page with plain React `useState`, and per the
spec's Assumptions, final visual polish and translation resolution are both out of scope for this
feature (V1 ships in one language; `apps/web` has no i18n setup yet, and adding one is not asked
for by any FR here).

**Storage**: `window.localStorage`, via two call patterns: (1) `@learncoreskills/profiles`
functions take it directly as their `KeyValueStore` argument (it satisfies that interface
structurally, no adapter needed — confirmed in `006`'s contract); (2) a new
`src/storage/masterySignals.ts` module reads/appends a JSON-encoded `MasterySignal[]` under
`childStorageKey(childId, "mastery-signals")` (from `@learncoreskills/profiles`) directly, since no
existing package owns persisting that log.

**Testing**: Vitest + React Testing Library for the new UI logic that isn't already covered by the
five packages' own test suites (session flow state transitions, the new storage helper); ADR-0004
sets `apps/web`'s bar at 70%+ coverage, tracked but not hard-blocking (unlike the 95% core-package
gate the five dependency packages already meet).

**Target Platform**: Browser, same static Vite/GitHub Pages deploy already wired up in CI.

**Project Type**: web application — the existing `apps/web` workspace package.

**Performance Goals**: N/A — a single-child-at-a-time UI over small in-memory/localStorage data;
no perf-sensitive path.

**Constraints**: zero network calls anywhere in this flow (FR-009); no visible timer/countdown
during a session (FR-006, carried from `002`'s FR-007); exactly one attempt per question,
auto-advancing after feedback (FR-005); already-recorded signals must survive both a mid-session
abandonment and a full page reload (FR-007, edge cases, SC-003) — achieved by writing each signal
to `localStorage` as soon as its question is answered, not batching until session end.

**Scale/Scope**: One exercise, one competency, a handful of child profiles per device — matches
every dependency package's own V1 scope; no exercise-picker or subject-picker UI needed.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | The screen goes straight from profile/tier selection into practice questions — no lesson/explanation step anywhere in the flow | PASS |
| II. Mastery Over Completion | Mastery percentage is computed via `003-mastery-engine`'s already-provisional-labeled formula, not redefined here; this feature only renders what that package returns | PASS |
| III. Progressive, Non-Linear Difficulty | Tier picker exposes all 5 tiers directly (per-competency scale, per `001`); nothing here assumes linear unlock/progression | PASS |
| IV. Local-First Privacy | Zero network calls (FR-009); all data in `window.localStorage`, namespaced per child via `006`'s `childStorageKey` | PASS |
| V. Plugin Architecture for Exercises | The registry is built via `plugin-engine`'s `createRegistry` with zero plugin-specific code in the app beyond passing `mentalAdditionPlugin` — adding a second plugin later requires no change to this feature's session-running code, only a new registry entry | PASS |
| VI. Determinism & Testability | Session seeding is intentionally non-deterministic across real sessions (`Date.now()`-derived) — matches how `002`'s own tests already prove determinism *given* a seed; this app-level choice of *which* seed to use for a fresh session isn't itself scoring/mastery logic | PASS |
| VII. Multilingual, Multi-Subject by Design | The one `Competency` record still uses translation-key fields (`nameKey`/`descriptionKey`) per `001`'s contract even though nothing resolves them to display text yet (no i18n library wired in this feature, per spec Assumptions) — the data model stays language-agnostic; only this feature's literal UI chrome (buttons, labels) is hardcoded English text for now | PASS |
| VIII. Free Core, Paid Convenience | `createChildProfile` (from `006`) has no payment gate, and this feature adds no gating UI around it | PASS |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/009-v1-app-shell/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md          # Phase 1 output (/speckit-plan command)
├── contracts/              # Phase 1 output (/speckit-plan command) — UI/screen-flow contract, not a TS API (this feature is the consumer, not a new package)
└── tasks.md                 # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
# learncoreskills/app repo — existing apps/web workspace package
apps/web/
├── package.json                     # + the five workspace packages as dependencies
├── vite.config.ts                    # + the four new workspace packages added to optimizeDeps.exclude
└── src/
    ├── curriculum.ts                  # NEW — the one V1 Subject/Competency, as real data (replaces App.tsx's placeholder)
    ├── registry.ts                     # NEW — createRegistry([mentalAdditionPlugin], competencies)
    ├── storage/
    │   └── masterySignals.ts            # NEW — readMasterySignals(childId)/appendMasterySignal(childId, signal)
    ├── hooks/
    │   ├── useProfiles.ts                # NEW — React state wrapper around @learncoreskills/profiles
    │   └── useMastery.ts                  # NEW — computeCompetencyMastery over the active child's persisted log
    ├── components/
    │   ├── ProfileManager.tsx              # NEW — create/list/switch child profiles
    │   ├── TierPicker.tsx                   # NEW — choose tier 1-5, start session
    │   ├── PracticeSession.tsx               # NEW — runs one 10-question session, immediate feedback, auto-advance
    │   └── MasteryDisplay.tsx                 # NEW — plain percentage display
    ├── App.tsx                                # REWRITTEN — orchestrates the screens above by active-child/session state
    └── main.tsx                                # unchanged
tests/ (co-located *.test.tsx / *.test.ts under apps/web/src, Vitest + React Testing Library)
```

**Structure Decision**: All new code lives inside the existing `apps/web` workspace package — no
new `packages/*` package, since this feature is explicitly wiring, not new business logic (spec's
own framing). `App.tsx`'s current placeholder content (a raw `validateCompetencyModel` demo) is
replaced by the real screen flow; `curriculum.ts` becomes the one place the V1 curriculum content
is authored as loadable data, superseding the inline arrays that were only ever a deploy-pipeline
smoke test.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (a session-runner component driven entirely by the five packages' existing
exported functions, one small storage helper, no new business-logic package, no payment gating
anywhere) matches every gate from the pre-design check above with no new deviations introduced
during design. Still PASS across the board; no complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
