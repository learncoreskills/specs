# Screen-Flow Contract: V1 App Shell

This feature is a UI consumer of five existing package contracts, not a new package — so its
"contract" is the screen/state flow a user moves through, plus the one new internal module
signature (the storage helper) other code in this feature relies on.

## Screen states (single page, no router)

```text
NoProfiles ──(create first child)──> ProfileActive
ProfileActive ──(create another child)──> ProfileActive (unchanged active child)
ProfileActive ──(switch active child)──> ProfileActive (new active child)
ProfileActive ──(pick tier, start session)──> InSession
InSession ──(answer all 10 questions)──> SessionSummary
InSession ──(navigate away before finishing)──> ProfileActive (per abandoned-session edge case — no forced completion)
SessionSummary ──(start another session)──> InSession
SessionSummary ──(switch active child)──> ProfileActive (new active child)
```

- **NoProfiles**: shown only when `listChildProfiles(window.localStorage)` is empty (FR-001).
  Only a profile-creation form is available — no tier picker, no session.
- **ProfileActive**: the default "home" state once at least one profile exists. Shows the active
  child's current mastery percentage (FR-008, via `useMastery`), a tier picker (1-5), a "Start
  session" action, and profile management (create another child, switch active child — FR-002,
  FR-003).
- **InSession**: one question from the active `AdditionSession` on screen at a time, no visible
  timer (FR-006). Submitting an answer moves to a brief feedback state (correct/incorrect, correct
  answer revealed if wrong) before auto-advancing (FR-005) — this is a sub-state of `InSession`,
  not a separate top-level screen.
- **SessionSummary**: shown once all 10 questions have been answered — displays the updated
  mastery percentage (AS-3) and an action to start another session.

## New internal module signature (`apps/web/src/storage/masterySignals.ts`)

```ts
import type { MasterySignal } from "@learncoreskills/plugin-engine";

/** Returns the persisted signal log for one child, [] if none recorded yet. */
export function readMasterySignals(childId: string): MasterySignal[];

/** Appends one signal to the child's persisted log immediately (not batched). */
export function appendMasterySignal(childId: string, signal: MasterySignal): void;
```

Both read/write JSON at `childStorageKey(childId, "mastery-signals")` (from
`@learncoreskills/profiles`) in `window.localStorage`, and are the only new persistence surface
this feature introduces — everything else routes through the five existing packages' own exported
functions.

## Consumer guarantees

- **A session's already-answered questions are never lost.** Each `appendMasterySignal` call
  completes before `InSession` advances to the next question — leaving `InSession` early (browser
  back, closing the tab) loses no already-recorded signal (SC-003, abandoned-session edge case).
- **Switching the active child never touches another child's data.** `PracticeSession` and
  `useMastery` are always parameterized by the currently-active `childId`; there is no shared
  mutable state that could leak between children (SC-002).
- **No payment/upgrade UI exists anywhere in the `ProfileActive`/profile-creation flow** (FR-002).
