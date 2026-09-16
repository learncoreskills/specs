---

description: "Task list template for feature implementation"
---

# Tasks: Complete French Localization

**Input**: Design documents from `/specs/028-french-localization/`

**Prerequisites**: [plan.md](./plan.md) (required), [spec.md](./spec.md) (required for user stories),
[research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/),
[quickstart.md](./quickstart.md)

**Tests**: Component tests asserting French-rendered output are part of this feature's own scope
(FR-001/SC-001 are only verifiable that way, and `027-seo-optimization`'s existing pattern already
pairs each `.tsx` with a `.test.tsx`) — they are included per user story, not appended as optional
extras.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing
of each story. All file paths are relative to the `app` repo root (`apps/web/src/...`).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)

## Path Conventions

Single existing web app, no new project: `apps/web/src/i18n/`, `apps/web/src/components/`,
`apps/web/eslint-rules/` (new), all under the `app` repo (plan.md Structure Decision).

---

## Phase 1: Setup

**Purpose**: No new project, dependency, or tool is introduced (research.md Decision 1 — no new
i18n library). Setup is limited to confirming the workspace is ready for the Foundational phase.

- [ ] T001 Confirm `app` repo is on a feature branch for `028-french-localization` and
  `npm install` at the `app` repo root succeeds with no new dependencies required (research.md
  Decision 1: no `react-intl`/`i18next`/`FormatJS` added)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Extend the translation-table type shape, `useTranslation()` signature, and the
missing-translation lint rule — every user story's component work depends on this infrastructure
existing first (contracts/translation-table.contract.md, contracts/missing-translation-lint.contract.md).

**⚠️ CRITICAL**: No user story component work can begin until this phase is complete.

- [ ] T002 In `apps/web/src/i18n/strings.ts`, introduce the `ParamsByKey` interface and the
  `TranslationValue<Params>` discriminated shape per data-model.md's `TranslationValue` entity:
  `type TranslationValue<Params = undefined> = Params extends undefined ? string : (params: Params) => string;`.
  Redeclare `StringKey` as `PlainStringKey | ParamKey` (`ParamKey = keyof ParamsByKey`) and retype
  `strings` as
  `Record<Language, Record<PlainStringKey, string> & { [K in ParamKey]: (params: ParamsByKey[K]) => string }>`
  per contracts/translation-table.contract.md's `Interface` section. Keep the existing 9 keys and
  their `en`/`fr` values unchanged (plain strings, no params) so this task alone does not regress
  `027-seo-optimization`'s output (FR-002).
- [ ] T003 In `apps/web/src/i18n/useTranslation.ts`, overload `UseTranslationResult.t` to
  `t<K extends PlainStringKey>(key: K): string` and `t<K extends ParamKey>(key: K, params: ParamsByKey[K]): string`
  per contracts/translation-table.contract.md's `Interface` section, so a call site passing params
  to a plain key or omitting params for a parameterized key fails `tsc` (data-model.md
  `useTranslation()` contract row 1; contract behavioral rule 1). Add the runtime English-fallback
  guard described in data-model.md row 2: if `strings.fr[key]` is resolvable but absent at
  runtime for a key present in `strings.en`, return the English value/function result instead of
  `undefined`, an empty string, or throwing (contract behavioral rule 4 — this guards a
  dynamic/computed key path since every statically-known key is already complete by construction).
- [ ] T004 [P] Extend `apps/web/src/i18n/useTranslation.test.ts(x)` with: (a) a test asserting a
  parameterized key's `t(key, params)` call compiles and returns the expected string for at least
  two distinct `params` values; (b) a fallback-guard test per data-model.md row 2 / contract rule 4
  — using a test-only fixture (not a real `strings.ts` gap) with an English value but a
  deliberately-absent French entry, asserting `t()` returns the English value, not
  `undefined`/empty/a thrown error (quickstart.md step 4).
- [ ] T005 [P] Create `apps/web/eslint-rules/no-missing-french-translation.js`: a custom ESLint
  rule that inspects `apps/web/src/i18n/strings.ts`'s AST and flags a `StringKey` entry whose `fr`
  value is an empty string (`""`) for a plain key, or whose `en`/`fr` string values are
  byte-for-byte identical for the same key, per contracts/missing-translation-lint.contract.md
  behavioral rules 2–3 (function-valued/parameterized entries are not evaluated — rule 3). The
  rule MUST NOT flag a wholly-missing key (that stays a `tsc` error per rule 4) and MUST report as
  an error, not a warning (rule 5).
- [ ] T006 Wire the new rule into `apps/web/eslint.config.js` (or the repo-root `eslint.config.js`
  if flat config is shared) per contracts/missing-translation-lint.contract.md's `Interface`
  section: register `no-missing-french-translation` under a local `learn-core-skills` plugin
  namespace, scoped to `files: ["apps/web/src/i18n/strings.ts"]`, severity `"error"`, so it runs
  automatically as part of `npm run lint` / `validate-before-commit` (contract rule 1) with no new
  command or CI job.
- [ ] T007 [P] Add `RuleTester` unit tests for `no-missing-french-translation` (co-located with the
  rule file, e.g. `apps/web/eslint-rules/no-missing-french-translation.test.js`) covering: a valid
  case (distinct, non-empty `en`/`fr` values), an invalid case with an empty `fr` string, and an
  invalid case where `fr` is byte-for-byte identical to `en` — per
  contracts/missing-translation-lint.contract.md behavioral rule 6 and Constitution Principle VI.
- [ ] T008 Verify FR-003's metadata scope per research.md Decision 4 (no new work expected): read
  `apps/web/src/App.tsx`'s route table and `apps/web/src/seo/types.ts`'s `RouteDescriptor.kind`
  union side by side and confirm every current route already maps to an existing `kind` with
  `SITE_COPY`/per-kind derivation coverage in `apps/web/src/seo/pageMetadata.ts`. If a real gap is
  found (contrary to research.md's finding), extend `pageMetadata.ts` for that route kind in this
  task; otherwise record in the task's commit/PR notes that the check was performed and confirmed
  no gap, so FR-003 is demonstrably satisfied rather than silently assumed.

**Checkpoint**: Foundation ready — `strings.ts`/`useTranslation()` support parameterized keys with
the fallback guard, and the missing-translation lint rule is live. User story component conversion
can now begin.

---

## Phase 3: User Story 1 - Switching to French translates the whole interface (Priority: P1) 🎯 MVP

**Goal**: Every piece of interface chrome text — buttons, labels, headings, messages, form fields,
and accessibility labels — across every page and reachable UI state (modals, dynamic panels,
validation-error states) renders in French when French is selected (FR-001, FR-004, FR-008, FR-009).

**Independent Test**: Switch to French from any page (or load a `/fr/...` URL directly) and confirm
no untranslated English interface text remains on that page (spec.md Independent Test for US1).

### Enumerate parameterized keys for User Story 1

- [ ] T009 [US1] In `apps/web/src/i18n/strings.ts`, add the `ParamsByKey` entries needed for
  dynamic-value strings identified below (extend `ParamsByKey` introduced in T002), each with a
  distinct `en`/`fr` function pair per key (data-model.md `TranslationValue` validation rules;
  contracts/translation-table.contract.md rule 3 — French need not mirror English's parameter
  position or pluralization branch):
  - `"practiceSession.progressLabel": { current: number; total: number }` (e.g. en "Question 2 of
    10" vs. fr "Question 2 sur 10" — word-order-safe here but still a function so pluralization/
    agreement can diverge if the copy changes)
  - `"practiceSession.gradeIndicator": { grade: string }` (en "Grade 3" vs. fr "3e année" /
    "Maternelle" for the "P" grade — different word order and a language-specific label for the
    non-numeric grade)
  - `"practiceSession.secondsRemainingAriaLabel": { seconds: number }` (en "12 seconds remaining"
    vs. fr "12 secondes restantes" — adjective placement differs)
  - `"practiceSession.timeoutFeedback": { correctAnswer: string }` (en "Time's up! The answer was
    {correctAnswer}." vs. fr equivalent — full sentence, not a spliced fragment, per FR-004)
  - `"practiceSession.incorrectFeedback": { correctAnswer: string }` (en "Not quite — the answer
    was {correctAnswer}." vs. fr equivalent)
  - `"parentArea.mentalAdditionMastery": { percent: number }` (en "Mental addition mastery: 42%"
    vs. fr word order)
  - `"parentArea.exportChild.confirmMessage": { childName: string }` (per
    contracts/translation-table.contract.md's example key)
  - `"advancementReport.masteryPercent": { percent: number }` (per contracts/translation-table.contract.md's example key, if distinct from `parentArea.mentalAdditionMastery` once the actual component text is enumerated — collapse into one key if they turn out to be the same string)

### Component conversion for User Story 1

> Each task below: enumerate that component's hardcoded strings, add the corresponding `en`/`fr`
> `StringKey` entries to `apps/web/src/i18n/strings.ts` (plain or parameterized per T009), replace
> every hardcoded literal (visible text, `aria-label`, `alt`, `title`, `placeholder`) with
> `t(key[, params])`, and extend the component's `*.test.tsx` to assert French output (visible text
> and accessibility attributes) alongside the existing English assertions (FR-001, FR-008;
> quickstart.md step 2). Audit the component's CSS for fixed widths/`nowrap`/`text-overflow:
> ellipsis` that would truncate longer French text and relax non-intentional constraints (FR-009,
> research.md Decision 5).

- [ ] T010 [P] [US1] Convert `apps/web/src/components/PracticeSession.tsx` (+
  `PracticeSession.test.tsx`): "Question X of Y" progress text, seconds-remaining `aria-label`,
  grade indicator ("Grade X" / "P"), "Submit" button, "answer" input `aria-label`, "answer options"
  group `aria-label`, "Correct!" feedback, timeout feedback ("Time's up! The answer was..."),
  incorrect feedback ("Not quite — the answer was...") — using the parameterized keys from T009
- [ ] T011 [P] [US1] Convert `apps/web/src/components/GradePicker.tsx` (+
  `GradePicker.test.tsx`): "Practice session" heading, "Start session" button, and any other
  labels found on inspection
- [ ] T012 [P] [US1] Convert `apps/web/src/components/GradeSelector.tsx` (+
  `GradeSelector.test.tsx`): "Current grade" `aria-label`, "Grade" radiogroup `aria-label`, and
  per-option grade labels
- [ ] T013 [P] [US1] Convert `apps/web/src/components/SubjectPracticePage.tsx` (+
  `SubjectPracticePage.test.tsx`): audit for any hardcoded chrome text (headings, empty/error
  states) not caught by the initial grep pass
- [ ] T014 [P] [US1] Convert `apps/web/src/components/SubjectsList.tsx` (+
  `SubjectsList.test.tsx`): "Subjects" heading, "Coming Soon" badge, "More subjects are being
  prepared for launch." message
- [ ] T015 [P] [US1] Convert `apps/web/src/components/SwitchKidCard.tsx` (+
  `SwitchKidCard.test.tsx`): "Select grade..." placeholder option, "Grade 1"–"Grade 5" options,
  "Add child" button, and any other labels found on inspection
- [ ] T016 [P] [US1] Convert `apps/web/src/components/SwitchLanguageCard.tsx` (+
  `SwitchLanguageCard.test.tsx`): "Switch language" label
- [ ] T017 [P] [US1] Convert `apps/web/src/components/SyllabusView.tsx` (+
  `SyllabusView.test.tsx` / `SyllabusView.multiActivity.test.tsx`): "No competencies defined for
  this grade yet." empty state, "Coming soon" tag
- [ ] T018 [P] [US1] Convert `apps/web/src/components/TopicMasteryTags.tsx` (+
  `TopicMasteryTags.test.tsx`): audit for hardcoded mastery-tag labels
- [ ] T019 [P] [US1] Convert `apps/web/src/components/BuildInfo.tsx`: audit its minimal text for
  any user-facing (non-build-metadata) string
- [ ] T020 [P] [US1] Convert `apps/web/src/components/nav/AppNav.tsx` (+
  `nav/AppNav.test.tsx`): "App navigation" `aria-label`, "Add or choose a child" invite text,
  "Toggle menu" `aria-label`, and any remaining nav labels beyond the 4 already covered by `027`
- [ ] T021 [P] [US1] Convert `apps/web/src/components/nav/SwitchPanels.tsx` (+
  `nav/SwitchPanels.test.tsx`): "Switch child"/"Switch language" `title`s and `sr-only` spans,
  "Close panel" `aria-label`, "Select grade..." placeholder + "Grade 1"–"Grade 5" options, "Add
  child" button — this duplicates some strings also touched in T015; reuse the same `StringKey`s
  rather than declaring duplicates
- [ ] T022 [P] [US1] Convert `apps/web/src/components/nav/LanguageFlagControl.tsx` (+
  `nav/LanguageFlagControl.test.tsx`): "Language preference" `aria-label`
- [ ] T023 [P] [US1] Convert `apps/web/src/components/parent/ParentArea.tsx` (+
  `parent/ParentArea.test.tsx`): "No active child profile yet." message, "Create a child profile
  first" link text, "Active child" `aria-label`
- [ ] T024 [P] [US1] Convert `apps/web/src/components/parent/ExportChildButton.tsx` (+
  `parent/ExportChildButton.test.tsx`): button label and any confirm/status text
- [ ] T025 [P] [US1] Convert `apps/web/src/components/parent/ImportChildButton.tsx` (+
  `parent/ImportChildButton.test.tsx`): "Import a child export file" `aria-label`, button label,
  and status/error text
- [ ] T026 [P] [US1] Convert `apps/web/src/components/parent/ImportConflictDialog.tsx` (+
  `parent/ImportConflictDialog.test.tsx`): "Resolve import conflict" dialog `aria-label` and its
  body/button text
- [ ] T027 [P] [US1] Convert `apps/web/src/components/parent/SkillMasteryTable.tsx` (+
  `parent/SkillMasteryTable.test.tsx`): "Skill mastery by grade" `aria-label`, "Subject"/"Skill"
  column headers, and any other header/cell chrome text (not the data content itself)
- [ ] T028 [P] [US1] Convert `apps/web/src/components/parent/CompetencyReference.tsx` (+
  `parent/CompetencyReference.test.tsx`): "What your child will learn" heading + `aria-label`
- [ ] T029 [P] [US1] Convert `apps/web/src/components/parent/MathematicsRadar.tsx` (+
  covered by `parent/RadarChart.test.tsx` or its own test file if present): "Mathematics" heading
- [ ] T030 [P] [US1] Convert `apps/web/src/components/parent/WholeChildRadar.tsx`: "Whole-child
  skill map" heading
- [ ] T031 [P] [US1] Convert `apps/web/src/components/parent/RadarChart.tsx` (+
  `parent/RadarChart.test.tsx`): "Progress by category" `aria-label` (appears twice — fallback
  list and chart), and any per-axis chrome labels that aren't data-driven category names
- [ ] T032 [P] [US1] Convert `apps/web/src/components/parent/AdvancementReport.tsx` (+
  `parent/AdvancementReport.test.tsx`): "Advancement Report" heading, "No progress yet — mastery
  will show up here once practice sessions are completed." empty state, "Mental addition mastery:
  X%" (parameterized, T009), "No progress recorded yet for this tier." message — using the
  parameterized keys from T009
- [ ] T033 [P] [US1] Convert `apps/web/src/components/docs/DocsIndex.tsx` (+
  `docs/DocsIndex.test.tsx`): audit beyond the 2 keys (`docsIndex.heading`/`docsIndex.intro`)
  already covered by `027-seo-optimization` for any remaining chrome text (e.g. list-item
  affordances, empty state)
- [ ] T034 [P] [US1] Convert `apps/web/src/components/docs/DocsLayout.tsx` (+
  `docs/DocsLayout.test.tsx`): audit for hardcoded layout chrome (sidebar labels, breadcrumbs)
- [ ] T035 [P] [US1] Convert `apps/web/src/components/docs/DocPage.tsx` (+
  `docs/DocPage.test.tsx`): "This document couldn't be found." error state, "Back to
  documentation" link text
- [ ] T036 [P] [US1] Convert `apps/web/src/components/docs/BlogIndex.tsx` (+
  `docs/BlogIndex.test.tsx` / `docs/BlogIndex.pagination.test.tsx`): audit beyond the 2 keys
  (`blogIndex.heading`/`blogIndex.intro`) already covered by `027`, plus "Blog pages" pagination
  `aria-label` and any pagination control labels (prev/next)
- [ ] T037 [P] [US1] Convert `apps/web/src/components/docs/BlogPostPage.tsx` (+
  `docs/BlogPostPage.test.tsx`): "This post couldn't be found." error state, "Back to blog" link
  text
- [ ] T038 [P] [US1] Convert `apps/web/src/components/docs/MarkdownContent.tsx` (+
  `docs/MarkdownContent.test.tsx`): "This document couldn't be displayed." alert-role error state
- [ ] T039 [US1] Convert `apps/web/src/components/SubjectPracticePage.tsx`'s already-covered
  `subjectPage.comingSoon` key usage context — confirm no duplicate/competing hardcoded "coming
  soon" string was introduced elsewhere (cross-check against T014's `SubjectsList` "Coming Soon"
  badge and T017's `SyllabusView` "Coming soon" tag — these are three visually distinct contexts
  and MAY legitimately be three separate `StringKey`s with different English casing/phrasing; do
  not silently collapse them into one key without confirming they render identically)

### Repo-wide sweep and layout audit for User Story 1

- [ ] T040 [US1] Run the quickstart.md step 2 grep sweep across
  `apps/web/src/components` (`grep -rnE '"[A-Z][a-z]+( [a-z]+){2,}"' src/components --include="*.tsx" | grep -v ".test.tsx"`)
  after T010–T039 land; fix any remaining match (a hardcoded string that should have been routed
  through `t()`) — depends on all component conversion tasks above being complete
- [ ] T041 [US1] Cross-component layout audit (FR-009, research.md Decision 5): for every
  component touched in T010–T039, review its CSS/inline styles for `white-space: nowrap`,
  `text-overflow: ellipsis`, or fixed pixel widths on text-bearing elements; relax constraints that
  aren't intentionally space-constrained (e.g. a genuinely fixed-size icon badge may legitimately
  keep truncation) — record any left-as-truncating element and why, so it's visible for the user's
  manual visual pass (quickstart.md step 8)
- [ ] T042 [US1] Extend each touched component's `*.test.tsx` (if not already done inline per
  T010–T039) to assert full French text content via `toHaveTextContent`/`getByLabelText` rather
  than partial matches, so no content is silently dropped or truncated at the DOM level
  (quickstart.md step 2/step 3's automatable half of FR-009)

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently —
switching to French on any page shows no untranslated English chrome text.

---

## Phase 4: User Story 2 - Switching back to English restores the full English interface (Priority: P2)

**Goal**: A user who switched to French can switch back to English (or land on an `/en/...` URL)
and see the complete interface in English again, with no leftover French text (FR-002).

**Independent Test**: Switch language back to English after being in French mode and confirm the
interface fully reverts to English, independent of Story 1 (spec.md Independent Test for US2).

- [ ] T043 [US2] Run the full component test suite (`npm run test --workspace apps/web`) in its
  default English mode across every component touched in Phase 3 and confirm every pre-existing
  English assertion is unchanged — this feature must not regress current English copy or behavior
  (quickstart.md step 6)
- [ ] T044 [US2] For each of the 3 highest-traffic converted components
  (`apps/web/src/components/nav/AppNav.tsx`, `apps/web/src/components/PracticeSession.tsx`,
  `apps/web/src/components/parent/ParentArea.tsx`), add an explicit round-trip test case to their
  `*.test.tsx`: render in French, then re-render the same component instance with `:lang` switched
  to `"en"`, and assert every previously-French text node and accessibility attribute now reads in
  English with no leftover French string (FR-002, FR-007 — no full reload needed for the switch to
  take effect within the test's re-render)

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently — French
coverage is complete and switching back to English is confirmed regression-free.

---

## Phase 5: User Story 3 - Untranslated content falls back gracefully, never breaks (Priority: P3)

**Goal**: Where a French translation is temporarily missing for a key, the site still renders the
English text rather than a blank space, a raw key, or an error (FR-005).

**Independent Test**: Request a translation for a key with no French entry and confirm the English
fallback renders without error, using a scenario separate from the full-coverage verification in
Story 1 (spec.md Independent Test for US3).

- [ ] T045 [US3] Confirm T003's/T004's runtime fallback guard and its test (from Phase 2) fully
  cover this story's acceptance scenario: "Given an interface string has an English value but no
  French value, When the site is viewed in French, Then the English value renders for that string
  instead of an empty string, a raw key, or a crash" — if the Phase 2 test used a narrower fixture,
  extend `apps/web/src/i18n/useTranslation.test.ts(x)` here with a test that exercises this exact
  scenario end-to-end (not just the guard function in isolation)
- [ ] T046 [US3] Add a test-only fixture component or story-level test asserting that when one key
  on a page has an English-only value (simulated gap, not a real `strings.ts` gap) and every other
  key on that page has both languages, only the gapped key falls back to English while every other
  string on the same page still renders in French (FR-005's "while still displaying
  already-translated strings on the same page in French" clause) — distinguishes this from FR-008
  (no mixed-language output for keys that DO have both translations)

**Checkpoint**: All user stories should now be independently functional.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Final validation, lint-rule sanity check, and documentation of the manual verification
step that remains outside automated implementation scope.

- [ ] T047 [P] Run `npm run lint`, `npm run typecheck`, `npm run test --workspace apps/web`, and
  `npm run coverage --workspace apps/web` (or the single `app/scripts/validate.sh` gate via the
  `validate-before-commit` skill) and confirm all pass with no regressions (quickstart.md step 1)
- [ ] T048 Manually exercise the missing-translation lint rule per quickstart.md step 5: temporarily
  set one `fr[key]` in `apps/web/src/i18n/strings.ts` equal to its `en[key]` value, run `npm run
  lint`, confirm the `no-missing-french-translation` rule fires as an error on that key, then
  revert the temporary edit (do not commit the temporary edit)
- [ ] T049 Confirm `apps/web/src/seo/pageMetadata.test.ts` still passes unchanged, verifying this
  feature introduced no route without metadata coverage (quickstart.md step 7, following up on
  T008's research.md Decision 4 confirmation)
- [ ] T050 Update this feature's `quickstart.md` if any deviation from the documented steps
  occurred during implementation (e.g. a different file path for the ESLint rule than the
  illustrative one in contracts/missing-translation-lint.contract.md), so the validation guide
  stays accurate for the user's manual verification pass
- [ ] T051 Document for the user (in the PR description or a handoff note, not as an automated
  task) that FR-009/SC-005's visual half (no truncated/overlapping/clipped text on phone/tablet/
  desktop, no flash of English on `/fr/...` first paint) and SC-004 (native/fluent French review of
  the translated catalog) remain their own manual verification steps per quickstart.md step 8 and
  the constitution's no-GUI-driving rule — not a task to execute during implementation

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion — BLOCKS all user stories (the
  `TranslationValue`/parameterized-key type shape and the lint rule must exist before any component
  conversion task references them)
- **User Stories (Phase 3+)**: All depend on Foundational phase completion
  - User Story 1 (Phase 3) has no dependency on User Story 2 or 3
  - User Story 2 (Phase 4) depends on User Story 1's component conversions existing (it verifies
    the round-trip back to English for components US1 touched) — not independently buildable
    before US1, but independently *testable* once US1 lands, per spec.md's framing
  - User Story 3 (Phase 5) depends only on Foundational (T003/T004's fallback guard), not on User
    Story 1 or 2's component work — could in principle run in parallel with Phase 3/4
- **Polish (Phase 6)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2) — no dependency on other stories
- **User Story 2 (P2)**: Can start after Foundational (Phase 2), but its round-trip tests (T044)
  target components T010–T039 (US1) converted — practically sequenced after US1's component tasks
  land, even though the story's *scenario* is conceptually independent
- **User Story 3 (P3)**: Can start after Foundational (Phase 2) — independent of US1/US2 component
  work, only depends on T003/T004's fallback guard

### Within Each User Story

- Phase 3 (US1): key enumeration (T009) before the component tasks that consume those keys
  (T010, T032); the sweep/audit tasks (T040–T042) depend on all component conversion tasks
  (T010–T039) being complete
- Phase 4 (US2): both tasks depend on Phase 3's component conversions existing
- Phase 5 (US3): both tasks depend only on Phase 2's fallback guard (T003, T004)

### Parallel Opportunities

- T004, T005, T007 (Phase 2) can run in parallel once T002/T003/T006 respectively are in place
- T010–T039 (Phase 3 component conversions) are almost all `[P]` — each touches a distinct
  component file and its own test file; the two exceptions to watch: T021 (`SwitchPanels.tsx`)
  reuses some of the same `StringKey`s as T015 (`SwitchKidCard.tsx`) — coordinate key names but the
  file edits themselves don't conflict, so both stay parallelizable in practice as long as
  `strings.ts` additions are merged carefully (e.g. via small sequential commits or a rebase, not a
  true file-content conflict)
- T047 can run in parallel with T048–T051 (Polish) since it's a read-only validation run

---

## Parallel Example: User Story 1 component conversions

```bash
# Launch a batch of independent component conversions together (distinct files each):
Task: "Convert apps/web/src/components/GradePicker.tsx (+ GradePicker.test.tsx)"
Task: "Convert apps/web/src/components/SwitchLanguageCard.tsx (+ SwitchLanguageCard.test.tsx)"
Task: "Convert apps/web/src/components/docs/DocPage.tsx (+ docs/DocPage.test.tsx)"
Task: "Convert apps/web/src/components/parent/CompetencyReference.tsx (+ parent/CompetencyReference.test.tsx)"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational (CRITICAL — blocks all stories; delivers the parameterized-key
   type shape and the missing-translation lint rule)
3. Complete Phase 3: User Story 1 (all ~29 components converted, sweep/audit clean)
4. **STOP and VALIDATE**: Run quickstart.md steps 1–3; confirm SC-001 (100% chrome coverage)
5. This alone delivers the feature's core promise — French mode genuinely reads as French

### Incremental Delivery

1. Complete Setup + Foundational → parameterized-string/lint infrastructure ready
2. Add User Story 1 → validate no untranslated chrome remains → this is the MVP
3. Add User Story 2 → validate English round-trip has no regressions
4. Add User Story 3 → validate the fallback guard's end-to-end scenario
5. Polish → run full validation gate, exercise the lint rule manually, hand off the two remaining
   manual-verification items (SC-004, visual half of SC-005) to the user

### Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Per data-model.md, quote constraints verbatim at the point they're enforced: every `StringKey`
  MUST have both `en` and `fr` entries (T002's retyped `Record`, `tsc`-enforced); a parameterized
  key's French function MUST accept the exact same `Params` shape as English (T002's `ParamsByKey`
  typing); the lint rule MUST flag an empty or English-identical `fr` value for a plain key only
  (T005, contract rule 2–3)
- Avoid: vague tasks, same-file conflicts, cross-story dependencies that break independence beyond
  what's noted above (US2 practically follows US1; US3 does not)
