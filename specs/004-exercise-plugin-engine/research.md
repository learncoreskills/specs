# Phase 0 Research: Exercise Plugin Engine

## 1. How is "registration must fail loudly" implemented?

**Decision**: Two-layer API, mirroring `001-competency-model`'s `validateCompetencyModel`:
- `validatePluginRegistry(plugins, competencies): ValidationResult` — pure, non-throwing, returns
  every error found (duplicate plugin ids, unknown competency references). Callers who want to
  inspect all problems at once (e.g. a lint/CI check) use this directly.
- `createRegistry(plugins, competencies): PluginRegistry` — thin wrapper that calls
  `validatePluginRegistry` and throws a single `Error` (message lists every problem) if invalid,
  otherwise returns a ready-to-use `PluginRegistry`. This is what the app calls at startup, so a
  bad registry fails immediately and loudly (the spec's edge case), without every call site having
  to remember to check a `ValidationResult` first.

**Rationale**: Keeps the pure/testable core (easy to unit-test every error path without
try/catch) while still satisfying "must fail loudly, not silently keep one and drop the other" at
the actual integration point. Exactly the same split `001` already established, so the two core
packages read consistently.

**Alternatives considered**:
- Throw directly from a single `registerPlugins` function — rejected: makes it awkward to test
  every error case (would need repeated `expect(...).toThrow()` with message-string assertions
  instead of structured error objects), and breaks the pattern set by `001`.
- Silently drop duplicates / ignore bad references — explicitly rejected by the spec's edge case.

## 2. How is FR-002 ("grade must be the competency's own 1..N scale, not invented by the plugin")
   enforced, given `edge case: a plugin asked to generate a question for a grade its competency
   doesn't define must be rejected"?

**Decision**: Export a pure guard, `isValidGrade(competency: Competency, grade: number): boolean`,
checking `Number.isInteger(grade) && grade >= 1 && grade <= competency.gradeCount`. Plugin authors
(starting with `002-mental-addition-exercise`) call it as the first line of their
`generateQuestion` implementation and throw/reject if it returns `false`.

**Rationale**: The `Plugin.generateQuestion(grade, seed)` signature from FR-008 takes no
`competencyId` parameter, so this package cannot itself intercept and validate every call
generically when a plugin trains more than one competency at different scales — enforcement has to
happen inside each plugin. What this package *can* do is remove the temptation/risk of every
plugin re-deriving the same bounds check slightly differently, by shipping one shared, 100%-tested
guard function. This keeps the actual rejection behavior (what a plugin does with an invalid grade —
throw vs. return an error shape) as the plugin's own decision, matching FR-008's note that this is
a plain in-process TypeScript call with no network boundary to standardize error transport over.

**Alternatives considered**:
- A wrapping `runGenerateQuestion(registry, pluginId, competencyId, grade, seed)` orchestration
  function that validates before delegating — rejected as over-scoped for this feature: it would
  require deciding session/error-transport conventions that belong to whichever feature actually
  runs a live practice session (the app shell / 002), not to the plugin *contract* itself. Revisit
  if a second plugin later shows real duplication here.

## 3. How is determinism (FR-003) achieved/tested without dictating each plugin's algorithm?

**Decision**: This package does not ship a PRNG utility — determinism is a *requirement on the
plugin's own implementation* (same `seed` input, e.g. via a seeded generator the plugin owns,
always producing the same `Question`), verified generically by a reusable test pattern documented
in `quickstart.md` (call `generateQuestion(grade, seed)` twice, assert deep-equal) rather than by
any shared code in this package.

**Rationale**: Forcing every plugin through one specific PRNG algorithm is an implementation detail
the spec explicitly leaves to each plugin (FR-003 only requires the same-seed-same-output property,
not a specific algorithm). Introducing a shared PRNG here would be an unrequested abstraction this
feature doesn't need — `002-mental-addition-exercise` can add one locally if useful, or reuse a
tiny inline formula; nothing here blocks that later.

**Alternatives considered**:
- Ship a `createSeededRandom(seed): () => number` helper in this package — rejected for V1 as
  premature (only one plugin exists); would need to be re-justified once a second plugin's spec
  shows real duplication.

## 4. `Question`/`PrintableQuestion` shape

**Decision**: Both are minimal, opaque-from-the-engine's-perspective interfaces:
```ts
export interface Question { id: string }
export interface PrintableQuestion { questionId: string }
```
`Plugin` is generic over the plugin's own question/answer shapes
(`Plugin<TQuestion extends Question = Question, TAnswer = unknown>`), so a plugin can attach
whatever fields it needs (e.g. `{ id, a: number, b: number }` for mental addition) while the engine
only ever relies on `.id`.

**Rationale**: Matches the spec's own framing — "Question: plugin-defined shape, opaque to the
engine/mastery layer beyond its id" (Key Entities). `PrintableQuestion`'s real shape is
`007-printable-worksheets`' concern (explicitly Related, not this spec's job); keeping it to
`{ questionId }` here avoids speculatively designing a print format this feature doesn't own.

**Alternatives considered**:
- A fully generic `Question<TData>` type alias instead of an interface with an id — rejected,
  interfaces read more naturally as the "public opaque record" the spec describes and allow
  structural extension by plugins without a wrapper type.
