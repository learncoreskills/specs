# Spec 078: Framework modularisation

Status: Open. Created 2026-10-21. Decision: `docs/architecture/decisions/0009-minimal-framework-shell.md`.

## Goal
`apps/web` becomes a minimal, stable framework shell. Subject content, site content and most curriculum logic
live in modules loaded at runtime. The owner almost never rebuilds the framework; content and subject changes
ship by publishing static files. Children and parents see no change: same pages, URLs, progress and languages.

## Scope
IN:
- Remove hard-coded subject id and publish folder.
- Move curriculum, mental math, radar, math-only components and math strings to the mathematics subject.
- Make `subjects/mathematics/catalogue/` the only structure source; delete the duplicates.
- Runtime fetch for guides, intro, legal.
- Extract remaining framework modules into `packages/core` packages.
- A measurable size gate on `apps/web/src`.

OUT:
- New features, new activities, UI redesign, new subjects.
- Any backend (ADR-0006 stays).
- Changes to blog and docs fetching (already runtime).
- Changing saved-progress keys, competency ids or public URLs.

Related domain specs (under `specs/domain/`): `activity-engine-and-plugins`, `profiles-and-persistence`,
`ads-and-consent`, `seo-and-deployment`, `navigation-and-urls`, `homepage-and-content`, `i18n`, `mathematics`.

## Target module map
Line counts are non-test lines in `apps/web/src` today (orchestrator findings).

| Module | Contains | Destination |
|---|---|---|
| App shell | routing, layout, providers, composition root | stays in app (thin) |
| Subject loader | index and manifest fetch, contract check, plugin registration (`domain/session`) | new package `subject-loader` in `packages/core` |
| Progress and mastery | progress store wiring, mastery hooks, session glue | existing `progress-store`, `mastery-engine`; glue moves into them |
| Profiles and export | profile UI logic, `report` | existing `profiles`, `child-export` |
| Consent and ads | `ads/` (0.5k), consent state | new package `consent-ads` |
| SEO core | `seo/` (1.5k): head tags, sitemap and prerender helpers, structured data | new package `seo-core`; subject titles come from subject data |
| Curriculum | `domain/curriculum` (skills framework, titles, syllabus, skill groups, topics) | deleted; structure read from the catalogue via the subject loader |
| Mental math | `domain/mentalMath` | moves to `subjects/mathematics` |
| Radar | `radar/mathematicsRadar` | moves to `subjects/mathematics` |
| Math-only components | components that mention math (list produced in P1) | moves to `subjects/mathematics`, or becomes generic via subject data |
| Subject strings | math entries in `i18n/strings.ts` (11.6k), `activityDescriptions.ts` (2.8k), `preschoolLabels.fr.ts` (0.7k) | moves to `subjects/mathematics` (en + fr together); shell keeps only UI chrome strings |
| Guides | `content/guides` | content repo, runtime fetch |
| Intro | `content/intro` | content repo, runtime fetch |
| Legal | `content/legal` | content repo, runtime fetch |
| Blog, docs | already fetched | unchanged |
| Engine glue | `activity-engine/` (0.1k), `hooks/`, `storage/`, `io/` | stays or folds into the packages above; reviewed in P3 |

## Phases
Each phase lands on main alone, with its gate green. Gate command everywhere:
`scripts/validate.ps1 -Repo app -Quick` (read only the last line: `ALL PASS` or `FAIL: repo/step`). When
subject files change, also run `scripts/validate.ps1 -Repo mathematics`. Before closing a phase, do a manual
check with `../app/scripts/build.ps1` then `../app/scripts/serve.ps1`.

### P0 Decouple
Status (2026-10-21, uncommitted in `app/`):
- Done: contract version is exported by `packages/core/subject-contract` (`SUBJECT_CONTRACT_VERSION`, with a test
  against package.json) and the loader uses it. Typecheck and contract/session tests pass.
- Blocked on a decision: `/subjects/index.json` entries have no publish folder, so `SUBJECT_PUBLISH_FOLDER` cannot be
  removed yet. Option A: add an optional `manifestUrl` to each index entry (written by the subjects repo build and
  published with distrib), with the framework preferring it. Option B: keep the mapping as a marked temporary until P1.
- Not part of P0: about 20 other literal `"math"` uses in `apps/web/src` (mostly `useSubjectLoadState("math")` and
  `BuildInfo subjectId="math"`) sit in math-specific components that move in P1. The acceptance grep applies at P1's end.
- Pre-existing gate failure, unrelated: `loadSpecs.test.ts` expects spec folder `058-adsense-compliance`, deleted in
  commit `5180815`.

Work: delete `SUBJECT_PUBLISH_FOLDER` and `MATH_SUBJECT_ID`; read subject id and publish folder from
`/subjects/index.json` and the manifest; take the accepted contract version from `subject-contract`.
Acceptance:
- A search for the subject id literal, the publish-folder literal and the contract-version literal finds
  nothing in `apps/web/src` or `packages/core` (outside tests and fixtures).
- A test with a fake second subject (different id and folder) loads and registers.
- Existing routes and saved progress behave identically.
Validation: gate command plus the new two-subject test.
Rollback: revert the phase commits; no data or file format changed.

### P1 Subject content out
Work, in order:
1. Parity check (required): a script compares the catalogue (`subject.json`, `K.json`, `G1..G6.json`) with
   `domain/curriculum` for levels, topics, skills, ids, order, en/fr titles and group membership. Output is a
   diff report. Every difference is resolved in the catalogue, or accepted by the owner, before step 3.
2. Switch the app to read structure from the catalogue via the subject loader (dual path: catalogue first,
   legacy fallback, as in ADR-0008 R11).
3. Delete `skillsFrameworkSkills*.ts`, `skillsFrameworkTitles.ts`, `syllabus*.ts`, `skillGroups.ts`,
   `topics.ts` and the rest of `domain/curriculum`, plus the fallback.
4. Move `domain/mentalMath`, `radar/mathematicsRadar`, math-only components and math strings to
   `subjects/mathematics`; the shell reaches them only through the subject contract.
Acceptance:
- Parity report is empty or signed off, and a test keeps the check running while both paths exist.
- Skill, topic and grade URLs and prerendered pages are unchanged (compare a before/after URL list).
- No non-test file under `apps/web/src` mentions math, beyond neutral wording in shell UI strings.
- en and fr strings are both present for everything moved.
Validation: gate command; `scripts/validate.ps1 -Repo mathematics`; URL-list diff.
Rollback: revert the step. Because of the dual path, steps 1 and 2 stay safe if step 3 or 4 is reverted.
Never delete legacy files in the same commit as the switch.

### P2 Site content out
Work: publish guides, intro and legal as static files with an index (same pattern as `/blog/index.json`);
the shell fetches them with loading and error states and caches them; prerender includes them for SEO.
Acceptance:
- `apps/web/src/content` holds no guide, intro or legal text.
- A failed load shows a clear message, not a blank page; legal pages stay reachable.
- Prerendered HTML for guides, intro and legal still contains the text (see `seo-and-deployment`).
- en and fr are both served.
- Changing a guide needs no framework rebuild (demonstrate once).
Validation: gate command; local serve smoke check; `site-health-monitor` after deploy.
Rollback: revert the fetch switch; keep the old bundled files until the deployed site passes the health check.

### P3 Framework modules as packages
Work: extract shell glue, subject-loader, progress/mastery glue, profiles + export, consent/ads and SEO core
into packages (see map). Each has a one-file public API, no import of app code, and its own tests.
Acceptance:
- Each new package reaches 95%+ coverage (ADR-0004) and has a short README of its public API.
- A boundary check (lint rule or script) fails if the app imports package internals or a package imports
  the app.
- No behaviour change: smoke tests and saved-progress fixtures pass.
Validation: gate command (lint, typecheck, test, coverage); `architect` agent review of module boundaries.
Rollback: extract one module per commit so each can be reverted alone.

### P4 Thin composition and size gate
Work: remove leftovers, make `apps/web` composition only, add the size check to the validation script.
Acceptance (measurable): non-test lines in `apps/web/src` are at least 40% below the baseline. Measured
baseline on 2026-10-21: **29,493 lines** (`.ts`/`.tsx`, excluding tests and `content/`). The target is therefore
at most about 17,700 lines. Measure from `app/apps/web/src` with:
`find . -type f \( -name '*.ts' -o -name '*.tsx' \) -not -name '*.test.*' -not -path './content/*' | xargs cat | wc -l`
Re-run at P4 and compare with the baseline above.
Validation: gate command; the size command; full `scripts/validate.ps1 -Repo all`.
Rollback: the size check is a script; if it blocks an urgent fix, remove it and note why here.

## Completion
Per `specs/CLAUDE.md` and `blog/CLAUDE.md`, this feature is done only when all three exist: this spec (with
`tasks.md`), the implementation in `../app`, and a blog write-up in `../blog` (use the `docs-blog` skill after
P4). No `/speckit-*` skill checks the blog step, so verify it before reporting the feature finished. Move the
ADR status to Accepted at P0 start, on owner confirmation.

## Open questions
None new. Not verified in this pass:
- The "~63 files mention math" figure (from a grep, not re-counted).
- Whether the catalogue and `domain/curriculum` already agree; P1 step 1 answers this.
- Which components are math-only; P1 produces the list.
- How prerender consumes bundled content today, and how it should read fetched content (P2 design).
