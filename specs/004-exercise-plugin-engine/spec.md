# Feature Specification: Exercise Plugin Engine

**Feature Branch**: `004-exercise-plugin-engine`

**Created**: 2026-09-13

**Status**: Draft

**Input**: User description: "Define the contract that every exercise/game must implement, so new exercises can be added without modifying the core application or mastery engine."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Add a new exercise without touching core code (Priority: P1)

As a developer, I need to add a new exercise plugin by writing one self-contained module and
registering it, so I never have to modify the core engine, the mastery engine, or any other
plugin to ship a new exercise.

**Why this priority**: This is the entire point of the plugin architecture (Constitution
Principle V). Without it, every new exercise (subtraction, multiplication, fractions, ...) would
require touching shared code, which does not scale to a full curriculum.

**Independent Test**: Can be fully tested by implementing a trivial second plugin (e.g. a
no-op/echo exercise) and confirming it registers and runs end-to-end with zero changes to
engine/mastery/UI source files.

**Acceptance Scenarios**:

1. **Given** a new plugin module implementing the plugin interface, **When** it is added to the
   plugin registry, **Then** it becomes available to the app with no other code changes.
2. **Given** two plugins training the same competency at different grades, **When** either emits a
   mastery signal, **Then** the signal has an identical shape regardless of which plugin produced
   it.

---

### User Story 2 - Deterministic, testable question generation (Priority: P2)

As a developer, I need question generation and answer validation to be deterministic given a
seed/state, so plugin behavior can be unit-tested reliably.

**Why this priority**: Per Constitution Principle VI (Determinism & Testability), scoring logic
is trust-critical and must be reproducible — this cannot be retrofitted cheaply once plugins ship.

**Independent Test**: Can be tested by calling a plugin's question generator twice with the same
seed/grade and asserting identical output.

**Acceptance Scenarios**:

1. **Given** a fixed seed and grade, **When** `generateQuestion` is called twice, **Then** it
   returns the same question both times.
2. **Given** a question and a candidate answer, **When** `validateAnswer` is called, **Then** it
   returns the same correctness result every time for the same inputs.

---

### Edge Cases

- What happens when a plugin is registered twice (duplicate id) in the manifest? Registration
  must fail loudly (e.g. a startup error), not silently keep one and drop the other.
- What happens when a plugin is asked to generate a question for a grade its competency doesn't
  define? Must be rejected rather than silently clamped to a nearby grade.
- What happens when a plugin declares a competency id that doesn't exist in the competency model?
  Must fail validation rather than emit orphaned mastery signals.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST let a plugin declare the competency/competencies it trains, referencing
  `specs/001-competency-model/spec.md`.
- **FR-002**: System MUST require a plugin's difficulty levels to be expressed in terms of the
  trained competency's own integer grade scale (1..N) — a plugin MUST NOT invent its own grade
  scale.
- **FR-003**: System MUST require every plugin to implement deterministic question generation
  (same seed/grade → same question) and deterministic answer validation.
- **FR-004**: System MUST require every plugin to implement scoring and, where appropriate,
  timing capture.
- **FR-005**: System MUST require every plugin to emit mastery signals in a single shared shape,
  consumed identically by `specs/003-mastery-engine/spec.md` regardless of which plugin produced
  them:
  `{ competencyId, grade (1..N), correct: boolean, timeMs: number, timestamp, questionId }`.
- **FR-006**: System MUST allow a plugin to optionally expose a printable question format (feeds
  `specs/007-printable-worksheets/spec.md`) without requiring it.
- **FR-007**: System MUST support registering a new plugin via a single static manifest/registry
  (one TypeScript module + one registry entry, per
  `docs/architecture/decisions/0006-client-only-architecture.md`) with no changes to engine,
  mastery, or UI code.
- **FR-008**: System MUST provide one stable plugin interface that every plugin implements
  identically:

  ```text
  Plugin {
    id: string
    competencyIds: string[]
    generateQuestion(grade: 1..N, seed) -> Question   // deterministic given seed
    validateAnswer(question, answer) -> { correct: boolean }
    toPrintable(question) -> PrintableQuestion        // optional
  }
  ```

  Per `docs/architecture/decisions/0006-client-only-architecture.md`, this is implemented as a
  plain TypeScript interface inside `packages/core/plugin-engine`, called directly (in-process) by
  the React app — there is no network boundary between the engine and its caller, so
  `validateAnswer` can simply compare against the `Question`'s own correct-answer field rather
  than needing any answer-hiding or session mechanism. Determinism (same seed/grade → same
  question) is still required, purely for testability (Constitution Principle VI), not to protect
  a network response.

### Key Entities

- **Plugin**: id, competencyIds[], question generator, answer validator, optional printable
  formatter.
- **Question**: plugin-defined shape, opaque to the engine/mastery layer beyond its id.
- **MasterySignal**: `{ competencyId, grade, correct, timeMs, timestamp, questionId }` — the one
  shape every plugin emits, defined in FR-005.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Adding a second exercise plugin requires zero changes to files outside the new
  plugin's own module and the registry entry for it.
- **SC-002**: 100% of mastery signals observed across all plugins conform to the single shared
  shape in FR-005.
- **SC-003**: Every plugin's question generation and answer validation pass deterministic
  repeat-call tests (same input → same output) in the test suite.

## Assumptions

- A static manifest/registry file is sufficient for the number of plugins expected in MVP;
  directory-convention auto-discovery or runtime `registerPlugin()` calls are not needed unless
  the number of plugins later makes the manifest unwieldy.
- The mastery *algorithm* that consumes the signal log (as opposed to the signal shape itself) is
  intentionally out of scope here and evolves independently in `specs/003-mastery-engine/spec.md`.

## Out of Scope

- Individual exercise implementations (see e.g.
  `specs/002-mental-addition-exercise/spec.md`).

## Related

- `specs/001-competency-model/spec.md`
- `specs/002-mental-addition-exercise/spec.md`
- `specs/003-mastery-engine/spec.md`
- `specs/007-printable-worksheets/spec.md`
