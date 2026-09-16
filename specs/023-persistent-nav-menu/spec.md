# Feature Specification: Persistent Navigation Menu

**Feature Branch**: `023-persistent-nav-menu`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "for all page i want to know in which page i am (a fixed menu)
that should show which page we in, documentation, blog, current kids profile and grade (can
move the selected user from children screen) and a flag (we will start with french and english
flag, for the moment we will have the flag english selected by default). if a current child is
selected no need to show the children screen. in the menu we can show a switch kid. when click
on switch kid, can either chose a defined kid or see the add children like in the children
screen."

## Background

Today, each page builds its own header from scratch: the home page and the subject practice
page each render a duplicated "playful" header block, while the docs, blog, and parent-area
pages each render a separate "professional" docs-nav block. None of these headers show the
active child, that child's grade, or a language preference, and none of them indicate which
page is currently open. This feature replaces all of those duplicated headers with a single
persistent navigation menu shown on every page, depending on the home/subjects split introduced
by 022-home-subjects-navigation (the home page and the subject-specific page that split
introduces).

This feature reuses existing capabilities rather than building new ones: the Documentation and
Blog links point at the same `/docs` and `/blog` routes already reachable from the home page
today; the "switch kid" and "add child" interactions reuse the existing child-profile
create/switch logic (currently on the home page's children card) rather than duplicating it.
Actually translating the app's UI text into French is explicitly out of scope — the language
flag only records which language is preferred, for a future feature to act on.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Always know where you are (Priority: P1)

A parent or child on any page of the app — home, a subject's practice page, documentation,
blog, or the parent area — can see, without scrolling or navigating away, which page they are
currently on, via a menu that stays visible and looks and behaves the same everywhere.

**Why this priority**: This is the core ask — a consistent, persistent orientation cue — and
every other element in this feature (child/grade display, switch kid, language flag) is
attached to this same always-visible menu. Without it, none of the rest has a home.

**Independent Test**: Can be fully tested by navigating to each existing page (home, a subject
page, docs, blog, parent area) and confirming the same menu component is present in the same
position on every one, with a clear indication of the current page.

**Acceptance Scenarios**:

1. **Given** any page in the app is open, **When** the page finishes loading, **Then** the
   persistent menu is visible without scrolling and indicates which page is currently active.
2. **Given** the persistent menu is visible on one page, **When** the user navigates to a
   different page, **Then** the menu remains visible in the same position and its "current
   page" indicator updates to the new page.
3. **Given** the persistent menu, **When** the user scrolls down a long page (e.g. a long blog
   post or documentation article), **Then** the menu stays visible (fixed position).

---

### User Story 2 - See and switch the active child from anywhere (Priority: P1)

A parent or child on any page can see which child profile is currently active and that child's
grade directly in the menu, and can switch to a different child, or add a new one, without
first navigating back to the home page.

**Why this priority**: Switching children is a frequent action (e.g. siblings sharing a
device) that today requires returning to the home page; surfacing it in the persistent menu is
the second major piece of user-visible value this feature adds, alongside page orientation.

**Independent Test**: Can be fully tested by opening any page with an active child, confirming
the child's name and grade appear in the menu, clicking "switch kid," choosing a different
existing child from the list, and confirming that child is now active everywhere (including
after navigating to another page).

**Acceptance Scenarios**:

1. **Given** a child profile is active and the user is on any page, **When** the menu is
   inspected, **Then** the active child's name and grade are shown in the menu.
2. **Given** a child profile is active, **When** "switch kid" is selected from the menu,
   **Then** the existing child profiles are presented as choices, alongside a way to add a new
   child using the same add-child flow that exists today on the children screen.
3. **Given** the switch-kid choices, **When** an existing different child is chosen, **Then**
   that child becomes the active profile everywhere in the app (matching today's switch-child
   behavior) and the menu updates to show the newly active child and grade.
4. **Given** the switch-kid choices, **When** "add a new child" is chosen and a new profile is
   created, **Then** the new child becomes active and appears in the menu, using the same
   creation flow and validation as the existing children screen.
5. **Given** no child profile is active yet (e.g. first launch, or the active child was
   removed), **When** any page is viewed, **Then** the menu invites the user to add or choose a
   child rather than showing a blank child/grade area.

---

### User Story 3 - Reach documentation and blog from anywhere (Priority: P2)

A parent or child on any page can open the Documentation or Blog sections directly from the
persistent menu, without first returning to the home page to find those links.

**Why this priority**: These links already exist and work today from the home page; this story
just relocates that access into the persistent menu everywhere. It's lower priority than
Stories 1-2 because the links are already reachable today (via the home page), just not from
every page.

**Independent Test**: Can be fully tested by opening any page other than the home page,
clicking the menu's Documentation link, confirming the existing documentation section opens,
then repeating for the Blog link.

**Acceptance Scenarios**:

1. **Given** any page is open, **When** the menu's "Documentation" entry is selected, **Then**
   the same documentation section that opens from today's home page link is shown.
2. **Given** any page is open, **When** the menu's "Blog" entry is selected, **Then** the same
   blog section that opens from today's home page link is shown.

---

### User Story 4 - Set a language preference (Priority: P3)

A parent or child can see a flag in the menu representing the app's current language
preference (English by default) and can switch it between English and French.

**Why this priority**: Lowest priority because, per this feature's scope, changing the flag
does not yet translate any visible text — it only records a preference for a future feature to
use. It's included now so the control exists and is discoverable ahead of that future
translation work.

**Independent Test**: Can be fully tested by opening the menu, confirming the English flag is
shown by default, switching to the French flag, reloading the app, and confirming the French
flag is still shown as selected (with the rest of the app's text unchanged).

**Acceptance Scenarios**:

1. **Given** no language preference has been set before, **When** the menu is viewed for the
   first time, **Then** the English flag is shown as selected.
2. **Given** the menu's language control, **When** the French flag is selected, **Then** the
   menu shows French as the selected flag and the choice is remembered the next time the app is
   opened.
3. **Given** a language preference has been changed to French, **When** the rest of the app is
   used, **Then** all other visible text remains exactly as it is today (no translation occurs
   as part of this feature).

---

### Edge Cases

- What happens when "switch kid" is opened but no other child profiles exist yet besides the
  active one? The switch-kid view must still offer the "add a new child" path even when there
  is nothing else to switch to.
- What happens on the home page itself, which today already shows the children screen inline?
  Per this feature's scope, once a child is active the children screen is no longer shown
  inline on the home page — the menu's switch-kid control is the only place that flow lives when
  a child is already selected. When no child is active yet, the existing add-child experience is
  still reachable (surfaced by the menu, per User Story 2, Scenario 5) so a first-time user can
  still create a first profile.
- What happens if a page is very narrow (small screen)? The menu must remain usable (all of its
  elements reachable) even if some elements are collapsed behind a secondary control.
- What happens if the active child is removed (deleted) while its page is open? The menu must
  fall back to the "no active child" state (Story 2, Scenario 5) rather than continuing to show
  a stale name/grade.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST show a single persistent navigation menu on every page of the
  app (home, each subject's practice page, documentation, blog, and the parent area), in a
  fixed position that remains visible while the page content scrolls.
- **FR-002**: The menu MUST indicate which page is currently active, using the same labels
  users already associate with those destinations (e.g. "Home", the active subject's name,
  "Documentation", "Blog", "Parent Area").
- **FR-003**: The menu MUST include a link to Documentation and a link to Blog, each opening
  the same destination already reachable from today's home page links.
- **FR-004**: When a child profile is active, the menu MUST show that child's name and current
  grade.
- **FR-005**: When no child profile is active, the menu MUST show an invitation to add or
  choose a child instead of a blank or missing child/grade area.
- **FR-006**: The menu MUST provide a "switch kid" control that, when used, presents the list
  of existing child profiles as choices.
- **FR-007**: The "switch kid" control MUST also offer a path to add a new child, using the
  same creation flow (fields, validation, grade selection) as today's children screen, without
  duplicating that logic into a separate implementation.
- **FR-008**: Choosing an existing child from the switch-kid control MUST make that child the
  active profile app-wide, matching today's existing switch-child behavior, and the menu MUST
  reflect the newly active child and grade immediately.
- **FR-009**: Creating a new child from the switch-kid control MUST make that new child the
  active profile app-wide, matching today's existing create-child behavior.
- **FR-010**: Once a child profile is active, the children/add-child screen MUST NOT be shown
  inline on the home page — reaching child creation or switching happens through the menu's
  switch-kid control.
- **FR-011**: The menu MUST show a language flag control offering English and French, with
  English selected by default when no preference has been set before.
- **FR-012**: Selecting a different flag MUST update the menu's displayed flag and persist that
  preference so it is still selected the next time the app is opened.
- **FR-013**: Changing the language flag MUST NOT translate or otherwise change any visible
  text elsewhere in the app — this feature only records the preference.
- **FR-014**: The menu MUST replace the existing duplicated per-page headers (the header
  blocks on the home page and subject practice page, and the separate navigation on the
  documentation/blog/parent-area pages) with this one shared menu, so no page retains its own
  separate header alongside the new menu.
- **FR-015**: On narrow screens, the menu MUST remain usable — every control (current page
  indicator, documentation link, blog link, child/grade display, switch kid, language flag)
  MUST remain reachable, even if some are grouped behind a secondary control to save space.

### Key Entities

- **Language Preference**: The user's chosen menu language (English or French, English
  default). Not tied to a specific child profile — a single app-wide preference. Carries no
  behavior beyond recording the choice in this feature.
- **Active Child Reference**: The already-existing concept of "currently active child profile"
  (name, grade), now additionally surfaced in the persistent menu and changeable from it, on top
  of continuing to work exactly as it does today.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: From any page in the app, a user can identify the current page, the active
  child's name and grade, and reach Documentation, Blog, switch-kid, or the language flag
  control, without navigating away from that page first.
- **SC-002**: A user can switch the active child from any page (not only the home page) in
  2 clicks or fewer (opening switch-kid, then choosing a child).
- **SC-003**: 100% of existing pages (home, subject practice pages, documentation, blog, parent
  area) show the same persistent menu, with zero pages retaining their own separate/duplicated
  header.
- **SC-004**: A language preference set once remains selected across app restarts, with no
  change to any other visible text.

## Assumptions

- This feature depends on 022-home-subjects-navigation's split between a home page and
  subject-specific pages; the menu's "current page" indicator covers whatever set of pages that
  split produces, plus documentation, blog, and parent area.
- "Documentation" and "Blog" in the menu link to the same content already reachable from
  today's home page — no new content surfacing, loading, or rendering behavior is introduced by
  this feature.
- The switch-kid control's "add a new child" path reuses the existing add-child flow's fields
  and validation as-is; this feature does not change what information is collected when adding a
  child.
- Only English and French are in scope for the language flag now; adding further languages
  later is out of scope for this feature.
- Actually translating the app's interface text is explicitly out of scope for this feature —
  it is left for a future feature once an internationalization approach is chosen.
- The parent area, documentation, and blog pages keep their existing "calm/professional" visual
  tone; the persistent menu's own styling must be legible against both that tone and the
  "playful" child-facing tone of the home/subject pages, but this feature does not change the
  page content's visual tone itself.
