# Quickstart: Validating Per-Subject Syllabus Pages

Prerequisites: `app` repo checked out, dependencies installed (`npm install` at repo root),
Node/npm versions per `app/package.json` engines. All commands run from `app/`.

## 1. Unit-level validation (new derivation module)

```bash
npm run test --workspace=apps/web -- subjectSyllabus
npm run coverage --workspace=apps/web
```

Expected, per data-model.md and contracts/subject-syllabus.md:
- `resolveSubjectPage("mathematics")` → `{ kind: "tracked", subject: mathematicsSubject }`.
- `resolveSubjectPage("science")` (or any other of the 19 reference domains) → `{ kind:
  "reference", domain: <matching SkillsFrameworkDomain> }`.
- `resolveSubjectPage("not-a-real-id")` → `{ kind: "not-found" }`.
- `subjectLabelFor("mathematics")` → `"Mathematics"`; `subjectLabelFor("money-financial-literacy")`
  → `"Money"` (falls back to `skillsFrameworkDomains`, not `subjectLabels`).
- `buildReferenceSyllabusGrade(domainKey, tier).length` equals
  `skillsFrameworkSkillsByDomain[domainKey][tier]?.length ?? 0` for every domain/tier combination
  (SC-002/FR-004) — a parameterized test over all 20 domains × 6 tiers is the most direct way to
  assert this exhaustively rather than spot-checking a few.
- Every `buildReferenceSyllabusGrade` row has `statusLabel: "Reference"`, `statusIcon: null`, and
  `activities: []` today (no exercise references a non-Mathematics id yet).
- `buildReferenceSyllabusGrade` row `label` values match `skillsFrameworkSkillsByDomain[...]`
  verbatim, character-for-character (FR-003) — assert equality against the source array directly
  rather than a hand-copied expected string, so the test can't silently drift from the source.

## 2. Whole-repo regression check (Mathematics syllabus unchanged)

```bash
npm run typecheck --workspaces --if-present
npm run test --workspaces --if-present
npm run coverage --workspaces --if-present
```

Expected: `SyllabusView.test.tsx`'s existing Mathematics-path assertions (Passed/Not yet, activity
chips, Random control, prev/next grade disabling) still pass after `SyllabusView` is refactored to
accept `rows: SyllabusRow[]` (contracts/subject-syllabus.md) — confirms the row-shape refactor is
behavior-preserving for Mathematics, not just for the new reference path (FR-007).

Alternatively, run the project's existing single validation entry point:
```bash
app/scripts/validate.sh
```
(lint + typecheck + test + coverage in one script, per the project's validate-before-commit
convention — see the `validate-before-commit` skill.)

## 3. Manual/UI validation (dev server)

```bash
npm run dev --workspace=apps/web
```

1. From the home page (with an active child profile), open the Subjects list. **Expected**: all 20
   subjects are listed as links (not just Mathematics), each with a real label (e.g. "Science",
   "Money" — not a raw `domainKey` like `money-financial-literacy`) (SC-001).
2. Click a non-Mathematics subject, e.g. Science. **Expected**: its page loads at
   `/subjects/science`, opening on the Syllabus tab by default (FR-008a, amendment 2), with
   Practice reachable as the second tab (FR-008).
3. Switch to Science's Practice tab. **Expected**: a "coming soon" placeholder is shown, not an
   empty or broken grade/activity picker (FR-009, User Story 2 Scenario 3).
4. Back on Science's Syllabus tab (the default landing tab). **Expected**: the currently shown
   grade lists every skill item that appears for Science at that grade in today's parent-page
   reference (cross-check by temporarily comparing against
   `git show HEAD~1:apps/web/src/skillsFrameworkSkills.ts` or the pre-change parent page if still
   reachable in a separate branch/checkout), same wording, same row header style as Mathematics
   (label + "Reference" summary line), each showing "Coming soon" (User Story 1 Scenario 1, User
   Story 2 Scenario 2).
5. Use previous/next grade navigation on Science's syllabus. **Expected**: same disabled-at-ends
   behavior as Mathematics (User Story 1 Scenario 1, mirroring 024's existing behavior).
6. Navigate to the Mathematics subject page. **Expected**: it also opens on the Syllabus tab by
   default at the child's current grade (FR-008a); switching to the Practice tab shows the
   grade/activity picker. Both tabs (Passed/Not yet, real activity chips, Random control,
   click-through into practice on Syllabus; the picker on Practice) behave exactly as before this
   feature aside from which one opens first (User Story 1 Scenario 3, SC-004) — no other visible
   regression. Completing a practice session still returns to the Practice tab, not Syllabus
   (022-home-subjects-navigation FR-007, unchanged by amendment 2).
7. Navigate to the parent page (`/parent`). **Expected**: the "What your child will learn" heading
   and intro paragraph are still present and read the same as before; the old expandable
   subject-by-subject list is gone; a list of subject links is present instead, and clicking one
   reaches that subject's own page (User Story 3, FR-010/FR-011/FR-012).

## 4. Constitution/documentation checks (non-code)

- Confirm no new `Competency`/`Subject`/exercise data was added for any subject other than
  Mathematics — `git diff` on `curriculum.ts` and `exercises.ts` should show no non-Mathematics
  additions (FR-013).
- Confirm `CompetencySubjectSection.tsx`/`.test.tsx` were deleted, not left as dead code, once
  `CompetencyReference.tsx` no longer references them (plan.md Structure Decision).
- Per this repo's `CLAUDE.md`: after implementation lands in `app` and is verified here, confirm
  today's `blog` post mentions this feature before considering it complete — outside the scope of
  this quickstart's technical checks but required for the three-repo workflow.
