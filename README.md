# learncoreskills/specs

Specs and reference documentation for the Primary Learning Platform, managed with
[GitHub Spec Kit](https://github.com/github/spec-kit).

## Structure

```
.specify/                  Spec Kit scaffold (constitution, templates, scripts, workflow)
  memory/constitution.md    Project constitution — principles every spec must be consistent with
  templates/                spec/plan/tasks/checklist/constitution templates
  scripts/bash/             create-new-feature.sh, check-prerequisites.sh, etc.

.claude/skills/             Spec Kit skills for Claude Code (speckit-constitution, speckit-specify,
                            speckit-plan, speckit-tasks, speckit-implement, speckit-clarify,
                            speckit-analyze, speckit-checklist, speckit-converge, speckit-taskstoissues)

docs/                       Stable "referential" — principles, vision, architecture
  product/
    vision.md                Product vision, MVP, philosophy, roadmap
    CURRICULUM.md             Mathematics competency list (placeholder)
  architecture/
    ARCHITECTURE.md           Technical principles
    decisions/                ADRs (added as decisions are made)

specs/                      Spec Kit feature specs (spec → plan → tasks), one folder per feature
  001-competency-model/
  002-mental-addition-exercise/
  003-mastery-engine/
  004-exercise-plugin-engine/
  005-daily-practice/
  006-accounts-privacy/
  007-printable-worksheets/
  008-teacher-mode/
```

Every `specs/<NNN>-<slug>/spec.md` follows Spec Kit's mandatory template shape
(prioritized user stories, numbered `FR-`/`SC-` requirements, key entities,
assumptions). `plan.md` and `tasks.md` are added per feature — via the
`/speckit-plan` and `/speckit-tasks` skills — once that feature's scope
stabilizes and its branch is opened; they are not pre-generated for every spec
up front.

Every spec must stay consistent with `.specify/memory/constitution.md`. If a
spec's requirements would conflict with a constitution principle, resolve the
conflict explicitly (amend the spec, or the constitution) — never override it
silently in code.

## Workflow

Feature work happens on a per-feature branch named after its spec folder
(e.g. `001-competency-model`), created via
`.specify/scripts/bash/create-new-feature.sh`, and merges back to `main` once
the feature is complete. Typical flow for a feature already specified here:

1. `/speckit-clarify` (optional) — resolve any remaining ambiguity before planning.
2. `/speckit-plan` — produce `plan.md` for the feature on its branch.
3. `/speckit-tasks` — produce `tasks.md`.
4. `/speckit-analyze` (optional) — cross-check spec/plan/tasks consistency.
5. `/speckit-implement` — execute the tasks.

## V1 scope

V1 is narrower than the full MVP defined in `docs/product/vision.md` — its only job is to prove
the core loop end-to-end: **Exercise → Answer → Feedback → Mastery → Next Exercise**, for a real
family with more than one child.

**In scope:**

1. `001-competency-model` — the model, with exactly one competency defined: `math.addition.mental`.
2. `004-exercise-plugin-engine` — the plugin interface + static registry, with exactly one plugin.
3. `002-mental-addition-exercise` — 5 tiers, 10-question sessions, single-attempt feedback.
4. `003-mastery-engine` — the v1 naive mastery formula (last-10 accuracy, no decay).
5. `006-accounts-privacy` (**partial** — see that spec's "V1 Scope" section) — multiple named
   local child profiles with fully separate per-child mastery data and switching between them.
   Pulled forward from Phase 3 because mixing two children's progress is a correctness bug, not a
   polish gap.
6. Mastery is shown as a plain percentage for V1 — the radar/spider chart from the vision doc is
   deferred (it's called out as a UI implementation detail in `003-mastery-engine/spec.md`, and a
   one-competency radar chart isn't meaningful yet).
7. No Level 1–5 badge/UI in V1 — with a single competency there's no real cross-competency
   progression to show yet.
8. **Architecture**: per `docs/architecture/decisions/0006-client-only-architecture.md`, there is
   no backend — the above business logic (001/003/004) runs entirely client-side, as independent
   TypeScript packages inside the React app. The practice loop works fully offline; nothing
   about a child is ever sent anywhere.

**Out of scope for V1** (deferred to later phases, per each spec's own Status line):
daily practice/adaptive sessions (005), the rest of accounts/privacy — country/age fields,
export/import, deletion (006), printable worksheets (007), teacher mode (008), any second
exercise or subject, and the real (non-naive) mastery algorithm.

## Related repos

* `learncoreskills/app` — React frontend, containing all business logic as independent
  packages (per `docs/architecture/decisions/0006-client-only-architecture.md`) — no separate
  backend repo
* `learncoreskills/blog` — daily blog content
