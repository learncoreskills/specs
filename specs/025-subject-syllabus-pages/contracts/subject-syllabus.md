# Contract: `apps/web/src/subjectSyllabus.ts` (new module)

This is an internal-module contract (no network/API boundary — this project has no backend, per
Constitution Principle IV). It documents the exported function/type surface other components
(`SubjectPracticePage.tsx`, `SyllabusView.tsx`, `SubjectsList.tsx`, `AppNav.tsx`,
`CompetencyReference.tsx`) are expected to depend on, so Phase 2 tasks can be written against a
stable shape.

## New exports

### `resolveSubjectPage(subjectId: string): SubjectPageSource`

```ts
export type SubjectPageSource =
  | { kind: "tracked"; subject: Subject }
  | { kind: "reference"; domain: SkillsFrameworkDomain }
  | { kind: "not-found" };

export function resolveSubjectPage(subjectId: string): SubjectPageSource;
```

- Checks `allSubjects` first (existing Mathematics-only array); falls back to
  `skillsFrameworkDomains`; `"not-found"` if neither matches.
- Replaces `SubjectPracticePage.tsx`'s current `allSubjects.find(s => s.id === subjectId)` +
  redirect-on-`undefined` logic — the component now branches on `SubjectPageSource.kind` instead
  of a boolean found/not-found check, redirecting only on `"not-found"`.

### `subjectLabelFor(subjectId: string): string`

```ts
export function subjectLabelFor(subjectId: string): string;
```

- `subjectLabels[subjectId] ?? skillsFrameworkDomains.find(d => d.domainKey === subjectId)?.label
  ?? subjectId` — single source for both `SubjectsList.tsx` and `AppNav.tsx`'s `useCurrentPage()`
  (research.md §1), replacing their current direct `subjectLabels[...]` reads.

### `buildReferenceSyllabusGrade(domainKey: string, tier: SkillsFrameworkTier): SyllabusRow[]`

```ts
export function buildReferenceSyllabusGrade(
  domainKey: string,
  tier: SkillsFrameworkTier,
): SyllabusRow[];
```

- For each `skillsFrameworkSkillsByDomain[domainKey][tier]` entry (empty array if the tier is
  undefined for that domain), returns one `SyllabusRow` with `id = \`${domainKey}.${tier}.${index}\``,
  `label` = the verbatim skill text, `statusLabel: "Reference"`, `statusIcon: null`, and
  `activities` from the same `exercises.some(e => e.competencies.some(c => c.id === row.id))`-style
  lookup pattern `SyllabusView.tsx` already uses for Mathematics (today always `[]`, since no
  exercise references a non-Mathematics id, but not special-cased to assume that).
- Mirrors the signature shape of the existing (unchanged) `buildSyllabusGrade` in `syllabus.ts`, so
  `SubjectPracticePage.tsx`/`SyllabusView.tsx` can select between the two with a single `kind`
  branch rather than two structurally different call patterns.

> **Amendment (2026-09-16)**: `buildSyllabusGrade`/`toSyllabusRows` (the Mathematics-only path
> described above) are superseded by `buildMathematicsSyllabusGrade` in `syllabus.ts`, which merges
> the full `skillsFrameworkSkillsByDomain["mathematics"][tier]` reference list with real tracked
> status wherever a `Competency.frameworkSkillId` names that tier's bullet index — this closes the
> gap where Mathematics's syllabus tab, unlike every other subject, did not actually satisfy
> FR-004/SC-002's item-count-parity requirement (e.g. Grade 2 had zero tracked competencies and was
> unreachable; Grade 4 showed 2 of 33 reference items). See spec.md's "Session 2026-09-16
> (amendment)" clarification.

### `SyllabusRow` (type, re-exported from `subjectSyllabus.ts`)

See `data-model.md` for the full shape. Both this module's `buildReferenceSyllabusGrade` and a new
thin adapter over the existing `buildSyllabusGrade`/`PassStatus` (Mathematics path) produce this
same type, which is what `SyllabusView.tsx`'s row markup is refactored to consume.

## Changed consumers (signature-compatible, behavior-extended)

### `SubjectPracticePage.tsx`

**Before**: redirects to `/` whenever `allSubjects.find(...)` misses.
**After**: redirects to `/` only on `resolveSubjectPage(subjectId).kind === "not-found"`; renders
the Practice tab's "coming soon" placeholder when the resolved subject has zero matching
`exercises` entries (any `kind`); renders the Syllabus tab using `buildReferenceSyllabusGrade` for
`kind: "reference"` or the existing Mathematics path for `kind: "tracked"`.

### `SyllabusView.tsx`

**Before**: props typed around Mathematics-only `childId`/`grade`/competency data.
**After**: accepts a `rows: SyllabusRow[]` (already resolved by the caller via either path) plus
the existing grade-navigation props (`onPrevGrade`, `onNextGrade`, `hasPrevGrade`, `hasNextGrade`,
`gradeLabel`) — the component itself no longer knows which data source produced its rows.
`childId`/mastery-signal reading moves to the caller (`SubjectPracticePage.tsx`), since only the
Mathematics path needs it. This is a signature change to an internal, non-exported-package
component — no external contract is broken, but existing tests
(`SyllabusView.test.tsx`) must be updated to pass `rows` directly rather than `childId`/`grade`.

### `SubjectsList.tsx`

**Before**: iterates `allSubjects` only.
**After**: iterates all `skillsFrameworkDomains` (which already includes `mathematics`), using
`subjectLabelFor` for each link's text — `allSubjects`/`subjectLabels` are no longer read directly
here.

### `CompetencyReference.tsx`

**Before**: renders `<h2>What your child will learn</h2>` + intro paragraph + a
`<CompetencySubjectSection>` per domain (expandable list).
**After**: renders the same heading and intro paragraph, followed by a plain list of links to each
subject's own page (`/subjects/:domainKey`) in place of the expandable sections. `useMemo(buildSubjects,
[])` and the `isTracked`/tiers computation are removed along with the expandable rendering, since
that computation now lives in `subjectSyllabus.ts` for the subject pages themselves.

## Removed

### `CompetencySubjectSection.tsx` and `CompetencySubjectSection.test.tsx`

Deleted — no longer referenced once `CompetencyReference.tsx` stops rendering the expandable list
(confirm zero remaining references before deletion, per plan.md's Structure Decision).
