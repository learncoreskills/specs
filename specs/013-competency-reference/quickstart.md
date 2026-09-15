# Quickstart: Parent Competency Reference

## Prerequisites

- `app` repo checked out as a sibling of this `specs` repo (per the three-repo project layout).
- Node/npm installed; `apps/web` dependencies installed (`npm install` at the `app` repo root, once
  per checkout).

## Run it

```sh
cd app
npm run dev --workspace apps/web
```

Open the printed local URL, navigate to `/parent`, and (per 011-parent-area-export-import) either
select or create a child profile if none is active — the competency reference does not require an
active child, but reaching it may go through the existing `ParentArea` screen either way.

## Validate the feature end-to-end

1. On `/parent`, locate the "What your child will learn" reference. **Expect**: a list of subject
   names covering all 20 framework domains (Language & Literacy, Mathematics, Science, … General
   Knowledge & Cultural Literacy), all collapsed, no grade-level skill text visible yet (spec.md
   User Story 1 / SC-002).
2. Expand the "Mathematics" subject. **Expect**: grade tiers (Pre-school baseline through Grade 5)
   each listing skills, and a visible marker that this subject reflects the app's real tracked
   progress (User Story 3 / FR-008).
3. Expand a non-mathematics subject, e.g. "Geography". **Expect**: grade tiers with real skill text
   (not placeholders), and a visible "reference only / not tracked" marker distinguishing it from
   Mathematics (User Story 3 / FR-009).
4. Within any expanded subject, check a grade tier the framework defines no items for (e.g. the
   "Pre-school baseline" tier under "Digital Literacy & Technology", or under "A Second Language").
   **Expect**: no empty "Pre-school baseline" heading appears for that subject (User Story 2 /
   FR-007).
5. Collapse and expand several subjects; confirm each subject's open/closed state is independent
   and the page stays scrollable and legible with several subjects open at once (Edge Cases).
6. Resize to a narrow (phone-width, ~375px) viewport. **Expect**: no horizontal scrolling, subject
   and grade groupings still expand/collapse correctly (FR-013).
7. With zero child profiles active (a fresh browser profile, or after clearing local storage),
   revisit `/parent`. **Expect**: the reference is still reachable and usable (FR-010).

## Automated checks

```sh
cd app
npm run test --workspace apps/web -- CompetencyReference
npm run typecheck --workspace apps/web
```
