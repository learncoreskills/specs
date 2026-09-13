# Spec 002 — Mental Addition Exercise (First Exercise Plugin)

## Status
Draft

## Summary
The first concrete exercise/game, used to validate the exercise plugin
architecture end-to-end (question generation → answer → validation → scoring →
mastery signal).

## Background
Per `docs/product/vision.md` Phase 1, the first mental-maths exercise is
explicitly called out as the initial deliverable that proves the core loop:

**Exercise → Answer → Feedback → Mastery → Next Exercise**

## Requirements

* Trains the "mental addition" competency (single-digit and two-digit addition,
  difficulty tiers TBD — see `docs/product/CURRICULUM.md`).
* Generates addition questions appropriate to a given difficulty tier.
* Accepts a numeric answer.
* Validates the answer deterministically.
* Provides immediate feedback (correct/incorrect).
* Distinguishes accuracy, speed, and consistency as separate signals (per
  vision doc "Mental mathematics" section) — speed is recorded but should only
  affect mastery where speed is educationally meaningful for addition fluency.
* Emits a mastery signal consumable by the mastery engine
  (`specs/003-mastery-engine/spec.md`).
* Conforms to the general exercise plugin contract
  (`specs/004-exercise-plugin-engine/spec.md`) — this spec should not duplicate
  that contract, only apply it.

## Out of scope
* UI/visual design of the exercise screen.
* Other operations (subtraction, multiplication, etc.) — separate specs once
  this one is proven.

## Definition of done
* A child can complete a session of mental addition questions at a given
  difficulty tier and receive a mastery-relevant result.

## Related
* `specs/001-competency-model/spec.md`
* `specs/003-mastery-engine/spec.md`
* `specs/004-exercise-plugin-engine/spec.md`
