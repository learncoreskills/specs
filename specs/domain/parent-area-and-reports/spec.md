# Parent Area and Progress Reports

**Status**: implemented
**Route**: `/<lang>/parent` (bare `/parent` redirects to the language-prefixed route)
**Scope owner of**: the parent page, the two radar charts, the school-report summary and drill-down tree, the skill
mastery table, and the export / import / delete controls.
**Not owned (referenced)**: scoring formulas, mastery window and thresholds, weighted skill score ->
`mastery-and-scoring`; localStorage / IndexedDB layout, profile schema, birth-year -> grade derivation, delete
semantics, export file schema versions -> `profiles-and-persistence`; competency list, areas, domains and grades ->
`competency-model-and-reference`; navigation chrome -> `navigation-and-urls`.

## 1. Purpose and scope

The parent area is the calm, professional counterpart of the child screens. For the **active child** a parent can
(a) see progress at a glance in two radar ("spider web") charts, (b) read a school-report style summary with a
subject -> topic -> skill -> activity drill-down, (c) read a per-skill, per-grade mastery table, (d) set the child's
birth year so the school grade (and therefore the "expected" shape) is known, and (e) export, import or delete child
data. Everything is computed on the device from stored answer history; nothing derived is stored or sent anywhere,
and no network is needed.

Out of scope: the "what your child will learn" competency list (lives in the competency reference, not here); any
child-facing scoring UI; accounts or sync.

## 2. User scenarios and acceptance criteria

1. **See how my child is doing.** Open the parent area with an active child. Acceptance: the page shows, in order,
   the heading card, then one card containing the Advancement Report heading, the birth-year form, (if nothing
   practised) a "nothing practised yet" sentence, the Mathematics web, the whole-child web, the progress report and
   (if any attempt exists) the skill table; then Export, Delete and Import buttons.
2. **Brand-new child.** Acceptance: both webs are still drawn; Mathematics shows the grade's expected (target) shape
   with all-zero current values; no skill table; the report says no results yet.
3. **Grade unknown.** Acceptance: not an error. Webs show zero values and no target shape; the birth-year form shows
   its "set the year to see the expected level" prompt; the report subtitle shows "Grade not set"; report tree covers
   every grade.
4. **Set / change grade.** Entering a valid birth year saves it; webs, report and tree recompute immediately without
   reload. Invalid year shows an inline message and saves nothing.
5. **Drill into a score.** In the report, open subject -> topics -> skills -> activities, each with a percentage;
   "Expand all" / "Collapse all" work.
6. **Back up and restore.** Export downloads one child's JSON; Import on any device (including one with no profile)
   restores it; id collision asks how to proceed; bad files give specific errors and write nothing.
7. **Delete child.** Delete asks for confirmation naming the child; confirming removes the child and their progress.
8. **No active child.** Page shows a message with a link to create a profile and still offers Import.

## 3. Functional requirements

Reference constants (full formulas in `mastery-and-scoring`): `MASTERY_THRESHOLD = 80` (percent a grade needs to count
as mastered; fast-pass at 20 attempts), `ROLLING_WINDOW = 50` (most recent attempts considered; fewer than 5 attempts
at a grade -> no percentage shown). Row percentage (skill row) = `score.percentage` if present, else
`correct/total*100`, else 0 when there is no score or total is 0 (the report-tree activity node uses null instead, so
it shows "not played yet"). Verified in code: 18 mathematics areas (`mathematicsAreas` in
`subjects/mathematics/src/curriculum.ts`) and 20 skills-framework domains (`domain/curriculum/skillsFramework.ts`, one
of which is `mathematics`).

### 3.1 Page (FR-PARENT-0xx)

- **FR-PARENT-001** `/parent` is separate from practice screens, reachable any time from the persistent nav (the page
  renders no nav of its own). It uses the shared professional "docs" theme (not the playful child theme) and shows a
  build-info footer. Lazy-loaded chunk.
- **FR-PARENT-002** Top card: `<h1>` "Parent Area" + intro "Track your child's progress and manage their profile."
- **FR-PARENT-003** With an active child: a `section` (aria-label "Active child") containing `AdvancementReport`,
  `ExportChildButton`, `DeleteChildButton`, `ImportChildButton` in that order.
- **FR-PARENT-004** With no active child: a card "No active child profile yet." + link (to `/<lang>/`) "Create a
  child profile first" + ", or import a previously exported child below." and the Import button. Import is always
  reachable so a restore onto a fresh device can start here.
- **FR-PARENT-005** All charts and tables recompute without reload when the grade changes or new answers are
  recorded. Derived data is memoised on child id, grade, language, mastery and the mathematics-subject load
  transition (the curriculum arrays fill in place once the subject module loads; memos must depend on it or a page
  opened before load draws an empty web). The report waits for progress hydration before showing "nothing practised".

### 3.2 Advancement Report card (FR-PARENT-01x)

- **FR-PARENT-010** Heading "Advancement Report" (fr "Rapport de progression").
- **FR-PARENT-011** Mental-addition line "Mental addition mastery: N%" shown only when competency
  `math.addition.mental` has any non-"not-started" grade (N = rounded overall percentage). It is intentionally
  scoped to that one competency; charts and tables consume all.
- **FR-PARENT-012** Birth-year form (`BirthYearInput`, spec in profiles-and-persistence): shows current grade
  ("P" / "G1".."G5") or the unset prompt; single numeric text input; invalid/empty year -> inline error, nothing
  saved. Setting or changing the grade takes at most two actions (type year, submit).
- **FR-PARENT-013** "Nothing practised yet - the webs below fill in as practice sessions are completed." appears only
  when progress is hydrated AND the skill table would have zero rows.
- **FR-PARENT-014** Each tracked subject gets one `section.subject-web[data-subject]` wrapping its web. Mathematics is
  the only tracked subject; adding a subject = adding an entry to that list.

### 3.3 Mathematics web

Data (`computeMathematicsAreaProgress(competencies, signals, currentGrade)`, pure): one entry per mathematics area
(18 `mathematicsAreas`):

| field | meaning |
|---|---|
| areaKey, nameKey, label | identity; label resolved via content strings (en/fr), fallback to English label |
| status | `tracked` or `not-applicable-at-grade` |
| currentPercentage | average competency mastery % of the area's competencies targeted at the child's grade; null if n/a |
| targetPercentage | 100 (grade known) or null (grade unknown) |
| levelPosition | 0..6 position on the grade-ring scale |
| targetLevelPosition | ring of the child's grade (P=1, G1=2 ... G5=6) or null |

- **FR-PARENT-020** One axis per area. Axis value is plotted on the **grade-ring scale**: rings (innermost to
  outermost) P, G1, G2, G3, G4, G5 at 1/6..6/6 of the radius, each labelled ("P", "G1".."G5"). `levelPosition` is
  computed over all of the area's competencies: walk grades P..5; a grade with no competencies in the area counts as
  passed (+1); otherwise take the mean competency mastery % at that grade; if it is below `MASTERY_THRESHOLD`
  (see mastery-and-scoring) return position + mean/threshold (fraction of that ring), else +1. Max 6.
- **FR-PARENT-021** The target (expected) shape is the ring of the child's current grade on every tracked axis. With
  unknown grade there is no target polygon.
- **FR-PARENT-022** An area with no competency targeted at the child's grade is `not-applicable-at-grade`: spoke and
  label drawn muted, no point, never a 0/100 value, accessible text "<label>: not yet applicable at this grade".
- **FR-PARENT-023** Unknown grade: every area is `tracked`, current 0, level 0, target null (zero web, no expected
  shape).
- **FR-PARENT-024** Heading "Mathematics" (fr "Mathématiques"). Chart is read-only, no interaction.

### 3.4 Whole-child web

- **FR-PARENT-030** One axis per skills-framework domain (20), label via content strings. Only `mathematics` is
  `tracked`: current = mean of `currentPercentage` of tracked maths areas (0 if none); target 100 when any maths area
  has a non-null target (grade known) else null. All other domains: `not-tracked-yet`, current/target null, muted
  spoke, text "<label>: not tracked yet", no implication of a score. Plotted on a 0-100 scale, no rings.
- **FR-PARENT-031** `computeWholeChildSkillMap` takes only the mathematics area-progress result (never raw signals,
  grade or competencies), so a non-maths domain can never acquire a computed value by mistake. Constitution records
  this as an explicit illustrative-only exception.
- **FR-PARENT-032** Heading "Whole-child skill map" (fr "Carte des compétences de l'enfant") with intro "An
  illustrative map of the full primary-skills framework. Only mathematics is tracked today - every other area will
  show real progress once the app supports it."

### 3.5 RadarChart component (shared, generic)

Dependency-free inline SVG, knows nothing about maths. Props: `axes[] {key,label,current,target,state,textCurrent?,
textTarget?}`, `rings?[] {label,percent}`.
- Geometry: viewBox 460 high plus 110 horizontal margin each side (prevents label clipping), radius 130, labels at
  radius+32, axes evenly spaced starting at top and going clockwise, values clamped 0-100.
- Label anchoring by side: cos>0.15 start, cos<-0.15 end, else middle.
- Tracked axes only contribute vertices. Target polygon (outline, no fill) needs >=3 vertices with non-null target;
  current polygon (filled) needs >=3 tracked vertices; each current vertex gets a dot. Non-tracked axes: muted spoke
  and label only.
- Fewer than 3 axes: no SVG; a plain list `ul[aria-label]` of axis descriptions.
- Accessibility: SVG `role="img"` with aria-label "Progress by category" (fr "Progression par catégorie"), plus a
  visually hidden `ul` listing every axis as text: `"<label>: <current>%"` or `"<label>: <current>% (target <target>%)"`
  (current rounded; uses `textCurrent`/`textTarget` percentages when the plotted scale is rings), or the n/a /
  not-tracked text above.

### 3.6 Progress report (school-report summary)

- **FR-PARENT-040** `section.progress-report[data-subject=math]`: `<h3>` "Progress report" (fr "Bulletin de
  progression"); subtitle with grade text ("Grade N" / "P" via `practiceSession.gradeIndicator`, or "Grade not set")
  and today's date formatted `toLocaleDateString(lang)`; bold subject name "Mathematics".
- **FR-PARENT-041** `deriveProgressSummary(areas, grade)` (pure): tracked = status tracked with non-null percentage;
  practised = tracked with percentage > 0. If no practised area: `hasData=false`, empty lists, UI shows "No results
  yet - a summary appears once practice sessions are completed." (results never invented).
- **FR-PARENT-042** Otherwise shows "Overall: N%" (mean of **all tracked** areas, rounded, includes unpractised ones),
  then the drill-down tree (only if it has >=1 topic), then `<h5>` "Doing well" (fr "Points forts"): tracked areas
  >= `STRENGTH_THRESHOLD` 80; then `<h5>` "Needs more practice" (fr "À pratiquer davantage"): practised areas <
  `WORK_ON_THRESHOLD` 50. An empty list says "Nothing to report here yet." (fr "Rien à signaler pour le moment.").
  Area names resolved per language.

### 3.7 Drill-down tree

Data (`deriveReportTree(signals, competencies, grade, lang)`, pure): for each grade tier in scope (the child's tier,
or all tiers while grade unknown), build the same syllabus rows the child's mathematics syllabus pages use
(`buildMathematicsSyllabusGrade`); skip rows whose status label is "Reference" or lacking a topic. Each kept row is a
skill node `{id,label(title ?? label),percentage (row percentage),activities[]}`; each activity
`{key,label,percentage}` where percentage = score.percentage, else correct/total*100, else **null** when no score
or total 0. Skills group by topic; topics follow the canonical `mathTopics()` order, topics without skills dropped;
topic % = mean of its skills; subject % = mean of all skills (null if none).
- **FR-PARENT-050** Rendered as nested lists: subject row -> topic rows -> skill rows -> activity rows, each showing
  rounded "N%" or "not played yet" (fr "pas encore joué") for null.
- **FR-PARENT-051** Initial state: subject open (topics visible), everything else closed. Any row with children has a
  toggle `button` (`aria-expanded`, `aria-label` = row label, glyph down/right triangle, touch-sized); rows toggle
  independently. Leaf rows have an inert spacer. Toolbar "Expand all" (fr "Tout déplier") opens every expandable
  node including subject; "Collapse all" (fr "Tout replier") closes all including the subject (then only the subject
  row remains).
- **FR-PARENT-052** Numbers equal those on the child's syllabus pages (same source rows, same activity scores).
  Nothing stored.

### 3.8 Skill mastery table

- **FR-PARENT-060** `deriveSkillTableRows(competencies, mastery, lang)`: one row per competency whose mastery has any
  grade not "not-started" (zero-attempt competencies have no row). Row = subject label ("Mathematics"), skill label
  (activity/competency label via `exercise.<key>.competency.<id>` or `.label` content strings, fallback to id),
  `grades[{grade, percentage|null}]` where "not-started" -> null. Percentages come from the mastery engine unchanged.
- **FR-PARENT-061** Table (`aria-label` "Skill mastery by grade", fr "Maîtrise des compétences par niveau"): columns
  Subject, Skill, then G1..Gn where n = max grade count over rows (header text "G<n>"). A cell is `N%` (rounded) or
  an em dash for null - never "0%" for insufficient data. Shown only when rows exist. Row key is competency id.

### 3.9 Export

- **FR-PARENT-070** Button "Export this child's data" (disabled when no child id). Looks the profile up in local
  storage (throws `no such child profile` if absent), serialises the **current** schema (`ChildExportFileV4`:
  `schemaVersion`, `exportedAt`, `profile {id, alias, createdAt, currentGrade|null, birthYear?}`, `recentAnswers`,
  `monthlyScores` - the bounded progress-store data; format and versioning rules in profiles-and-persistence), builds a
  Blob of pretty-printed JSON (2-space) and downloads it via a temporary `<a download>` as `<alias trimmed or
  "child">-export.json`. Fully on-device, no new dependency, carries only privacy-permitted data. A producer never
  writes an old version.

### 3.10 Import

- **FR-PARENT-080** Button "Import a child's data" opens a hidden native file input (`accept=application/json`,
  aria-label "Import a child export file"); the input value is reset so the same file can be chosen again.
- **FR-PARENT-081** Pipeline: read text (FileReader) -> `JSON.parse` -> either failure = `unreadable`; resolve
  competency->subject map from the subjects index (for migrating pre-v4 `masterySignals`) -> `parseChildExport`
  (migrates v1..v3 forward; never throws) -> reasons `invalid-shape`, `unsupported-newer-version`,
  `unsupported-older-version`. Nothing is written for any error.
- **FR-PARENT-082** Id collision with an existing local profile: nothing written; `ImportConflictDialog`
  (`role=dialog`, aria-label "Resolve import conflict") says `A profile matching "<alias>" already exists on this
  device. How should this import be applied?` with three actions: "Import as a new profile" (fresh `crypto.randomUUID`
  id, existing profile untouched), "Replace this profile's data" (danger style; overwrites progress and profile of the
  same id; progress restore is one transaction so failure leaves old rows intact), "Cancel" (nothing changes).
  Never merges or overwrites silently.
- **FR-PARENT-083** No collision: restore progress first (`restoreProgress` + `hydrateProgress`), then upsert the
  profile, so a storage failure never leaves a profile without history; on failure the partial progress and local
  state for that id are cleaned up and the error is `storage-failed`.
- **FR-PARENT-084** Success calls `onImported` (profiles refresh) so the list/active child update. Errors render as
  `<p role="alert">`, one distinct message per reason:
  - unreadable: "That file couldn't be read. Make sure you selected a valid export file."
  - invalid-shape: "That file isn't a valid child export."
  - newer: "That file was exported by a newer version of the app. Update the app to import it."
  - older: "That file is from a version of the app that's no longer supported for import."
  - storage-failed (also used when a conflict resolution fails): "The import couldn't be saved on this device, so
    nothing was added. Please try again."
  A new attempt clears the previous error.

### 3.11 Delete

- **FR-PARENT-090** "Delete this child" (danger button) never deletes on first click: opens an inline `role=dialog`
  (aria-label "Confirm child deletion") with "Delete <alias> and all of their progress? This can't be undone -
  consider exporting their data first." Buttons "Yes, delete permanently" and "Cancel". Confirm calls the profiles
  `deleteProfile` (removes progress rows, per-child local state, and the profile, then refreshes; active-child
  fallback rules in profiles-and-persistence).

## 4. Interfaces

- `ParentArea()`; `AdvancementReport({childId})`; `MathematicsRadar({progress})`; `WholeChildRadar({
  mathematicsAreaProgress})`; `RadarChart({axes, rings?})`; `ProgressReport({mathematicsAreaProgress, grade, tree?,
  today?})` (today injectable for tests); `ReportTreeView({subjectLabel, tree})`; `SkillMasteryTable({rows})`;
  `ExportChildButton({childId|null})`; `ImportChildButton({onImported})`; `ImportConflictDialog({parsed, onResolved,
  onFailed?, onCancel})`; `DeleteChildButton({childId})`.
- Pure modules: `computeMathematicsAreaProgress`, `GRADE_LEVELS = [P,1,2,3,4,5]`, `computeWholeChildSkillMap`,
  `deriveProgressSummary`, `deriveReportTree`, `deriveSkillTableRows`, `skillLabelFor` (also reused by per-topic
  mastery tags), `exportChild`, `importChild`, `importAsNewProfile`, `importReplacingExisting`.
- Hooks consumed: `useProfiles` (activeChildId, children, deleteProfile, refresh), `useMastery`, `useChildGrade`
  (currentGrade, birthYear, setBirthYear), `useMasterySignals`, `useProgressHydrated`, `useSubjectLoadState("math")`.
- Package: `@learncoreskills/child-export` (`serializeChildExport`, `parseChildExport`, `CURRENT_SCHEMA_VERSION` = 4,
  `OLDEST_SUPPORTED_SCHEMA_VERSION` = 1, ordered migrations, one frozen fixture per released version enforced by tests).

## 5. i18n and accessibility rules

- Every user-visible string exists in English and French (key parity is test-enforced): namespaces `parentArea`,
  `advancementReport`, `mathematicsRadar`, `wholeChildRadar`, `radarChart`, `progressReport`, `skillMasteryTable`,
  `exportChildButton`, `importChildButton`, `importConflictDialog`, `deleteChildButton`. Area, domain, topic, activity
  and skill names come from content strings resolved by language with an English fallback. Dates use the active
  language's locale.
- Charts are never information locked in SVG: hidden text list per axis. Toggles are real buttons with
  `aria-expanded`; dialogs use `role=dialog` with labels; errors use `role=alert`; table has a label and
  `scope=col` headers; muted (n/a, not tracked) axes are distinguished by style and by text.

## 6. Edge cases

- Unknown grade: zero web, no target shape, tree spans all grades, "Grade not set".
- Fewer than 3 plotted vertices: polygons skipped (dots/text still present).
- Area untargeted at the current grade: n/a (muted), excluded from overall and whole-child averages.
- Overall % includes tracked-but-unpractised areas; strengths/work-on rules differ (>=80 any tracked; <50 and >0).
- Activity with zero total answers: "not played yet", not 0%.
- Grade with too few attempts in table: em dash.
- Alias empty/whitespace: export file name falls back to `child-export.json`.
- Import with colliding id where replace fails midway: old data intact (single transaction); user sees storage error.
- Import of old (v1..v3) files: migrated to bounded recent answers / monthly scores using the subjects index; a file
  for a competency not in the index migrates with no subject (handled by the package).
- Competency with zero attempts at the child's grade contributes 0% to its area's average (unattempted = 0, not skipped).
- Changing grade after answers exist keeps all history; only the target ring and the set of competencies averaged per
  area change. The derived grade rolls over on 1 September (birth-year rule): charts recompute on next view.
- Area whose grade competencies no longer exist in the curriculum becomes n/a rather than erroring.
- Pre-school ("P") child: target ring is P; areas with no P skills are n/a.
- Zero maths areas applicable at the grade: the whole-child maths axis current = 0 (no tracked area to average).
- Phone widths: charts scale (viewBox) and stack vertically; labels anchored outward to avoid overlap/clipping.
- Storage unavailable: the app's existing storage notice shows rather than broken charts.
- Export of a child with no answers still works (profile plus empty arrays); an interrupted download yields no valid
  file, and import rejects partial/malformed files as unreadable/invalid-shape.
- "Same child" on import is best-effort: matched by profile id only (alias is not identity).
- Not provided: table sorting/filtering/pagination, trend/history views, multi-child comparison, printable chart images,
  cloud sync, teacher reporting.
- Page opened before maths subject loads: memos re-run on load so the web fills in.

## 7. Key decisions and rationale

- Derive everything on read, store nothing (constitution: derived data is pure and recomputable; no stale reports).
- Always render both webs even with zero data so a parent sees the expected shape for the grade and understands what
  the chart is for, instead of an empty "no data" page.
- Grade-ring scale (P..G5) on the maths web shows distance to and beyond the expected level, while the accessible
  text keeps plain percentages.
- Whole-child map takes only the maths result so illustrative domains cannot silently gain a score.
- Report tree reuses the syllabus-page row builder so parent and child numbers can never disagree; reference-only
  lines are omitted because there is nothing to score.
- Import writes progress before the profile and never overwrites without an explicit choice; export/import uses
  native browser APIs and a versioned, migrated file contract (a version-N file imports until a release explicitly
  drops N; newer files are always refused).
- The competency reference list was moved out of the parent area; birth-year replaced the old grade picker.
- Mathematics is referenced by known string ids (e.g. `math.addition.mental`) rather than imported constants,
  because the subject is an independently loaded module.

## 8. Code map

App `app/apps/web/src/`:
- `components/parent/` - `ParentArea`, `AdvancementReport`, `MathematicsRadar`, `WholeChildRadar`, `RadarChart`,
  `ProgressReport`, `ReportTreeView`, `SkillMasteryTable`, `ExportChildButton`, `ImportChildButton`,
  `ImportConflictDialog`, `DeleteChildButton` (+ `.test.tsx` each).
- `radar/` - `mathematicsRadar.ts`, `wholeChildRadar.ts`, `progressSummary.ts`.
- `report/` - `reportTree.ts`, `skillTable.ts`.
- `io/` - `exportChild.ts`, `importChild.ts`.
- `components/BirthYearInput.tsx`; hooks `useMastery`, `useChildGrade`, `useMasterySignals`, `useSubjectLoadState`,
  `useProfiles`; strings in `i18n/strings.ts` (+ content strings); route in `App.tsx`.
- Package `app/packages/core/child-export/src/{types,serialize,parse,migrations}.ts`.

## 9. Sources

specs/011-parent-area-export-import, 012-progression-radar-chart, 013-competency-reference (history only),
016-advancement-report-table, 043-delete-child-profile (delete/export parts), 044-birth-year-grade (birth-year
input), 046-parent-progression-overview, 054-per-activity-scores (weighted scores shown), 056-report-card-drilldown.
