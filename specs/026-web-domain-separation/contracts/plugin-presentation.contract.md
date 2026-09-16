# Contract: `Plugin.toPresentation` (Exercise Presentation Capability)

**Location**: `packages/core/plugin-engine/src/types.ts` (contract definition); implemented by
every package under `packages/exercises/*` (currently 22 — see research.md #1) in that package's
`src/plugin.ts`.

**Consumer**: `apps/web/src/domain/session/exerciseRegistry.ts` (the relocated/renamed
`exercises.ts`), generically — with zero per-exercise branches after this feature (FR-010).

## Purpose

Lets an exercise plugin declare how its own generated question should appear on screen (as an
equation to fill in, or a choice among options), so adding a new exercise is a self-contained
plugin change that never requires editing `apps/web`'s central mapping (User Story 2).

## Contract

```ts
export interface QuestionPresentationResult {
  presentation:
    | { kind: "equation"; equation: string }
    | { kind: "choice"; prompt: string; options: { id: string; label: string }[] };
  correctAnswer: number | string;
}

export interface Plugin<TQuestion extends Question = Question, TAnswer = unknown> {
  // ...existing members unchanged...
  toPrintable?(question: TQuestion): PrintableQuestion;
  toPresentation?(question: TQuestion): QuestionPresentationResult;
}
```

- **Optional** (`toPresentation?`), mirroring the existing `toPrintable?` pattern (FR-009) — a
  plugin without it simply lacks the capability rather than breaking the shared contract. By
  feature completion, every exercise package implements it (FR-009/SC-005), and `apps/web`'s call
  site treats it as required in practice (spec Edge Cases).
- **Determinism**: MUST be a pure function of `question` — same `question` object always yields a
  deep-equal `QuestionPresentationResult` (consistent with Principle VI and with
  `generateQuestion`/`validateAnswer`'s existing determinism requirement).
- **Exact parity requirement (FR-011)**: for any question a plugin generates, `toPresentation`
  MUST produce exactly the `{ kind, ... }` shape and `correctAnswer` that `apps/web`'s current
  central switch (`exercises.ts`, pre-migration) produces for that same question today — no new
  kind, no restructured fields, no dropped precision (e.g. emoji repetition counts, option
  ordering, prompt wording all carry over verbatim).
- **No cross-plugin dependency**: a plugin's `toPresentation` implementation MUST only use its own
  `TQuestion`'s fields — it must not need another plugin's types or `apps/web`'s exercise-key
  concept, so a new plugin can implement it without touching any other package (User Story 2
  Acceptance Scenario 2).

## Migration checklist per exercise package (×22)

1. Locate this exercise's existing branch in `apps/web/src/exercises.ts` (the `createSession`
   body's per-question mapping to `presentation`/`correctAnswer`).
2. Port that exact logic into the package's own `src/plugin.ts` as `toPresentation(question)`,
   referencing only fields already present on that package's own `TQuestion` type.
3. Add a package-local equivalence test asserting `toPresentation(generateQuestion(...))` deep-
   equals what the old central branch produced for the same generated question (research.md #4) —
   written and passing *before* that branch is deleted from `apps/web`.
4. Once all 22 packages have step 3 passing, update `apps/web/src/domain/session/
   exerciseRegistry.ts`'s `createSession` bodies to call `plugin.toPresentation(rawQuestion)`
   generically instead of the per-exercise branch, and delete the now-dead branches (FR-010).

## Acceptance checks (traces to spec)

- **AC1** (User Story 2, Scenario 1): for each of the 22 plugins, `toPresentation` on a generated
  question yields the same shape the old central mapping produced for that question. Verified by
  the per-package equivalence test (step 3 above).
- **AC2** (User Story 2, Scenario 2): a new plugin implementing this contract requires no change
  outside its own package to render correctly. Verified structurally — `toPresentation`'s inputs/
  outputs never reference another package or `apps/web`-specific types.
- **AC3** (User Story 2, Scenario 3 / FR-010 / SC-005): after step 4 above, a repo-wide search of
  `apps/web/src/domain/session/exerciseRegistry.ts` finds zero per-exercise presentation branches
  (by key, id, or kind) — only a generic `plugin.toPresentation(...)` call.
