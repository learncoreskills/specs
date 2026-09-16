# Implementation Plan: Mathematics Syllabus View & Competency Grade Score

**Branch**: `024-syllabus-competency-score` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/024-syllabus-competency-score/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Add a per-grade "syllabus view" to the Mathematics subject page listing every competency
targeted at a selected grade with a live Passed/Not-yet status, navigable across adjacent
grades, opening a competency's existing practice flow on click. Replace the mastery engine's
existing 90%-threshold/min-5-attempts rule with a new 80%-threshold rule (20-attempt fast pass,
else rolling last-50 average), computed via a new pluggable, per-competency weighted
combination of activity and prerequisite-competency scores (equal-weight default) — this new
"Competency Grade Score" formula becomes the single source `GradeMastery.mastered` and every one
of its existing consumers reflect, rather than living beside the old rule.

## Technical Context

**Language/Version**: TypeScript (existing monorepo toolchain; no version change)

**Primary Dependencies**: React (web app), existing internal packages —
`@learncoreskills/mastery-engine`, `@learncoreskills/competency-model`,
`@learncoreskills/plugin-engine` — no new external dependencies

**Storage**: Browser localStorage, existing `MasterySignal[]` log (`apps/web/src/storage/masterySignals.ts`); no schema/storage changes — this feature is a read-side reinterpretation of the existing signal log plus new static weighting configuration (data, not stored state)

**Testing**: Vitest, existing per-package `tests/` (core packages) and colocated `*.test.ts(x)` (web app) conventions, 95% coverage thresholds

**Target Platform**: Web (responsive PWA), existing platform — no change

**Project Type**: Web application monorepo (existing `packages/core/*` + `apps/web`) — this feature extends existing packages, no new package needed unless the weighting/scoring logic warrants isolating in `mastery-engine` (see Project Structure below)

**Performance Goals**: No explicit new goal; syllabus view computes N competency scores client-side on render/navigation — must stay imperceptibly fast (<16ms typical) for a curriculum-sized N (tens of competencies per grade), consistent with existing `useMastery` hook's all-competencies-at-once computation pattern

**Constraints**: Must remain fully client-side/local-first (Constitution Principle IV) — no backend; must not introduce a second, parallel pass/mastery gate (FR-005); must not alter stored `MasterySignal` shape (backward-compatible with existing signal logs)

**Scale/Scope**: Mathematics only (FR-011); one new UI view (syllabus) plus a scoring-rule replacement inside the existing mastery engine and its ~6 existing consumers identified in research

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First** — PASS. Syllabus view is a status/navigation overlay on top of the existing practice loop; it does not introduce lesson content or gate practice behind anything.
- **II. Mastery Over Completion** — PASS, with an explicit provisional-formula obligation. FR-012 and the spec's Assumptions section already label the 80%/20-then-50 rule and equal-weight default as provisional, satisfying the principle's requirement that any pre-final mastery formula be explicitly marked as such. The plan must carry this label into `research.md`/`data-model.md` rather than presenting the new rule as validated.
- **III. Progressive, Non-Linear Difficulty** — PASS. No change to tier/grade exposure; Competency Grade Score is computed per existing grade, does not force linear progression, and the syllabus view is explicitly read-only browsing (FR-009) that doesn't gate anything.
- **IV. Local-First Privacy** — PASS. All computation stays client-side over the existing local `MasterySignal` log; no new network dependency or server component.
- **V. Plugin Architecture for Exercises** — PASS. Feature reads existing `ExerciseDefinition.competency`/`competencies` linkage; does not require modifying plugin contracts. New weighting config is additive metadata on competencies, not a plugin-contract change.
- **VI. Determinism & Testability** — PASS, is a hard gate for implementation. The new Competency Grade Score formula (weighted combination, 20-then-50 rule) MUST be deterministic given a signal log and MUST be unit-tested at the same rigor as the existing `mastery-engine` package (95% coverage convention). This is a binding requirement on Phase 1 design, not just a note.
- **VII. Multilingual and Multi-Subject by Design** — PASS. Syllabus view must use `nameKey`/`descriptionKey` i18n keys already on `Competency`, not hardcoded strings; per FR-011 no non-Mathematics data is added, but the mechanism (weighting, scoring) must not be structurally Mathematics-only in code (consistent with how `competency-model` is already subject-agnostic).
- **VIII. Free Core, Paid Convenience** — PASS. Syllabus view is core practice-loop navigation, not a monetized add-on; no gating introduced.
- **Development Workflow (3-repo sequence)** — IN PROGRESS. `specs` step satisfied by this spec/plan; `app` implementation and `blog` write-up remain outstanding and must both land before this feature is considered complete (tracked outside this plan, per CLAUDE.md).

No violations requiring Complexity Tracking justification.

### Post-Phase-1 re-check

Re-evaluated after data-model.md, contracts/, and quickstart.md were written:

- All eight principles remain PASS; Phase 1 design did not introduce a backend, a second
  mastery gate, a hardcoded per-grade list, a non-Mathematics data entry, or a plugin-contract
  change. `contracts/mastery-engine.md` confirms the replacement is signature-compatible for
  every existing consumer (no call-site edits needed), directly reinforcing FR-005/Principle
  VI rather than introducing new risk.
- Principle II's provisional-formula obligation is now also carried into
  `contracts/mastery-engine.md` (constants annotated "provisional, FR-012") and
  `data-model.md`, not just the spec — closing the loop research.md §6 identified.
- Development Workflow item remains IN PROGRESS by design (this command only produces the
  `specs`-repo planning artifacts); unchanged from the pre-Phase-0 check.

No new violations. Complexity Tracking remains empty.

## Project Structure

### Documentation (this feature)

```text
specs/[###-feature]/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
app/
├── packages/core/
│   ├── competency-model/
│   │   └── src/
│   │       └── types.ts              # add CompetencyScoreInput / weighting config to Competency (or sibling type)
│   └── mastery-engine/
│       ├── src/
│       │   ├── grade-mastery.ts      # MASTERY_THRESHOLD → replace rule: 80% threshold, 20-then-50 window
│       │   ├── competency-score.ts   # NEW: weighted-combination Competency Grade Score (FR-006/FR-007)
│       │   ├── topic-grade.ts        # grade-up branch now reads new rule; WEAK_THRESHOLD/grade-down unchanged
│       │   └── index.ts              # export new score fn + updated constants
│       └── tests/
│           ├── grade-mastery.test.ts       # update for new threshold/window
│           └── competency-score.test.ts    # NEW
│
└── apps/web/
    └── src/
        ├── curriculum.ts             # add per-competency input weighting config (data-driven, FR-007/FR-010)
        ├── components/
        │   ├── SubjectPracticePage.tsx    # add "syllabus" screen/tab alongside picker/session
        │   ├── SyllabusView.tsx           # NEW: per-grade competency list + prev/next grade nav (FR-001–003)
        │   └── SyllabusView.test.tsx      # NEW
        └── hooks/
            └── useMastery.ts          # verify it composes over the same replaced score fn (no parallel gate)

specs/024-syllabus-competency-score/    # this feature's design docs (current repo)
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
└── contracts/
```

**Structure Decision**: Existing monorepo layout, no new packages. Scoring-rule changes are
confined to `@learncoreskills/mastery-engine` (single source of truth per FR-005, so its ~6
existing consumers — `daily-session.ts`, `topic-grade.ts`, `useMastery.ts`,
`mathematicsRadar.ts`, `TopicMasteryTags.tsx`, `GradePicker.tsx`, `skillTable.ts` — pick up the
new rule automatically through the same exported functions/types they already call). The new
weighting configuration extends `competency-model`'s types and is populated as data in
`apps/web/src/curriculum.ts`, consistent with FR-010's "no hardcoded per-grade list in the
presentation layer." The syllabus view is new UI added to the existing
`SubjectPracticePage.tsx` screen-state-machine, reusing `GradePicker`'s pattern of constructing
a `PracticeSessionSelection[]` to hand off to the existing `PracticeSession` flow (FR-008/FR-009)
rather than building a parallel entry point.

## Complexity Tracking

*No violations — Constitution Check is a full PASS (Development Workflow item is in-progress,
not a violation; see above). This section is intentionally empty.*
