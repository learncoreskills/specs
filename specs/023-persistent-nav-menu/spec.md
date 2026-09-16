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

## Clarifications

### Session 2026-09-16 (amendment — menu restructure)

- Q: The active child/grade and language flag currently live inside the menu's collapsed
  `Menu`/`details` disclosure (FR-004/FR-011), hidden until the menu is opened, and "switch kid"
  and the language-flag choices render as popovers anchored to the menu bar itself. Feedback: the
  active child/grade and the selected language must always be visible without opening the menu;
  the full list of language flags should only appear after an explicit "Switch language" action
  rather than sitting exposed at all times; and the "switch kid" / "switch language" interactions
  belong as their own cards on the main page (matching the existing Subjects card pattern), not
  nested inside the menu bar. How should the menu and home page divide these responsibilities?
  → A: The persistent menu bar itself (not the collapsed `details` body) always shows the active
  child's name+grade and the currently selected language's flag, unconditionally, on every page.
  The menu's collapsible body keeps only the page-navigation links (Home/Documentation/Blog/Parent
  Area) plus a "Switch kid" and a "Switch language" entry, each of which surfaces a dedicated card
  on the home page — styled like the existing Subjects card — rather than opening an in-menu
  popover. The Switch Language card is where the full flag list becomes visible and selectable;
  outside that card, only the single selected flag shows (in the menu bar). This supersedes
  FR-006's "switch kid... presents the list..." being an in-menu popover, and FR-011/FR-012's
  "menu MUST show a language flag control offering English and French" being the full flag list
  shown in the menu itself.
- Q: Home is itself one of the pages the menu covers — should the "Switch kid" / "Switch language"
  menu entries still apply there, or does the home page always show both cards inline already?
  → A: The two cards (Switch Kid, Switch Language) render inline on the home page at all times,
  the same way the Subjects card does today — not conditionally opened by a menu click while
  already on that page. On every other page, the menu's "Switch kid" / "Switch language" entries
  navigate to the home page and surface the relevant card there, so the same card-based UI is used
  everywhere instead of a separate popover implementation existing only for non-home pages.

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

1. **Given** a child profile is active and the user is on any page, **When** the page is viewed
   *(revised by the menu-restructure amendment: without needing to open the menu's collapsible
   body — see Clarifications)*, **Then** the active child's name and grade are shown directly on
   the persistent menu bar.
2. **Given** a child profile is active, **When** "switch kid" is selected from the menu *(revised
   by the amendment: this surfaces the Switch Kid card on the home page rather than an in-menu
   popover)*, **Then** the existing child profiles are presented as choices there, alongside a way
   to add a new child using the same add-child flow that exists today on the children screen.
3. **Given** the switch-kid choices, **When** an existing different child is chosen, **Then**
   that child becomes the active profile everywhere in the app (matching today's switch-child
   behavior) and the menu bar updates to show the newly active child and grade.
4. **Given** the switch-kid choices, **When** "add a new child" is chosen and a new profile is
   created, **Then** the new child becomes active and appears on the menu bar, using the same
   creation flow and validation as the existing children screen.
5. **Given** no child profile is active yet (e.g. first launch, or the active child was
   removed), **When** any page is viewed, **Then** the menu bar invites the user to add or choose
   a child rather than showing a blank child/grade area.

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

**Independent Test**: Can be fully tested by opening any page, confirming the English flag is
shown by default directly on the menu bar (no menu-opening needed), selecting "Switch language"
from the menu to reach the Switch Language card, choosing the French flag there, reloading the
app, and confirming the French flag is still shown as selected on the menu bar (with the rest of
the app's text unchanged).

**Acceptance Scenarios**:

1. **Given** no language preference has been set before, **When** any page is viewed, **Then**
   the English flag is shown as selected directly on the persistent menu bar *(revised by the
   menu-restructure amendment: visible without opening the menu — see Clarifications)*.
2. **Given** the menu bar's single selected-flag display, **When** "Switch language" is selected
   from the menu **(added by the amendment)**, **Then** the full English/French flag choices
   appear on the Switch Language card on the home page — not inline in the menu.
3. **Given** the Switch Language card, **When** the French flag is selected there, **Then** the
   menu bar's single displayed flag updates to French and the choice is remembered the next time
   the app is opened.
4. **Given** a language preference has been changed to French, **When** the rest of the app is
   used, **Then** all other visible text remains exactly as it is today (no translation occurs
   as part of this feature).

---

### Edge Cases

- What happens when "switch kid" is opened but no other child profiles exist yet besides the
  active one? The Switch Kid card must still offer the "add a new child" path even when there
  is nothing else to switch to.
- What happens on the home page itself, which today already shows the children screen inline?
  Per this feature's scope, once a child is active the children screen is no longer shown
  inline on the home page — the Switch Kid card *(relocated there by the menu-restructure
  amendment; previously an in-menu popover)* is the only place that flow lives when a child is
  already selected. When no child is active yet, the existing add-child experience is still
  reachable (surfaced by the menu, per User Story 2, Scenario 5) so a first-time user can still
  create a first profile.
- What happens if a page is very narrow (small screen)? The menu must remain usable (all of its
  elements reachable) even if some elements are collapsed behind a secondary control — but per the
  amendment, the active child/grade display and the selected-language flag are never among the
  elements collapsed away, since they must always be visible on the menu bar itself.
- What happens if the active child is removed (deleted) while its page is open? The menu must
  fall back to the "no active child" state (Story 2, Scenario 5) rather than continuing to show
  a stale name/grade.
- *(Added by the menu-restructure amendment)* What happens when "Switch kid" or "Switch language"
  is chosen from the menu while on a page other than home? The user is taken to the home page with
  the corresponding card (Switch Kid or Switch Language) surfaced, rather than the interaction
  happening in place on the current page.
- *(Added by the menu-restructure amendment)* What happens to the Switch Kid and Switch Language
  cards when a page other than home is showing? They render only on the home page — other pages
  reach them by navigating there via the menu's entries, they are never duplicated inline on
  non-home pages.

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
- **FR-004** *(revised by the menu-restructure amendment)*: When a child profile is active, the
  menu bar itself (not the collapsible menu body) MUST always show that child's name and current
  grade, on every page, without requiring the menu to be opened.
- **FR-005**: When no child profile is active, the menu MUST show an invitation to add or
  choose a child instead of a blank or missing child/grade area.
- **FR-006** *(revised by the menu-restructure amendment)*: The menu MUST provide a "Switch kid"
  entry that surfaces a Switch Kid card, styled like the home page's existing Subjects card, which
  presents the list of existing child profiles as choices — on the home page this card is always
  rendered inline; from any other page, selecting "Switch kid" navigates to the home page with
  that card surfaced. This supersedes the original in-menu popover presentation.
- **FR-007**: The Switch Kid card *(relocated by the amendment from an in-menu popover)* MUST
  also offer a path to add a new child, using the same creation flow (fields, validation, grade
  selection) as today's children screen, without duplicating that logic into a separate
  implementation.
- **FR-008**: Choosing an existing child from the Switch Kid card MUST make that child the
  active profile app-wide, matching today's existing switch-child behavior, and the menu bar MUST
  reflect the newly active child and grade immediately.
- **FR-009**: Creating a new child from the Switch Kid card MUST make that new child the
  active profile app-wide, matching today's existing create-child behavior.
- **FR-010**: Once a child profile is active, the children/add-child screen MUST NOT be shown
  as part of the Subjects area of the home page — reaching child creation or switching happens
  through the dedicated Switch Kid card.
- **FR-011** *(revised by the menu-restructure amendment)*: The menu bar itself MUST always show
  the currently selected language's flag alone (not the full English/French choice list), on
  every page, without requiring the menu to be opened; English is selected by default when no
  preference has been set before.
- **FR-011a** *(added by the amendment)*: The menu MUST provide a "Switch language" entry that
  surfaces a Switch Language card, styled like the home page's existing Subjects card, showing
  the full English/French flag choices — on the home page this card is always rendered inline;
  from any other page, selecting "Switch language" navigates to the home page with that card
  surfaced. Outside this card, individual flags are never listed — only the single selected flag
  shows, on the menu bar (FR-011).
- **FR-012**: Selecting a different flag on the Switch Language card MUST update the menu bar's
  displayed flag and persist that preference so it is still selected the next time the app is
  opened.
- **FR-013**: Changing the language flag MUST NOT translate or otherwise change any visible
  text elsewhere in the app — this feature only records the preference.
- **FR-014**: The menu MUST replace the existing duplicated per-page headers (the header
  blocks on the home page and subject practice page, and the separate navigation on the
  documentation/blog/parent-area pages) with this one shared menu, so no page retains its own
  separate header alongside the new menu.
- **FR-015** *(revised by the menu-restructure amendment)*: On narrow screens, the menu must
  remain usable — the current-page indicator, documentation link, blog link, "Switch kid" entry,
  and "Switch language" entry MAY be grouped behind the menu's secondary (collapsible) control to
  save space, but the active child/grade display and the selected-language flag MUST remain
  visible on the menu bar at all times, never collapsed behind that control.
- **FR-016** *(added by the menu-restructure amendment)*: The Switch Kid card and Switch Language
  card MUST render only on the home page, in the same visual position/style as the existing
  Subjects card (a `card`-styled section on the main page), never as popovers anchored to the menu
  bar and never duplicated inline on non-home pages.

### Key Entities

- **Language Preference**: The user's chosen menu language (English or French, English
  default). Not tied to a specific child profile — a single app-wide preference. Carries no
  behavior beyond recording the choice in this feature.
- **Active Child Reference**: The already-existing concept of "currently active child profile"
  (name, grade), now additionally surfaced in the persistent menu and changeable from it, on top
  of continuing to work exactly as it does today.
- **Switch Kid Card** *(added by the menu-restructure amendment)*: A home-page card, styled like
  the existing Subjects card, presenting the same child list/switch/create UI formerly shown as an
  in-menu popover.
- **Switch Language Card** *(added by the menu-restructure amendment)*: A home-page card, styled
  like the existing Subjects card, presenting the full flag choice list formerly shown inline in
  the menu; the menu bar itself shows only the single currently selected flag.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001** *(revised by the menu-restructure amendment)*: From any page in the app, a user can
  identify the current page, the active child's name and grade, and the currently selected
  language's flag, at a glance on the menu bar with no click required, and can reach Documentation,
  Blog, Switch Kid, or Switch Language from the menu without navigating away from that page first
  (Switch Kid/Switch Language taking them to the home page's corresponding card).
- **SC-002**: A user can switch the active child from any page (not only the home page) in
  2 clicks or fewer (selecting "Switch kid" from the menu, then choosing a child on the Switch Kid
  card).
- **SC-003**: 100% of existing pages (home, subject practice pages, documentation, blog, parent
  area) show the same persistent menu, with zero pages retaining their own separate/duplicated
  header.
- **SC-004**: A language preference set once remains selected across app restarts, with no
  change to any other visible text.
- **SC-005** *(added by the menu-restructure amendment)*: On every page, the active child's
  name/grade and the selected language flag are visible without any click; opening the menu is
  only required to reach page-navigation links, "Switch kid," or "Switch language."

## Assumptions

- This feature depends on 022-home-subjects-navigation's split between a home page and
  subject-specific pages; the menu's "current page" indicator covers whatever set of pages that
  split produces, plus documentation, blog, and parent area.
- "Documentation" and "Blog" in the menu link to the same content already reachable from
  today's home page — no new content surfacing, loading, or rendering behavior is introduced by
  this feature.
- The Switch Kid card's "add a new child" path reuses the existing add-child flow's fields
  and validation as-is; this feature does not change what information is collected when adding a
  child.
- Only English and French are in scope for the language flag now; the Switch Language card's list
  is built to hold more than two flags without restructuring (per the menu-restructure amendment's
  "we can add a few others" framing), but sourcing/adding any language beyond English and French
  remains out of scope for this feature — only the card's capacity to hold more is anticipated, not
  new language data itself.
- Actually translating the app's interface text is explicitly out of scope for this feature —
  it is left for a future feature once an internationalization approach is chosen.
- The parent area, documentation, and blog pages keep their existing "calm/professional" visual
  tone; the persistent menu's own styling must be legible against both that tone and the
  "playful" child-facing tone of the home/subject pages, but this feature does not change the
  page content's visual tone itself.
- *(Added by the menu-restructure amendment)* The Switch Kid and Switch Language cards reuse the
  home page's existing `.card`/`.card-title` visual pattern (the same one `SubjectsList` uses),
  not a new card style — consistent with the request that they look "the same way as subjects."
