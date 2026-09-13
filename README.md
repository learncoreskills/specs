# learncoreskills/specs

Specs and reference documentation for the Primary Learning Platform.

## Structure

```
docs/                       Stable "referential" — principles, vision, architecture
  product/
    vision.md                Product vision, MVP, philosophy, roadmap
    CURRICULUM.md             Mathematics competency list (placeholder)
  architecture/
    ARCHITECTURE.md           Technical principles
    decisions/                ADRs (added as decisions are made)

specs/                      Spec Kit-style feature specs (spec → plan → tasks)
  001-competency-model/
  002-mental-addition-exercise/
  003-mastery-engine/
  004-exercise-plugin-engine/
  005-daily-practice/
  006-accounts-privacy/
  007-printable-worksheets/
  008-teacher-mode/
```

Each folder under `specs/` currently contains a `spec.md` (what to build).
`plan.md` and `tasks.md` will be added once a feature's scope stabilizes, or
once the [GitHub Spec Kit](https://github.com/github/spec-kit) CLI is adopted
(`.specify/` scaffold).

## Suggested build order (Phase 1)

1. `001-competency-model`
2. `004-exercise-plugin-engine`
3. `002-mental-addition-exercise`
4. `003-mastery-engine`

## Related repos

* `learncoreskills/app` — code (POC / product)
* `learncoreskills/blog` — daily blog content
