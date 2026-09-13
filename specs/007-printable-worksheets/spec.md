# Spec 007 — Printable Worksheets

## Status
Draft (Phase 5 — not MVP-blocking)

## Summary
Allows generating a paper worksheet from an exercise, with manual result entry
feeding back into mastery.

## Background
Per `docs/product/vision.md`:

> 1. Generate worksheet. 2. Child completes it on paper. 3. Parent/teacher
> enters answers. 4. System calculates the result. 5. Mastery is updated.

Automatic handwriting/OCR recognition is explicitly **not required** for the
first implementation. A future version may support:

**Photo → OCR → answers → automatic correction → mastery**

## Requirements (first implementation)

* Generate a printable worksheet from an exercise plugin's question generation
  logic (per `specs/004-exercise-plugin-engine/spec.md`).
* Support manual entry of results by a parent/teacher.
* Feed manually entered results into the mastery engine identically to
  digital exercise results.

## Out of scope (first implementation)
* OCR / handwriting recognition.
* Automatic photo-based scanning and correction.

## Related
* `specs/004-exercise-plugin-engine/spec.md`
* `specs/003-mastery-engine/spec.md`
* `specs/008-teacher-mode/spec.md`
