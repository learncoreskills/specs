# Research: Web App Domain/GUI Separation

## 1. Discrepancy: spec says "24 exercise plugins", repo has 22

- **Decision**: Treat the repo's actual current count as the source of truth. As of this plan,
  `packages/exercises/*` contains exactly 22 packages, and `apps/web/src/exercises.ts`'s
  `exercises` array has exactly 22 entries, one per package (verified by direct listing and
  matching against the array literal). Every requirement referring to "the 24 exercise plugins"
  (FR-009, FR-010, SC-005) is satisfied by covering **all** exercise packages that exist at
  implementation time — currently 22 — not a literal count of 24.
- **Rationale**: The spec's "24" was accurate at spec-writing time or is simply an estimation
  error; the requirements' actual intent ("every exercise plugin gets `toPresentation`; zero
  central branches remain") is count-independent and is what tasks/acceptance criteria should
  check against, not a hardcoded number.
- **Alternatives considered**: Blocking on a spec correction before planning — rejected because the
  functional intent is unambiguous and count-independent; a spec amendment for a stale number
  would be pure process overhead. Assuming 24 is a future-state count with 2 packages to be added
  first — rejected, no such packages exist or are referenced anywhere else in the spec, plan
  inputs, or codebase.

## 2. Where `PracticeSession.tsx`'s inline logic should land

- **Decision**: Split into two layers: (a) `apps/web/src/domain/session/practiceSession.ts` — a
  framework-free module owning the pure decisions (what happens on submit, what happens on
  timeout, what the next state should be, when the session is complete) plus the calls into
  `appendMasterySignal`/`composeMixedSession`/the plugin registry; (b) `apps/web/src/hooks/
  usePracticeSession.ts` — the thin React adapter that owns `useState`/`useEffect`/`setInterval`
  wiring and calls into (a) for the actual decisions, returning one object of
  `{ question, feedback, secondsRemaining, submitAnswer, ... }` for the component to render.
- **Rationale**: FR-002 requires the component be limited to "reading th[e] hook's returned state
  and rendering markup," and FR-007 requires domain modules stay framework-free except for the
  thin hooks — a single `usePracticeSession.ts` file that both computes decisions *and* holds all
  `useEffect`/timer wiring would satisfy FR-002 but not cleanly satisfy "thin hook" or make the
  decision logic reusable/testable without React (`@testing-library/react-hooks`-style tests would
  otherwise be the only way to test timeout/mastery-signal logic). Separating pure decision logic
  from timer wiring lets `practiceSession.test.ts` assert submit/timeout/complete behavior with
  plain Vitest (fake timers, no React rendering), mirroring how `mixedSession.test.ts` already
  tests `composeMixedSession` today.
- **Alternatives considered**: One fat hook with everything inline (rejected — harder to unit-test
  the decision logic in isolation, and blurs FR-002's "single hook" requirement with "framework-
  free domain layer" from FR-001/FR-007); a class-based `PracticeSessionController` object
  (rejected — inconsistent with the existing functional style used throughout `packages/core` and
  `apps/web/src/hooks`).

## 3. Naming: `exercises.ts` and `registry.ts` after the move

- **Decision**: Rename `apps/web/src/exercises.ts` → `apps/web/src/domain/session/
  exerciseRegistry.ts` and `apps/web/src/registry.ts` → `apps/web/src/domain/session/
  pluginRegistry.ts` during the move (not a bare relocate-with-same-name).
- **Rationale**: `apps/web/src/registry.ts` currently exports `pluginRegistry`, built via
  `createRegistry` from `@learncoreskills/plugin-engine` — "registry" already has a distinct,
  specific meaning inside `packages/core/plugin-engine` (the plugin+competency registry).
  Keeping the same bare filename in the new domain tree next to curriculum/session code invites
  confusion about which "registry" a given import means. `exercises.ts` becomes
  `exerciseRegistry.ts` because, post this feature, its job is exactly that: it is the mapping from
  exercise key → `ExerciseDefinition` (composing plugin + competency + presentation), not a home
  for presentation-mapping logic (User Story 2 removes that part of its job).
- **Alternatives considered**: Keep identical filenames, just move directories — rejected as a
  missed, cheap clarity improvement while every import site is already being touched; inventing a
  third, unrelated name — rejected, the above names describe their post-refactor responsibility
  precisely and stay close enough to the old names for a git-blame/history trail to follow.

## 4. `toPresentation` contract shape and equivalence-testing strategy

- **Decision**: `toPresentation` is added to `Plugin<TQuestion, TAnswer>` in
  `packages/core/plugin-engine/src/types.ts` as `toPresentation?(question: TQuestion):
  QuestionPresentationResult`, where `QuestionPresentationResult` is a new exported type mirroring
  today's `apps/web`-local `QuestionPresentation` union (`{ kind: "equation"; equation: string }`
  | `{ kind: "choice"; prompt: string; options: { id: string; label: string }[] }`) plus the
  `correctAnswer: number | string` field the app's normalization step also derives per-question
  today (folding `NormalizedQuestion.presentation` + `.correctAnswer` into one return value, since
  both are today produced by the same per-exercise branch being deleted). Each of the 22 exercise
  packages implements it in its own `plugin.ts` next to its existing `generateQuestion`/
  `validateAnswer`, by porting (not re-deriving) the exact branch for that exercise currently living
  in `apps/web/src/exercises.ts`.
- **Rationale**: Placing the type in `packages/core/plugin-engine` (rather than leaving it
  `apps/web`-local) is what makes it a real, generically-callable *contract* member per FR-009/
  FR-010 — a plugin declares its own shape without `apps/web` needing exercise-specific knowledge
  of the union. Folding `correctAnswer` into the same method (rather than adding a second optional
  method) avoids a second per-exercise branch surviving in `apps/web` for "and what's the correct
  answer's presentation," which would leave FR-010 ("no remaining per-exercise branch... in that
  step") only half-satisfied. This mirrors the existing `toPrintable?(question): PrintableQuestion`
  pattern exactly (optional, one method, one input, one self-contained output object).
- **Equivalence testing**: For each package, add a test that calls the old central-switch branch's
  literal logic (temporarily inlined into the test, or captured as a golden fixture before deletion)
  against a `generateQuestion` output and asserts deep-equality with `toPresentation`'s result for
  the same input, per the spec's User Story 2 edge case ("MUST be caught by the per-package
  equivalence test... before merge"). This test is deleted or reduced to a plain snapshot once
  `apps/web`'s central switch is removed (there's nothing left to compare against); tasks.md should
  sequence "write equivalence test comparing to old switch" before "delete the corresponding switch
  branch" per package, not after.
- **Alternatives considered**: A generic `presentationKind`/`presentationFields` data-only contract
  addition instead of a method — rejected, some presentations depend on runtime question data
  (e.g. baseline counting's `q.emoji.repeat(q.count)`) that a static data shape can't express as
  cleanly as a function; a second contract method for `correctAnswer` display — rejected per above
  (FR-010 completeness).

## 5. FR-003/FR-012 boundary audit — current findings

- **Decision**: Confirmed via `grep -rl "storage" apps/web/src/components/` that today's direct
  importers of `apps/web/src/storage/*` are: `PracticeSession.tsx` (the one this feature already
  targets via `usePracticeSession`), and three files under `components/parent/`:
  `AdvancementReport.tsx`, `ExportChildButton.tsx`/`ImportChildButton.tsx`-adjacent flows, and
  `TopicMasteryTags.tsx`. Each of these MUST be re-checked at implementation time against FR-003:
  either it already only reads via an existing hook (`useMastery`, `useProfiles`) and the grep hit
  is a false positive (e.g. a type import), or it needs its own thin hook/service introduced the
  same way as `usePracticeSession`, scoped no more broadly than what FR-003 requires (this plan
  does not mandate new hooks for every parent-area file beyond what the audit finds — see FR-012's
  own "MUST be refactored... if found" wording, which implies audit-then-fix, not blanket
  preemptive extraction).
- **Rationale**: Spec's User Story 4 / FR-003 explicitly scope this to "no component... imports
  directly from storage" — the mechanism (grep) is exactly SC-004's own acceptance check, so
  running it now in planning avoids surprises in tasks/implementation, without over-committing this
  plan to changes in files outside this feature's four user stories (`GradePicker.tsx`,
  `TopicMasteryTags.tsx` etc. were not named in the spec's file list and must be independently
  justified against FR-003/SC-004 during implementation, not assumed here).
- **`MathematicsRadar.tsx`**: confirmed as the sole named exception in FR-012; `WholeChildRadar.tsx`
  and `RadarChart.tsx` were spot-checked and take data as props (generic), consistent with the
  spec's Assumptions section.
- **Alternatives considered**: Pre-emptively rewriting every storage-touching file under
  `components/parent/` in this plan — rejected as scope creep beyond the four user stories; the
  spec explicitly frames FR-012 as confirm-and-fix-if-found, done during implementation with its
  own task-level audit, not resolved by guessing the outcome in the plan.

## 6. Test co-location convention

- **Decision**: Every moved source file's `.test.ts`/`.test.tsx` moves with it into the same new
  directory (e.g. `mixedSession.ts` + `mixedSession.test.ts` both move into `domain/session/`),
  matching the existing convention throughout the repo (every current top-level file already has
  its test sitting right beside it).
- **Rationale**: FR-006 requires tests move alongside their source with unchanged assertions; this
  is simply preserving the existing colocation convention rather than introducing a parallel
  `tests/` tree, which the codebase does not use anywhere today.
- **Alternatives considered**: A mirrored `tests/domain/...` tree — rejected, inconsistent with
  every other directory in `apps/web/src`.
