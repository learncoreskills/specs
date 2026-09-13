# Spec 001 — Competency Model

## Status
Draft

## Summary
Defines the core data model representing a "competency" — the atomic unit of
knowledge/skill that the mastery system tracks per child. This underlies every
other system (exercises, mastery, levels, curriculum).

## Background
Per `docs/product/vision.md`, each child has a mastery value for every
competency (e.g. Addition 91%, Subtraction 76%, ...). The competency model must
exist before the mastery engine, exercise plugins, or curriculum content can be
built.

## Requirements

* A competency has:
  * a unique identifier
  * a human-readable name (multilingual — see i18n note below)
  * a subject (e.g. "mathematics")
  * a target Level (1–5)
  * zero or more prerequisite competencies
  * one or more difficulty tiers
* Competencies form a tree/graph (a competency can depend on prior competencies).
* The model must not assume linear progression — a child may work on multiple
  competencies in parallel (per vision doc, Levels section).
* The model must support future subjects beyond mathematics without redesign.
* Competency names/descriptions must be internationalizable (no hardcoded
  strings baked into the identifier or data model).

## Out of scope
* The actual mathematics competency tree content (tracked in
  `docs/product/CURRICULUM.md`).
* Mastery calculation logic (see `specs/003-mastery-engine/spec.md`).

## Open questions
* [ ] Is a competency ID stable across curriculum versions/national curricula?
* [ ] How are difficulty tiers represented — enum, numeric scale, or per-plugin?

## Related
* `docs/product/CURRICULUM.md`
* `specs/003-mastery-engine/spec.md`
* `specs/004-exercise-plugin-engine/spec.md`
