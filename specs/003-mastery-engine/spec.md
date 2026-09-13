# Spec 003 — Mastery Engine

## Status
Draft

## Summary
Defines how the system estimates whether a child has mastered a competency,
producing the per-competency mastery percentages shown to parents/children.

## Background
Per `docs/product/vision.md`:

> The system should estimate whether a child has actually mastered a
> competency. ... 100% should not simply mean answering a fixed number of
> questions correctly once.

## Requirements

* Each child has a mastery value (0–100%) per competency.
* Mastery must reflect sustained, reliable performance — not a single correct
  streak.
* The system must be able to prioritize a child's weaknesses and recommend
  what to practice next (feeds `specs/005-daily-practice/spec.md`).
* Mastery calculation inputs come from exercise plugin results (accuracy,
  speed, consistency, difficulty — see `specs/004-exercise-plugin-engine/spec.md`).
* Mastery calculation must be deterministic and testable (per
  `docs/architecture/ARCHITECTURE.md` Testability principle).
* A radar/spider chart is the intended high-level visualization (implementation
  detail, not part of this spec's core logic).

## Out of scope
* The specific mastery algorithm/formula — to be defined once Phase 1 exercise
  data exists to validate against.
* UI/visualization implementation.

## Open questions
* [ ] What decay/forgetting model, if any, applies to previously mastered
      competencies?
* [ ] How many data points are required before a competency can be considered
      "mastered"?

## Related
* `specs/001-competency-model/spec.md`
* `specs/004-exercise-plugin-engine/spec.md`
* `specs/005-daily-practice/spec.md`
