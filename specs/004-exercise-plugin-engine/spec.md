# Spec 004 — Exercise Plugin Engine

## Status
Draft

## Summary
Defines the contract that every exercise/game must implement, so new exercises
can be added without modifying the core application or mastery engine.

## Background
Per `docs/product/vision.md`:

> Each exercise/game is an independent plugin. ... The exercise engine must
> make it possible to add new exercises without modifying the core
> application.

## Requirements

Each plugin must define:

* competency/competencies trained (references `specs/001-competency-model`)
* difficulty levels
* question generation logic
* answer format
* answer validation logic
* scoring
* timing, where appropriate
* mastery signals emitted (consumed by `specs/003-mastery-engine`)
* optional printable format (feeds `specs/007-printable-worksheets`)

The engine must:

* Support registering new plugins without core code changes.
* Provide a stable interface that all plugins implement identically.
* Ensure question generation and answer validation are deterministic and
  testable.

## Out of scope
* Individual exercise implementations (see e.g.
  `specs/002-mental-addition-exercise/spec.md`).

## Related
* `specs/001-competency-model/spec.md`
* `specs/002-mental-addition-exercise/spec.md`
* `specs/003-mastery-engine/spec.md`
* `specs/007-printable-worksheets/spec.md`
