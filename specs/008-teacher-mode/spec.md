# Spec 008 — Teacher Mode (One-Shot Classroom Sessions)

## Status
Draft (Phase 6 — not MVP-blocking)

## Summary
Supports a teacher generating and printing the same exercise for a whole class,
then entering or scanning results for a class report.

## Background
Per `docs/product/vision.md`:

```text
Teacher
  → Create session
  → Generate same exercise for N children
  → Print worksheets
  → Children complete them
  → Results entered or scanned
  → Class report
```

> The initial implementation does not need a full school-management system.

## Requirements

* Teacher can create a one-shot session (not a persistent classroom/roster
  system).
* Generate the same exercise (via `specs/004-exercise-plugin-engine/spec.md`)
  for N children.
* Produce printable worksheets (via `specs/007-printable-worksheets/spec.md`).
* Support entering results per child and producing a simple class report.

## Out of scope
* Full school/classroom management (rosters, ongoing class tracking).
* Automatic photo-based scanning (future, shared with
  `specs/007-printable-worksheets/spec.md`).

## Related
* `specs/004-exercise-plugin-engine/spec.md`
* `specs/007-printable-worksheets/spec.md`
* `specs/006-accounts-privacy/spec.md`
