# Implementation Plan: Mixed-Operation Practice Sessions & Grade Rename

**Branch**: `015-mixed-operations-grade-rename` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/015-mixed-operations-grade-rename/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Two coupled changes to the existing mental-arithmetic practice loop (`002`, `003`, `004`, `005`,
`014`): (1) the practice-session picker (`TierPicker.tsx`) becomes a multi-select operation
checklist — each checked operation keeps its own grade selector — and session composition grows a
new pure function that allocates a fixed 10-question total round-robin across the checked
operations and deterministically interleaves them, reusing each operation's existing
`createSession`/plugin unchanged underneath; (2) the word "tier" is renamed to "grade" across the
competency/plugin/mastery/daily-practice/exercise layers, and the unrelated pre-existing
`Competency.level` field is renamed `targetGrade` to avoid colliding with it — both renames are
pure identifier/label changes with no behavioral change to the underlying 5-rung scale or the
mastery formula. The one genuinely stateful part of the rename is `MasterySignal.tier` → `.grade`,
which is persisted per child (live `mastery-signals` localStorage key, and the versioned
`@learncoreskills/child-export` file format) — that gets an explicit migration, following the
schema-versioning pattern `child-export` already established for its v1→v2 step.

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode, Node 20+ toolchain — unchanged, same as every
prior feature in this repo.

**Primary Dependencies**: No new dependencies. Touches, as workspace packages:
`@learncoreskills/competency-model` (001), `@learncoreskills/plugin-engine` (004),
`@learncoreskills/mastery-engine` (003), `@learncoreskills/daily-practice` (005),
`@learncoreskills/mental-addition`/`mental-subtraction`/`mental-multiplication`/`mental-division`
(002/014), `@learncoreskills/child-export` (011), and `apps/web` itself (`curriculum.ts`,
`exercises.ts`, `registry.ts`, `storage/masterySignals.ts`, `radar/mathematicsRadar.ts`, the
`TierPicker`/`PracticeSession` components and their parent-facing consumers). React 18 /
react-router (existing `apps/web` stack), Vitest + React Testing Library for tests (existing).

**Storage**: Client-only, per-child `window.localStorage` (`@learncoreskills/profiles`'
`childStorageKey`), unchanged mechanism. Two persisted shapes are affected by the rename:
1. The live, unversioned `mastery-signals` key (`apps/web/src/storage/masterySignals.ts`) — each
   stored `MasterySignal` currently has a `tier` field; needs an in-place, idempotent read-time
   migration to `grade` (no schema-version field exists for this key today, so the migration is
   detected structurally: an object with `tier` and no `grade` is a pre-rename record).
2. The versioned child-export JSON file (`@learncoreskills/child-export`, currently
   `CURRENT_SCHEMA_VERSION = 2`) — gets a new `ChildExportFileV3` shape (`masterySignals[].grade`
   instead of `.tier`) plus a registered `migrations.ts` step from `2 → 3`, following the exact
   pattern already used for the `1 → 2` step (adding `profile.currentGrade`).

`Competency.level`/`tierCount` are **not** persisted per child — they're static fields on the
hardcoded `Competency` objects in `apps/web/src/curriculum.ts` — so renaming `level` → `targetGrade`
is a source-only change with no data migration needed.

**Testing**: Vitest (unit, all packages) + Vitest/React Testing Library (`apps/web` components).
Existing 95% line/branch coverage gate (ADR-0004) applies to every touched package. New coverage
required for: the mixed-session composer (proportional split + deterministic interleave, including
the 1-operation-checked parity case), the `mastery-signals` read-time migration (old-shape,
new-shape, and mixed-shape idempotency), and the `child-export` v2→v3 migration (mirroring the
existing v1→v2 test pattern in `packages/core/child-export/src/parse.test.ts` and
`tests/fixtures/`).

**Target Platform**: Browser, via the existing React app shell (ADR-0006/0007) — no change.

**Project Type**: web application — npm workspace packages + `apps/web`, inside the single
`learncoreskills/app` repo.

**Performance Goals**: N/A — same order of magnitude of work as today (generating up to 10 small
arithmetic questions per session, plus a small array shuffle/migration over typically tens to low
hundreds of stored signals).

**Constraints**: Session composition MUST be deterministic given its seed (Constitution Principle
VI) — the round-robin allocation across checked operations and the interleave/shuffle order are
both pure functions of `(selections, seed)`, no `Math.random()`. The `mastery-signals` migration
MUST be idempotent (FR-012) and MUST NOT drop or reorder any signal. Renaming `MasterySignal.tier`
→ `.grade` MUST NOT change what `computeGradeMastery`/`computeCompetencyMastery` (renamed from
`computeTierMastery`) compute for a given set of answers — SC-003 requires byte-identical mastery
percentages before/after. `Competency.level` → `targetGrade` and the practice-session "grade" (ex-
tier) MUST stay visibly distinct wherever both could appear (FR-010) — no shared label, no shared
field name, no merged control.

**Scale/Scope**: Four exercise packages, the competency model, plugin-engine, mastery-engine,
daily-practice, child-export, and the `apps/web` picker/session/parent-facing UI — a rename across
an already-shipped surface plus one new session-composition function and one new picker UI. No new
operations, no mastery-formula change, no session-length change (spec Out of Scope).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | No lesson/explanation gate added; still Practice → Feedback → Adapt | PASS |
| II. Mastery Over Completion | Mastery formula (003) untouched; mixing operations in a session cannot merge/average their signals (FR-007) — each question's signal still tags its own competencyId | PASS |
| III. Progressive, Non-Linear Difficulty | Every competency still exposes 5 grades (renamed from tiers); the user-facing "Grade 1-5" wording now matches the constitution's own v1.6.1 wording exactly, closing a pre-existing gap where the UI said "Tier" | PASS |
| IV. Local-First Privacy | All storage/computation stays on-device; the migration is a local read-time transform, no network call | PASS |
| V. Plugin Architecture for Exercises | No plugin contract redefinition — `generateQuestion(grade, seed)`/`validateAnswer` keep the same shape, only the parameter's name changes; mixed-session composition lives in `apps/web`, outside the plugin contract, calling each plugin's existing `createSession` unchanged | PASS |
| VI. Determinism & Testability | New composer function is pure/seeded; migration is pure/idempotent; both heavily unit-tested per the existing 95% gate | PASS |
| VII. Multilingual, Multi-Subject by Design | UI label change ("Tier" → "Grade") is plain display text already following this app's pre-i18n convention (no i18n layer exists yet, per `curriculum.ts`'s own comments) — no regression, no new hardcoded string baked into an identifier | PASS |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface touched | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/015-mixed-operations-grade-rename/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root: `learncoreskills/app`)

```text
packages/
  core/
    competency-model/src/types.ts        # Competency.level -> targetGrade
    plugin-engine/src/
      types.ts                           # MasterySignal.tier -> grade; Plugin.generateQuestion(tier,...) -> (grade,...)
      tier.ts -> grade.ts                # isValidTier -> isValidGrade
      index.ts                           # export rename
    mastery-engine/src/
      types.ts                           # TierMastery -> GradeMastery; CompetencyMastery.tiers -> grades
      tier-mastery.ts -> grade-mastery.ts # computeTierMastery -> computeGradeMastery
      competency-mastery.ts              # updated call sites + field name
      index.ts                           # export rename
    daily-practice/src/
      types.ts                           # DailySessionBlock.tier -> grade; forcedTier -> forcedGrade
      daily-session.ts                   # deriveCurrentTier -> deriveCurrentGrade, etc.
    child-export/src/
      types.ts                           # + ChildExportFileV3 (masterySignals[].grade); CURRENT_SCHEMA_VERSION = 3
      migrations.ts                      # + registered 2 -> 3 step (tier -> grade on every signal)
      parse.ts / serialize.ts            # updated to V3
    child-export/tests/fixtures/
      v3.json                            # new fixture, mirrors v1/v2 pattern
  exercises/
    mental-addition/src/{types,generate,plugin}.ts     # Tier -> Grade; tier field/param -> grade
    mental-subtraction/src/{types,generate,plugin}.ts  # same
    mental-multiplication/src/{types,generate,plugin}.ts # same
    mental-division/src/{types,generate,plugin}.ts     # same

apps/web/src/
  curriculum.ts                          # level: 1 -> targetGrade: 1 on every Competency literal
  exercises.ts                           # Tier -> Grade; NormalizedQuestion/Session.tier -> grade;
                                          # createSession(tier,...) -> (grade,...)
  registry.ts                            # unchanged (no tier/level reference)
  radar/mathematicsRadar.ts              # c.level -> c.targetGrade
  storage/masterySignals.ts              # + migrateStoredSignal() applied in readMasterySignals
  mixedSession.ts                        # NEW: composeMixedSession(selections, seed) -> NormalizedSession-like
  components/
    TierPicker.tsx -> GradePicker.tsx    # multi-select checkboxes + per-operation grade select
    PracticeSession.tsx                  # selections: {exerciseKey, grade}[] instead of exerciseKey+tier;
                                          # builds its session via composeMixedSession
    MasteryDisplay.tsx                   # no field renamed here directly, but its CompetencyMastery
                                          # input type changes shape (tiers -> grades) — consumer only
    parent/AdvancementReport.tsx         # mastery.tiers -> mastery.grades
  App.tsx                                # Screen type: tier -> grade / single exerciseKey -> selections[]
```

**Structure Decision**: No new packages. The rename touches the existing package boundaries in
place (competency-model → plugin-engine → mastery-engine/daily-practice/child-export → the four
exercise packages → `apps/web`), matching each package's existing internal structure exactly — this
is a rename plus a migration step, not a new subsystem. The one new production file,
`apps/web/src/mixedSession.ts`, lives beside `exercises.ts`/`registry.ts` (existing `apps/web`
session-composition code) rather than as a new package, because it is pure UI/session-orchestration
glue over the plugins' already-public `createSession` functions — it doesn't implement the `Plugin`
contract itself (Principle V) and has nothing a second consumer would import. `SkillsFrameworkTier`
(`apps/web/src/skillsFrameworkSkills.ts`, spec 013's Competency Reference feature) is a same-named
but unrelated pre-existing identifier — a curriculum grade-band label ("P"/"G1"–"G5") for the
parent-facing skills reference, not the per-operation practice difficulty this feature renames — and
is intentionally left untouched; spec.md's FR-008 does not list spec 013, and folding it in here
would be undiscussed scope creep. Flagged as a candidate follow-up, not part of this feature.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

Design confirms the pre-design gate table: the mixed-session composer stays a pure, seeded function
outside the plugin contract; the rename touches only identifiers/labels and one persisted field
(`MasterySignal.tier`/`.grade`), covered by an explicit, tested, idempotent migration on both
persistence paths (live localStorage and the versioned export file); `targetGrade` and the
practice "Grade" remain separate fields on separate types (`Competency.targetGrade` vs.
`GradeMastery.grade`/session selections), never merged. Still PASS across the board; no complexity
to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
