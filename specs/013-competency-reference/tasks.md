---

description: "Task list for the Parent Competency Reference feature"
---

# Tasks: Parent Competency Reference

**Input**: Design documents from `/specs/013-competency-reference/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, quickstart.md

**Tests**: Included — every existing component under `app/apps/web/src/components/parent/` ships
a sibling `.test.tsx`; this feature follows the same convention.

**Organization**: Tasks are grouped by user story (spec.md) so each can be implemented and
verified independently. All file paths are relative to the `app` repo (a sibling of this `specs`
repo), inside `apps/web/src/`.

## Phase 1: Setup

- [x] T001 Confirm `app` repo dev environment works: `cd app && npm install && npm run dev --workspace apps/web` starts and `/parent` loads (no new dependency is expected — this is a smoke check, per plan.md's "no new primary dependencies").

## Phase 2: Foundational (blocking prerequisites)

- [x] T002 Create `apps/web/src/skillsFrameworkSkills.ts` exporting `SkillsFrameworkTier` (union of `"P" | "G1" | "G2" | "G3" | "G4" | "G5"`), `skillsFrameworkTierLabels` (`Record<SkillsFrameworkTier, string>` with the six labels from data-model.md), and `skillsFrameworkSkillsByDomain` (`Record<string, Partial<Record<SkillsFrameworkTier, string[]>>>`) populated with every domain's grade-tagged skill text transcribed verbatim from `specs/docs/product/PRIMARY-SKILLS-FRAMEWORK.md` sections A–T, keyed by the same `domainKey` values as `skillsFrameworkDomains` in `apps/web/src/skillsFramework.ts`. Per data-model.md: omit a tier key entirely (do not include an empty array) when the framework defines no items for that domain at that tier.
- [x] T003 [P] Add a data-consistency unit test (e.g. `apps/web/src/skillsFrameworkSkills.test.ts`) asserting `Object.keys(skillsFrameworkSkillsByDomain)` equals the set of `skillsFrameworkDomains.map(d => d.domainKey)` (data-model.md's validation rule) and that no tier's array is present-but-empty.

**Checkpoint**: Data module exists, is internally consistent with `skillsFrameworkDomains`, and typechecks. Every user story phase below depends on this.

---

## Phase 3: User Story 1 - Browse what's expected, subject by subject (Priority: P1) 🎯 MVP

**Goal**: A parent opens the parent area and sees every subject listed by name, collapsed, with no grade-level detail shown until they choose to expand one.

**Independent Test**: Open `/parent`, locate the competency reference, confirm all 20 domains from `PRIMARY-SKILLS-FRAMEWORK.md` appear as collapsed subject headings with no skill text visible.

- [x] T004 [US1] Create `apps/web/src/components/parent/CompetencyReference.tsx`: builds the `SubjectViewModel[]` described in data-model.md by joining `skillsFrameworkDomains` with `skillsFrameworkSkillsByDomain`, and renders one collapsed entry per subject (subject name only, using a native `<details>`/`<summary>` per research.md's disclosure decision — grade-tier content is added in Phase 4, not yet wired in this task).
- [x] T005 [US1] Reuse `apps/web/src/docs.css` (or extend it) for the reference's layout/spacing so it matches the parent area's existing calm/professional theme (FR-012), and confirm no horizontal scrolling at ~375px width (FR-013).
- [x] T006 [US1] Wire `CompetencyReference` into `apps/web/src/components/parent/ParentArea.tsx`: reachable within one navigation action from `/parent` (SC-001), and reachable even in the existing "no active child profile" branch (FR-010) — not only inside the active-child `<section>`.
- [x] T007 [US1] Create `apps/web/src/components/parent/CompetencyReference.test.tsx` asserting: all 20 subject names render; no grade-tier or skill text is present before any subject is expanded (SC-002); the reference renders when `ParentArea` is in its no-active-child-profile state.

**Checkpoint**: User Story 1 is independently testable and deliverable — a parent can see the full subject list, collapsed, from `/parent`.

---

## Phase 4: User Story 2 - Drill into one subject's grade-by-grade skills (Priority: P1)

**Goal**: Expanding a subject reveals its skills grouped under labeled grade tiers, in grade order, with tiers that have no items for that subject omitted.

**Independent Test**: Expand any subject and confirm its skills appear grouped under grade-tier headings matching `P, G1, G2, G3, G4, G5` (using `skillsFrameworkTierLabels`), in that order, with empty tiers absent.

- [x] T008 [US2] Create `apps/web/src/components/parent/CompetencySubjectSection.tsx`: given one `SubjectViewModel` entry, renders its grade tiers in order (`P, G1, G2, G3, G4, G5`) each as a labeled group (per data-model.md, `tiers` already excludes empty ones — render exactly what's provided) listing that tier's skill strings.
- [x] T009 [US2] Wire `CompetencySubjectSection` into `CompetencyReference.tsx` (`apps/web/src/components/parent/CompetencyReference.tsx`) as the content of each subject's `<details>`, replacing the placeholder body from T004.
- [x] T010 [US2] Verify long skill text (e.g. Mathematics G5, Language & Literacy G3 — see research.md/data-model.md for the largest tiers) wraps correctly and does not overflow or force horizontal scroll, at both desktop and ~375px widths.
- [x] T011 [US2] Create `apps/web/src/components/parent/CompetencySubjectSection.test.tsx` asserting: grade tiers render in `P, G1, G2, G3, G4, G5` order; a tier absent from a subject's data produces no heading for that tier (FR-007) — e.g. assert "Pre-school baseline" does not render for the `digital-literacy` or `second-language` subjects; multiple subjects can be expanded independently (assert one subject's open state doesn't affect another's) when exercised through `CompetencyReference`.

**Checkpoint**: User Stories 1 and 2 together deliver the full core browsing experience — collapsed subject list, expandable grade-tier detail, no empty tiers.

---

## Phase 5: User Story 3 - Tell reference content apart from real tracked progress (Priority: P2)

**Goal**: Mathematics is visibly marked as connected to the app's real tracked progress; every other subject is visibly marked as reference-only / not tracked.

**Independent Test**: With the reference open, confirm the Mathematics subject carries a "tracked" indication and every other subject carries a "reference only / not tracked" indication, both understandable without external explanation.

- [x] T012 [US3] In `CompetencyReference.tsx` (`apps/web/src/components/parent/CompetencyReference.tsx`), set `isTracked: domainKey === "mathematics"` on each `SubjectViewModel` (per data-model.md) and render a short visible badge/label per subject reflecting it — e.g. "Tracked in this app" for Mathematics, "Reference only — not tracked" for every other subject (exact wording is a UI-copy choice; must satisfy FR-008/FR-009, i.e. never implies a specific child's progress for non-mathematics subjects).
- [x] T013 [US3] Extend `apps/web/src/components/parent/CompetencyReference.test.tsx` asserting the Mathematics subject shows the tracked indication and at least one other subject (e.g. Geography) shows the not-tracked indication.

**Checkpoint**: All three user stories complete — the reference is fully usable and self-explanatory about what is and isn't real tracked data.

---

## Phase 6: Polish & Cross-Cutting Concerns

- [x] T014 [P] Run `npm run typecheck --workspace apps/web` and `npm run lint` (from `app` repo root) and fix any issues.
- [x] T015 [P] Run `npm run test --workspace apps/web` (full suite) to confirm no regression in existing `ParentArea.test.tsx`, `AdvancementReport.test.tsx`, or other parent-area tests now that `ParentArea.tsx` has a new child.
- [x] T016 Walk through every step of `specs/013-competency-reference/quickstart.md` manually in a running dev server and confirm each "Expect" holds.
- [x] T017 Per this project's constitution (Development Workflow, three-repo sequence) and `specs/CLAUDE.md`: once the above is complete and verified, add a paragraph to today's `../blog/YYYY-MM-DD-<slug>.md` post (or create it if none exists yet for today) describing this feature in the established story-style tone — this is required for the feature to be considered complete, not optional polish.

## Dependencies & Execution Order

- **Phase 1 (Setup)** → **Phase 2 (Foundational)**: no dependencies, do first.
- **Phase 2** blocks all of Phases 3–5 (every story renders from `skillsFrameworkSkillsByDomain`).
- **Phase 3 (US1)** and **Phase 4 (US2)** are both P1 and tightly coupled in practice — T004 renders subjects with an empty/placeholder body, and T008–T009 fill that body — but each has its own independent test and could be demoed separately if needed (T004–T007 alone already satisfies User Story 1's acceptance scenarios).
- **Phase 5 (US3)** depends on `CompetencyReference.tsx` existing (Phase 3) but not on Phase 4's internals — it only needs the per-subject badge, which can be added once T004/T006 exist.
- **Phase 6 (Polish)** runs last, after all user stories are implemented.

## Parallel Execution Examples

- T002 and T003 are sequential (T003 tests what T002 creates), not parallel, despite the `[P]` marker on T003 relative to *other* tasks — do not start T003 before T002's data exists.
- Within Phase 6, T014 and T015 are independent (`[P]`) and can run concurrently; T016 and T017 depend on everything before them being done.

## Implementation Strategy

**MVP = Phase 1 + Phase 2 + Phase 3 (User Story 1)**: a parent can already see every subject listed
on `/parent`, even before grade-tier drill-down (Phase 4) or tracked/not-tracked badges (Phase 5)
exist. Recommended order is still 1→2→3→4→5→6 in one pass, since Phases 3 and 4 are small and
tightly coupled (per the note above), but Phase 3 alone is a valid, demoable checkpoint if work
needs to pause there.
