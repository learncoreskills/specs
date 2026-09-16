# Feature Specification: Complete French Localization

**Feature Branch**: `028-french-localization`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "Localize the site with French support: when a user selects French, the site should display in French. This is a general localization/i18n feature starting with French as the first supported additional language alongside the existing default language."

## Background

French language routing (`/fr/...` URLs), a language switcher, and a chrome-text translation
table already shipped as part of `027-seo-optimization`. Today, selecting French only translates
navigation, docs-index, and blog-index chrome — most other on-screen text (buttons, form labels,
status messages, accessibility labels, empty states, etc.) still renders in hardcoded English
regardless of the selected language. This feature completes that work: when a user selects
French, the entire site's user interface — not just nav chrome — MUST display in French.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Switching to French translates the whole interface (Priority: P1)

A parent or child using the app switches the language to French (via the existing language
switcher or by visiting a `/fr/...` URL directly) and finds every piece of interface text —
buttons, labels, messages, headings, form fields, error/empty states, and accessibility labels —
displayed in French, not just the navigation bar.

**Why this priority**: This is the core promise of the feature and the gap the current partial
implementation leaves open. Without it, "select French" is misleading — most of the app still
reads in English, which is confusing for a genuinely French-speaking family and undermines trust
in the product for non-English-first households.

**Independent Test**: Can be fully tested by switching to French from any page (or loading a
`/fr/...` URL directly) and confirming no untranslated English interface text remains on that
page, delivering a fully French experience without needing any other user story.

**Acceptance Scenarios**:

1. **Given** a user on any page of the site in English, **When** they switch the language to
   French, **Then** every piece of interface text on that page (buttons, labels, headings,
   messages, form fields) renders in French.
2. **Given** a user navigates directly to a `/fr/...` URL, **When** the page loads, **Then** the
   full interface renders in French from the first paint, with no flash of English interface text.
3. **Given** a user is in French mode, **When** they navigate to a different page or open a modal,
   dialog, or dynamically-rendered panel, **Then** the new content also renders in French.
4. **Given** a user relying on assistive technology (e.g. a screen reader), **When** they browse
   the site in French, **Then** accessibility labels (e.g. `aria-label`, alt text) are also in
   French, not left in English.

---

### User Story 2 - Switching back to English restores the full English interface (Priority: P2)

A user who switched to French can switch back to English (or land on an `/en/...` URL) and see
the complete interface in English again, with no leftover French text.

**Why this priority**: Confirms the localization is a genuine two-way toggle rather than a
one-directional patch that only adds French strings without keeping English behavior intact;
lower priority than Story 1 because English is the existing default and is less likely to
regress, but must still be verified.

**Independent Test**: Can be fully tested by switching language back to English after being in
French mode and confirming the interface fully reverts to English, independent of Story 1.

**Acceptance Scenarios**:

1. **Given** a user currently viewing the site in French, **When** they switch the language to
   English, **Then** every piece of interface text reverts to English.

---

### User Story 3 - Untranslated content falls back gracefully, never breaks (Priority: P3)

Where translatable interface text exists but a French translation is temporarily missing (e.g. a
brand-new string added before its French counterpart is written), the site still renders that
text (in English) rather than showing a blank space, a raw translation key, or an error.

**Why this priority**: Protects against visible breakage as the string catalog evolves over time;
lower priority because, per this feature's scope, all currently-known interface strings get a
French translation as part of delivery — this story covers resilience for future gaps, not a
known gap today.

**Independent Test**: Can be tested independently by requesting a translation for a key with no
French entry and confirming the English fallback renders without error, using a scenario
separate from the full-coverage verification in Story 1.

**Acceptance Scenarios**:

1. **Given** an interface string has an English value but no French value, **When** the site is
   viewed in French, **Then** the English value renders for that string instead of an empty
   string, a raw key, or a crash.

---

### Edge Cases

- What happens when a page displays content sourced from data/curriculum content rather than UI
  chrome (e.g. subject/curriculum material, blog posts, docs)? This feature covers interface
  chrome text only (buttons, labels, messages, navigation, headings, accessibility labels) — see
  Assumptions. Curriculum/content translation is a separate, future concern and is out of scope
  here; such content continues to render in its source language even in French mode, consistent
  with existing behavior for `/fr/...` pages with no French content variant.
- What happens when new UI is added after this feature ships and a developer forgets to add a
  French translation? The string still renders (English fallback, per Story 3) rather than
  breaking, but this MUST be visible to developers before it reaches users — see FR-006.
- What happens with text that embeds dynamic values (e.g. a count, a child's name, a percentage)?
  The French translation MUST support the same dynamic values in grammatically correct French
  word order, which may differ from the English word order.
- What happens with browser/OS-level text such as the page `<title>` and meta description on
  pages not already covered by the prior SEO feature? These MUST also be in French when the page
  is viewed in French, consistent with existing per-language metadata handling.
- What happens if a French translation is much longer than its English source (a known
  characteristic of French vs. English text)? Layout MUST accommodate the longer text without
  truncation, overlap, or breaking the visual design.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST render every interface chrome string (buttons, links, form labels and
  placeholders, headings, status/empty/error messages, confirmation dialogs, and accessibility
  labels such as `aria-label`/alt text) in French when the site is viewed with French selected,
  across every page and reachable UI state (including modals, dynamically-rendered panels, and
  states reached only through user interaction, e.g. validation errors).
- **FR-002**: System MUST render the equivalent English text for the same elements when English
  is selected, preserving current English behavior (no regressions to existing English copy).
- **FR-003**: System MUST apply the selected language consistently to page-level metadata (page
  title, meta description) for any page not already covered by prior per-language metadata work,
  when that page is viewed in French.
- **FR-004**: Interface strings containing dynamic values (counts, names, percentages, dates,
  etc.) MUST support correct French grammar and word order for those values, not a literal
  word-for-word substitution into the English sentence structure.
- **FR-005**: System MUST render the source-language (English) text for any interface string that
  has no French translation yet, rather than leaving it blank, showing a raw internal key, or
  causing an error — while still displaying already-translated strings on the same page in
  French.
- **FR-006**: System MUST provide a way to detect, before a change reaches users, when a new or
  modified user-facing interface string has been added without a corresponding French
  translation, so that FR-005's fallback is used only for pre-existing untranslated strings, not
  as a silent, permanent substitute for translating new ones.
- **FR-007**: Switching the language selection MUST update the entire currently-visible interface
  to the newly selected language without requiring a full page reload to take effect (consistent
  with the existing language-switching mechanism).
- **FR-008**: System MUST NOT display a mix of English and French chrome text on the same
  page/view for strings that have a French translation available — partial translation within a
  single view is only acceptable for the specific fallback case in FR-005.
- **FR-009**: Layout and visual design MUST accommodate French text that is longer than its
  English equivalent without truncating, overlapping, or otherwise visually breaking the
  interface, across supported screen sizes (phone, tablet, desktop).
- **FR-010**: This feature covers interface chrome text only. Subject/curriculum practice content,
  blog posts, and documentation body content are explicitly out of scope for translation in this
  feature (see Assumptions) and MUST continue to render in their existing source language
  regardless of the selected UI language.

### Key Entities

- **Interface String**: A piece of user-facing chrome text (label, message, button text,
  accessibility label, etc.) identified by a stable key, with one value per supported language
  (English, French) plus any values needed to render dynamic content correctly in each language's
  grammar.
- **Language Selection**: The user's currently active interface language (English or French),
  determined primarily by the page's URL and adjustable via the language switcher; drives which
  Interface String values are rendered.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of interface chrome text (buttons, labels, headings, messages, and
  accessibility labels) across every page of the site displays in French when French is selected,
  with zero untranslated English chrome strings remaining on any page under normal use.
- **SC-002**: A user can switch between English and French from any page and see the entire
  visible interface update to match within the same interaction, with no leftover text in the
  previous language.
- **SC-003**: Adding a new user-facing interface string without a French translation is caught
  before release 100% of the time (i.e., it is flagged automatically rather than discovered by a
  user in production).
- **SC-004**: French-speaking users report the interface reads as natural, grammatically correct
  French (not literal machine-translated phrasing), verified by native/fluent French review of
  the translated string catalog before release.
- **SC-005**: No layout defects (truncated, overlapping, or clipped text) are observed on any
  page in French across phone, tablet, and desktop viewport sizes.

## Assumptions

- **Scope is UI chrome, not content**: consistent with the existing `strings.ts` system's stated
  scope (per `027-seo-optimization`'s data model), this feature translates interface chrome only.
  Subject/curriculum practice content, blog posts, and docs body content are a separate, larger
  content-translation effort explicitly deferred out of this feature — it targets the app's own
  interface, not the educational or editorial content it displays.
- **Two supported languages for now**: English (existing default) and French are the two
  supported languages for this feature; the underlying mechanism is expected to be extensible to
  further languages later, but adding a third language is not part of this feature's delivered
  scope.
- **Existing routing/switching mechanism is reused, not replaced**: the URL-based language
  routing (`/en/...` / `/fr/...`), the language switcher control, and the stored language
  preference introduced in `027-seo-optimization` remain the mechanism by which a user "selects
  French" — this feature extends what gets translated under that existing mechanism rather than
  building a new selection UI.
- **French translations are written/reviewed by a fluent speaker before release**: this feature
  assumes access to accurate, natural French translations (whether produced by a translator, a
  reviewed AI-assisted translation pass, or the team) rather than defining that process itself.
