# Navigation, Pages and URLs

**Status**: implemented
**Sources**: specs/{009, 022, 023, 024, 025, 041, 047, 053, 060, 080, 088}-* (see SOURCES)
**Related domains**: `i18n.md` (language rules), `mastery-and-scoring.md` (Passed / Not yet, scores),
`seo-and-deployment.md` (sitemap, prerender, hreflang, bare-URL redirects), `homepage-and-content.md` (first-visit
content), `preschool.md` (merged pre-school rows). This spec describes behaviour as the code does it today.

## 1. Purpose and scope

A child (or parent) gets one persistent top bar, a Home page that is only about *who is learning* and *which
subject*, and a subject page with a Syllabus tab (what to learn, with Passed / Not yet and scores) and an
Activity tab (what to practise). Every page has a short, shareable, crawlable URL carrying the language, and a
breadcrumb that mirrors the URL nesting. For Mathematics, every level (grade, topic, skill, activity list,
activity) is its own page and the user can move up, sideways (level / topic) and forward (next step after an
activity) with one consistent mechanism.

In scope: route table and redirects, persistent top bar and menu, breadcrumb and "up" control, Home composition,
subject page (tabs, grade selector, toolbar, rows, progress readout), Mathematics level/topic switcher, end-of-activity
screen, not-found. Out of scope: question content, scoring rules, SEO metadata generation, profile storage, the
Pre-school merge logic, docs/blog content.

## 2. User scenarios and acceptance criteria

**S1. Navigate from anywhere.** On any page a bar shows the brand, the active child, the language flag and a menu button.
- The brand link goes to `/<lang>/`; the menu panel (toggle, `aria-expanded`) lists Home, Documentation, Blog, Parent
  Area and closes when a link is chosen.
- With no active child the chip reads "add or choose a child"; with one it shows avatar, alias and a grade (birth year if
  set, else `K` / `G<n>`, else the "no grade set" label).

**S2. Pick a child and a subject on Home.** Home never shows a practice session.
- No child yet: first-visit intro, ad section and Switch Kid card are shown; no subjects list.
- Child active: house banner and subjects list; Switch Kid card hidden unless the URL hash is `#switch-kid`;
  Switch Language card only with `#switch-language`.
- Clicking the child chip lands on `/<lang>/#switch-kid` and the alias input is scrolled into view and focused; the flag
  lands on `/<lang>/#switch-language` and scrolls the card to the top of the viewport.

**S3. Browse a subject.** Opening `/<lang>/<subject>` redirects to the subject at the right grade; the Syllabus tab is
first and default.
- Grade selector (above both tabs) drives both; prev / next move one grade; none previous at the lowest, none next at the
  highest; grade changes are URL changes (back/forward and reload keep them).
- Opens at the active child's school grade if the subject has that grade, else the lowest grade of the subject.

**S4. Drill into Mathematics.** Grade page lists topics; a topic page lists its skills; a skill page shows that topic's
skills with the chosen one highlighted and links to its activities.
- Every prefix of a Mathematics URL is a page; reload and share keep the position.

**S5. Start and finish an activity.** Starting from a list or skill page changes the URL to the activity's own URL and
runs the session immediately. When it ends, an end screen offers next steps; "Back to list" returns to the exact page,
tab and grade it was started from.

**S6. Move sideways.** On topic / skill / activity pages a context bar switches level (grade) and topic without losing
context; unavailable moves are visibly disabled with a reason.

**S7. Old and wrong URLs.** Pre-migration Mathematics URLs land on their new page; a bare path gets the language
prefix; anything else shows a not-found page inside the normal chrome.

## 3. Route table

All pages live under `/<lang>/...`, `lang` in `{en, fr}`. Router: react-router `BrowserRouter`; `<AppNav/>`, a
storage-unavailable notice, the routes and `<SiteFooter/>` are rendered in that order (nav and footer outside `Routes`).
`docs`, `blog`, `parent` and `subjects/*`-free subject pages are lazily loaded chunks; Home and legal pages are not.

### 3.1 Top level

| Path | Behaviour |
|---|---|
| `/:lang/*` | `lang` not `en`/`fr` -> replace-redirect to `/en/` (note: loses the rest of the path). Otherwise the language routes below. |
| `/` | replace-redirect to `/<preferred>/`, preferred = stored language preference (default `en`), read synchronously. |
| `/docs`, `/blog`, `/parent` | replace-redirect to `/<preferred>/<same>`. |
| `/docs/:id`, `/blog/:id` | replace-redirect to `/<preferred>/docs/<id>` or `/<preferred>/blog/<id>`. |
| anything else without a language prefix | not-found page. |

### 3.2 Under `/<lang>` (path shown without the prefix)

| Path | Page |
|---|---|
| `/` | Home |
| `/docs`, `/docs/:id` | docs index / doc (in docs layout) |
| `/blog`, `/blog/:id` | blog index / post (in docs layout) |
| `/parent` | Parent Area |
| `/privacy`, `/about`, `/contact`, `/terms` | legal pages |
| `/:subject` | subject page; redirects (see 4.3) to the grade page |
| `/:subject/:grade` | Syllabus tab at a grade; for Mathematics the topic list |
| `/:subject/:grade/activity` | Activity tab of a non-Mathematics subject |
| `/mathematics/:grade/:topic` | topic page (its skills) |
| `/mathematics/:grade/:topic/activities` | topic's activity list |
| `/mathematics/:grade/:topic/:skill` | skill page (topic's skills, this one highlighted) |
| `/mathematics/:grade/:topic/:skill/activities` | skill's activity list |
| `/mathematics/:grade/:topic/:skill/activities/:activitySlug` | one activity (session) |
| `/:subject/:grade/syllabus/:slug.html` | non-Mathematics syllabus item |
| `/:subject/:grade/activity/:slug.html` | non-Mathematics activity |
| `/:subject/activities/:slug.html`, `/:subject/:slug.html` | gradeless flat deep links, still resolved for non-Mathematics (grade inferred by searching the subject's grades for the slug; unknown slug -> default grade) |
| `*` | not-found page (language chrome kept) |

The literal route segments `docs`, `blog`, `parent`, `privacy`, `about`, `contact`, `terms` outrank `/:subject`. The
static `activities` segment outranks a skill slug. The same component (`SubjectPracticePage`) renders every subject
route; it reads params and tab from the URL (it does not remount between sibling routes, so it resyncs its screen state
whenever the params change, except for navigations it triggered itself).

### 3.3 Path segment rules

- `<grade>`: lowercase tier `k`, `g1` ... `g6` (Pre-school is `k`; there is no `p`). Matching is case-insensitive, so an
  uppercase tier still resolves. Mathematics has K and G1-G6; reference subjects K and G1-G5 (Mathematics alone has G6).
- `<topic>` (Mathematics only): lower-cased syllabus topic code from the loaded Mathematics module. The 17 topics, in syllabus order:
  `ns` Number sense, `pv` Place value, `op` Operations, `fl` Mental fluency, `nt` Number theory, `fr` Fractions,
  `rp` Decimals, percent and ratio, `alg` Patterns and algebra, `mea` Measurement, `tim` Time, `mon` Money, `geo` Shapes
  and angles, `pos` Position and movement, `dat` Data, `prb` Chance, `psr` Problem solving; grade-independent. A topic is valid at a grade only if it has at least
  one skill there.
- `<skill>`: slug of the skill's English title, `slugify` (NFD, strip accents, lower-case, non-alphanumerics -> `-`,
  trim hyphens), cut to 48 chars at the last whole hyphen, falling back to the lower-cased id for an empty title.
  Example: `G3-OP-1` "Add within 1000" -> `add-within-1000`. Level and topic are not repeated in the slug. Titles are unique
  within a (level, topic). Slugs are language-invariant (always from the English title).
- `<activitySlug>`: the exercise key with the Pre-school prefix `preschool-` removed; an older full-key URL still
  resolves (`activityKeyFromUrlSlug` accepts both). Stored progress and internal ids keep the prefix.
- Subject id for Mathematics is `mathematics` in URLs (the module loader's own id is `math`).
- Trailing slashes are not canonical. `subjects` never appears as a segment.

### 3.4 URL builders (`subjectPaths.ts`, return paths without language prefix)

- `subjectSectionPath(subject, tier, topic?, section, skill?)`: Mathematics -> `/mathematics/<grade>[/<topic>[/<skill>]][/activities]`
  (skill only added if a topic is given; section `activity` appends `/activities`). Others ->
  `/<subject>/<grade>[/activity]`.
- `subjectSkillPath(subject, tier, topic, slug)`: Mathematics -> section path of the syllabus section with skill; others
  -> `/<subject>/<grade>/syllabus/<slug>.html`.
- `subjectActivityPath(subject, tier, topic, skill, slug)`: Mathematics -> `<skill's activities path>/<slug>`; others
  -> `/<subject>/<grade>/activity/<slug>.html`.
- `usesTopicNestedUrls(subject)` is true only for `mathematics`.

## 4. URL behaviour and redirects

### 4.1 Rules (FR-NAV-030 .. 035)

- **FR-NAV-030** Grade and topic segments are as in 3.3; every prefix of a Mathematics URL is a page.
- **FR-NAV-031** The URL carries grade, tab and (Mathematics) topic/skill, so reload and share keep them. A skill URL
  shows its topic's skill list with that row highlighted (no separate detail page). Reloading an activity URL shows the
  Activity landing view, not mid-session (no question progress is persisted).
- **FR-NAV-032** Unknown paths show the not-found page inside the language chrome. A literal `subjects` segment is not
  served and not redirected. Old Mathematics shapes that predate topic nesting (`.../syllabus/<slug>.html`, `.../activity`,
  `.../activity/<slug>.html`, gradeless `activities/<slug>.html`, `/<math>/<slug>.html`) show not-found, not a redirect.
- **FR-NAV-033** URLs are generated from curriculum, syllabus and activity data; no two pages may resolve to the same URL.
  Tracked skills with no topic get no page.
- **FR-NAV-034** Every internal link, breadcrumb and language-switch action uses these shapes. The sitemap, hreflang
  alternates and prerender emit only canonical URLs (`seo-and-deployment.md`). A skill's `/activities` list and
  session pages are client-rendered only.
- **FR-NAV-035** Pre-school URL slugs drop the redundant `preschool-` prefix.
- **FR-NAV-036** Subject ids must never equal a reserved top-level segment: `docs`, `blog`, `parent`, `privacy`, `about`,
  `contact`, `terms`. The prerender step (`assertNoReservedSubjectIds`) fails the build on a collision.

### 4.2 Legacy Mathematics redirect (`legacyMathematicsRedirect`)

Applies to Mathematics routes whose path after `/<lang>/mathematics/` is an old URL. The result is a replace-redirect
to `/<lang>/mathematics/<result>`; undefined means "not legacy, render normally".
1. If grade is `k`/`g1`..`g6`, topic and skill exist, and the skill still starts with an id prefix
   (`^(k|g[1-6])-[a-z]+-\d+-`, e.g. `k-ns-5-zero-means-none`), drop the prefix and keep any `/activities[/<slug>]` tail.
2. Else, if the grade is an old one (`p` or `g1`..`g5`):
   - Only a grade: `p` -> `k`; `g1`..`g5` -> not legacy (renders normally).
   - Skill (not `activities`): look up `LEGACY_SKILL_REDIRECTS["<oldGrade>/<oldTopic>/<oldSkill>"]` (target form
     `<level>/<topic code>/<skill slug>`, e.g. `g1/add-subtract/mental` -> `k/op/first-look-at-bridging-into-11-20`) and
     append any tail.
   - Else look up `LEGACY_TOPIC_REDIRECTS["<oldGrade>/<oldTopic>"]`, appending `/activities` if the old URL wanted
     activities.
   - Else `p` -> `k` (nearest page above); otherwise not legacy.
3. Tables are generated (`scripts/generate-legacy-redirects.mjs`) and must not be hand-edited; an unknown old row or
   topic falls back to the nearest page above it.

### 4.3 Subject-page redirects and guards (evaluated in this order)

1. Unknown subject id **with** a grade segment -> not-found. (`/:subject/:grade` also matches removed `/subjects/<id>`.)
2. Legacy Mathematics redirect (4.2).
3. Mathematics legacy shape, or `skill` / topic-level activity route on a non-Mathematics subject -> not-found.
4. No active child, or unknown subject (no grade) -> replace-redirect to `/<lang>/`. Subject pages never show practice
   content before a child exists.
5. Bare `/<subject>` -> replace-redirect to `/<lang>/<subject>/<defaultGrade>` (Activity tab if the screen state says so).
6. Unrecognised grade segment (e.g. `/mathematics/foo`) -> replace-redirect to `/<lang>/<subject>` (then step 5).
7. Mathematics topic not valid at this grade (judged only once the Mathematics module has loaded) -> replace-redirect to
   the grade's syllabus page. Before the module loads, a deep link first renders without the topic and re-resolves when it
   is ready.

Language prefix: the bare-URL `/` redirect uses the stored preference; the `lang` in the URL is authoritative once present
(`i18n.md`).

## 5. Persistent bar, menu and breadcrumb (FR-NAV-001 .. 005, 040, 041)

- **FR-NAV-001** One `AppNav` is mounted once above the routes and replaces per-page headers. It holds the brand/logo
  link (to `/<lang>/`), the active-child chip, the current-language flag link and the menu button. `<header
  class="app-nav app-nav--playful|professional">` wraps a `<nav aria-label>`.
- **FR-NAV-002** The menu panel (inline, opened by the toggle button) links to Home (`/<lang>/`), Documentation
  (`/<lang>/docs`), Blog (`/<lang>/blog`), Parent Area (`/<lang>/parent`); choosing a link closes it. Narrow screens
  stay usable.
- **FR-NAV-003** The child chip links to `/<lang>/#switch-kid`; the flag to `/<lang>/#switch-language`. The old in-menu
  popovers and the floating switch triggers do not exist. The full language list only appears on the Switch Language card.
- **FR-NAV-005** The flag and its label follow the language in the URL (not the stored preference).
- **FR-NAV-004** A breadcrumb card (`<nav aria-label>`, skin `playful` for child pages, `professional` for docs, blog,
  parent) sits under the bar. Home shows only "Home" (current page, `aria-current`). Otherwise it is
  `Home | crumb | ... | last` where every crumb except the last is a link and the last crumb is a link with
  `aria-current="page"`. Crumb sequence:
  - `/docs...` -> Documentation; `/blog...` -> Blog; `/parent` -> Parent Area (legal pages: no crumbs beyond Home).
  - Mathematics: Subject | Grade | Topic | Skill (title) | Activities | Activity name. Each shown only if its segment is
    present and valid (an unknown topic id stops the walk at the grade). Topic crumb is the localized topic name; skill crumb
    is the row's short title; the Activities crumb text is the Activity-tab label; labels fall back to raw slugs until the
    subject module has loaded.
  - Other subjects: Subject | Grade | (Activity | activity name) or (Syllabus | item name). On `/<s>/<g>/activity` the
    Activity crumb is the last crumb. The Syllabus/Activity crumb links to the grade page (or `.../activity`).
- **FR-NAV-040** Exactly one "go up one level" control per page, computed from the same parent data as the breadcrumb:
  grade -> Home, topic -> grade, skill -> topic, topic activities -> topic, skill activities -> skill, activity -> the
  skill's activities list. For non-Mathematics pages and pages outside Mathematics grade-or-deeper, up is the crumb
  before the current one (Home when only one crumb). Rendered as an icon-first `↑` link (`aria-label` "Back to <parent
  label>", en/fr) at phone width; on wide screens the breadcrumb serves. No separate text "Back to..." button exists.
- **FR-NAV-041** The breadcrumb is a labelled `<nav>` landmark; the last crumb carries `aria-current="page"`.

## 6. Home page (FR-NAV-010 .. 013)

- **FR-NAV-010** Home shows the add-child / switch-child card and the subjects list; never an activity picker or a
  session.
- **FR-NAV-011** Composition (in order): Switch Language card (only `#switch-language`); first-visit intro and ad section
  (only with no active child); Switch Kid card (when no active child, or `#switch-kid`); house banner and subjects list
  (when a child is active); module build info. Hash handling runs in an effect on hash change (scroll/focus as in S2).
- **FR-NAV-012** The subjects list is data-driven from the 20 skills-framework domains. Mathematics gets a large illustrated
  card (description, topics, `ProgressStats` summed over all grades, link to `/<lang>/mathematics`); the other 19 appear as
  "coming soon" tiles with an emoji, each linking to `/<lang>/<domainKey>`. An empty subject index shows a "no subjects
  available" message.
- **FR-NAV-013** The practice session is only reachable from a subject page; finishing returns to the page, tab, grade and
  skill it started from (return path captured before the session starts, replace-navigation back).

## 7. Subject page (FR-NAV-020 .. 027)

- **FR-NAV-020** Every domain resolves to a subject page: Mathematics is *tracked* (status, scores, activities); the
  other 19 are *reference-only* (syllabus text always "Coming soon", activity tab a "coming soon" placeholder, no scoring).
  An unknown subject id is not-found (with grade) or redirects Home (without).
- **FR-NAV-021** Tabs: Syllabus (first, default) and Activity. The grade selector sits above both tabs and drives both.
  Switching grade keeps the topic and tab if the topic exists at the new grade; for Mathematics otherwise it falls back to
  that grade's topic list (Syllabus tab). Browsing another grade is read-only for status purposes.
- **FR-NAV-022** Syllabus rows show a short title, the description sentence, and for tracked skills a Passed / Not yet
  badge plus score fraction (`mastery-and-scoring.md`), and one clickable chip per activity that trains the skill (one
  chip, or several when several match; none for reference-only rows, which show "Coming soon"). A row's content is
  summary text, not interactive; its link goes to the skill page (`subjectSkillPath`).
- **FR-NAV-023** The Activity tab lists one button per activity available at the selected grade (and topic), derived from the
  same row data as the Syllabus. Starting one navigates to the activity's own URL and starts the session. The skill used
  is the current skill page's row if it has that activity, else the topic's first row that has it.
- **FR-NAV-024** Both lists share a toolbar (`ListToolbar`): a search box and, on the Syllabus, an All / Passed / Not yet
  filter (a topic matches Passed / Not yet when at least one of its skills does). The topic overview has its own query and
  filter state so a query typed there does not follow the user into a topic.
- **FR-NAV-025** Every Mathematics level exposes the shared progress readout (`ProgressStats`: passed / to do / total
  skills and a bar, en/fr): on the Mathematics Home card (all grades), on every topic card (that grade) and on the topic page.
- **FR-NAV-026** Every Mathematics topic has an illustration banner (`TopicIllustration`) and a one-sentence description
  in en and fr. The topic page header is a card: subject name, large topic name (h1), description, progress. There is no
  "All topics" button (the breadcrumb already links to the grade).
- **FR-NAV-027** Pre-school merged skills are described in `preschool.md`.

## 8. Fluid navigation (Mathematics only; FR-NAV-040 .. 050)

Code is pure functions of the URL plus curriculum data; nothing is persisted. Other subjects keep their single-level pages.

**PagePosition** `{ grade K..G6, topic|null, skill|null, activity|null, view }`, `view` in `grade | topic | skill |
activities | activity`. `positionFromPath(path)` parses a language-less Mathematics path: unknown subject or
grade -> undefined; missing/unknown topic -> `grade` view; `rest = []` -> `topic`; `rest[0]=activities` -> topic
`activities`; `rest[0]=<skill>` and `rest[1]!=activities` -> `skill`; `rest[1]=activities` with no `rest[2]` -> skill
`activities`; with `rest[2]` -> `activity`.

**NavContext** `{ parent, easierLevel, harderLevel, topicsAtLevel, siblingSkills }`:
- `parent`: see FR-NAV-040; grade/no topic -> `{path:"/", view:"home"}`.
- `easierLevel` / `harderLevel`: `LevelTarget` = enabled `{grade, to}` or disabled with reason `first-level | last-level |
  topic-missing`. Order of grades `K,G1..G6`. With no topic the target is the grade page; with a topic it is the same
  topic's page at the new grade if the topic has skills there, else disabled `topic-missing` (never silently changing topic).
- `topicsAtLevel`: topic ids with at least one skill at the grade, in syllabus order, each `{id, to, current}`.
- `siblingSkills`: the topic's other skills at this grade, in syllabus order, each `{slug, to}`.

- **FR-NAV-042** Topic, skill and activity pages show a context bar (`ContextBar`): a card containing banner illustration,
  subject name, a level row (`◀ grade ▶`, group labelled "Level"), a topic row (`◀ topic h1 ▶` with previous/next topic at
  this level), description and progress. Pre-reader friendly (icons first, not dropdowns). Previous/next topic are disabled
  at either end.
- **FR-NAV-043** Disabled level controls are rendered as disabled buttons (not hidden) with a short reason note linked by
  `aria-describedby` (`nav.levelSwitcher.noEasier|noHarder|noTopicEasier|noTopicHarder`). The topic is never changed
  silently. Picking a level or topic is a normal link navigation.
- **FR-NAV-044** After a context-bar switch, once the new page has rendered, focus moves to the `h1` (`tabIndex=-1`) and a
  polite live region (`role="status"`) announces `nav.announcePage` with "<topic> · <grade>".
- **FR-NAV-045** Each level is a distinct page and each URL extends its parent by one segment. No query parameter selects
  a skill. Selecting a skill from any entry point (row, breadcrumb, sibling link) navigates to its page with a history
  entry; refresh and back/forward are safe.
- **FR-NAV-046** A skill page lists the topic's sibling skills as links plus a link to all of the topic's activities
  (`.../<topic>/activities`), so it is never a dead end.
- **FR-NAV-047** The end-of-activity screen (`SessionEndScreen`) is component state in the activity route after completion:
  no new URL, no history entry, refresh returns to the activity. It shows a progress / stars summary
  (`endScreen.starsSummary`) above actions, each with an icon and short label.
- **FR-NAV-048** End-screen actions `EndScreenAction {kind, to, icon, labelKey}` in display order:
  | kind | present when | target | icon |
  |---|---|---|---|
  | `nextActivity` | the skill has a later built activity | next activity of the same skill | ➡️ |
  | `nextSkill` | a later skill in the topic | that skill's page | ⏭️ |
  | `harderLevel` | the topic has skills at the next grade | the topic at the next grade | ⬆️ |
  | `anotherTopic` | a later topic at this grade (syllabus order; no recommendation engine) | that topic page | 🧭 |
  | `playAgain` | always | the activity's own URL | 🔁 |
  | `backToList` | always | the skill's activities list (parent) | 📋 |
  Primary action: first present of `nextActivity`, `nextSkill`, `anotherTopic`, else `playAgain`. "Play again" resets
  state in place; "Next activity" starts that activity immediately in place; "Back to list" restores the captured return
  path / tab / grade with a replace navigation; others navigate. Outside a Mathematics activity URL only `playAgain` and
  `backToList` are offered (return path = where the session started). A position without topic or skill yields only
  `backToList`.
- **FR-NAV-049** Starting an activity is an in-app navigation (history entry), with no forced hard load and no server
  redirect. Ads are simply not rendered on the activity route; an already-injected ad script is not removed. The session
  runs immediately (no landing view to tap through).
- **FR-NAV-050** New controls: touch target >= 44 px, >= 8 px gaps, understandable from icons; all text ships in en and fr;
  French labels (up to ~50% longer) wrap or truncate with a full-name `title` tooltip, never overflow; transitions off under
  `prefers-reduced-motion`.

## 9. Interfaces

- `navContext(position, curriculum = liveCurriculum): NavContext`; `endScreenActions(position, curriculum):
  EndScreenAction[]`; `primaryAction(actions)`; `positionFromPath(path, isTopic)`. `NavCurriculum` is injectable
  (`topicIdsForTier(tier)`, `skillsForTier(tier)` -> `{slug, topic, activitySlugs[]}`) so tests need no loaded module.
- `AppNav()` (no props); `ContextBar({position, pageKey, topicId, subjectLabel, gradeLabel, topicTitle, description,
  progress})`; `SubjectPracticePage()` (route component); `NotFoundPage()` (heading, message, Home link).
- Topic data (`topics.ts`): `MathTopic {id, code, group, label{en,fr}, description{en,fr}}`; `mathTopics()`,
  `isMathTopicId`, `mathTopicLabel`, `mathTopicDescription`, `mathTopicIdForSkill`, `mathTopicIdsForTier`. Empty until the
  Mathematics module loads (or until prerender injects the dataset).
- Syllabus dataset slice read: `topics: {code, group, name{en,fr}, description{en,fr}}[]`, `skills: {id, level, topic,
  referenceRows[]}[]`. Tier helpers: `tierUrlSegment(tier)` = lower-case, `tierFromUrlSegment(seg)` = upper-case.
- `useCurrentPage` (inside `AppNav`) returns `{home, crumbs[{label,path}], skin, up}`.

## 9a. Canonical routes and static output (`seo/routes.ts`, prerender)

- Per language, the canonical (sitemap / hreflang / prerender) set is: Home, Parent, legal pages, docs index and each doc,
  blog index and posts, the bare `/<subject>` page for every subject (tracked wins over a same-id reference domain, so one
  route per id), and per subject and per grade that has syllabus content: the Syllabus page and the Activity page. For
  Mathematics (once topics are known) that is the grade overview plus a Syllabus and an Activity page per topic present at
  that grade; other subjects get `/<s>/<g>` and `/<s>/<g>/activity`.
- Item pages: Mathematics gets one page per detailed-syllabus skill at `/<g>/<topic>/<skill>` (a topic-less skill gets none;
  merged groups get one page under the group slug) and one activity page per (grade, topic, skill) an exercise backs, at
  `<skill>/activities/<slug>`, deduped by exercise key. Other subjects get `/<g>/syllabus/<slug>.html` per framework bullet
  (slug unique within subject and grade). Skill `/activities` lists and sessions are not listed.
- Bare-path redirect pages (language prefix) are generated for non-item routes only; `.html` paths are written at that exact
  filename, other paths at `<path>/index.html`. No `subjects`-shaped redirect pages exist. A blog post has exactly one
  route, under its own language.
- Old-grade and id-prefixed Mathematics URLs are client-side redirects only (no static redirect pages).

## 9b. Data shapes behind the subject page

- `resolveSubjectPage(id)` -> `tracked` (Mathematics, checked first), `reference` (any other skills-framework domain) or
  `not-found`. `subjectLabelFor(id, lang)` = tracked label, else domain label, else the id; used by Home and the breadcrumb.
- `SyllabusRow {id, label, title?, topic?, statusLabel "Passed"|"Not yet"|"Reference", statusIcon, activities[{key, icon,
  label, onSelect}], allowRandom}`: `statusIcon` is null exactly for `Reference` rows (reference rows never get a fabricated
  Passed / Not yet); `activities` come from the same exercise lookup for both kinds (never hard-coded empty), empty means
  "Coming soon"; `allowRandom` when more than one activity matches. Reference row ids are `<domainKey>.<tier>.<index>`, text
  is the verbatim framework text, and the row count at a (subject, grade) equals the framework list length (nothing
  filtered or deduplicated).
- Mathematics rows merge the full framework/detailed syllabus list with tracked status wherever a skill is tracked, so every
  grade (including those with no tracked skill) is reachable and counts match other subjects.
- Language preference: one global key `learncoreskills.preferences` (`{language: "en"|"fr"}`), default `en`, independent of
  children; read by the bare-URL redirect. The menu-open state is local component state, not persisted.
- Child grade badge: birth year if set, else resolved school grade (`P` shown as `K`, `1..5` as `G1..G5`), else "no grade set".

## 10. en / fr rules

- Language is always the first URL segment; both languages exist for every page; labels (crumbs, topic names, descriptions,
  nav, end-screen, level notes) come from the strings tables in both languages. Slugs (grade, topic, skill, activity) are
  language-invariant. Unknown language segment -> `/en/...`. Bare URLs honour the stored preference.
- The flag shown, the Switch Language card and all labels follow the URL language. French labels must not overflow
  (FR-NAV-050).

## 11. Edge cases

- The shell is interactive before any subject fetch completes; a subject page shows loading, then content or an
  "unavailable" state. Non-Mathematics subjects do not depend on the Mathematics module. Crumb labels fall back to raw slugs
  until it loads; module-dependent state (`useSubjectLoadState("math")`) triggers re-render so a deep link is not stuck on
  an empty "coming soon" placeholder.
- Finishing the only activity of a skill, the last skill of a topic or the last topic of a level: `nextActivity`,
  `nextSkill`, `anotherTopic` are absent as defined in FR-NAV-048.
- Unknown grade, topic or skill in a shared deep link: see 4.3 (grade -> default grade, topic -> grade page, skill ->
  shown as the topic list with no highlighted row).
- `p` and old-id URLs redirect (4.2). A cold deep link on GitHub Pages costs one 301 (slashless -> `index.html` directory)
  plus the load; in-app navigation costs none. Canonical and sitemap URLs deliberately stay slashless.
- Navigation works with storage or ads blocked.
- Leaving a session early loses no already-recorded answer (each is persisted immediately) and the session is not forced to completion.
- Switching the active child never touches another child's data; no payment or upgrade UI appears in the profile or navigation flow.
- The end screen's stars line is a polite status region ("earned of total" from the session summary); the primary action is styled as primary, the rest ghost buttons.
- The module-build footer line appears only where a subject module has loaded.
- Docs, blog and parent pages use the professional skin and the same bar, and are reachable with no child profile.
- At least one child profile is required before practice; switching child changes the data every session reads; no network
  is needed for the practice flow.

## 12. Key decisions

- URL carries state (grade, topic, skill, tab) so reload, share and back/forward work; one component renders all subject
  routes and resyncs on param changes, with a list of self-initiated navigations to avoid overwriting its own state.
- Flat URLs: dropping `subjects/` shortens links; the old shape deliberately 404s (no redirect to maintain) and subject ids
  are reserved-checked at build time.
- Mathematics nests grade -> topic -> skill -> activities -> activity, with no `syllabus` word, so each prefix is a page and
  breadcrumb = URL.
- Skill slug is title-only (level and topic already in the path); the old id-prefixed slugs and pre-057 shapes redirect via
  generated tables.
- Up, breadcrumb parent and end-screen "Back to list" all come from `navContext` so they cannot disagree.
- Skills are separate pages (not local state in the topic page) to fix refresh/back inconsistencies without renaming paths.
- Level switcher disables rather than hides unavailable moves, and never changes topic implicitly.
- Hash-targeted cards (`#switch-kid`, `#switch-language`) replace menu popovers; URL language is authoritative over the
  stored preference.
- Syllabus is the default tab (Practice renamed Activity); the grade selector moved above both tabs.
- No forced hard reload before activities (ads simply not rendered there).
- Grade `k` (not `p`) is the Pre-school tier in URLs; `.html` item pages survive only for non-Mathematics subjects.

## 12a. Island map progress and old atlas addresses (surviving behaviour of 080 and 088)

The first "Explorer Atlas" and its planisphere and galaxy maps, land pages and invented country names are gone (the
child's screens are now the seas: see `specs/feature/095-one-sea-redesign` and `096-seas-collection-and-plugins`).
What survives:

- `/:lang/atlas[/:world[/:grade]]` replace-redirects to the same path under `/:lang/mathematics`.
- One pure model (`report/atlasModel.ts`, `deriveAtlas`) feeds both the child's map and the Parent Area table: island
  (a syllabus topic) -> grade K..G6 -> stops (activities, titled with the game's own name). It is built from the same
  syllabus rows as the progress report, so numbers never differ between views. An activity serving several skills of a
  grade is one stop (best percentage kept).
- Stars per stop 0..3 (0 = no finished round), rule in `mastery-engine`; stars only go up and come from the saved
  record, with history saved before the record converted once (a round = 10 answers).
- Parent Area (`components/parent/SeaReport.tsx`): per sea, a table of topic, island name, activities explored and
  mastered (3 stars), average score and stars, each grade expandable to its activities; settings (timer off by
  default) and links to every syllabus. en and fr.
- No locking by timers or penalties; reduced motion respected; stops are real, keyboard-reachable links.

## 13. Code map (`app/apps/web/src`)

- `App.tsx` — route tree, `HomePage`, `LanguageRoutes`, `AppShell`, `BareRedirect`.
- `components/nav/{AppNav,ContextBar,LanguageFlagControl}.tsx` — bar, breadcrumb, up control, context bar, flags.
- `components/{SubjectsList,SubjectPracticePage,SyllabusView,ListToolbar,ProgressStats,SwitchKidCard,SwitchLanguageCard,NotFoundPage,TopicIllustration,SessionEndScreen}.tsx`.
- `domain/curriculum/{subjectPaths,navContext,topics,subjectSyllabus,progress,skillGroups,legacyRedirects,syllabusSkills}.ts`.
- `seo/routes.ts`, `hooks/useRouteMetadata.ts` — canonical routes, announcements; `scripts/prerenderEntry.ts` — reserved-id check;
  `scripts/generate-legacy-redirects.mjs` — legacy tables.

## SOURCES

- specs/009-v1-app-shell (profile-first gating, practice flow)
- specs/022-home-subjects-navigation (Home vs subject page split)
- specs/023-persistent-nav-menu (bar, menu, breadcrumb, hash cards)
- specs/024-syllabus-competency-score (syllabus view, grade browsing; scoring in `mastery-and-scoring.md`)
- specs/025-subject-syllabus-pages (all-domain subject pages, tabs)
- specs/041-syllabus-grade-url-structure (grade-scoped URLs; non-Mathematics `.html` shape)
- specs/047-flatten-subject-urls (no `subjects` segment, not-found, reserved ids)
- specs/053-topic-pages-and-urls (topic nesting)
- specs/060-fluid-navigation (up, context bar, end screen)
- specs/080-explorer-atlas, specs/088-world-maps (surviving behaviour, section 12a)
- Related and not merged here: 057 detailed syllabus migration (skill slugs, legacy tables).
