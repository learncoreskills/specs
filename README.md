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
    MATH-COMPETENCY-REFERENCE.md  Worldwide mathematics competency reference
  syllabus-detailed/         Detailed mathematics syllabus (generated from the mathematics catalogue)
  architecture/
    ARCHITECTURE.md           Technical principles
    decisions/                ADRs (added as decisions are made)

specs/                      Specs (see specs/README.md)
  domain/<name>/spec.md       Implemented product: one self-sufficient spec per domain
  feature/<NNN-slug>/         In-progress spec-kit features (spec -> plan -> tasks)
  BACKLOG.md                  Ideas with no spec yet
```

Every `specs/feature/<NNN>-<slug>/spec.md` follows Spec Kit's mandatory template shape
(prioritized user stories, numbered `FR-`/`SC-` requirements, key entities,
assumptions). `plan.md` and `tasks.md` are added per feature — via the
`/speckit-plan` and `/speckit-tasks` skills — once that feature's scope
stabilizes; they are not pre-generated for every spec
up front.

Every spec must stay consistent with `.specify/memory/constitution.md`. If a
spec's requirements would conflict with a constitution principle, resolve the
conflict explicitly (amend the spec, or the constitution) — never override it
silently in code.

## Workflow

Feature folders are created under `specs/feature/` via
`.specify/scripts/bash/create-new-feature.sh` (or `/speckit-specify`); all work lands on `main`
(no per-feature branches). Finished features are merged into `specs/domain/<domain>/spec.md` and
their folder is deleted (next spec number: 098). Typical flow for a feature:

1. `/speckit-clarify` (optional) — resolve any remaining ambiguity before planning.
2. `/speckit-plan` — produce `plan.md` for the feature.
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

## This repo's independent publish step (docs)

Per research.md Decision 6 of spec 029-independent-deployment (now [seo-and-deployment](specs/domain/seo-and-deployment/spec.md)) and
FR-015 of that spec, this repo also publishes the parent-facing
product/architecture documentation (`docs/product/*.md`, `docs/architecture/*.md`,
`docs/architecture/decisions/*.md`) to `learncoreskills/distrib`'s `docs/` path, **independently of
the framework** (`app`), the mathematics subject (`subject-math`), and the blog. Publishing a docs
update never requires a framework/subject/blog rebuild or redeploy, and vice versa. Concretely (see
`.github/workflows/ci-cd.yml`):

1. **`quality` job** — `npm install`, `npm run lint`, `npm run typecheck`, `npm run coverage`
   (`scripts/buildDocsIndex.ts`'s index-generation logic).
2. **`deploy` job** (main branch only, after `quality` passes) — runs `npm run build`
   (`scripts/buildDocsIndex.ts`, which walks the three docs source patterns above and emits
   `dist/index.json` plus a copy of each doc's markdown), then pushes `dist/` to
   `learncoreskills/distrib`'s `docs/` path via `peaceiris/actions-gh-pages`, using its own
   `DOCS_DISTRIB_DEPLOY_TOKEN` secret (distinct from every other repo's own deploy token).

The already-deployed framework fetches this at runtime: `/docs/index.json` for the docs index,
then a given doc's own markdown file on demand for its detail view — no build-time inlining, no
framework redeploy. This is a separate pipeline from `loadSpecs.ts`'s spec-status feature tracker
(`specs/specs/domain/*/spec.md`, `specs/specs/feature/*/spec.md` and `tasks.md`), which stays build-time-inlined into `app`'s own build (out of
scope for 029-independent-deployment — a per-feature status list, not parent-facing product
documentation).

To carry this out by hand (e.g. the CI runner is unavailable): run `npm run build` locally, then
copy `dist/`'s contents into `learncoreskills/distrib`'s `docs/` path and push that repo — that's
the entirety of what the `deploy` job automates.

This publish step is distinct from, and unrelated to, the specs → app → blog *feature-workflow*
sequence described above (that sequence governs how a *feature* is specified/implemented/written
up; this one publishes *product/architecture documentation content*).

## Related repos

* `learncoreskills/app` — React frontend, containing all business logic as independent
  packages (per `docs/architecture/decisions/0006-client-only-architecture.md`) — no separate
  backend repo
* `learncoreskills/subject-math` — the mathematics subject, published as an independent,
  runtime-loaded plugin for `app` (029-independent-deployment)
* `learncoreskills/blog` — daily blog content, published independently (029-independent-deployment)

## License

- **Software** (source code and scripts): [GNU AGPL-3.0](LICENSE).
- **Educational content and documentation** (lessons, activities, texts, articles, specs):
  [CC BY-SA 4.0](LICENSE-CONTENT).
- **Artwork and branding** (characters, illustrations, images, icons, the LearnCoreSkills name and logo):
  all rights reserved. Not covered by the licenses above.

Contact: mail@learncoreskills.com
