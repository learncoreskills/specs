# Feature Specification: Per-Subject Syllabus Pages

**Feature Branch**: `025-subject-syllabus-pages`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "Move the 'what children will learn' section from the parent page onto
each subject's own page. Keep the parent page's kid-friendly intro text as-is, but drop the
expandable subject/grade list from it. Every subject (not just Mathematics) gets its own
`/subjects/:id` page with a Syllabus tab listing, grade by grade, the exact same competency text
shown in today's parent-page reference — same header/row presentation as the existing Mathematics
syllabus view, so all subjects look and browse the same way. Where a real activity already exists
for an item (Mathematics only, for now), show its activity chip(s) exactly as today; where none
exists yet, show 'Coming soon', same as Mathematics competencies with no matching exercise. Every
subject/grade combination must show the same number of syllabus items it shows today in the parent
page's reference — this feature only moves and re-presents existing content, it does not add or
remove items. Subject pages keep both the Practice and Syllabus tabs for consistency; a subject
with no real activities yet shows a 'coming soon' placeholder on its Practice tab instead of the
grade/activity picker."

## Clarifications

### Session 2026-09-16

- Q: Non-math subjects need a page reachable at some URL (like /subjects/mathematics today), but the constitution forbids adding them as real Subject data-model records. How should these pages be identified/routed? → A: Reuse the existing `/subjects/:id` route, resolving non-math ids against the existing `skillsFrameworkDomains` list (by `domainKey`) when no real `Subject` record matches, kept clearly separate in code from the real `Subject`/`allSubjects` array used for Mathematics.

### Session 2026-09-16 (amendment)

- Q: Mathematics's syllabus tab was left reading only `curriculum.ts`'s tracked `Competency` list
  (FR-007/FR-013, original Assumptions), which has no Grade 2 entries at all and only 2 of Grade
  4's 33 reference skills — so Mathematics silently failed FR-004/SC-002's own item-count-parity
  promise relative to the parent-page reference, and Grade 2 disappeared from grade navigation
  entirely. How should Mathematics's syllabus tab satisfy FR-004/SC-002 like every other subject?
  → A: For each grade, Mathematics's syllabus tab shows one row per skill listed in
  `skillsFrameworkSkillsByDomain["mathematics"][tier]` (same full reference list every other
  subject uses), so per-grade counts match the parent-page reference exactly, including Grade 2.
  A row backed by a real tracked `Competency` keeps showing its live Passed/Not-yet status and
  real activity chip(s), exactly as today. A row with no matching tracked `Competency` renders as
  a "Reference" row (no Passed/Not-yet claim, "Coming soon" in place of chips) — identical in kind
  to how every non-Mathematics row already renders, never a fabricated pass/fail status. This
  supersedes FR-007/FR-013's original "Mathematics unchanged, reference rendering is for
  non-Mathematics only" carve-out.

### Session 2026-09-16 (amendment 2 — default tab)

- Q: Every subject page opens on its Practice tab by default (022-home-subjects-navigation
  FR-005/FR-006, carried unchanged into this spec's FR-008), with Syllabus reachable as the
  second tab. Now that every subject has a real Syllabus tab (not just Mathematics), and a
  parent/child typically arrives at a subject page to see what's expected before practicing, which
  tab should open first? → A: Syllabus opens by default; Practice becomes the second tab. This
  reorders FR-008's tab presentation (and supersedes 022-home-subjects-navigation's FR-006
  "activity picker shown by default" for the initial arrival at a subject page) but changes nothing
  about either tab's own content or behavior — 024-syllabus-competency-score's FR-003 (syllabus
  opens to the child's current grade) continues to apply once Syllabus is the landing tab.
  Returning to a subject page after a practice session still lands back on the Practice tab (the
  screen the session was launched from), consistent with 022's FR-007 — only the *first* arrival at
  a subject page changes.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Browse any subject's syllabus from its own page (Priority: P1)

A parent or child goes to a subject (e.g. Science, or Mathematics) from the home page's subject
list and finds a Syllabus tab showing, one grade at a time, every skill the curriculum reference
already describes for that subject and grade — worded exactly as it is today in the parent page's
"What your child will learn" section, with the same previous/next grade browsing and pass/status
row presentation already used for Mathematics.

**Why this priority**: This is the core relocation the feature exists for — without it, subject
content still lives only in one long collapsible list on the parent page, which is exactly what the
user wants replaced. It must work identically for every subject, not only Mathematics, since the
consistent row/header presentation is the explicit point of the request.

**Independent Test**: From the home page, open any subject (tracked or reference-only), switch to
its Syllabus tab, and confirm the grade currently shown lists every item the parent page's reference
lists for that subject and grade today, with matching wording and the same previous/next grade
controls as the Mathematics syllabus.

**Acceptance Scenarios**:

1. **Given** a subject that is not Mathematics (e.g. Science), **When** its Syllabus tab is opened,
   **Then** the currently shown grade lists every skill item the parent page's reference currently
   shows for that subject/grade, in the same wording, using the same row header style as the
   Mathematics syllabus view (item label + status/summary line).
2. **Given** any subject's syllabus at any grade, **When** the number of items shown is compared to
   the count shown for that same subject/grade in today's parent-page reference, **Then** the counts
   match exactly — no item is added, dropped, split, or merged by this feature.
3. **Given** the Mathematics subject specifically, **When** its Syllabus tab is opened, **Then** it
   continues to behave exactly as it does today (competency list, Passed/Not yet status, activity
   chips, Random control) — this feature does not change Mathematics's existing syllabus behavior.

---

### User Story 2 - See an activity chip where one already exists, "Coming soon" where it doesn't (Priority: P1)

A child browsing a subject's syllabus wants to jump straight into practicing an item that has an
activity, and get a clear, non-broken signal for items that don't have one yet.

**Why this priority**: This is what makes the moved content actionable rather than a second static
copy of the parent-page list, and it must hold for every subject uniformly from day one (even though
only Mathematics has real activities today) so no future subject requires new rendering logic.

**Independent Test**: Open Mathematics's Syllabus tab and confirm items with a matching exercise
show clickable activity chip(s) (and a Random chip when more than one matches) exactly as before.
Open any other subject's Syllabus tab and confirm every item shows "Coming soon" instead.

**Acceptance Scenarios**:

1. **Given** a syllabus item with one or more matching activities, **When** its row is shown,
   **Then** it displays a clickable chip per matching activity (plus Random when more than one),
   identical to today's Mathematics behavior.
2. **Given** a syllabus item with no matching activity (true today for every non-Mathematics item),
   **When** its row is shown, **Then** it displays "Coming soon" in place of any chip, and the row
   remains non-erroring and fully readable.
3. **Given** a subject with zero activities defined for any of its items, **When** its Practice tab
   is opened, **Then** it shows a "coming soon" placeholder instead of the grade/activity picker,
   while its Syllabus tab continues to work normally.

---

### User Story 3 - Parent page keeps its intro, loses the big expandable list (Priority: P2)

A parent opens the parent page and still sees the same short, kid-friendly explanation of what the
app covers, but no longer has to expand 20 collapsible subject sections to find grade-by-grade
detail — instead they're pointed at each subject's own page.

**Why this priority**: Completes the move by cleaning up the source location; lower priority than
User Stories 1-2 because the parent page remains functional (if redundant) until this is done, and
because a partial rollout (some subjects' pages live, parent list still present) does not break
anything.

**Independent Test**: Open the parent page and confirm the existing intro paragraph is still present
essentially unchanged, the expandable per-subject grade list is gone, and every subject remains
reachable (e.g. via a link list) from the parent page or home page.

**Acceptance Scenarios**:

1. **Given** the parent page, **When** it loads, **Then** the existing "What your child will learn"
   heading and intro paragraph are still shown, unchanged in tone and substance.
2. **Given** the parent page, **When** it loads, **Then** the expandable subject-by-subject,
   grade-by-grade skill list is no longer rendered there.
3. **Given** a parent wants a specific subject's detail, **When** they look at the parent page,
   **Then** they can reach that subject's own page from it (directly or via the existing home page
   subject list already reachable from the persistent nav).

---

### Edge Cases

- What happens for a subject/grade combination where today's parent-page reference has zero items
  (a tier not present for that domain, per `skillsFrameworkSkillsByDomain`)? The syllabus tab shows
  the same "no items defined for this grade yet" empty state already used by Mathematics, and
  previous/next grade controls remain usable.
- What happens to the previous/next grade controls at a subject's lowest/highest defined grade? Same
  as Mathematics today — disabled, not hidden, at both ends.
- What happens for Mathematics specifically? Its existing competency-backed syllabus (pass/fail
  status, real activity chips, Random control) is unchanged; only non-Mathematics subjects gain the
  new static, always-"Coming soon" syllabus behavior.
- What happens if a future subject gains a real activity? Per FR-006, the same "matching activity ⇒
  chip, none ⇒ Coming soon" rendering already handles that without new subject-specific code — only
  new activity data is needed.
- What happens on a non-Mathematics subject's Practice tab today (no exercises exist)? It shows a
  "coming soon" placeholder rather than an empty or broken grade/activity picker (per User Story 2,
  Scenario 3).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Every subject listed in the existing subject reference (all 20 domains from
  `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`, not only Mathematics) MUST have its own reachable
  subject page, at the existing `/subjects/:id` route already used for Mathematics — for a
  non-Mathematics id, the page MUST resolve against the existing `skillsFrameworkDomains` list (by
  `domainKey`) rather than the real `Subject`/`allSubjects` data used for Mathematics, keeping the
  two sources clearly distinct in code per FR-013.
- **FR-002**: Each subject page MUST provide a Syllabus tab that lists, one grade at a time, every
  syllabus item defined for that subject at that grade, with previous/next grade navigation
  disabled (not hidden) at the lowest and highest defined grades — mirroring the existing Mathematics
  syllabus view's header, navigation, and row layout.
- **FR-003**: The text of each non-Mathematics syllabus item MUST be identical to the corresponding
  skill text currently shown in the parent page's "What your child will learn" reference for that
  subject and grade — this feature relocates and re-presents existing text, it does not rewrite it.
- **FR-004**: For every subject and grade, the number of syllabus items shown on that subject's own
  page MUST equal the number of items shown for that same subject/grade in today's parent-page
  reference — no item is added, removed, split, or merged by this feature.
- **FR-005**: Each syllabus row MUST present its item as a non-interactive summary (label plus a
  status/summary line), matching the existing Mathematics syllabus row's header presentation, so all
  subjects browse identically regardless of whether real activity or status data backs them yet.
- **FR-006**: Beneath each syllabus item, the view MUST show a clickable chip for every activity
  already configured to match that item (plus a Random control when more than one matches), exactly
  as Mathematics does today; when no activity matches, it MUST show "Coming soon" instead, with no
  clickable control.
- **FR-007** *(superseded by the 2026-09-16 amendment — see Clarifications)*: Mathematics's syllabus
  tab MUST show the full curriculum-framework reference list per grade, same as every other
  subject (satisfying FR-004/SC-002 for Mathematics too), substituting live Passed/Not-yet status
  via Competency Grade Score and real activity chips only where a tracked `Competency`'s
  `frameworkSkillId` names that grade's bullet — a bullet with no matching tracked competency
  renders as a "Reference" row identical in kind to a non-Mathematics row (FR-013).
- **FR-008**: Each subject page MUST keep both a Practice tab and a Syllabus tab, for presentation
  consistency across all subjects.
- **FR-008a** *(added by the 2026-09-16 amendment 2)*: A subject page MUST open on its Syllabus
  tab by default on first arrival (e.g. from the home page's subject list), with the Practice tab
  reachable as the second tab — superseding 022-home-subjects-navigation's FR-006 default of
  opening on the activity picker. Returning to the subject page from a completed practice session
  MUST still land back on the Practice tab (per 022-home-subjects-navigation's FR-007), not reset
  to Syllabus.
- **FR-009**: A subject's Practice tab MUST show a "coming soon" placeholder in place of the
  grade/activity picker when that subject has no real activities defined, rather than rendering an
  empty or non-functional picker.
- **FR-010**: The parent page MUST continue to show its existing "What your child will learn" heading
  and intro paragraph, kept as close to today's kid-friendly wording as reasonable.
- **FR-011**: The parent page MUST NOT render the expandable subject-by-subject, grade-by-grade skill
  list that exists there today — that detail is reachable only from each subject's own page going
  forward.
- **FR-012**: The parent page MUST provide a way to reach any subject's own page (e.g. a list of
  subject links), so removing the inline list (FR-011) does not remove any subject's reachability
  from the parent page.
- **FR-013**: This feature MUST NOT introduce real competency, subject, scoring, or exercise data for
  any subject other than Mathematics — non-Mathematics syllabus items remain static reference
  content, consistent with the constitution's illustrative-only exception for non-mathematics
  domains. A Mathematics framework bullet with no matching tracked `Competency` (per the 2026-09-16
  amendment) MUST render as a "Reference" row with no Passed/Not-yet claim — never a synthesized
  status.
- **FR-014**: The per-subject, per-grade syllabus item lists MUST be data-driven from the existing
  skills-framework source content (not hand-duplicated per subject page), so that a future edit to
  that source content is reflected on the subject page without separate maintenance.

### Key Entities

- **Syllabus Item**: One row in a subject's Syllabus tab at one grade — a label (for Mathematics, a
  real `Competency`'s label and live Passed/Not-yet status; for every other subject, a stable,
  static skill-text entry carrying no real mastery data) plus zero or more activity chips or a
  "Coming soon" indicator.
- **Subject Page**: The existing `/subjects/:id` page pattern (Practice tab + Syllabus tab),
  extended to every subject in the skills framework rather than Mathematics alone.
- **Parent Page Reference Intro**: The heading and introductory paragraph on the parent page,
  retained unchanged in substance; distinct from the expandable list being removed from that page.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Every one of the 20 subjects is reachable as its own page, each showing a Syllabus tab
  with per-grade browsing identical in structure to the existing Mathematics syllabus view.
- **SC-002**: For every subject/grade pair, the syllabus item count shown on the subject's own page
  matches the item count shown for that subject/grade in today's parent-page reference, with no
  manual recount needed to verify (derived from the same source data).
- **SC-003**: A parent can still read the same introductory explanation of what the app covers on the
  parent page, and can reach every subject's detail from there, without the page requiring 20
  separate expand actions to locate any given subject's content.
- **SC-004** *(revised by the 2026-09-16 amendment)*: Mathematics's syllabus view keeps every
  acceptance criterion from 024-syllabus-competency-score for rows backed by a tracked competency
  (Passed/Not-yet status, real activity chips, Random control, click-through into practice) —
  unchanged for those rows. What changes is coverage: every grade now also shows the framework
  bullets that have no tracked competency yet, as "Reference" rows, so Mathematics satisfies
  FR-004/SC-002 (item-count parity with the parent-page reference) exactly like every other
  subject, instead of being the one exception.

## Assumptions

- "Same count of items for each subject/grade" is interpreted as: the per-subject-per-grade item
  count on the new subject-page syllabus must match today's parent-page reference count for that
  same subject/grade — not that every subject must have the same count as every other subject
  (the skills-framework source already varies bullet counts across domains and tiers).
- Non-Mathematics syllabus items are static, hand-authored reference text (their current form in
  `skillsFrameworkSkillsByDomain`), each given a stable identifier derived from its domain, tier,
  and position within that domain/tier's existing bullet array (e.g. `science.P.2`) so it can
  render as a syllabus row consistently across sessions without reordering; per the constitution's
  illustrative-only exception, none of this becomes a real `Competency`/`Subject` data-model
  record, and none of it feeds real mastery computation.
- *(Superseded by the 2026-09-16 amendment 2)* A subject page opens on its Practice tab by
  default (022-home-subjects-navigation FR-006), with Syllabus as the second tab. Per amendment 2
  above and FR-008a, this is now reversed: Syllabus opens by default, Practice is second.
- Where this spec says a non-Mathematics item's activity state is "Coming soon", that reflects the
  current absence of any exercise for any subject other than Mathematics — consistent with the
  constitution's mathematics-only product constraint — and is expected to change only if that
  constraint is revisited.
- *(Superseded by the 2026-09-16 amendment)* The Mathematics subject page's existing tab structure,
  syllabus data source (`curriculum.ts` competencies), and Passed/Not-yet logic are reused
  unchanged; this feature adds a parallel, simpler rendering path for subjects without that backing
  data, rather than modifying Mathematics's path. This assumption turned out to make Mathematics
  the one subject that did NOT satisfy FR-004/SC-002's item-count-parity promise relative to the
  parent-page reference (Grade 2 had zero tracked competencies and was unreachable; Grade 4 showed
  2 of 33 reference items) — see the amendment clarification and FR-007/FR-013 above for the
  corrected behavior.
