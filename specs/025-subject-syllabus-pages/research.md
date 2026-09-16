# Phase 0 Research: Per-Subject Syllabus Pages

No items in Technical Context were marked NEEDS CLARIFICATION — the spec's Clarifications session
(2026-09-16) already resolved the one architecturally significant open question (routing for
non-Mathematics subject pages). This document instead records the concrete integration points
found while confirming that decision is actually sufficient to implement against the current
codebase, plus the small number of follow-on decisions it implies.

## 1. Subject label resolution must be extended beyond `subjectLabels`

- **Decision**: Introduce a single label-lookup helper (in `subjectSyllabus.ts`) that checks the
  real `subjectLabels` map first, then falls back to `skillsFrameworkDomains.find(d => d.domainKey
  === id)?.label`. Both `SubjectsList.tsx` and `AppNav.tsx`'s `useCurrentPage()` switch to this
  helper instead of reading `subjectLabels` directly.
- **Rationale**: `subjectLabels` (`apps/web/src/curriculum.ts:13`) only has a `"mathematics"`
  entry today. Two call sites already read it directly — `SubjectsList.tsx:16` (home page subject
  links) and `AppNav.tsx:24` (persistent nav's current-page title, derived from the URL) — and both
  need a non-Mathematics label once those subjects have real pages, or the nav/home list would show
  a raw `domainKey` (e.g. `"money-financial-literacy"`) instead of "Money".
- **Alternatives considered**: Adding all 19 non-Mathematics labels directly into `subjectLabels`
  was rejected — it would duplicate `skillsFrameworkDomains.label`, which already carries the
  correct display label for every domain including Mathematics, as a second hand-maintained source
  of the same string.

## 2. Resolving `/subjects/:id` for a non-Mathematics id

- **Decision**: `SubjectPracticePage.tsx` currently does `allSubjects.find(s => s.id ===
  subjectId)` and redirects to `/` if not found. Add a second lookup against
  `skillsFrameworkDomains` when the first misses, and branch the page's rendering (Practice tab
  content, Syllabus tab data source) on which of the two matched — never both, and a real `Subject`
  match always takes precedence for an id collision (none exist today, since `mathematics` is
  spelled identically in both lists, which is intentional and relied upon).
- **Rationale**: This is the direct implementation of the spec's clarified routing decision
  (FR-001). Keeping the two lookups and their resulting branch in one place (`subjectSyllabus.ts`,
  per plan.md) avoids the `domainKey === "mathematics"`-style special-casing already flagged as a
  pattern to avoid duplicating (`CompetencyReference.tsx` already does this once; a second
  independent copy in `SubjectPracticePage.tsx` would be the kind of drift the constitution's
  Principle VII guards against).

## 3. Reference syllabus item identity and count fidelity (FR-003, FR-004)

- **Decision**: A `ReferenceSyllabusItem` id is `` `${domainKey}.${tier}.${index}` `` where `index`
  is the item's position within `skillsFrameworkSkillsByDomain[domainKey][tier]` (the same array
  the parent page already renders via `<ul>{skills.map(skill => <li key={skill}>...)}`). Item text
  is read verbatim from that same array — no transformation, truncation, or re-wording.
- **Rationale**: Reusing the existing array as the single source, with a purely positional id,
  guarantees FR-004 (matching item counts) by construction — there is no separate authored list
  that could drift out of sync with the parent page's existing content, because after this feature
  ships there is only one copy of the text (the subject page's), and the parent page no longer
  renders its own copy at all (FR-011).
- **Note on stability**: Using array index rather than a hash of the text means an id shifts only
  if someone reorders or inserts into the middle of a domain/tier's bullet array — an explicit,
  visible content-authoring action, not a runtime concern. This is an acceptable, previously-used
  pattern in this codebase (skill bullets today already use raw text as their React `key`, which
  has the same reordering sensitivity).

## 4. Mathematics syllabus reuse strategy (FR-002, FR-005, FR-006, FR-007)

- **Decision**: Do not fork `SyllabusView.tsx` into two components. Instead, generalize its input
  from "the Mathematics-specific `entries: {competency, passStatus}[]` derived via
  `buildSyllabusGrade`" to a small shared row-shape (`{ id, label, statusLabel, activities }`) that
  both the existing Mathematics path and the new reference-domain path produce, so the JSX/row
  markup and CSS classes (`syllabus-entry`, `syllabus-entry-summary`, `syllabus-entry-status-icon`,
  `syllabus-entry-activities`, `syllabus-entry-coming-soon`, `syllabus-activity-chip`) stay
  literally shared rather than duplicated.
- **Rationale**: This is what makes "same header/row presentation" (the user's explicit ask) true
  by construction rather than by visual coincidence, and avoids a second component silently
  drifting from the first over time (the same anti-duplication reasoning as item 2 above). For
  Mathematics, `statusLabel` is "Passed"/"Not yet" from the existing `passStatus`; for a
  `ReferenceSyllabusItem`, there is no pass/fail concept (per FR-013), so `statusLabel` there is
  omitted/absent rather than a fabricated always-"Not yet" value — the row still needs a summary
  line, so research item 5 below resolves what it shows instead.
- **Alternatives considered**: A fully separate `ReferenceSyllabusView` component was considered
  simpler to write, but rejected — two components with independently-maintained but supposedly
  identical CSS class usage is exactly the drift risk the spec is trying to eliminate by moving
  content to one place.

## 5. Reference-item row summary line (replacing Passed/Not yet for non-Mathematics rows)

- **Decision**: A `ReferenceSyllabusItem` row's summary line reads simply "Reference" (reusing the
  parent page's existing `competency-badge-reference` wording family: "Reference only — not
  tracked") in place of a Passed/Not-yet pill, with no status icon (✓/○) shown, since there is no
  boolean state to represent.
- **Rationale**: Keeps the row honest about there being no real tracked status (constitution's
  illustrative-only exception) while still satisfying "same row header style" at the structural
  level (label + one short status/summary phrase + activity area below) — the exact wording of
  that phrase, not its presence, is the part that legitimately differs between a real tracked
  competency and a static reference item.

## 6. Practice tab placeholder (FR-009)

- **Decision**: `SubjectPracticePage.tsx`'s Practice tab checks whether any `exercise.competencies`
  in `exercises.ts` references the current subject (today: true only for `subjectId ===
  "mathematics"`, computed generically rather than hardcoded) and renders a short "Practice
  activities for this subject are coming soon" message in place of `<GradePicker>` when none do.
- **Rationale**: Matches the earlier interactive decision (simple placeholder over reusing
  `GradePicker`, which assumes at least one competency/grade combination exists to pick from and
  would otherwise render confusingly empty).

## Summary of resolved unknowns

| Area | Resolution |
|---|---|
| Non-Mathematics subject page routing | Reuse `/subjects/:id`, resolve against `skillsFrameworkDomains` when no real `Subject` matches (spec Clarifications) |
| Subject label lookup | New shared helper: `subjectLabels` first, `skillsFrameworkDomains` fallback |
| Reference item identity | `{domainKey}.{tier}.{index}`, positional within existing static arrays |
| Row markup reuse | Shared row shape feeding existing `SyllabusView` markup/CSS, not a forked component |
| Reference item status line | Static "Reference" label, no pass/fail icon |
| Non-Mathematics Practice tab | "Coming soon" placeholder, subject-agnostic activity-existence check |
