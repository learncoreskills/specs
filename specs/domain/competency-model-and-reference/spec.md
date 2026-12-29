# Competency Model and Skills Reference

**Status**: implemented
**Sources**: `specs/001-competency-model`, `013-competency-reference`, `030-math-skills-reference-migration`, `031-syllabus-activities-coverage`, `052-syllabus-row-titles`, `057-detailed-syllabus-migration` (plus the detailed-syllabus dataset that replaced the bullet lists in later work; it is described here as it exists in code).
**Related domains**: `mastery-and-scoring` (how scores are computed from `scoreInputs`), `activity-formats-and-exercises`, `preschool`, `navigation-and-urls`, `i18n`.

## 1. Purpose and scope

A **competency** is the atomic, addressable unit of skill that progress is tracked against. Everything else (activities, scores, reports, URLs) hangs off a stable competency id. The model is subject- and language-agnostic: adding a subject is adding data, never changing a type.

The product also carries a **skills reference**: a read-only, grade-tiered statement of what a child is expected to be able to do, per subject. Only Mathematics has tracked competencies, activities and a detailed syllabus. The other 19 of the 20 framework domains are reference-only text kept in the app until each gets its own subject module.

In scope: the competency/subject data model and its validator; the Mathematics competency set and its area grouping; the detailed Mathematics syllabus dataset (levels, topics, skills, activity links, titles, enrichment); how the app loads and presents the reference (rows, titles, merged skills, reference-only domains); activity coverage rules for syllabus skills.
Out of scope: score/pass computation (see `mastery-and-scoring`), activity internals, URL routing rules, translation machinery.

## 2. Principles

- Competency ids are permanent; stored progress is keyed on them. Never reused for another meaning.
- Prerequisites are advice only; no code may gate access on them.
- The model package does no I/O and no translation; it is pure and synchronous.
- Subject content is owned by the subject module (`subjects/mathematics`) and read by the app at runtime; the app hardcodes only non-math reference text.
- Reference material is general and child-independent; it never implies tracked progress for a non-math domain.

## 3. User scenarios and acceptance criteria

**S1. Stable tracking target.** The mastery engine records a signal against a competency id plus grade (1..`gradeCount`).
- Given `math.addition.mental` with `gradeCount` 5, a signal for grade 3 is stored against exactly that pair.
- A competency with prerequisites can still be attempted directly; recommendation code may read `prerequisiteIds` as a hint only.

**S2. Subject- and language-agnostic authoring.** An author adds a competency for a hypothetical second subject.
- No schema/type change is needed (`subjectId` is a free string; `Subject` is data).
- Names/descriptions are translation keys; the displayed text changes with the UI language.

**S3. Authoring-time validation.** Content is validated at module load.
- Circular prerequisites, dangling references, duplicate ids, bad grade counts/target grades, bad score-input weights and unknown score-input targets are each reported as a typed error; the Mathematics module throws at load if any exist.
- A competency with zero prerequisites needs no placeholder; one with `gradeCount` 1 is valid.

**S4. Browse the Mathematics syllabus by grade.** A parent opens a grade's syllabus and sees one row per skill, grouped by topic.
- Each row shows a short title as heading and the longer description beneath it.
- A skill with at least one built activity shows status "Passed"/"Not yet" and a score; a skill without shows "Reference" (no status, counts only in the denominator).
- A tier or topic with no skills is not rendered.

**S5. Browse a non-math subject.** The subject page shows its grade tiers as sentence-only "Reference" rows with "Coming soon" activities.
- Tiers with no bullets for that domain are omitted (no empty section).
- Nothing on the page records progress; it works with no active child profile.

**S6. Every skill is practisable.** From any Mathematics syllabus row the child reaches at least one scored activity; some rows offer several, each keeping its own score contributing to the skill (see `mastery-and-scoring`).

**S7. Maintainer edits wording.** Changing a Mathematics skill description/title only requires rebuilding the mathematics subject; the app is untouched. An older published subject lacking newer fields degrades to "no entries" or sentence-only rows, never a crash.

## 4. Entities and data shapes

### 4.1 `Subject` (package `@learncoreskills/competency-model`)
| Field | Type | Constraint |
|---|---|---|
| `id` | string | non-empty, unique, permanent (e.g. `mathematics`) |
| `nameKey` | string | translation key (`subject.mathematics.name`) |

Note the framework subject id is `mathematics`; the subject *module* id (loader/registry) is `math`.

### 4.2 `Competency`
| Field | Type | Constraint |
|---|---|---|
| `id` | string | unique, permanent dotted slug `math.<areaKey>.<name>` |
| `nameKey`, `descriptionKey` | string | translation keys, never literals (`competency.<id>.name` / `.description`) |
| `subjectId` | string | must reference a `Subject.id` |
| `targetGrade` | `"P" \| "K" \| 1..6` | `"P"` = legacy pre-school baseline tier, `"K"` = kindergarten, `6` = non-gating bridge tier |
| `gradeCount` | integer | >= 1; number of internal difficulty levels, owned per competency. Baseline "P" competencies use 1. Authoring rule for Mathematics G1-G5 competencies: >= 2 so there is more than one difficulty level |
| `prerequisiteIds` | string[] | zero or more existing competency ids; directed graph, parallel paths allowed, acyclic; soft signal only |
| `frameworkSkillId?` | string | `` `${domainKey}.${tier}.${index}` `` (e.g. `mathematics.G1.12`) linking to a skills-reference bullet; best-effort, not a guaranteed 1:1 mapping; some competencies omit it |
| `scoreInputs?` | `CompetencyScoreInput[]` | omitted/empty means "not evaluable" (never invented, never an error) |

`CompetencyScoreInput = { kind: "activity" \| "competency"; id: string; weight?: number }`. For `activity`, `id` is an `ExerciseDefinition.key`; for `competency`, another `Competency.id`. `weight` is relative and > 0; omitted means equal share. By convention a tracked competency lists its own id as an activity input (`{kind:"activity", id:<own id>}`); mental subtraction/addition/division additionally list their soft prerequisite competencies as inputs.

### 4.3 Validation (`validateCompetencyModel(subjects, competencies, knownActivityKeys = [])`)
Pure; returns `{ valid, errors[] }`. Error kinds:
`duplicate-subject-id`, `duplicate-competency-id`, `unknown-subject-reference`, `unknown-prerequisite-reference`, `invalid-grade-count` (non-integer or < 1), `invalid-target-grade` (not "P"/"K"/integer 1..6), `prerequisite-cycle` (carries the ids on cycles), `invalid-score-input-weight` (present and not > 0), `unknown-score-input-competency`, `unknown-score-input-activity` (id not in `knownActivityKeys`).
Also exported: `detectPrerequisiteCycles(competencies): string[]` (DFS; returns ids participating in cycles, empty if acyclic; ignores unknown prerequisite ids) and `findCompetency(competencies, id): Competency | undefined` (never throws). The Mathematics module validates with `knownActivityKeys = allCompetencies.map(c => c.id)` and throws `curriculum.ts: invalid competency model: <errors>` on failure.

### 4.4 Mathematics content (`subjects/mathematics`)
- `allCompetencies` is assembled from: the four original `math.{addition,subtraction,multiplication,division}.mental` (targetGrade 1, gradeCount 5, with soft prerequisites: subtraction on addition + baseline-concrete, addition on baseline-concrete, division on multiplication, multiplication none); ten pre-school baseline `math.*.baseline-*` (targetGrade "P", gradeCount 1, no prerequisites); eight `math.number-sense.*` and four `math.place-value.*` competencies (G1-G5, gradeCount 4 for counting-range, 5 otherwise); then the per-tier packages `syllabus-content-g1..g5` (about 49, 70, 67, 74, 72 competencies), the G6 place-value set (`g6PlaceValue.ts`) and the laddered pre-school set `syllabus-content-p`. Whole set passes validation at module load.
- `mathematicsAreas` (18, each `{areaKey, nameKey: "curriculum.area.<areaKey>", label}`): number-sense, place-value, comparing-ordering, addition, subtraction, multiplication, division, mental-mathematics, fractions, decimals, percentages, measurement, money, time, geometry, data-graphs, mathematical-reasoning, problem-solving. `getMathematicsAreaForCompetency(c)` returns the second dotted segment of the id when the first segment is `math` and it is a known area key, else `undefined`.
- Activity templates (shared factories used by syllabus-content packages): `template-multiple-choice`, `-true-false`, `-fill-in-the-blank`, `-numeric-answer`, `-matching`, `-ordering`, plus `topic-kit`. Each factory returns `{plugin, createSession, createMasterySignal}`, is deterministic for a given (grade, seed) using a local seeded RNG (mulberry32), never `Math.random()`/wall-clock, and rejects grades outside the competency's range.
- Each syllabus-content package exports `<tier>Competencies`, `<tier>Plugins`, `<tier>Exercises`; the subject's `curriculum.ts`, `pluginRegistry.ts`, `exerciseDefinitions.ts` spread them in. Plugin ids are globally unique; every `Plugin.competencyIds` entry resolves to a real competency; registry creation validates this at load.

### 4.5 Detailed syllabus dataset (`syllabus`, exposed as optional `syllabus` on the module)
```
Syllabus { version: 1; levels: SyllabusLevel[]; topics: SyllabusTopic[]; skills: SyllabusSkill[] }
SyllabusLevel { id: LevelId; ageBand: string; gating: boolean; intro: Localized }
SyllabusTopic { code: TopicCode; group: "Numbers"|"Other"; name: Localized; description: Localized }
SyllabusSkill { id; level: LevelId; topic: TopicCode; order: number; title: Localized; description: Localized;
  referenceRows: string[]; label?: "introduce-only"|"bridge"|"explore"; prerequisites: string[];
  activities: SyllabusActivityLink[]; enrichment?: Partial<Record<Lang, SkillEnrichment>> }
SyllabusActivityLink { slug; role: "primary"|"reuse"; status: "built"|"planned"; exerciseKey?; decision?: "KEEP"|"TWEAK"|"REDESIGN"; regrade?; idea?: Localized }
Localized = { en: string; fr: string }
```
- `LevelId`: `K, G1, G2, G3, G4, G5, G6` (7 levels). Age bands 4-6, 6-7, 7-8, 8-9, 9-10, 10-11, 11-12. `gating` is true for K-G5; **G6 is `gating: false`** (optional bridge to middle school, never blocks progress). Each level has a one-sentence localized `intro`.
- `TopicCode` (16 topics, grade-independent, dataset order): NS Number sense, PV Place value, OP Operations, FL Mental fluency, NT Number theory, FR Fractions, RP Decimals/percent/ratio (group "Numbers"); ALG Patterns and algebra, MEA Measurement, TIM Time, MON Money, GEO Shapes and angles, POS Position and movement, DAT Data, PRB Chance, PSR Problem solving (group "Other"). Topic names/descriptions are localized in `meta.json`.
- Current content: 801 skills (K 81, G1 107, G2 120, G3 138, G4 123, G5 132, G6 100). Skill ids look like `K-NS-1`, `G3-OP-1` (`<level>-<topic>-<n>`).
- Skill `label` marks non-gating skills: `introduce-only` (34), `explore` (11), `bridge`; the label is a small marker and never part of any gate.
- `prerequisites` are skill ids at the same or an earlier level (soft signals).
- Activity links: every skill currently has 2-4 links, all `built`; each links a slug (`ACTIVITY_IDS[slug]` resolves it to an exercise key). `planned` links carry bilingual `idea` text and no exercise key and render greyed and inert. Exactly one `primary` link per built slug across the dataset (the activity's home skill); other skills reusing it use `reuse` (UI shows "also in <primary skill title>"). `decision` TWEAK/REDESIGN is shown as a tag; KEEP is not.
- Retired activity slugs are mapped to replacements by `SLUG_ALIASES` / `resolveSlugAlias` / `exerciseKeyForSlug` (chains followed, cycles guarded) so stored progress carries over (e.g. `syllabus-g3-rounds-to-nearest-10-and-100` -> `syllabus-g3-rounds-to-nearest-10`). `preschool-count-in-order` resolves by hand to `preschool-count-in-order-10`; its sibling `-5` stays an exercise of the same competency.
- Accessors: `skillById`, `skillsForLevel` (dataset order: topic then `order`), `skillsForTopic`, `topicsForLevel` (topics with >= 1 skill at the level, omit empty), `levelById`, `topicByCode`.
- **Enrichment** (per skill, per language, in `enrichment/<lang>/<level>.json`, keyed by skill id): `{ meaning: string; examples: string[] (>= 2); commonMistakes: string[] }`, rendered as markdown with headings "What this skill means / Things to try / Common mistakes" (fr: "Ce que signifie cette compétence / À essayer / Erreurs fréquentes"). It exists to give skill pages original parent-facing content; readable-word counting is shared with the app and blog and must stay identical in all three.

### 4.6 Compatibility adapters on the module
`skillsReference {en, fr}`: per tier K, G1-G6, the skill `description` strings in dataset order. `skillReferenceIds[tier][i]`: the skill id of bullet i (index-aligned). `skillsTitles {en, fr}`: per tier, skill `title`s index-aligned with `skillsReference`. All three are computed from `syllabus`, absent tiers are omitted (no empty arrays), and en/fr arrays always have equal length and order per tier (French lookup is by index). New code should read `syllabus` directly. The module entry returns `{ subjectId: "math", competencies, plugins, exercises, mathematicsAreas, getMathematicsAreaForCompetency, skillsReference, skillReferenceIds, skillsTitles, syllabus, register }`; `register()` is idempotent.

### 4.7 Non-math reference data (app)
- `skillsFrameworkDomains` (20, order fixed): language-literacy, mathematics, science, geography, history, civics-ethics, money-financial-literacy, digital-literacy, physical-skills-sport, health-safety-first-aid, music, visual-arts, dance-drama-performance, practical-life, outdoors-nature, social-emotional, learning-how-to-learn, second-language, games-logic-strategy, general-knowledge. Each `{domainKey, nameKey: "skillsFramework.domain.<key>", label}` (label is a short English form).
- `skillsFrameworkSkillsByDomain: Record<domainKey, Partial<Record<Tier, string[]>>>` with `Tier = K|G1..G6` (labels Kindergarten, Grade 1..6), and the French twin `skillsFrameworkSkillsByDomainFr`, hand-translated 1:1 (same tiers, same array lengths and order). A tier key is omitted entirely when a domain has nothing there. The key sets of both records must equal the domain list. Text is verbatim framework wording with emphasis markers stripped.
- The `"mathematics"` key is the exception: it always exists but is a live mirror of the loaded module's `skillsReference.en` (emptied before load or when the module is unavailable), kept in sync by a loader subscription with in-place mutation (same pattern as `allCompetencies` / `mathematicsAreas`). Consumers keep reading the same exports. Proxy-based views are rejected because they break `Array`/`Object.keys` use.

## 5. Functional requirements

### Competency model
- **FR-COMP-001** Every competency has a unique, permanent, human-readable id; never reused.
- **FR-COMP-002** Name and description are translation keys; the model package never translates.
- **FR-COMP-003** A competency belongs to exactly one subject via `subjectId` (plain string, not a union). `Subject` is data.
- **FR-COMP-004** `targetGrade` is `"P"`, `"K"` or 1..6; `gradeCount` is an integer >= 1 owned per competency.
- **FR-COMP-005** `prerequisiteIds` is an acyclic directed graph with zero or more entries; consumers must treat it as a recommendation only and never block practice because of it.
- **FR-COMP-006** `frameworkSkillId` optionally links to a reference bullet as `<domainKey>.<tier>.<index>`; links may be best-effort.
- **FR-COMP-007** `scoreInputs` optionally lists activities/competencies with positive weights; omitted or empty is "not evaluable".
- **FR-COMP-008** `validateCompetencyModel` returns the typed errors in 4.3; cycle detection runs at authoring/module-load time, not at runtime. `detectPrerequisiteCycles` and `findCompetency` are exported.
- **FR-COMP-009** The package performs no I/O, is synchronous and side-effect-free, and has no translation resolution or mastery logic.

### Mathematics content and coverage
- **FR-COMP-010** The Mathematics module exports `allCompetencies` and `mathematicsAreas` per 4.4 and validates the set at load, throwing on any error.
- **FR-COMP-011** Every syllabus skill has at least one built, scored, practisable activity reachable from its row (current data: 2-4 built links per skill). New coverage never changes an existing activity's id, plugin id or scoring contract.
- **FR-COMP-012** A skill may have several activities (different practice patterns); each keeps its own score and contributes to the skill by weight. An exercise's weight is `weight` if finite and > 0, else 1.
- **FR-COMP-013** Each activity carries English and French question/answer text and is deterministic for (grade, seed). Grade 1-5 competencies expose >= 2 difficulty levels; baseline ("P"/K) competencies may expose 1.
- **FR-COMP-014** Every Mathematics skill that is backed by a competency has a competency id `math.<areaKey>.<slug>` with `targetGrade` matching the skill's tier and, by default, `prerequisiteIds: []` and `scoreInputs: [{kind:"activity", id:<own id>}]`.

### Syllabus dataset
- **FR-COMP-015** The module exposes `syllabus` per 4.5 with exactly 801 skills, 16 topics and 7 levels; a build-time check fails on any violation of the rules in section 6.
- **FR-COMP-016** Every skill has a non-empty title and description in en and fr; titles are <= 60 characters in both languages.
- **FR-COMP-017** A skill's `referenceRows` must resolve to live (non-struck-through) rows of the maths competency reference document, except the free markers `NEW` and `USEFUL`.
- **FR-COMP-018** Prerequisite skill ids must exist and be at the same or an earlier level.
- **FR-COMP-019** Slug aliases keep progress from retired activity slugs.
- **FR-COMP-020** Enrichment is optional per skill and language; when present it has meaning, >= 2 examples, and mistakes, and is original text written per language (no machine mirroring).

### Reference presentation (app)
- **FR-COMP-021** The reference is read-only: no control records progress; it is reachable with no active child.
- **FR-COMP-022** The 20 domains are the subject list. A domain with a tracked subject module (Mathematics) takes precedence over its reference-only entry (`resolveSubjectPage`: `tracked` / `reference` / `not-found`).
- **FR-COMP-023** For Mathematics with the detailed syllabus loaded (`hasDetailedSyllabus()`), the grade view builds one row per skill of the tier in dataset order: `id` = URL slug of the English title alone (slugified; truncated at a hyphen boundary to <= 48 chars; falls back to the lower-cased skill id if empty), `skillId`, `topic` code, `title` and `label` (= description) in the current language, optional `skillLabel`, `activities` (built, with `alsoIn` for reused ones, `decision` for TWEAK/REDESIGN), `plannedActivities` (idea text, falling back to English), `allowRandom = activities.length > 1`.
- **FR-COMP-024** Row status: no built activities -> "Reference" (icon none, no score); otherwise "Passed" (check) when the weighted skill score passes, else "Not yet" (circle). Score shows summed correct/total over activities plus the skill percentage. Grade total counts every row; passed counts only "Passed" rows.
- **FR-COMP-025** Legacy fallback (module without `syllabus`): rows are built from `skillsReference` bullets; a bullet whose index matches a competency's `frameworkSkillId` (`mathematics.<tier>.<index>`) becomes a tracked row (id = competency id), otherwise a "Reference" row with a slug id from the English text (dedupe by appended counter, accents stripped, non-alphanumeric runs -> single hyphen). `title` comes from `skillsTitles` by the bullet's index; a module without titles renders the bullet alone. French text comes from the French array at the same index, falling back to English.
- **FR-COMP-026** Non-math domains render sentence-only "Reference" rows (id = slug of the English text, label translated by index), `activities` computed by the same row lookup (empty today), always "Coming soon". They gain no scoring or exercises until they have a subject module.
- **FR-COMP-027** Tracked-row URL slug (`urlSlugForRow`) is the last dotted segment of the competency id; reference-row ids are already slugs. The `preschool-` prefix is dropped from URL slugs (rows and activities) but never from ids or stored progress; `activityKeyFromUrlSlug` accepts the short slug and the old full key.
- **FR-COMP-028** Grade tier <-> internal grade mapping: `P -> K`, `1..6 -> G1..G6` (`GRADE_TIER`) and the inverse; URL segments are the lowercase tier.
- **FR-COMP-029** Topics: `mathTopics()` (id = lower-cased code) derive from the loaded syllabus; `mathTopicIdsForTier` lists topics that have skills at that tier, in topic order, omitting empty ones. Before load (or when the module lacks `syllabus`) everything is empty and nothing crashes. A prerender hook can supply the dataset at build time.
- **FR-COMP-030** Merged pre-school skills (legacy-bullet path): 9 `MATH_SKILL_GROUPS` (tier K) present several reference rows as one skill. A group merges members at the first member's position: row id/URL = group slug; "Passed" only if all tracked members passed (Reference if none tracked); score = summed counts and mean of percentages; activities de-duplicated by key; `allowRandom` when > 1 activity. Presentation only: ids, competencies and scores are unchanged. Groups: count-in-order, count-a-set, count-from-any-number, next-and-before, give-and-take, see-at-a-glance, read-numerals, compare-groups, compare-and-order-numerals (see `preschool`).
- **FR-COMP-031** If the mathematics module fails to load or predates a field, the app behaves as for an unavailable subject (empty data, no new error state).

## 6. Rules, limits and thresholds

- Title length <= 60 characters, en and fr. Skill slug suffix <= 48 characters.
- Skill has 2-4 activity links; built links carry no `idea`; planned links must carry an idea in en and fr; a slug cannot be both built and planned; each built slug is `primary` exactly once; a built slug must resolve in `ACTIVITY_IDS` and to a registry exercise key.
- Levels: 7, topics: 16, skills: 801 (the checker pins these counts).
- G6 is not a gate: `gating: false`, introduce-only/explore labels are markers only.
- Prerequisites (competency and skill) never gate.
- Contract tests: en/fr arrays per tier equal length; no present-but-empty tier arrays; non-empty en and fr for every level intro, topic and skill; all built links resolve to exercises.

## 7. UI behaviour

- Mathematics grade page: topic groups (empty topics omitted), rows as in FR-COMP-023/024; planned activities greyed and inert; "also in" note for reused activities; TWEAK/REDESIGN tags; introduce-only/bridge/explore shown as small markers.
- Reference-only subject page: tier sections in grade order with sentence rows and "Coming soon"; no empty tiers.
- Long text wraps (no truncation or horizontal scroll); phone through desktop widths supported; calm parent-facing styling.
- The expandable "what your child will learn" block in the parent area no longer exists; per-subject, per-grade lists live on each subject's own pages and the parent area links out.

## 8. English and French content rules

- Every user-visible Mathematics string (titles, descriptions, topic/level text, ideas, enrichment) has a hand-written French counterpart; French is not machine-mirrored from English.
- Non-math domain French is positional: `translateFrameworkBullet(english, domainKey, tier, lang)` finds the English index and reads the same index in the French array; returns English if `lang != "fr"` or no match.
- Names resolve through translation keys with English fallback (`subject.mathematics.name`, `skillsFramework.domain.<key>`, `curriculum.area.<key>`, `competency.<id>.name`).
- Slugs are always built from English text so URLs are language-invariant.

## 9. Edge cases

- Two competencies listing each other as prerequisites -> `prerequisite-cycle` error at load.
- `gradeCount` 1 vs 5 coexist; a competency with no prerequisites needs no placeholder.
- Loaded module lacks `syllabus`, `skillsReference`, `skillReferenceIds` or `skillsTitles` -> legacy path or empty/sentence-only rows, never a crash.
- Several `frameworkSkillId` collisions between old baseline competencies and the laddered pre-school ones resolve in favour of the later, laddered entry.
- Competency linked to a bullet by best-effort match: do not treat `frameworkSkillId` as exact.
- Expanding many subjects at once must stay scannable; narrow viewports still work.
- Reference text for non-math domains is a placeholder: it must not gain scoring/exercise data before it has a subject module.

## 10. Key decisions and rationale

- Prerequisites as a graph validated by a pure function (not a tree, not insert-time rejection): content is static and authored; parallel paths are allowed.
- `gradeCount` per competency (not a global max of 5) so 1- and 5-level competencies coexist.
- `Subject` is a referenced entity with a string id, so a second subject needs no type edit.
- Name/description as keys, resolved outside the package, so the package works in non-React contexts (e.g. worksheet generation).
- Reference data lives with its subject (Mathematics in `subjects/mathematics`), mirrored into the app by in-place mutation on loader events, reusing the established `allCompetencies` pattern so existing consumers need no change; the distribution packaging needs no change because it publishes the subject build wholesale.
- Native `<details>`/`<summary>` style progressive disclosure was chosen originally for the parent reference; superseded by dedicated subject pages.
- Template-based bulk activity coverage (small number of reusable patterns, each a factory) made covering hundreds of skills tractable; extra activities per skill are an author judgment call, not a rule.
- Short titles sit above the long sentence so parents can scan a grade; titles are index/id-aligned data in the subject, not UI strings.

## 11. Code map

- `app/packages/core/competency-model/src/{types,validate,index}.ts` - model and validator.
- `app/packages/core/subject-contract` - `SubjectModule` / `SubjectEntry` the module satisfies.
- `app/apps/web/src/domain/curriculum/`: `curriculum.ts` (subject, live `allCompetencies`/`mathematicsAreas`), `skillsFramework.ts` (20 domains), `skillsFrameworkSkills.ts` / `.fr.ts` (non-math text, math mirror), `skillsFrameworkTitles.ts` (legacy titles), `syllabus.ts` (row building), `syllabusSkills.ts` (dataset views), `subjectSyllabus.ts` (page resolution, slugs, tier maps, activity lookup), `subjectPaths.ts` (`skillUrlSlug`), `topics.ts`, `skillGroups.ts` (merged skills), `skillEnrichment.ts`.
- `subjects/mathematics/src/`: `curriculum.ts`, `index.ts`, `exerciseDefinitions.ts`, `pluginRegistry.ts`, `skillsReference.ts`, `skillsTitles.ts`, `g6PlaceValue.ts`, `topicActivities.ts`, `syllabus/{index,enrichment,slugAliases,activityIds,meta.json,syllabus.generated.json,fr/*.json,enrichment/<lang>/*.json}`; `scripts/{checkSyllabus,extractSyllabus,resolveActivityIds,checkEnrichment,list-uncovered-syllabus-items}.ts`; packages `syllabus-content-{p,g1..g5,g6}`, `template-*`, `topic-kit`, baseline-*, number-sense-*, place-value-*, mental-* packages.
- Tests: `subjects/mathematics/tests/{curriculum,syllabus,syllabusDataset,skillsReference,skillsTitles,slugAliases,enrichment}.test.ts`; app tests next to each curriculum file.

## 12. Known gaps

- The old specs listed the P tier as six tiers P/G1-G5; code now uses K and G1-G6 for the dataset and reference, while `"P"` survives only as a legacy `targetGrade`/`Grade` value mapped to `K`.
- Total competency count was not recomputed from a single source; per-package counts are approximate.

## 13. Detailed-syllabus migration (shipped behaviour)

Replaced the old P-G5 bullet lists and per-activity competencies with the detailed syllabus (levels K, G1-G6; 16 topics). The dataset was frozen at 804 skills (419 built-primary activities, planned ideas for the rest); the shipped dataset is now 801 skills (section 4.5 is authoritative for current counts and shape). No activity was implemented by the migration; planned activities stay inert.

**Competency ids.** One competency is generated per skill: `id = math.skill.<skill id lower-cased>` (e.g. `math.skill.g3-op-1`), `targetGrade` K|1..6, `frameworkSkillId` = skill id, `scoreInputs` = the skill's built activities (`kind: activity`, `id` = exercise key), `prerequisiteIds` = the skill's prerequisites (previous skill of the same topic, crossing to the closest earlier level; never a later level; soft). Built activity ids and stored `activityKey`s are unchanged. A skill with no built activity has empty `scoreInputs` and reads "no activities yet": never blocking, never failed. Introduce-only/explore/bridge skills and the non-gating G6 never gate either. Generated by `scripts/generateCompetencies.ts` into `syllabus-content-{k,g1..g6}` (package `p` renamed `k`, `g6` added).

**Alias migration of saved progress.** `aliasMap: Record<oldCompetencyId, skillCompetencyId[]>` is generated, committed and published by the subject (module field `aliasMap`). It covers every competency id of the old P-G5 packages plus the ~56 legacy ones, is total over old ids (a test fails on any unmapped id), is stable once published (new activities add entries, never change existing ones), and ids with no skill home map to the nearest skill of the same topic (reported for owner review). Nothing is rewritten on device: IndexedDB `DATABASE_VERSION` stays 1.
- Scoring/mastery read (`creditSignalsThroughAliasMap`, app `domain/curriculum/aliasMap.ts`, used by `storage/masterySignals.ts`): returns stored signals unchanged plus one derived copy per (old-id signal, mapped skill); pure and deterministic; a copy is skipped if the same answer (competency, grade, question, timestamp, activity) is already present, so nothing is double counted; new-id rows pass through. Legacy rows for aliased ids are hidden in lists so the same answers are not shown twice. Legacy localStorage mastery signals resolve the same way at read time.
- Child-export import (`io/importChild.ts`, `packages/core/child-export` migrations): `schemaVersion` 4 -> 5 rewrites `competencyId` through the map (first mapped skill canonical; `activityKey` untouched); idempotent.
- Old links: a generated redirect table sends old `p` / old row slugs to the mapped skill path or level K.
- Guarantee tested (SC-003): preschool-only, G3 mid-way and mixed profile fixtures: every mastered activity credits >= 1 skill, none invented.

**Regrade.** Built activities show under the level of the skill that owns them, not the grade they were first built for; `regrade` (the original app grade) is kept as metadata only. An activity reused by several skills is one activity (same id and progress, counted once), listed under each skill. Tests assert every `regrade` activity appears under its new level only (except explicit reuse).

**Completeness gate** (`checkSyllabus`, fails the build): every skill has en/fr title (<= 60 chars) and description, 2+ activity links, every built slug is primary exactly once and resolves to a playable exercise, reference rows exist and none is retired, ids unique, prerequisites never point to a later level. Retired reference rows never appear; Money skills are currency arithmetic only.

**UI strings.** "Coming soon" / fr "Bientôt disponible" and "Being redesigned" / fr "En cours de refonte" live in app `contentStrings.ts`; titles, descriptions, planned ideas, level and topic names live in the subject next to English (parity-tested). Long French text wraps on phone widths.

**Decisions.** Structured dataset instead of index-aligned arrays (index alignment made old titles fragile); competency id change absorbed by an alias map rather than an IndexedDB version bump (idempotent, no on-device mutation, activity keys keep history valid); tiers and topics derived from the dataset instead of literals in ~8 app files; URL pattern kept (`/mathematics/<level>/<topic>/<skill>`), level segment gains `k` and `g6`.

**Constitution.** Principle III and Product Constraints were amended in constitution v1.9.0 (MINOR): the baseline tier is "K" not "P", the scale is K plus a G1-G5 ramp, and G6 is a recommended non-gating bridge, never a prerequisite gate. A K competency may expose a single difficulty level.
