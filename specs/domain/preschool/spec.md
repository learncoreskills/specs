# Pre-school / Kindergarten (K) Tier — Domain Spec

**Status**: implemented (81 K skills, 200+ playable activities; scene redesigns of all 90 Pre-K/K rows and Touch Once
shipped, section 5.12). Open work is owned elsewhere: the Touch Once manual check T144 (`specs/feature/077-remaining-tasks`). The rule of >= 2 playable activities for every detailed-syllabus skill,
batch K) is in `domain/mathematics`. This document describes only what is built today.
**Audience**: someone who must rebuild the K tier (content package, scenes, syllabus rows) without reading any other spec.

---

## 1. Purpose and scope

Children of about 4-6 can practise before Grade 1: counting, numerals, comparing, joining and separating small
sets, shapes and solids, position and movement words, measuring comparisons, patterns, sorting, simple
data, time words, days of the week, and (non-gating) halves and local money. Prompts are pictures and
touch/drag/place scenes, with a short spoken-friendly sentence; answers are few and big.

The tier is a first-class tracked tier. Its skills are practicable, scored and reported exactly like G1+ skills, and
a child can work on K and Grade 1 skills in parallel.

In scope: the K competencies, plugins, banks, the syllabus rows (K topics) and the scene contract K activities use.
Out of scope: Grade 1+ content, the generic activity engine internals (the scene contract is summarised in section 6),
mastery and scoring maths (the shared 80% / 20-attempt rule applies), navigation and URL structure.

Naming: the tier is `targetGrade: "P"` in the competency model and in package/ids (`syllabus-content-p`,
`math.<area>.preschool-<slug>`, `preschool-*` plugin ids), and is shown to users as **K**, with URL segment `k`
(legacy `p` URLs redirect to `k`). The reference rows still say `PK.*` (pre-K) and `K.*`.

---

## 2. User scenarios and acceptance criteria

**S1. A child plays one skill with pictures, not text.** 
Given a K activity, when it opens, then the task is a scene (counters, ten-frame, pick-a-group field, strip/track,
shape board, grid, balance/pour) or large picture choice buttons; the sentence is a caption and can be replayed aloud.
Acceptance: with the caption hidden a pre-reader can still tell what to do from the scene; every tap/drag target is
at least 44 px (aim 64 px).

**S2. Levels adapt.** 
Each competency has levels L1 (easy) to L3 (hardest) mapped to internal grade 1..3; the app's per-topic progression
moves the child between them with the shared rule (80% over a 20-attempt fast-pass window / 50-attempt rolling window;
drops below 50%). Acceptance: `createSession(grade, seed)` returns 10 well-formed questions of that level; the same
(grade, seed) always returns the same questions; a grade with no bank entries throws.

**S3. A wrong answer teaches.** 
Given a documented misconception (off by one, first number said, spacing mistaken for quantity, mirrored numeral...),
when the child answers wrongly, then a specific, kind hint (an i18n key chosen from the entry's `feedback`/`hints`/`misses`)
is shown with the correct answer; nothing is lost beyond the mastery signal; the scene replays the truth where it has an
animation (frog hops to the stumble, rows line up, balance tips). Acceptance: every plausible wrong option has either a
specific key or a generic wrong-answer hint.

**S4. A correct answer celebrates, quietly.** 
Confetti plays unless reduced motion is on; a "sticker earned" row (star glyphs plus text) shows for scene questions
in both cases.

**S5. French-speaking children get the same activity.** 
Every prompt, option, label, hint, aria text and caption exists in en and fr; layouts tolerate ~30% longer French.

**S6. Parents see what the child actually did.** 
Scores come from answered questions only; a "passed" state (including default-pass) feeds the spider chart but is never
shown as a score. Each activity keeps its own score (054); a skill with several activities lists all of them.

**S7. A touch-once counting task.** 
Given "Touch Once", the child touches each object once; each touch says its number aloud and shows a tag; the last
number glows; the numeral choices appear only after the required taps are made (answer controls stay hidden until
then); the level-4 "put each away" variant makes touched objects leave the field.

---

## 3. Tier model (FR-PRE-nnn)

- **FR-PRE-001** Tier id `P`, label K, URL `k`, legacy `p` redirects; sits before Grade 1 in the grade selector, reports
  and reference text.
- **FR-PRE-002** *Baseline set (kept)*: 10 flat single-level competencies (`gradeCount: 1`), grouped in six modules
  (`baseline-counting-quantities`, `-concrete-addition-subtraction`, `-direct-comparison`, `-calendar-time-basics`,
  `-shape-recognition`, `-positional-language`) in `subjects/mathematics/packages/baseline-*`. They remain so existing
  competency ids and stored progress stay valid and are used as soft prerequisites (for example
  `math.addition.baseline-concrete`). Where one covers the same ground as a `preschool-*` competency it shares the same
  `frameworkSkillId` and is shadowed behind it in `allCompetencies`.
- **FR-PRE-003** *Laddered set*: 69 competencies built by `syllabus-content-p/src/competencies.ts` through one helper
  `preschool(id, frameworkSkillId)`: `id = math.<area>.preschool-<slug>`, `nameKey = competency.<id>.name`,
  `descriptionKey = competency.<id>.description`, `subjectId "mathematics"`, `targetGrade "P"`, `gradeCount 3`
  (`PRESCHOOL_LEVELS`), `prerequisiteIds []`, one score input `{kind:"activity", id}`. Each has a dedicated
  `frameworkSkillId` `mathematics.P.<n>` (n 0-71; e.g. count-in-order P.0, one-to-one P.1, cardinality P.2,
  give-n P.3, subitizing P.4, numerals P.5, more-fewer-same P.6, before-after P.7, take-away P.8, combine P.9,
  patterns P.10, direct-comparison P.12...). A few competencies reuse the nearest bullet or have none.
- **FR-PRE-004** The 69 competencies by area (suffix after `preschool-`): number-sense (subitizing, numerals,
  numeral-quantity, cardinality, count-on, before-after, numeral-formation, zero, ordinals, count-in-order, one-to-one,
  give-n, count-to-thirty, count-backward, take-n, one-more-less, ten-frame, teen-numbers, pairs);
  comparing-ordering (more-fewer-same, compare-numerals, conservation, compare-groups, number-track);
  addition (combine, decompose-five, act-out-add-take, make-ten, facts-within-five, doubles, number-sentences);
  subtraction (take-away); problem-solving (story-problems, money-play, explain-answer, enough-for-all,
  try-another-way, estimate); geometry (shapes-2d, position-words, solids, sides-corners, movement, name-shapes,
  match-shapes, roll-or-stack, bigger-shape, shapes-around, routes, copy-build); measurement (direct-comparison,
  order-by-size, what-to-measure, measuring-tools, order-objects); mathematical-reasoning (patterns, sorting,
  name-the-rule, missing-item, quantity-words, fair-shares, pattern-translate, sort-and-count, picture-graph);
  time (days-of-week, parts-of-day, yesterday-today-tomorrow, routine-order, how-long).
- **FR-PRE-005** Plugins: about 205 activity plugins registered by appending to `ACTIVITIES` in `src/index.ts`
  (`pPlugins`, `pExercises`). All are built with the multiple-choice template factory, except `preschool-numeral-twins`
  (true/false). Interaction beyond buttons comes from the question's `scene` (section 6); the scene's answer is
  encoded back into an option id/string. Order of `ACTIVITIES` is append-only (exercise keys and saved progress
  depend on it). The exercise key equals the plugin id.
- **FR-PRE-006** Bank rules: one shared helper family in `banks/helpers.ts` / `banks/sceneBank.ts`
  (`mcEntry`, `sceneEntry`, `uniqueVariants`, `variantSets`, `isContiguousRun`...): the correct answer is listed first
  (the template shuffles by id), options are all distinct (a bank that builds a duplicate option throws),
  `options`/`fr`/`feedback` arrays have equal length, numeric distractors never form one contiguous run with the answer
  (it would hint), each level has at least 5 distinct entries (most 12+), no `Math.random` — variety comes from
  `layoutSeed` and fixed authored variants so (level, seed) is stable.
- **FR-PRE-007** Level handling: generation requires an integer grade 1..5 and a bank with entries for it (otherwise
  it throws "no content bank entries for grade"). The app maps the tier literal `"P"` to internal grade 1 in the
  wrapper (`exerciseDefinitions.ts` `pExercises`) before calling the factory; the subject's exercise definitions append
  pre-school last. Eight banks carry a 4th (and for two a 5th) level that the app never requests —
  see section 5.11.
- **FR-PRE-008** Existing competency ids, package names and exercises are never renamed by tier work (a planned
  rename of `syllabus-content-p` to `-k` must keep plugin ids and competency ids, so saved progress maps by alias).
- **FR-PRE-009** Soft/no gating: K competencies have no prerequisites; the detailed-syllabus skill order is advisory.
  K-NS-16, K-FL-2/3, K-OP-8/9/10, K-FR-3, K-NT-2 and K-MON are introduce-only / non-gating (labels `introduce-only`,
  `bridge`, `explore` on the skill) and never block progress.

---

## 4. Syllabus rows: the K skill list (FR-PRE-010 .. 019)

- **FR-PRE-010** The live K syllabus is the **detailed syllabus** (`subjects/mathematics/src/syllabus/syllabus.generated.json`,
  extracted from `docs/syllabus-detailed/K.md`): level K = **81 skills**, 203 built activity links, 0 planned. Topic counts:
  NS 16, FL 4, PV 1, OP 10, FR 4, NT 2, ALG 5, MEA 6, TIM 7, MON 2, GEO 10, POS 6, DAT 4, PSR 4. (Whole dataset:
  801 skills over K, G1-G6; RP and PRB have no K content.)
- **FR-PRE-011** A skill row has: id `K-<TOPIC>-<n>` (URL slug lower-cased id plus title slug), short en/fr title
  (<= 4-5 words), child-readable en/fr description, reference rows, 2-4 activity links each marked `primary`
  (each built slug is primary in exactly one skill) or `reuse`, optional decision (KEEP/TWEAK/REDESIGN) and label.
  The score of a skill combines its activities; its "Passed" state needs the member competencies Passed.
- **FR-PRE-012** There is no revision skill at K. Skill order follows learning order; prerequisite of a skill is the
  previous one in its topic.
- **FR-PRE-013** Validation (`syllabus:extract`, `syllabus:ids`, `syllabus:check` must print OK): 2-4 activities per
  skill; every built slug is in `ACTIVITY_IDS`; en and fr title within `MAX_TITLE`, non-empty en/fr description;
  enrichment (parent text) >= minimum words in en and fr; reference rows exist and are not retired; a new activity is
  visible only once its slug is a check-marked row in `docs/syllabus-detailed/K.md` and the three scripts are run.
  Test `tests/pkCoreCoverage.test.ts` enforces >= 3 built, registered activities for each of the 27 K skills that carry
  a `PK.*` reference row.
- **FR-PRE-014** NS topic pages (syllabus and activities) show a topic-specific bottom text in en and fr (>= 300 words)
  via `loadIntro(kind, lang, topic)` with the generic text as fallback.
- **FR-PRE-015** Legacy fallback: a loaded subject without the detailed dataset falls back to the older bullet view,
  where `MATH_SKILL_GROUPS` (`app/.../domain/curriculum/skillGroups.ts`) merges the 22 pre-school Numbers reference rows
  into 12 presentation skills (Count in order; Count a set; Count from any number; Next, before, one more, one less; Give
  and take a number; See it at a glance; Read numerals; Compare groups; Compare and order numerals; Write numerals; Zero;
  Ordinals). Merging is presentation only: rows, competency ids, activities and progress untouched; a merged skill is
  Passed only when all members are; a test checks no reference row is in two groups. With the dataset loaded (normal
  case) this path is not used.
- **FR-PRE-016** Slugs: activity URLs drop the `preschool-` prefix; internal plugin ids and keys keep it. New (071-era)
  activities use the syllabus slug as plugin id.

### K skills (id, title, what the child masters, activities in order, easiest first)

| Id | Skill | Activities (plugin id) |
|---|---|---|
| K-NS-1 | Count to 30 | preschool-count-in-order (two exercises: `-5`, `-10`), count-the-teens, preschool-count-to-thirty |
| K-NS-2 | One word per object | preschool-one-to-one, preschool-how-many-last-tag, preschool-how-many-all-together |
| K-NS-3 | See it at a glance | preschool-flash-dots, dot-pattern-snap, ten-frame-flash |
| K-NS-4 | Same count, moved around | preschool-still-the-same, preschool-which-row-has-more, same-in-a-circle |
| K-NS-5 | Zero means none | preschool-empty-basket, preschool-is-zero-a-number |
| K-NS-6 | More, fewer, same | preschool-which-has-more, preschool-same-or-not, preschool-compare-groups |
| K-NS-7 | Give exactly n | preschool-give-n, preschool-take-n, grab-a-handful |
| K-NS-8 | Numerals 0-20 | preschool-numeral-twins, preschool-show-the-number, preschool-number-hunt |
| K-NS-9 | One more, one less | preschool-neighbour-houses, preschool-one-more-less, pop-up-one-more |
| K-NS-10 | Count on and back | preschool-count-on-from, preschool-count-backward, rocket-countdown, preschool-hidden-bag |
| K-NS-11 | Order 0-10, find the gap | preschool-number-track, line-up-the-cards, missing-card-hard |
| K-NS-12 | Which number is bigger? | preschool-bigger-number, preschool-bigger-smaller-same, number-showdown |
| K-NS-13 | Parts of a number | preschool-two-hands, preschool-another-way, decompose-to-ten |
| K-NS-14 | 1st to 5th | preschool-who-is-nth, preschool-ordinal-or-count, preschool-colour-the-nth |
| K-NS-15 | Write numerals | preschool-pick-the-right-way, trace-the-numeral, trace-the-teens |
| K-NS-16 | Count by 10s, 2s, 5s (introduce-only, no pass mark) | tens-staircase, skip-count-hops |
| K-FL-1 | Estimate "about how many" | preschool-estimate, jar-guess |
| K-FL-2 | Doubles to 5+5 (introduce-only) | preschool-doubles, mirror-doubles |
| K-FL-3 | Halves of even numbers to 20 (introduce-only) | mirror-halves, two-plates-halves |
| K-FL-4 | Quick facts within 10 | quick-twenty, fact-flash-cards |
| K-PV-1 | See how numbers to 10 are built | preschool-ten-frame, fill-the-frame, which-frame-is-right, hide-the-counters |
| K-OP-1 | Join stories | preschool-act-out-add-take, preschool-how-many-altogether, preschool-all-together |
| K-OP-2 | Separate stories | preschool-how-many-left, snack-nibbles, one-more-one-less |
| K-OP-3 | Choose plus or minus | preschool-which-picture, preschool-story-plus-or-minus |
| K-OP-4 | Solve a story within 10 | preschool-solve-it, draw-the-story |
| K-OP-5 | Write a number sentence | preschool-number-sentences, sentence-builder |
| K-OP-6 | Partner that makes 10 | preschool-make-ten, make-ten-friends, ten-pairs-match |
| K-OP-7 | Facts within 5 | preschool-facts-within-five, five-fact-fishing |
| K-OP-8 | First look at bridging into 11-20 (introduce-only) | bridge-to-twenty, teen-train |
| K-OP-9 | Share fairly between 2 or 3 (introduce-only) | preschool-fair-shares, fair-or-not-plates |
| K-OP-10 | Make equal groups (introduce-only) | equal-groups-bags, groups-of-snap |
| K-FR-1..4 | Equal/unequal parts; halves of shapes; quarters (introduce-only); half of a set | fair-cut-or-not (+ reuse fair-shares); fold-the-half, half-or-not; fold-halves-quarters, pizza-quarters; half-the-set, half-of-my-toys |
| K-NT-1, 2 | Pairs with none left over; even/odd by feel (introduce-only) | preschool-pairs, pair-up-partners; left-over-sock, even-odd-sort |
| K-ALG-1..5 | Continue AB; name the unit and fix a mistake; ABB and ABC; create a pattern; translate a pattern | preschool-what-comes-next, ab-bead-string, clap-stomp-copy, pattern-train; preschool-fill-the-gap, fix-the-pattern; abc-parade, abb-clap-stomp; pattern-maker, pattern-gallery; preschool-pattern-translate, sound-to-colour |
| K-MEA-1..6 | Size words/attribute; compare lengths; weights; capacities; choose a tool; order 3-5 | preschool-what-to-measure, size-word-sort, size-word-match; preschool-longer-or-shorter, line-up-the-ends, build-a-longer; preschool-heavy-or-light, balance-play, heavy-light-bins; preschool-holds-more, pour-and-see; preschool-measuring-tools, tool-match; preschool-order-objects, preschool-goes-in-the-middle, size-train |
| K-TIM-1..7 | First/next/last; before/after/now/later; day/night/morning/evening; yesterday/today/tomorrow; which takes longer; days in order; day before/after | preschool-routine-order, story-strip-order, what-comes-next; before-now-later, before-after-pairs, time-word-sort; preschool-when-does-it-happen, sun-moon-sort, sky-clock-order; preschool-yesterday-today-tomorrow, calendar-corner; preschool-how-long, race-the-timer; preschool-days-in-order, week-song; preschool-day-after, preschool-what-day-was-it |
| K-MON-1, 2 | Money buys things; recognise local coins and pay (non-gating) | preschool-money-play, what-can-i-buy; coin-match-shop, coin-memory |
| K-GEO-1..10 | Name circle/triangle/square; rectangle and hexagon any orientation; match identical shapes; count sides; corners and curves; name solids; flat or solid; roll or stack; build bigger shapes; shapes around us | preschool-name-shapes, shape-bingo, shape-sorter-box; preschool-is-it-a-rectangle, tilted-shapes; preschool-match-shapes, shape-pairs-trail, shape-shadow-match; preschool-count-the-sides, side-tapper; preschool-sides-or-corners, corners-and-curves, corner-pop; preschool-name-the-thing, preschool-solid-match, solid-bingo; preschool-solid-or-flat, shadow-guess; preschool-roll-or-stack, solids-roll-bins, stack-the-tower; preschool-bigger-shape, tangram-two, two-make-one; preschool-shapes-around, preschool-shape-hunt |
| K-POS-1..6 | In/on/under/next to; above/below/beside/between/behind/in front; copy an arrangement; movement words; follow a route; give a route | preschool-where-is-the-ball, teddy-room-tidy, find-the-toy; hide-the-teddy, behind-or-in-front; preschool-copy-build, copy-my-layout; preschool-robot-says, move-like-me, robot-dance-moves; preschool-routes, robot-grid-moves; tell-the-robot, treasure-map-route |
| K-DAT-1..4 | Sort by one attribute; name the rule; count and order the groups (and pair); picture graph | preschool-odd-one-out, preschool-sort-into-bins, sort-the-laundry; preschool-name-the-group, guess-my-rule; preschool-sort-and-count, shoe-shop-pairs, count-the-groups; preschool-picture-graph, real-object-graph |
| K-PSR-1..4 | Math words in play; say how you know; enough for everyone?; keep trying another way | preschool-quantity-words, bigger-smaller-basket, make-it-fair; preschool-explain-answer, show-me-how; preschool-enough-for-all, party-table; bridge-builder, build-it-again, puzzle-try-again |

Children-facing skill descriptions are given in the detailed syllabus (`docs/syllabus-detailed/K.md`), a one-line "what the
child masters" per skill (for example K-NS-9: "says the next number, one more, or one less than any number to 20 without
counting from 1").

---

## 5. Activity catalogue: format, scene and ladder

Notation. "MC" = plain choice buttons (picture or numeral options); otherwise the scene type from section 6 is named and the
child answers inside it. "Text MC" = text/emoji prompt with MC buttons and no scene. L1/L2/L3 are the levels (internal
grade 1/2/3); L4/L5 exist only for the eight activities listed in 5.11. All counts are object counts unless marked "numeral".
Every activity ships en + fr. Wrong options always have distinct values and never form a contiguous run with the answer;
unless stated, each level holds many seeded variants (objects, layouts, themes) and `layoutSeed` fixes the arrangement.
"Wrong:" lists the misconceptions that earn their own hint (one i18n key per wrong option).

### 5.1 Counting and number sense (K-NS)

| Activity | Format and scene | L1 / L2 / L3 (ranges, items) and feedback |
|---|---|---|
| preschool-count-in-order-5 | `count-path` MC: which spoken counting is right (frog hops a lily-pad path) | counts to 3 / 4 / 5. Wrong paths skip, repeat or swap a number |
| preschool-count-in-order-10 | same | counts to 6-7 / 8-9 / 10 |
| count-the-teens | Text MC: chant with one word missing (`10, 11, ___, 13`) | missing 11-13 / 14-16 / 17-19, asked counting up and back; wrong choices are never numbers already in the chant and always include the teen/unit mix-up (12 for 2) |
| preschool-count-to-thirty ("Count Further") | `count-path` in tap mode: stepping stones, the child touches the last stones in order (each says its number), then picks the next number | by ones in the teens 11-20 / by ones across the twenties crossing 29 to 30 / by tens to 100. Wrong: the last number again, one step too far, decade slip or swapped digits (13/31), tens counted as ones (30, 31) |
| preschool-count-backward ("Countdown") | `count-path` tap mode, `direction down`, launch-pad stones: touch the shown stones top to bottom, then pick the next number | from 5-10 / from 11-15 crossing 10 / from 16-20 plus the ending (3 2 1 ... 0). Wrong: going up, same number, skipping one, swapped teen digits, stopping at 1 |
| rocket-countdown | Text MC: countdown with one number missing, down to blast-off | from 3-5 / from 6-10 / from any start 11-20; some gaps are the 0 |
| preschool-count-on-from | Text MC | start 2-9 counting on to 10: L1 two numbers are said, name the next; L2 only the start is said, name the next; L3 pick the row that counts on from the start all the way to 10 (wrong rows skip one, stop early or count back) |
| preschool-hidden-bag | `counters` tap mode with `tap.hidden` (cloth with count badge); touch the objects beside it, each tap says start+1, start+2..., then pick the total | starts 2-3 with one object / starts 3-6 with one or two / starts 5-10 with up to three. Wrong: the start (repeats it), the taps alone (counts from 1), one too far |
| preschool-one-to-one ("Touch Once") | `counters` tap mode (`highlightLast`); numeral choices appear only after all taps | L1 2-4 in a row, two numeral choices / L2 4-7 scattered or in clusters / L3 8-10 in row, scatter and clusters / L4 5-10 scattered or clustered where each touched object leaves the field. Themes rotate (4 at L1, 2 at L2-L3, 1 at L4). Wrong: off by one (skipped or doubled), the first number said |
| preschool-how-many-last-tag ("How Many?") | `counters` tap mode, last number glows; pick the numeral from the last number said | 1-3 (two choices) / 2-5 / 6-10; every count shown in a row, scattered and in two clusters. Wrong: the first number (1), off by one |
| preschool-how-many-all-together | `counters` tap mode; tapped objects dim | 1-3 in a row / 4-5 scattered or in two clusters / 6-10 scattered or in clusters. Wrong: off by one, first number said |
| preschool-flash-dots | `counters` with `flashMs` (1-3 get a long flash, 4-5 longer; the scene hides itself, stays visible under reduced motion, and is revealed on a wrong answer) then pick the numeral | L1 1-3 counters, long flash / L2 1-5 on a ten-frame / L3 1-5 counters, short flash / L4 two mixed symbols, 2-5 in all. Six seeded variants per count at L1-L3 |
| dot-pattern-snap | Text MC with die/dot-grid glyphs, numeral options | L1 die faces 1-3 / L2 die faces and 3x3 dot grids 1-5 / L3 the same numbers in loose non-dice layouts (3-5) |
| ten-frame-flash | `ten-frame` with 6-10 counters (five on the top row) | L1 stays on screen, "How many in all?" 6-8 / L2 flashes 2 s, "five and how many more?" 6-10 (answer 1-5) / L3 flashes 1 s, "How many in all?" 6-10 |
| preschool-still-the-same | `counters` with `transform` (spread/squeeze/add/remove, optional `covered`), buttons Same / Not same | L1 2-5, spread or squeezed, one in three had an object added or removed (same object in both rows) / L2 2-8, a different object in each row, half changed in count / L3 3-10, the change happened under a cover, half changed. Hints: longer is not more, a hidden add/remove, pairing up |
| preschool-which-row-has-more | `pick-group` with both rows' objects mixed in one field and a "Same" button (literal answer `same`); options [top, bottom, same]; after answering the rows line up one to one | L1 counts differ by 2+ (a quarter equal) / L2 mostly equal counts, a different object in each row / L3 differ by only 1 (trap) plus a few equal. Answers stay near a third each |
| same-in-a-circle | Text MC with emoji rows | a set of 11-20 is shown in rows, then moved into a circle, pile or spread; L1 11-14 / L2 15-17 / L3 18-20 plus one friend joining. Traps: neighbours (miscount) and the count of the first row of five |
| preschool-empty-basket | `counters` tap mode `remove` (taken objects go grey and struck), pick how many are left, down to 0; the empty basket is only a picture, never a word | L1 start 3 / L2 start 5 / L3 starts 0-5 including "take away 0". Three seeded themes per pair at L1-L2, two at L3. Wrong: the starting count, 1 for an empty basket, a near miss |
| preschool-is-zero-a-number | `counters` / `number-line` acting, no sentence | L1 "Tap the group with 0": an empty basket (dashed outline, count 0) next to a group of 1-3, both orders / L2 three groups with the empty one hidden among fuller ones, plus "which numeral is for an empty basket?" on an empty tray / L3 a number line 0-5 with "?" at the start (zero comes before 1) |
| preschool-which-has-more | `pick-group`: the two groups are the options themselves (shown once); the prompt is only the question | MORE and FEWER alternate at every level and which group is bigger alternates. L1 counts differ by 3+ / L2 by 1-2 (scattered) / L3 by 1-4 |
| preschool-same-or-not | `counters` with operator `vs`, buttons Same / Not same | exactly half are "same", the bigger group alternates sides. L1 1-5 differing by 3+ / L2 1-8 differing by 1-2 / L3 1-10 differing by 1, a different object in each group |
| preschool-compare-groups ("Greater, Less, Equal") | `build-set`: the child pairs the groups one to one and sees who has the extras | L1 groups to 5 differing by 2+ / L2 to 10 differing by 1-3 / L3 adds equal groups |
| preschool-give-n ("Give Me Some") | `build-set` give: from a pile to the plate | n 1-3 / n 3-4 / n 4-5 with a bigger pile and no running count |
| preschool-take-n ("Take Exactly") | `build-set` take: from a bigger pile into a basket | n 5-8 / 9-14 / 15-20, running count hidden at L3 |
| grab-a-handful | Text MC: a handful of m is shown but n must be grabbed; choices are keep it / put some back / grab more | n 5-10 / 11-15 / 16-20; wrong: the other two actions and the same action off by one |
| preschool-numeral-twins | `true/false`: two big numerals side by side, "Same number?", no sentence; half true | L1 1-5 with twins far apart (gap >= 3) / L2 0-9 mixed (the wrong partner walks the range) / L3 look-alikes (6/9, 2/5, 3/8, 1/7, 0/6). Teaching hint `numeralTwins.hint.<a>-<b>` for the known pairs. No mirrored or rotated glyphs |
| preschool-show-the-number | `pick-group`: the prompt names a numeral and the child taps an object of the matching group | L1 1-5, 3 groups far apart / L2 1-10, 4 groups with an n+-1 neighbour / L3 6-20 (teens), 3-4 groups within +-4. Every group uses its own object |
| preschool-number-hunt | Text MC: "Find three." (the word, not the digit) and four numeral tiles | L1 1-5 with a dot hint / L2 0-9 word only / L3 0-9 with look-alike distractors, then 10-20 with the digits-swapped numeral among the choices (12/21, 13/31). Picking a look-alike names the confusion. Teen distractors: digits swapped, units replaced by a look-alike, other tens, units alone |
| preschool-neighbour-houses | `slot-order` `track`: a street of numbered houses with one dashed empty house; put the number tile on it | L1 the house after, houses 1-5, three tiles / L2 before or after, 1-9, four tiles / L3 a gap in the middle, street 0-10. Hints: shown number is already here; two away: count along; other side: before is back, after is ahead |
| preschool-one-more-less | `build-set`: add exactly one to the tray, or take exactly one out | n to 5 / to 10 (crossing 9 to 10) / 10 to 20 with the running count hidden (10 to 11 and 19 to 20 included) |
| pop-up-one-more | Text MC: a number pops up, tap the card for one more (or one less) | L1 one more, 0-9 / L2 both ways 0-10 ending on 0 and 10 / L3 both ways 0-20 ending on 0, 10 and 20 and crossing ten (9/10, 19/20). Wrong cards: the number itself, the other direction, one two away |
| preschool-number-track | `slot-order` `track`: numeral cards onto a track | L1 track 0-5 or 1-5 with one number missing anywhere (first and last too), three tiles / L2 track 0-10 with one or two missing, four tiles / L3 three, four or five shuffled cards on an empty track, smallest first |
| line-up-the-cards | Text MC: pick the row in order | L1 three cards 0-5 smallest first / L2 four cards 0-10 / L3 five cards 0-10 smallest or biggest first. Wrong rows: the reverse, and the sorted row with two swapped |
| missing-card-hard | Text MC on a number track | L1 gap in the middle of a short window / L2 gap at an end / L3 two gaps over the whole 0-10 track (name both, in order) |
| preschool-bigger-number | `counters` (quantities) and `number-line`: tap the BIGGER or SMALLER numeral and see why; one plain font, no size cue | L1 numerals 1-5 far apart with both quantities shown (4 counter themes) / L2 0-10 including 0 vs 1, numerals only / L3 neighbours (differ by 1-2) up to 10, both marked on a number line |
| preschool-bigger-smaller-same | counters / number-line; buttons Bigger / Smaller / Same | L1 numerals 1-5 (gap >= 2) with both quantities side by side / L2 0-10 (gap 1-3) with both quantities / L3 numerals only, marked on a number line / L4 the full question about the LEFT numeral with Bigger / Smaller / Same (about a third equal) |
| number-showdown | Text MC: two numeral cards are flipped, the bigger wins | L1 pairs 3+ apart / L2 pairs 2 apart / L3 pairs 1 apart (7 v 8, 9 v 10, 0 v 1); numerals 0-10 only |
| preschool-two-hands | `build-set` split between a left and a right hand (drag, or tap a counter then a hand) | L1 total 5, all counters start in the left hand: "put N in the right hand" / L2 totals 6-8, counters start spread over both hands, move some across (either way) / L3 free split of 5-10 (any split is right, including all in one hand). Hints: one off, too few, too many |
| preschool-another-way | `build-set` split: a split already sits in the two hands; make a DIFFERENT split of the same total (0 and all count; the same pair swapped is the same way) | L1 total 5 (three seeded objects and layouts per shown split) / L2 totals 6-7 / L3 totals 8-10. Wrong: the shown split again, the shown pair swapped |
| decompose-to-ten | Text MC | L1 6 and 7, missing part on the right ("7 is 5 and ?") / L2 8-10, missing part on either side / L3 pick the two parts that make the number (wrong pairs add to one more or one less) |
| preschool-who-is-nth | `shape-board` tap on a line of animals, vehicles or fruit drawn as trays with a start flag: "Which one is 3rd?" | every position asked, the last as "last". L1 3 in line / L2 5 in line / L3 5 in line, flag sometimes on the right |
| preschool-ordinal-or-count | `shape-board` hunt plus `counters` tap: the same line asked two ways ("Tap the 3rd." / "Tap the last one." vs "Touch each one. How many in line?") | L1 3 in line / L2 5 / L3 5 running right to left. Wrong taps: the total instead of a place, the far end, one place off, first and last swapped |
| preschool-colour-the-nth | a row of blank squares with one coloured in; say which place it is (1st-5th, "last" at L3); same start flag and direction as the other ordinal activities | L1 3 squares / L2 5 / L3 5 with "last", flag sometimes on the right |
| preschool-pick-the-right-way | Text MC: the numeral is named by its word and the child picks the correctly formed one among easy-to-confuse numerals (no mirror hack) | L1 1-9 flip or look-alike pairs (6/9, 2/5, 3/8, 1/7), two options / L2 0-9 with two look-alikes / L3 10-20, where swapped digit order (12/21) and a changed units digit are the traps |
| trace-the-numeral | Text MC (text-first form of the finger-trace game) | L1 pick the stroke path that writes a numeral, wrong paths belong to far-apart numerals / L2 the same for every numeral 0-9, wrong paths belong to look-alikes / L3 read a stroke path and pick the numeral |
| preschool-trace-the-numeral ("Write the Numeral") | Text MC and `slot-order` (build the numeral from digit cards); four levels | L1 which way the pencil goes first / L2 how many strokes a numeral takes / L3 which digit of 10-20 is written first (the tens) / L4 the child builds each of 10-20 (including 11) by placing digit cards, tens first. The disputed numeral 4 is left out of the first-move question. No motion |
| trace-the-teens | Text MC | L1 which digit is written first (the tens digit) / L2 which digit comes second / L3 the digits written in order, pick the numeral they make (wrong: digits swapped, a zero slipped in, only the ones digit) |
| tens-staircase | Text MC; introduce-only | L1 the next step from 10-40 / L2 a missing step anywhere on the way to 100 / L3 one step up or down from a ten (10 more, 10 less) |
| skip-count-hops | Text MC, frog hops along a track; introduce-only, no accuracy gate | L1 hops of 2 / L2 hops of 5 and 10 / L3 which number is a landing spot for hops of 2 (to 30), 5 (to 50) or 10 (to 100) |

### 5.2 Fluency, place value, operations (K-FL, K-PV, K-OP)

| Activity | Format and scene | L1 / L2 / L3 (ranges, items) and feedback |
|---|---|---|
| preschool-estimate ("Guess and Check") | counters; estimate, then count to check, then see how close | L1 which pile has more by sight (1-10) / L2 "about how many?" next to a group of 5 you know, answered with anchors 5 / 10 / 20 (up to 20) / L3 "Dan guessed about N": touch every object to count the pile, then say whether the guess was close (within 2). Wrong: compare to the 5-anchor, or whether the guess really was close |
| jar-guess | `build-set` take: count beans out of a jar | jar of 5 or fewer / up to 10 / up to 20 scattered |
| preschool-doubles | `build-set`: copy a group so both sides match; L3 count out 2n into a basket | L1 n 1-3 with a model and a supply / L2 n 4-5 / L3 n 1-5 with no model ("Double n.") |
| mirror-doubles | `build-set` split (butterfly wings): the right wing must match the left | 3+3 / 4+4 / 5+5 with the running count hidden |
| mirror-halves | `build-set` split (butterfly): halves of even numbers | halves of 2, 4, 6 / up to 12 / up to 20. Moving every dot is "the whole", not half |
| two-plates-halves | `build-set` split onto two plates until equal | 4 or 6 / up to 12 / up to 20 with an uneven start |
| quick-twenty | `build-set` combine/take: the child builds the answer with counters; no clock; a wrong try replays the dots calmly | L1 sums to 5 (a 1-4, a+b <= 5) / L2 sums 6-10 / L3 mixed: even sums with b <= 4 and odd differences with b <= 5 within 10 |
| fact-flash-cards | `slot-order` `strip`, one slot (the card "a + b =") and up to four number tiles (answer, answer+-1, +-2, a, b; values 0-12); drag the tile onto the card | L1 +0, +1 and doubles of 1-5 / L2 sums 6-10 with a != b / L3 differences within 10 (a 3-10, b 2-6). Hints: the dots (off by one), later |
| five-fact-fishing | `pick-group` (fish): catch fish whose facts total; fish that are not the catch swim back | sums to 3 / sums to 5 / also "one has N more" |
| preschool-ten-frame ("Flash and Tell" + build) | `ten-frame`; flash and tell for L1-L3, build levels L4-L5 | L1 1-5 on the top row, frame shown 3 s ("show again" offered) / L2 6-10, a full top row plus some / L3 non-standard layouts (bottom row first, column by column), 4-9, kept on screen / L4 "Show n" (0-10): tap cells to put n counters on an empty frame, Done / L5 the frame shows n (1-9), fill to ten (answer = counters added). Distractors N+-1 and the single-row count 5; wrong: "5 and 1 more is 6", a full row of 5 forgotten, filled count instead of empty ones |
| fill-the-frame | `ten-frame` house with animals already in; say how many more must come in | targets 3-5 / 6-8 / 9-10. A wrong answer counts the animals still to come; one retry then the answer |
| which-frame-is-right | MC: a numeral, pick the frame (emoji-grid options) that shows it | wrong frames never form a contiguous run with the right one; "too few / too many counters" |
| hide-the-counters | `ten-frame` with `hidden` counters under leaves; the whole is told ("6 in all"); say how many hide | wrong: the visible count, or the whole |
| make-ten-friends | `ten-frame` bus with 10 seats, some taken; the empty seats are the partner | L1 partners of 5, 9, 1, 10 / L2 partners of 6-8 / L3 every partner 1-9. A wrong answer asks to count the gap |
| preschool-make-ten | `ten-frame` `tapFill` target 10 (answer = counters added, so the partner comes from taps) | L1 easy partners (5, 9, 1, 8, 2) / L2 the others (3, 4, 6, 7) with the frame half-full of a different shape / L3 "which pair fills the frame?" on a frame already showing one part (MC). Wrong: same number is not the partner; count the frame to find the off-by-one |
| ten-pairs-match | `ten-frame` `tapFill` | L1 n = 1-5 shown / L2 n = 6-9 shown / L3 the sentence "n + ? = 10" (n 1-9, includes 5 + 5) / L4 the missing first addend "? + n = 10". Three counter themes (15/12/27/27 variants). Wrong build: the counters already there, too few (gap), too many (overflow) |
| preschool-teen-numbers ("Ten and More") | `ten-frame` pair (full frame plus a partial one), no emoji grid | L1 11-13 static, ask the total / L2 14-16, both "how many in all?" and "ten and how many more?" / L3 17-19 flashed 2 s then recalled, both forms |
| teen-train | `build-set` combine | 10+n / to 15 / to 20. A train of n-10 carriages means the ten was forgotten |
| bridge-to-twenty | `build-set` combine; leftovers hop past ten on their own zone | 9+2 / 8+5 / mixed bridge facts |
| preschool-act-out-add-take ("Act It Out") | `build-set` add to a tray, take from it, push two groups together, take one apart | L1 add/take up to 5 (count shown) / L2 together/apart up to 8 / L3 all four up to 10, count hidden |
| preschool-all-together | `build-set` combine: two trays of the same things into one | totals 2-5 (running count shows) / 6-8 / 9-10; every (a, b) with a, b >= 1 incl. commuted pairs, 4 seeded layouts each. Wrong: only one group moved, one object left behind |
| preschool-how-many-altogether | `build-set` combine: two different kinds into one basket | same ranges (2-5, 6-8, 9-10), 3 seeded layouts each; running count at L1 only. Same hints |
| preschool-which-picture | `pick-group`: start row shows every object, none crossed out; take the stated number away in your head, tap the group left | start 2-5 with three options / 6-8 with four / 9-10 with four; every (start, removed) pair with removed < start, two seeded variants. Wrong: the removed count, the start, a near miss |
| preschool-how-many-left | `counters` tap: tap the stated number away (each leaves, no tags), recount, pick the number | start 2-5 in a row / 6-8 / 9-10; four seeded arrangements per pair. Wrong: the start, the number removed, one off, any other |
| how-many-left | `counters` tap mode, `direction down` tags, objects leave | start 2-5 in a row / 6-8 / 9-10 scattered or clustered. Wrong: the number that went away, the start, a near miss |
| snack-nibbles | `build-set` take: feed a mouth the stated number; the plate shows what is left | start 2-5 (running count) / 6-8 / 9-10; every (start, nibbled) pair. Hints too few, too many, one off |
| one-more-one-less | `counters`: "one more" draws the group, a plus, one extra object; "one less" draws the group and the child taps one object away; then pick how many | to 5 / to 10 / to 20. Wrong: the same number, one the wrong way, one too far |
| preschool-story-plus-or-minus | `build-set`: act out a short story (objects arrive or leave) to show plus or minus | L1 arrivals only up to 5 (count shown) / L2 arrivals and departures up to 8 / L3 up to 10, count hidden, story cued by "Later,"; each (start, change, direction) in two seeded layouts |
| preschool-solve-it | `build-set`/`counters`: a join shows the start and the arriving group (touch every object once, pick the total); a take-away taps the stated number away, then picks what is left | L1 totals <= 5 joins only / L2 <= 8 and L3 <= 10 join and take-away; four seeded layouts and objects per pair, two narrations. Wrong: the start, the change, the wrong operation, one off |
| draw-the-story | `build-set` stamp one mark per object | join to 5 / take away to 10 / both with a distracting number |
| preschool-number-sentences | `build-set`: the sentence ("3 + 2 = ?") is the prompt; push groups together for +, take away for - | L1 sums to 5 / L2 take-aways within 5 / L3 both within 8, count hidden |
| sentence-builder | `slot-order` `strip`: drag number and sign tiles to match a picture | `_ + _ = _` to 5 / to 10 / mixed + and - |
| preschool-facts-within-five ("Quick Facts") | counters join/leave then 0-5 answer buttons (no keypad) | L1 totals up to 3, scene on show / L2 totals 4-5 and 3-4 take-aways, scene covered after 2 s / L3 take-aways from 4-5 plus zero facts (n+0, 0+n, n-n, 5-0), bare, add facts interleaved. Add and take at every level; up to three colour layouts per fact |
| preschool-fair-shares | `build-set` deal | L1 deal 2/4/6 to 2 friends / L2 up to 10 to 2 or 3 friends / L3 an unfair share is on the plates, move things until fair |
| fair-or-not-plates | `build-set` sort | 6 on 2 plates / up to 12 / 3 plates with an uneven start; a remainder cannot be fair, it is "left over" |
| equal-groups-bags | `build-set` deal | 2 bags / 3 bags up to 4 each / 4+ bags with leftover treats in the pile (distracting total) |
| groups-of-snap | `pick-group` | two groups / three / four with near-miss groups (one more or one less) |

### 5.3 Fractions, pairs and parity (K-FR, K-NT)

| Activity | Format and scene | L1 / L2 / L3 and feedback |
|---|---|---|
| fair-cut-or-not | `build-set` sort: cut shapes into "Fair" or "Uneven" bins | L1 circles cut clearly lopsided (a quarter or three quarters) against fair halves / L2 squares and circles mixed, three of each / L3 fair halves cut in odd directions (diagonal, turned) against uneven cuts. Hint: look at which part sticks out bigger |
| half-or-not | `build-set` sort: "Halves" / "Not halves" | L1 clear halves against shapes cut in three parts / L2 against uneven cuts of two parts / L3 equal parts in odd orientations against near-misses. Hint names the two needs: 2 parts, equal |
| fold-the-half | `slot-order`, one slot: drop a fold line so the two edges meet | L1 a square (every line through the middle works) / L2 a circle or a rectangle (a rectangle folds only straight across) / L3 a triangle upright or turned (one line only). Off-centre or wrong diagonal: "the edges do not meet" |
| fold-halves-quarters | `slot-order`, two slots: two fold lines for 4 equal parts | L1 a square (cross or X) / L2 a circle / L3 a rectangle (only straight folds; diagonals give unequal parts) |
| pizza-quarters | `slot-order`, two slots: cut lines so 4 friends get the same slice | L1 square sandwich or tray / L2 round pizza or pie / L3 one cut already made: halve the halves |
| half-the-set | `build-set` split, two plates | 4 snacks / 6 or 8 / 10, and an odd 5 where one stays in the pile. Hint: one plate has more |
| half-of-my-toys | `build-set` split, two mats | 2-6 toys / up to 10 / mixed toys; odd count leaves one toy in the pile (the "tap the count" step is not in the scene vocabulary) |
| preschool-pairs ("Pairs, None Left") | `build-set`: pack pairs into a basket, leave a single out | L1 n 2-5 / L2 n 6-10 / L3 two bags (one even, one odd; both packed, count hidden) |
| pair-up-partners | `build-set` pair: dancers go two by two; the one without a partner waves | four to six dancers / up to ten, odd included / starts with "Is anyone left out?" and hides the count |
| left-over-sock | `build-set` pair with a left-over tray: the lonely sock pulses ("7 leaves one") | up to six / up to ten / the numeral is given, child predicts, then pairs with the count hidden |
| even-odd-sort | `build-set` sort: tiles into "Pairs up" / "One left over" | tiles 2-6 with dots in pairs / up to 10 with dots / numerals only. A wrong box shows the dots paired with the lone dot left over. Introduce-only; no even/odd words |

### 5.4 Patterns (K-ALG)

All pattern scenes are `slot-order` unless noted; tiles are the pattern's own symbols plus unrelated ones so the answer cannot be
guessed as "the odd one out"; symbols differ by shape (8 symbols), colour-only patterns use 6 colour symbols. Hints: copied the
neighbour, in the pattern but wrong, not in the pattern.

| Activity | Format | L1 / L2 / L3 |
|---|---|---|
| preschool-what-comes-next | `pattern`, dashed empty slot at the end | AB (starting with two full units) / AAB, ABB / ABC |
| preschool-fill-the-gap | `pattern`, dashed slot anywhere after the first unit or at the end | AB (three tiles, two from outside the pattern) / AAB, ABB / ABC with the gap at the end among them; shapes and colour-only patterns |
| ab-bead-string | `pattern`, beads to thread | two empty places at the end of 6 beads / three at the end of 8 / four, one in the middle, of 9 |
| pattern-train | `track`, wagons missing along the train | AB one wagon missing in 6 / AB or AAB two in 8 / AAB, ABB or ABC two or three in 9 |
| clap-stomp-copy | `pattern` with two big tap tiles (clap, stomp); copy the icon row into the places under each icon; no microphone, no motion; optional sound with icon always visible | AB 2-4 beats / AAB or ABB 3 and 6 beats / five beats. Mistakes: backwards, two swapped, one button every time, the opposite |
| fix-the-pattern | `pattern`: wrong tiles are drawn above their place labelled "swap me" | AB strip of 6 with one wrong / a longer strip (9, AB or AAB) with one or two / ABB or ABC with two wrong. Naming the unit is in the hint |
| abc-parade | `pattern`: costumes in an ABC order | one place / two / four (more than a whole unit). Wrong tiles say that three costumes repeat in the same order |
| abb-clap-stomp | `pattern` | clap-stomp-stomp, two units shown and three places left / one unit shown, four left / one unit, six left. Cards stay on screen (no audio) |
| pattern-maker | `pattern`, every place free, three tile kinds; any repeating pattern accepted | 6 places AB / 6 places AB or a three-tile unit (ABB, ABC, AAB...) / 9 places, three rounds of the unit. No unit: "it must repeat" |
| pattern-gallery | `pattern`, 3 places: the friend-bot continues only if the 3 tiles show a clear unit | AB (ABA) / ABB / ABC; otherwise "it must repeat" |
| preschool-pattern-translate ("Same Pattern") | `pattern`: make the SAME pattern with different things (clap-stomp to red-blue) under the source row; the target form differs from the source | AB (4 slots) / AAB and ABB (6) / ABC (6) plus AAB / ABB across mixed forms |
| sound-to-colour | `pattern`: place a red, blue (and green) tile under each clap/stomp (and drum) icon; the swap of which sound is which colour is a variant | AB / ABB / ABC. Each sound icon and its name stay beside its tile |

### 5.5 Measurement (K-MEA)

`measure-compare` activities show two drawn things and the child taps one; the `reveal` (align / pour / tip / race / apply)
plays after the answer. Placement (left/right) and the asked word alternate through the bank; nothing is random.

| Activity | Format and scene | L1 / L2 / L3 and feedback |
|---|---|---|
| preschool-what-to-measure ("What Do We Measure?") | the object is drawn and the child taps the measuring action (ruler across, stand it up, balance, cup), so no property word is read | L1 two actions (length vs weight, then height vs capacity) / L2 all four / L3 reverse: the action is shown, tap which of 3 things it measures. Six things per property, rotated by variant |
| size-word-sort | `measure-compare`: a size word is the question, two drawn things the choice | L1 long, short, tall with a big difference / L2 adds heavy and light (big balance gap) / L3 closer pairs and all six words together |
| size-word-match | `measure-compare` | L1 the same glass full and empty / L2 two different glasses one full one empty (a tall empty glass is still empty) and a tall or short tower / L3 a half-full glass among the choices and closer towers. Words are spoken; pictures show the meaning |
| preschool-longer-or-shorter | `measure-compare` length (pencil, ribbon, snake, or a tower for height: "taller / lower"); no colour names | L1 big difference, ends lined up, "longer" only / L2 small difference, longer and shorter mixed / L3 small difference and the shorter bar starts further along (ends at or past the longer one: offset illusion); `align` reveal lines both up |
| line-up-the-ends | `measure-compare` align: ribbons that do not start at the same place | L1 a big difference, one bar slid but clearly short / L2 the shorter bar is slid so its end meets the longer one's end (offset trap) / L3 slid past the end and "shorter" is asked too. The reveal lines them up at the start |
| build-a-longer | `measure-compare` apply: the reveal counts the same block along each | L1 a long train against a short one / L2 trains one or two blocks apart, "longer" or "shorter" / L3 two different things (a snake and a ribbon) one block apart |
| preschool-heavy-or-light | `measure-compare` weight on a balance at rest; tap the HEAVIER or LIGHTER, the balance tips (`tip`) | L1 weight-rank gap 4-7 / L2 gap 3 / L3 gap 2 plus the balloon (looks big, weighs little) against small heavy things. Only pairs a child agrees on are asked |
| balance-play | `measure-compare` tip: which side goes down (heavier) or up (lighter) | L1 a big gap / L2 a smaller gap / L3 close weights and a big balloon against a small rock. Reduced motion shows the tipped balance at once |
| heavy-light-bins | `build-set` sort, each bin starts with a sample | L1 two bins, running count shown / L2 two bins, more things, count hidden, balloon vs rock / L3 a third bin for things in between |
| preschool-holds-more | `measure-compare` capacity (`pour`): tap the vessel that holds MORE or LESS; the four vessels run smallest to largest (the tall thin glass holds least) | L1 far-apart ranks / L2 two ranks apart / L3 neighbours (tall thin vs short wide). MORE and LESS alternate; a wrong pick triggers the pour reveal plus a hint (spills, taller is not more) |
| pour-and-see | `measure-compare` pour: pick the jug that holds more, then the pour shows it | L1 far-apart jugs / L2 similar sizes in different shapes / L3 tall-thin against short-wide, "more" or "less". Hint: "Tall is not always more, pour and see!" |
| preschool-measuring-tools ("Pick the Tool") | `measure-compare` kind tool; three tool buttons whose position alternates | L1 choose the way to compare (line up the ends for length, a balance for weight, pouring for capacity), each wrong tool names its misconception / L2 read a balance (weight, tip reveal) / L3 read the lined-up lengths (shorter bar may start further along, align reveal) or a pour (capacity, tall-thin trap) |
| tool-match | `slot-order` `strip`: put the right measuring tool on each object | L1 two objects, ruler or scale / L2 three objects and three tools, the cup too / L3 one object and a question ("How heavy?"), all three tools on offer so one is a distractor. A tool that cannot do the job says what it does measure |
| preschool-order-objects | `slot-order` `size`: order things by length or weight (lengths drawn to scale), short to long or long to short with the ends named | L1 three things far apart / L2 four, and weight too / L3 five, closer together |
| preschool-goes-in-the-middle | `slot-order` `size`: objects at true relative size, six objects | L1 small and big are in place; pick the middle-sized of three (one too small, one too big) / L2 all three go in from small to big / L3 closer sizes, either direction ("biggest first") |
| size-train | `slot-order` `size`: carriages from smallest to biggest; static end state under reduced motion | three carriages / four, smallest first or biggest first / five either way |

### 5.6 Time (K-TIM)

| Activity | Format and scene | L1 / L2 / L3 and feedback |
|---|---|---|
| preschool-routine-order ("First, Next, Last") | `slot-order` `strip`, twelve routines | L1 two pictures given and one (first or last) missing, one picture from another routine as the other choice / L2 three shuffled pictures with an arrow showing the way / L3 no arrow, four-picture routines. Each wrong order has a hint saying why |
| story-strip-order | `slot-order` `strip`, six routines, tap or drag | L1 three pictures with first, next, last named / L2 all four steps / L3 four steps and one picture from a different story that belongs nowhere |
| what-comes-next (K-TIM-1) | `slot-order` `strip`: first steps are on the strip, empty places after, six routines | L1 one place, the other picture is from another story / L2 one place, the choice is a step that comes much later or one that already happened / L3 two places and one picture from another story |
| before-now-later | `slot-order` `strip`: one picture of a routine is already Now; six four-step routines | L1 two places, a choice of two pictures (before or later) / L2 Before / Now / Later with two pictures / L3 four places, three pictures, in the order they happen. A picture on the wrong side of Now has its own hint |
| before-after-pairs | `slot-order` `strip`: two pictures of a routine, which happens first? six routines | L1 steps far apart (first and last) / L2 neighbours / L3 one picture already on the strip as Now; pick which of two comes after (one already happened) |
| time-word-sort | `build-set` sort into Before / After bins around a moment (lunch, bedtime), each bin starts with a sample | L1 two bins, running count / L2 more pictures, count hidden / L3 a third bin for the moment itself ("now"). Hint: each bin gets one kind |
| preschool-when-does-it-happen | `slot-order` `sky`: put an activity picture into the part of the sky where it happens; sixteen activities, L3 uses none of L2's | L1 sunny day or dark night, strongly cued / L2 morning, afternoon or evening / L3 all four parts, activities that could be either (tie solutions), and two pictures to put in the order they happen |
| sun-moon-sort | `slot-order` `sky` | L1 sun or moon (day/night), two cards / L2 morning, evening, night, three cards / L3 morning or evening (look alike), two cards. A wrong place says to look at the sky |
| sky-clock-order | `slot-order` `sky` | L1 two parts of the day / L2 three of the four / L3 four activities one from each part. Back-to-front row: "follow the sun" |
| preschool-yesterday-today-tomorrow | `slot-order` `strip`: three-card line (a night gone, the sun now, a new sunrise), time runs left to right, never reversed; place a marker where the asked word goes | L1 a marker, no weekday names / L2 an event picture ("football is tomorrow") / L3 today is named and the line carries weekday names |
| calendar-corner | `slot-order` `strip`: event pictures onto yesterday / today / tomorrow | L1 two places (yesterday and today, or today and tomorrow) / L2 three places with moon, sun and sunrise cues / L3 three places, no cues, the sentence names the days out of order. A wrong picture slides back with a reason ("Tomorrow has not happened yet") |
| preschool-how-long ("Which Takes Longer?") | `measure-compare` kind duration, reveal `race`: tap the one that takes LONGER (L1+) or LESS TIME (L2+); two log-scaled bars race | L1 seconds vs hours / L2 a clear gap / L3 closer (never a tie). Wrong: watch the bar (L1-L2 longer), replay and look at the bar that ends last (L3 longer), look at the bar that finished first (shorter) |
| race-the-timer | `measure-compare` race / `slot-order` | L1 a blink or a clap against a bath, a film, a day at school / L2 clearly different everyday jobs (teeth, a snack, a story) / L3 three activities put in the order they finish (strip, quickest or slowest first). The replay keeps the slower one running: "Still running, so it takes longer." |
| preschool-days-in-order | `slot-order` `strip` week; school days and weekend days carry different shapes (school / house), never just colour | L1 fill one gap in a Mon-Fri strip (2 cards, the other a weekend day) / L2 the whole week with two or three gaps / L3 the whole week, or a run wrapping Sunday to Monday, built from scratch. Hints: weekend days come together; a wrapped run starts a new week |
| week-song | `slot-order` `strip` | L1 Monday to Sunday with ghost shapes (school or home) and a few days placed / L2 the whole week with no ghosts / L3 start from a given day and carry on round the week. A wrong card bounces back and the line replays: "After Tuesday comes Wednesday." |
| preschool-day-after | `slot-order` `strip`: today is marked on the week; put the "tomorrow" (or "yesterday") marker on the right day | L1 Mon-Fri, tomorrow only / L2 the whole week, tomorrow and yesterday mixed, no wrap / L3 every day, Sunday to Monday and Monday to Sunday included. Hints: reverse day; two steps away: count one step; a wrap: a new week |
| preschool-what-day-was-it | `slot-order` `strip`: the day before or after a named day, by placing a day card | L1 yesterday, Mon-Fri / L2 tomorrow, Mon-Fri / L3 the whole week: both neighbours at once, or today unmarked, across Sunday and Monday (a new week) |

### 5.7 Money (K-MON), non-gating, local currency

| Activity | Format | L1 / L2 / L3 |
|---|---|---|
| preschool-money-play ("Shop Play") | `build-set` pay: move coins from a purse to the shop (purse always holds more than the price) | price 1-2 / 2-4 / 3-5 with the running count hidden |
| what-can-i-buy | `build-set` sort: basket of goods to the stalls that sell them | two stalls / three stalls / two stalls and an odd item nobody sells which goes in the "keep it" bin. Wrong stall: "We don't sell that here." |
| coin-match-shop | `slot-order` `strip`: match each coin or note to its number, then pay for a toy priced as one coin | match two coins / coins and notes together / pay with the right one of three. The till refuses the wrong coin; the price tag stays in view |
| coin-memory | `slot-order` `strip` standing in for a flip grid: pair each number with the coin or note | three pairs / five pairs / six pairs including notes. A non-match stays out of place with a hint |

### 5.8 Geometry (K-GEO)

Shapes are drawn by the shared art module (one fill per shape; colours rotate so colour never gives the answer). `shape-board`
modes: tap, hunt, sort, match, inset, trace, try, compose.

| Activity | Format and scene | L1 / L2 / L3 and feedback |
|---|---|---|
| preschool-name-shapes ("Name That Shape") | `shape-board` tap: drawn tiles, "Find the circle" | L1 hear/read and pick from 2 tiles / L2 from 3 tiles (every shape asked, both tile orders) / L3 the named shape turned (triangle, square) or against near misses (oval, rectangle) |
| shape-bingo | `pick-group` with art keys: caller names a shape (only circle, square, triangle named), child covers it | L1 a card of 3 / L2 a card of 4 with a rectangle, oval or hexagon / L3 a card of 6 where the named shape is turned. A wrong tile says what the named shape looks like |
| shape-sorter-box | `shape-board` inset: a hole per named shape, a tray of shapes | L1 two shapes / L2 all three / L3 the same three but every shape turned and a different size ("a triangle is a triangle any way up") |
| preschool-shape-hunt | `shape-board` tap: four drawn shapes, tap the one named | L1 circle, square, triangle, upright and big / L2 adds the rectangle, sizes vary, the rectangle wide or tall / L3 turned shapes, the hexagon, near-misses (square vs rectangle, circle vs oval, triangle vs a flat-topped one) |
| preschool-is-it-a-rectangle | `shape-board` tap every rectangle; 40 generated items per level; mulberry32 seeded generator | L1 a rectangle among circle/triangle/pentagon (3 shapes) / L2 the square joins, shapes turned and sized differently (4-5 shapes, 1-2 rectangles) / L3 near-misses (square, rhombus, flat-topped triangle) and a small tilt, 6 shapes, 2-3 rectangles. A wrong tap gets the cue of the tapped shape (the square gets the side-by-side rule) |
| tilted-shapes | `shape-board` sort into Rectangle / Hexagon / Other (shapes drawn already turned, no turn slider) | L1 upright and 45 degrees / L2 long and tall rectangles, hexagon vs pentagon / L3 any angle with near-miss and look-alike distractors. Rectangle or hexagon in Other: turning changes nothing |
| preschool-match-shapes ("Same Shape") | `shape-board` match / inset; five levels | L1 find the twin of the shape on the shelf / L2 same shape in another colour and size with a colour trap and a size trap / L3, L4, L5 inset puzzles of 3, 4 and 5 pieces (the rectangle joins at 4, the hexagon and turned pieces at 5) |
| shape-pairs-trail | `shape-board` match: stepping stones across a pond, put the twin on every stone (other colour and size; turned from L2) | 2 stones / 3 stones / a trail of 4 pairs. Wrong stone: it does not fit that stone |
| shape-shadow-match | `shape-board` inset: coloured shapes onto grey silhouettes | 2 shadows / 3 / 3 look-alike shadows (circle/oval, square/rectangle, hexagon). Cue tells the two apart |
| preschool-count-the-sides | `shape-board` tap with `parts` (sides): touch every straight side; each touch counts aloud; a side counts once | L1 triangle, square, rectangle / L2 pentagon, hexagon, diamond, turned and stretched ones / L3 "which one has 5 sides?" and the shape with no straight sides. Missed side: "count every side, one by one" |
| side-tapper | `shape-board` tap with parts, then Done | L1 triangle and square / L2 rectangle, pentagon, hexagon / L3 turned, stretched, tilted (no regular shapes). The scene ignores a second tap on the same side; a missed side is named |
| preschool-sides-or-corners | `shape-board` tap with parts: one big shape, tap every corner or every side | L1 triangle and square, corners / L2 rectangle, pentagon, hexagon, diamond, corners and sides in turn / L3 round things: which has no corners, tap the curved edge, which have straight sides. One right set of taps per prompt |
| corners-and-curves | `shape-board` sort onto "Has corners" / "Round" mats; no animation | L1 two shapes, one round / L2 four, two and two, some turned / L3 six, three and three, with the oval and a diamond on a corner as look-alikes |
| corner-pop | tap/pop the shape that has corners | L1 a square against round shapes / L2 a triangle or rectangle against round and oval shapes / L3 corner counts asked as a second question |
| preschool-name-the-thing | `shape-board` tap / cards: "Find the cube" and touch the shaded solid | L1 2 cards (cube, sphere, cylinder, cone in every pairing; "ball" asked for the sphere) / L2 3 cards / L3 all 4 including the cone, three phrasings. Names are sphere, cube, cylinder, cone |
| preschool-solid-match | `shape-board`: a shaded solid is shown, tap the everyday thing shaped like it; three things per solid, rotated by variant | L1 cube and sphere against one thing / L2 adds the cylinder (2 wrong things) / L3 all four solids with the cone, and a flat picture-frame decoy beside the cube |
| solid-bingo | picture cards: the caller names a thing, cover its solid | L1 a ball and a dice / L2 a tin can and an ice-cream cone / L3 all four solids, caller names the thing |
| preschool-solid-or-flat | `shape-board` sort into a Flat or a Solid bin; no "3D"/"2D" word | L1 two pictures, a ball against a circle / L2 four, a mix of the pairs / L3 six, with the pyramid and the triangle as look-alikes |
| shadow-guess | `shape-board` sort onto Flat / Solid shelves; the object is drawn (no shadow art), the hint says how its shadow behaves | L1 a coin and a ball / L2 paper and a box (with a coin or a ball) / L3 four of plate, dice, leaf, cone, coin, ball, paper, box |
| preschool-roll-or-stack | `shape-board` try: tap a solid to see it on the ramp (rolls or stacks), then put it in the Rolls or Stacks bin | L1 a ball and a cube / L2 the box and pyramid join / L3 the cylinder and cone, which do both (a third bin), and a tower to build. Wrong bin: what that solid does |
| solids-roll-bins | `shape-board` tap with Done: "tap what rolls" / "tap what stacks" | L1 one roller among 3-4 stackers / L2 the cylinder rolls too, 4-5 solids / L3 six solids with the cone, and the stack question where the cylinder also counts. A missed or extra solid says what it does |
| stack-the-tower | `build-set` sort: boxes onto the tower, what rolls into the rolling basket, each with a sample | L1 boxes and balls, running count / L2 more of each, count hidden / L3 a third place for what does both (tin can, drum). Wrong sort: look at what each does |
| preschool-bigger-shape | `shape-board` compose: dotted silhouette and a tray of pieces (tap a piece then a cell, or drag); silhouettes turned and mirrored | L1 two squares make a rectangle / L2 three or four squares make a long rectangle or a block, with spare pieces / L3 four or five squares make an L, T, steps, plus |
| tangram-two | `shape-board` compose: outline of shape-sized cells, fit the right shape in every cell; outlines also mirrored | L1 two pieces (house, ice cream, snowman, arrow) / L2 three (tree, rocket, train, kite) / L3 four or five (big house, tree, ship, flower, castle), each with spare shapes that fit nowhere |
| two-make-one | `shape-board` compose: two outlined halves, pick the two pieces that make the whole (two wide bars = square, two tall bars = square, up + down triangle = diamond) | L1 one spare shape / L2 two spares / L3 three spares with the bar turned the other way as a look-alike |
| preschool-shapes-around ("Shapes Around Us") | `shape-board` hunt: a drawn room with everyday things, tap those with the named shape; five rooms | L1 circle, square, triangle among four things / L2 adds the rectangle, six things, a square beside a rectangle / L3 the solids: ball, dice, tin, party hat, box (the box is the cuboid), tap the one with the named solid shape. Wrong tap names its shape |

### 5.9 Position, movement and routes (K-POS)

Grid scenes use absolute directions (turn cards are not drawn); a wrong move says whether it went the wrong way, stopped short
or went too far; any route that arrives counts.

| Activity | Format and scene | L1 / L2 / L3 and feedback |
|---|---|---|
| preschool-where-is-the-ball | `grid-moves` place on a 3x3 floor, tap to place: "Put the cat on the box"; words on, under, next to, in, between, above, below (no left/right; behind/in front not offered) | L1 on / under (touching) / L2 in / next to / L3 between / above / below (a gap is fine). Hints: up and down swapped, a gap where touching was asked, what the word means |
| teddy-room-tidy | `grid-moves` place, tap to place only: a tiny room with a box, a drum or a brick; teddy goes where told | L1 on and under, two things / L2 in and next to / L3 all four words with three things (find the right thing first). Wrong spot: what the word means, or that teddy is by the wrong thing |
| find-the-toy | `shape-board` hunt, one tap: "Tap the one under the box" | L1 two toys (on, under) / L2 three (adds next to) / L3 four (adds in, a small toy inside). Tapping the box or a toy elsewhere says what the word means |
| hide-the-teddy | `grid-moves` place, tap to place: rows run back wall to child (behind far, in front near) | L1 beside and above / L2 below and behind / L3 between and in front, then two clues at once. A wrong spot names the word it broke |
| behind-or-in-front | `slot-order` `strip` far to near with a box in the middle; place each animal where the clue says | L1 one animal / L2 two / L3 three with "between". Wrong layer names the side words; wrong order inside a side names "between" |
| preschool-copy-build ("Copy the Build") | `grid-moves` paint + place; the model stays on top | L1 paint the same squares (a row of 3, a 2x2) / L2 rebuild a 2x2 with three kinds of tile / L3 a 3x2 with four. Tiles differ by shape, not only colour. A wrong build wobbles the cells that differ |
| copy-my-layout | `grid-moves` place with a model grid on screen | L1 a 2x2 with two kinds of tile / L2 a 3x3 with three / L3 a 3x3 with four where neighbours differ (harder by layout, not by hiding). Cells that differ wobble |
| preschool-robot-says | `grid-moves` move: hear a movement word, tap the arrow, watch the robot hop to the star; mover changes (robot, cat, dog, rabbit) | L1 one step forward or back / L2 one step up or down / L3 two steps (forward then up) |
| move-like-me | `grid-moves` move, tap to copy: a friend's steps are dotted on a 3x3 floor ending at the star; at most 3 moves, never a body mirror | L1 two steps forward or back / L2 two steps with up, down, forward or back / L3 three steps |
| robot-dance-moves | `grid-moves` route: moves said in words ("Dance: forward, up!"), no star on the floor; arrange at most 3 arrow cards then Go. The words are the whole instruction | L1 two moves the same way / L2 two moves, two different ways / L3 three moves |
| robot-grid-moves | `grid-moves` route: line up 2-4 arrow cards to program the robot to the star, then Go | L1 two steps the same way / L2 three steps with one turn / L3 three or four steps around a rock. Wrong: stopped short, went too far, wrong way, ran into the rock |
| preschool-routes ("Follow the Route") | `grid-moves` route: arrow cards, Go, the robot walks | L1 forward 1-4 along a track / L2 forward and back (up to 5 steps) / L3 two steps on a 3x3 floor from spoken left/right/up/down / L4 give directions to the star around a block |
| tell-the-robot | `grid-moves` route: arrow cards; the robot stops where it gets stuck | L1 two straight steps / L2 three or four steps with one turn / L3 five steps around a block |
| treasure-map-route | `grid-moves` route: the route is said in words, order the matching arrow cards | L1 forward N on a track / L2 one turn (two legs) / L3 two turns (three legs). A short or long route shows the gap to the treasure |

### 5.10 Data, reasoning, problem solving (K-DAT, K-PSR)

| Activity | Format and scene | L1 / L2 / L3 and feedback |
|---|---|---|
| preschool-odd-one-out | `shape-board` tap: a field of 4-5 shapes, one breaks a single-attribute pattern | L1 colour (same shape, one other colour) / L2 shape (same colour, one other shape) / L3 shape again with the copies turned different ways (the turn is not the rule; tapping a turned copy gets its own feedback; the older rung) |
| preschool-sort-into-bins | `build-set` sort, bins start with one sample, no counting | L1 two kinds (2-3 of each) / L2 three kinds / L3 four colours of the same shape; running count hidden. Hints: still in the pile, kinds mixed in a bin |
| sort-the-laundry | `build-set` sort: a basket of mixed clothes, one sample of each kind in its bin | two kinds (2-3 of each, running count) / three kinds / four kinds with different amounts, count hidden |
| guess-my-rule | `shape-board` sort, bins with one sample each; work out the rule then sort the rest | L1 a colour rule on one shape / L2 a shape rule in one colour / L3 the rule is colour or shape while the other look and size vary. No size rule offered |
| preschool-name-the-group | MC picture cards: a tray of 3 objects sharing a rule, tap the picture card that follows the same rule; 12 rules, 6 objects each | L1 a kind (fruit, animals...) against a clearly different kind, 2 cards / L2 a colour or "round" rule across kinds, 3 cards, one the same kind but wrong colour / L3 close distractors (same colour, wrong kind) plus "which does not belong" |
| preschool-sort-and-count | `build-set` sort into labelled bins | L1 two kinds (3-5 things) / L2 three kinds (5-9) / L3 three colours with different counts (8-10), count hidden |
| count-the-groups | `build-set` sort into tray rows of different lengths | two rows (1-4, running count) / three rows (1-4, running count) / three rows up to 6, count hidden |
| shoe-shop-pairs | `build-set` pair: shoes and two-shoe boxes | one or two pairs (2 or 4 shoes, running count) / three pairs / four pairs, or four pairs and one shoe that stays in the pile. A box with one shoe is not a pair |
| preschool-picture-graph | `build-set` sort into columns, then read which is tallest | two columns (1-5 each) / three columns (1-5) / three columns up to 7, count hidden. No two columns the same height |
| real-object-graph ("Cube Graph") | `build-set` sort into tray columns of coloured cubes | two columns of at most 5 / three columns / four columns of at most 6; no tie in height. Tallest read from the column heights |
| preschool-quantity-words ("Say It with Words") | `pick-group` | L1 "Which has more / fewer?" taps a group of 1-5 with a clear gap / L2 close gaps up to 8 plus a "Same" button / L3 a basket on the left with the rest outside: all, some or none. Hints: line them up, leftover, pair when same, some is not none |
| bigger-smaller-basket | `build-set` give (several right answers): fill the empty basket so it has more, fewer or the same | L1 "more" (1-4 in the full basket, running count) / L2 more or fewer (2-5) / L3 more, fewer or the same (3-7, count hidden). Emptying it or copying the amount gets a hint |
| make-it-fair | `build-set` sort: move some across until both baskets hold the same | totals 4-6 running count / 6-8 / 8-10 count hidden (totals even). Hints for leaving it as is, moving one too many or too few |
| preschool-explain-answer ("How Do You Know?") | `counters` scene plus tap on the reason that fits among real strategies that do not; short prompts, no emoji in the sentence | L1 counted (two groups, 1-5 then up to 8) / L2 matched (kids and things, equal and unequal) / L3 pattern repeats (AB, ABB, ABC) |
| show-me-how | `build-set` sort onto proof cards (labelled trays); no voice recording | L1 count 5-8 things choosing "I counted" over "I matched" and "I saw" / L2 compare two sets by "I matched" pairs / L3 count 3-5 by "I counted" or "I saw" two small groups, both accepted |
| preschool-enough-for-all | `build-set` give one cup/plate/chair per friend | 2-4 friends / 3-6 (short by up to 2) / 5-8 (short by up to 3), count hidden |
| party-table | `build-set` deal: a cup per guest; a guest without one is shown waiting | L1 3-4 guests with exactly enough cups / L2 4-6 guests, one short or one spare / L3 6-8 guests, one or two short or one spare. "Enough" or "x short" is read from the table |
| bridge-builder | `grid-moves` route over a river with one bridge; the first (blocked) try fails; any arriving route counts | L1 a 3-wide field, one river / L2 a 4-wide field, river in column 2 or 3 / L3 a 5-wide field, two rivers with bridges in different rows; walking left to right or right to left |
| build-it-again | `shape-board` compose: stack blocks onto a dotted tower; a narrow, round or pointed piece at the bottom makes it fall ("try a wider block at the bottom"); nothing is lost | two layers / three / four with more spare pieces in the tray |
| puzzle-try-again | `shape-board` inset: holes shaped like the pieces, spare pieces that fit no hole | two holes and one spare / three holes and one spare / four holes, two spares and some turned pieces. Wrong place "try another way"; a spare "does not fit here" |

### 5.11 Activities with more than three levels, and how they relate to `gradeCount: 3`

Eight activities carry banks for more than three levels (verified by generating questions for grades 1-6): `preschool-flash-dots`
(L4), `preschool-bigger-smaller-same` (L4), `preschool-trace-the-numeral` (L4), `preschool-one-to-one` (L4), `preschool-routes`
(L4), `ten-pairs-match` (L4), `preschool-match-shapes` (L4, L5) and `preschool-ten-frame` (L4, L5). Their level contents are given in
the tables above. Every other plugin has exactly levels 1-3.

Relation to the engine: every K competency has `gradeCount: 3`. The multiple-choice factory accepts any integer grade 1-5 that
has bank entries, so `createSession(4, seed)` works for these banks. But the app's progression never asks for it:
`deriveTopicGrade` (mastery-engine `topic-grade.ts`) clamps the level to `[1, gradeCount]` and moves up "capped at gradeCount";
`competency-mastery.ts` iterates grades `1..gradeCount`; the daily-practice planner clamps swing targets that exceed
`gradeCount`; and the plugin-engine `isValidGrade(competency, grade)` helper rejects `grade > gradeCount`. L4/L5 content
is therefore reachable only through direct calls and tests (it is authored ahead of a gradeCount increase). Increasing
`gradeCount` for these competencies would expose it, and also change their mastery denominators.

Retired from the earlier spec set: any activity once described as numeric-answer, fill-in-the-blank or matching has been
redesigned onto MC + scene; no K plugin uses those templates today.

### 5.12 Scene redesign sweep (all 90 Pre-K/K activity rows) and Touch Once

**Goal.** A 4-6 year old does the skill (touch, drag, place, build, tap) instead of reading a few lines and picking a
text button. Text is a short, spoken-friendly supporting prompt, never the task. All 90 Pre-K and K activity rows were
decided in the activity sweep (85 REDESIGN/TWEAK, 5 ADD); per-activity briefs live in
`docs/activity-sweep/briefs/<pluginId>.md` and are authoritative for ladders, feedback and strings. pluginIds and
competency ids were kept, so saved progress maps by alias (057). Style reference: Count in Order and Touch Once.

**Delivery groups (by shared scene type).** F0 foundation (scene-kit, art module, `EntryScene` accepting any engine
`Scene`, i18n namespaces, answer-encoding helpers, test harness); F7 extended `pick-group` and display-only entry
scenes (`counters`, `ten-frame`, `number-line`); F1 `build-set`; F2 `slot-order`; F3 `shape-board`; F6 touch-once `tap`
mode on `counters`/`ten-frame`/`count-path`; F4 `grid-moves`; F5 `measure-compare`. Scene data shapes are in section 6.
Each scene produces one answer string, validated by the plugin's pure, seeded `validateAnswer`:

| Scene | Answer string |
|---|---|
| `pick-group`, MC, true/false | option id; multi-select: ids sorted, `,`-joined |
| `build-set` | per-zone counts in declared zone order, `\|`-joined (`3\|2`); `pair`: `pairs\|left`; `sort`: bin counts; `pay`: total value; matched to `target` or a predicate (`sum==n`) |
| `slot-order` | card ids in slot order, `,`-joined, empty slot `_`; equals `solution` or any of `solutions` (ties) |
| `shape-board` | tapped ids sorted, `,`-joined; `sort`: `id:bin` pairs sorted; `trace`: stroke-order digest id |
| `grid-moves` | move letters `U D L R` (`F`/`T` for turtle variants) or painted cell ids sorted; final cell/pattern equals `goal`, move variants validated by simulation |
| `measure-compare` | `a` / `b` / `same`, equals `correctId` |
| `counters` / `ten-frame` tap mode | tapped count or filled-cell count as a number string, equals `target` |

Client state per question: idle, interacting, ready (valid answer string), submitted, feedback (correct or
misconception), retry/next. Nothing is persisted beyond the mastery signal (`submittedAnswer` = the encoded string).

Scene mechanics: `build-set` taps move an item to the next valid zone (drag optional, tapping a placed item returns it)
with one Done button enabled when the answer is meaningful; `slot-order` is tap a card then a slot (or drag), tap a filled
slot to clear, some slots pre-filled; `shape-board` modes `tap/sort/match/inset/trace/try/compose/hunt`; `grid-moves` modes
`move/route/paint/place`, grid at most 3x3 at Pre-K and 5x5 at K; `measure-compare` reveals `align/pour/tip/race/apply`.
`pick-group` gained optional `glyph` (art key), `allowSame` ("same" button), `multi`, `reveal` (`pairing/align/none`) and
exemplar `prompts`. Every extension is optional: old data renders identically, and an unknown scene `type` falls back to
the text form and normal controls.

**What each group redesigned (activity ids, `preschool-` prefix omitted).**
- F7 (pick/display): flash-dots, same-or-not, bigger-number, bigger-smaller-same, numeral-twins, show-the-number,
  number-hunt, ordinal-or-count, still-the-same, which-row-has-more, pick-the-right-way, who-is-nth, colour-the-nth,
  is-zero-a-number, quantity-words, name-the-group, name-the-thing, solid-or-flat, odd-one-out, name-shapes, solid-match,
  shape-hunt, what-to-measure, teen-numbers, facts-within-five, explain-answer.
- F1 (`build-set`): all-together, how-many-altogether, how-many-left, which-picture, story-plus-or-minus, solve-it,
  two-hands, another-way, give-n, take-n, money-play, number-sentences, fair-shares, doubles, one-more-less, pairs,
  act-out-add-take, compare-groups, enough-for-all, picture-graph, sort-and-count, plus the new sort-into-bins.
- F2 (`slot-order`): what-comes-next, fill-the-gap, pattern-translate, days-in-order, day-after, what-day-was-it,
  neighbour-houses, number-track, routine-order, yesterday-today-tomorrow, when-does-it-happen, goes-in-the-middle,
  order-objects, plus the new before-now-later.
- F3 (`shape-board`): is-it-a-rectangle, match-shapes, count-the-sides, roll-or-stack, sides-or-corners, bigger-shape,
  shapes-around, plus the new trace-the-numeral and corners-and-curves.
- F6 (tap mode): how-many-last-tag, how-many-all-together, empty-basket, hidden-bag, count-to-thirty, count-backward,
  make-ten, ten-frame, estimate.
- F4 (`grid-moves`): where-is-the-ball, robot-says, copy-build, routes, plus the new robot-grid-moves.
- F5 (`measure-compare`): longer-or-shorter, holds-more, heavy-or-light, how-long, measuring-tools.

**New activities** (they fill rows no activity reached): trace-the-numeral (K.NUM.8), corners-and-curves (K.GEO.3),
before-now-later (PK.TIM.2), preschool-sort-into-bins (PK.DAT.1), robot-grid-moves (PK.POS.2). Each meets the same bar as
a redesigned activity.

**Requirements for every redesigned activity** (extending FR-PRE-040..050):
- **FR-PRE-080** The primary action matches the competency (touch, drag, place, build, tap); one primary action per screen;
  text never carries the task alone.
- **FR-PRE-081** Existing scene types are reused where they fit; a new scene type exists only because a named activity set needs it.
- **FR-PRE-082** Wrong-answer feedback names the documented misconception (off by one, spacing is not quantity, mirror,
  swapped neighbours), is kind, never a dead end, lets the child retry, and escalates on repeated misses (reveal the scene,
  group the objects) without blocking progress. Correct answers trigger the existing celebration.
- **FR-PRE-083** Reduced motion: animation skipped or replaced, plain fallback kept; timed flash (flash-dots) and
  watch-and-decide scenes (still-the-same, holds-more) get a longer or static alternative that keeps the learning goal.
  Targets at least 44 px, contrast AA, a screen-reader label on every scene.
- **FR-PRE-084** Each activity exposes its full competency range over 3-5 levels with at least 4 seeded variants per level
  and no `Math.random()`. Activities sharing a competency (K.NUM.11, K.AS.3, K.NUM.14) keep distinct skills.
- **FR-PRE-085** Every string (prompts, feedback, labels, aria, captions) in en and fr, no text in images, tests assert both
  locales, layouts tolerate ~30% longer French. Changing a level ladder must not break saved progress.
- **FR-PRE-086** Item counts and zone sizes respect the activity's range (give-n at most 5, take-n at most 20).

**Touch Once (`preschool-one-to-one`, PK.NUM.2) one-to-one counting.** The original asked "touch each apple once" but the
child only read text rows such as `apple1 apple2 apple` and picked one: that tested digit reading, not correspondence; the
wrong rows followed one fixed pattern (skip 2, double the last, start at 2); feedback was generic. It was redesigned on the
frog/lily-pad `count-path` scene (reusing hop, stumble and reduced-motion code). Rules:
- **FR-TO-001/002** Each option is a lane of pads; every pad shows the prompt's object (`emoji`, one glyph per scene) and the
  number said at that step. Tapping a lane hops the frog; each object lights as it is counted, so a skip, a double touch or
  an untouched object is visible. An object never touched stays unlit and unnumbered.
- **FR-TO-003** Visible mistakes: skipped object, object touched twice (the frog stumbles at the repeat, then the right
  lane is shown), object left untouched at the end (stopped early), and a number said with no object (a pad with a number and no
  lit object).
- **FR-TO-004** Unknown scene or reduced motion: plain multiple choice with the same options and answer (reduced motion shows the final state).
- **FR-TO-005/006** Wrong options vary by question in mistake type and position; each mistake kind has its own kind caption
  in en and fr via app i18n keys `countPath.flaw.<kind>` (kind from `findFlaw(numbers, noObject)`:
  `skip | repeat | swap | untouched | extra`); the generic banner stays. Scene data stays language-neutral.
- **FR-TO-007/008** Counts 2-10 over L1 (2-4, blatant mistakes: stopped early, obvious skip), L2 (5-7) and L3 (8-10) (subtle:
  a single double or skip mid-row), at least 4 distinct questions per count (at least 36, up from 18), generated
  deterministically from (level, count, variant index) with the object emoji varied by seed. Exactly one option per question
  is a correct 1..n one-to-one counting; no wrong lane may also be valid.
- **FR-TO-009** The whole lane is a tap target of at least 44 px; pad width derives from `--cp-columns`; the dot pattern is
  dropped above 5 columns; the number stacks under the emoji; a 10-object lane must fit a 360 px phone with no horizontal scroll.
- **FR-TO-010** Count in Order, which shares the scene, is unchanged (all additions optional; older apps ignore them and show plain MC).
- Data: `count-path` gets optional `emoji` and `paths[] = {optionId, numbers: (number|null)[], noObject?: number[]}` (`null` =
  object present but never touched; `noObject` = pad indexes showing a number with no object). The bank entry carries
  index-aligned `paths`, optional `emoji` and `noObject`; `resolveScene` copies them into the option-id-keyed scene.
- Deferred: scattered and circle layouts on the lane scene (the frog scene is a line; scattered layouts live in `counters`
  tap mode, section 5.1); spoken number cues beyond the replay button; mastery rules unchanged.
- Manual check (build and serve, Touch Once at 360 px with 10 objects, in French, reduced motion on) is task T144, tracked in
  `specs/feature/077-remaining-tasks`.

---

## 6. Shared scene rules

All scenes are declarative data on the question presentation (`plugin-engine` `Scene` union); apps/web owns one renderer per
type and falls back to the question's text form for an unknown type. An answering scene replaces the default answer
controls; a display scene sits above them. Scene types:

| Type | Used for | Key data |
|---|---|---|
| `counters` | counting, combine, flash, conservation | `groups[{emoji,count}]`, `operator + - vs`, `flashMs`, `transform`, `covered`, `tap` (TapMode), `layout row/scatter/clusters`, `layoutSeed` |
| `ten-frame` | ten-frame reading and building | `filled` (0-20), `emoji`, `flashMs`, `hidden`, `tapFill{target,prefilled}` (answering) |
| `number-line` | hops | `min,max,step,marked[],unknown` |
| `pick-group` | answering: tap an object/group | `groups[{optionId,emoji,count,glyph}]`, `allowSame`, `multi`, `reveal pairing/align/none`, `prompts`, `layoutSeed` (stable scatter) |
| `count-path` | "which counting is right?" (frog), touch-once stones | `paths[{optionId,numbers[],noObject[]}]`, `tap` (one path, `direction down` for countdown) |
| `build-set` | move things between zones (variants give, take, combine, split, deal, pair, sort, pay, sentence) | `zones[{id,kind,capacity,label}]`, `items`, `target` (exact or `sum`/`eq`), `showCount`; answer = per-zone counts joined with `|` |
| `slot-order` | place cards in ordered slots (strip, track, pattern, sky, size, chart) | `slots`, `cards`, `solution` (or alternatives), `background`, `hints{reversed,swapped,wrong}`, `misses`; answer = card ids in slot order |
| `shape-board` | tap, trace, sort, match, inset, try, compose, hunt | `pieces[{id,art,rotation,x,y,tone,size,label}]`, `parts[side/corner/curve]`, `bins`, `solution`, `single`, `allowNone`, `hints`, `misses`, `ask` |
| `grid-moves` | move, route, paint, place | `size`, `start`, `goal`, `obstacles`, `pad`, `words dir/fwd`, `marks`, `hideGoal`, `maxMoves`; answer = move list or painted cells |
| `measure-compare` | length, capacity, weight, duration, tool | `a`,`b` `{id,art,value}`, `reveal align/pour/tip/race/apply`, `question`, `allowSame`, `correctId` |

Art comes from the shared art module (language-neutral keys such as `shape:rect:wide`, `solid:cone`, `vessel:tall`,
`char:bear`); never text drawn in an image. Scenes carry optional `caption` and `ariaLabel`.

Shared rules:
- **FR-PRE-040 Determinism**: every scene uses `layoutSeed` (a stable seed per authored variant); no `Math.random` in
  banks or scenes.
- **FR-PRE-041 Targets**: every tap/drag target is at least 44 px (`--sk-target`), aim 64 px; `PickGroupScene` verified at 44 px.
- **FR-PRE-042 Tap-to-place**: every drag scene works with tap-to-place (`useDragTap`, 8 px drag threshold); keyboard
  reachable; focus not lost on answer; `DoneButton` and `Tray`/`Slot` from `scene-kit`.
- **FR-PRE-043 Accessible names**: an answering scene is `role="group"`, a display scene `role="img"`, both with
  `aria-label` from `scene.ariaLabel` or the text form; icon tiles have aria-labels; polite announcements through
  `useAnnounce`; fr aria strings exist (for example `scene.pick.groupAria`).
- **FR-PRE-044 Reduced motion**: honoured everywhere (`useReducedMotion`): no confetti, no hops; watch-and-decide scenes
  (balance-play, size-train, line-up-the-ends, race-the-timer/ramp) show their final state statically; a static
  sticker row remains.
- **FR-PRE-045 Flash**: `flashMs` hides the objects after the delay (`useFlash`); under reduced motion the objects
  stay visible or the flash is extended (recognition, not counting, is the aim only when motion is allowed).
- **FR-PRE-046 Level knobs**: ladder L1 2 items, L2 3, L3 4-5 for placement scenes; L1 uses 2 bins, 3-4 bins only at
  L2-L3; running count shown at L1, hidden later; bin and card labels are wrapping i18n keys.
- **FR-PRE-047 Replay audio**: when the browser has speech synthesis, a replay button (`scene.replay`, speaker glyph) reads
  the question text aloud in the page language (`en-US` / `fr-FR`); absent otherwise. No audio files, no recordings.
- **FR-PRE-048 Feedback hold**: some scenes need feedback to stay longer (count-path: `2 * longest path * 240 ms +
  700 ms + 900 ms`, via `sceneFeedbackHoldMs`).
- **FR-PRE-049 Touch Once gate**: scenes with `tap` (counters, count-path) hold back the answer controls until all
  `tap.target` taps are made (`onReady`); counters objects are tagged with numbers, the last number highlighted,
  `hidden` objects sit under a cloth with a count badge, `remove` objects leave when tapped, `direction down` counts down.
- **FR-PRE-050** Prompts: single-line plain text where no scene is used (the plain `<p>` collapses newlines); numeric
  style prompts read correctly with " = ?" appended; emoji/Unicode glyphs are acceptable fallback visuals.

---

## 7. Feedback, scoring and mastery

- **FR-PRE-060** A question ends when the child answers (correct / wrong-answer) or times out (the shared 30 s countdown in
  `PracticeSession`); the mastery signal records `competencyId`, `grade` (level), `correct`, `timeMs`, `endReason`,
  `activityKey` (054: per-activity score).
- **FR-PRE-061** A wrong answer shows the correct answer and a hint from the entry's `feedback` array (one i18n key per
  option; `null` = generic) or the scene's `hints.wrong` / `misses[exactWrongAnswer]` (more specific wins). Hints
  name the likely misconception: off by one, first number said, spacing is not quantity, swapped neighbours, reversed order,
  "that does not fit here, try another way". No penalty beyond the signal.
- **FR-PRE-062** Mastery: levels follow the shared engine rule (80% threshold over a 20-attempt fast pass / 50-attempt rolling
  window; drops below 50%). The "4 of 5 advances, 2 in a row drops" rule discussed for pre-school and the "5 of 6" figure
  in earlier specs are **not** implemented. Counting to 10 with one-to-one correspondence is the mastery bar; 20 is a stretch.
- **FR-PRE-063** Introduce-only skills never gate. Parents see scores only for answered questions; passed/default-pass is
  chart-only.

---

## 8. English and French rules

- **FR-PRE-070** Every child-facing string ships en + fr together: prompts, options, captions, hints, aria labels, zone/card
  labels, skill titles and descriptions, topic intro text. Bank entries carry both `en` and `fr` (usually identical
  numeral/emoji options); app strings (`i18n/strings.ts`, `preschoolLabels.fr.ts`) hold the keys, and a key-parity test
  fails on a key present in only one language.
- **FR-PRE-071** French layouts tolerate ~30% longer text: wrapping labels, no fixed-width buttons, no text inside images.
- **FR-PRE-072** French speech uses `fr-FR`. The K topic is "Maternelle" in French; NS is "Sens du nombre".
- **FR-PRE-073** Wording rules by skill: use "left over" not "remainder"; "position words" avoid left/right; no mirror
  images in numeral activities; shape names limited to those taught (circle, square, triangle first); no "2D"/"3D" words
  in the solid activities.

---

## 9. Edge cases and things easy to forget

- Counting: Touch Once off-by-one distractors are n+-1 (skipped or doubled), not random; count-in-order wrong paths skip,
  repeat or swap a number; countdown includes 0.
- "Bigger number" uses one plain font and no size cues; "numeral twins" uses no mirrored or rotated glyphs; "shape hunt" has
  no tilted squares or diamonds; a tilted square is an orientation contrast only.
- A30 "which row has more": at L3 the visually longer row can have fewer items. Circle is a true 0-sides, 0-corners trick.
- `solid-match` / matching-style activities degrade to per-pair choice; a ladder still has distinct pairs per level.
- Ordering-template activities cannot run (that template has no presentation); K order tasks use `slot-order` instead.
- Non-gating: K-NS-16, K-MON, K-NT-2, K-FR-3, K-OP-8/9/10 never block progress; wording avoids x, / and fraction notation.
- A skill with several exercises in one competency (Count in Order -5 / -10) uses `WEIGHTS` so that score weight follows range.
- `layoutSeed` makes scatters stable: same question, same arrangement; a new run reshuffles by question seed.
- Plugin ids equal exercise keys equal URL slugs for 071-era activities; old `preschool-*` ids keep the prefix internally.
- Unknown scene type (newer subject than app): the question still plays through its text form and normal controls.
- Mic/motion are never required (clap-stomp-copy uses buttons); no recording (`show-me-how` is a sentence pick).
- Pre-reader support: icon tiles with aria-labels, replay button, picture fallback for any spoken prompt.
- A new K activity is not visible until it is linked in the syllabus and the extract/ids/check scripts pass.

---

## 10. Key decisions and rationale

- **Ladder of 3 levels per competency, one competency per activity group**: gives each skill its own score, syllabus row
  and progression instead of collisions on the original ten bullets; baseline ids kept so stored progress stays valid.
- **Everything is MC + scene**: new interaction types were added as scenes (data) rather than templates, so one
  renderer serves many activities, text fallback keeps older apps working, and answers stay a single string for
  `validateAnswer`/mastery signals.
- **Detailed syllabus over merged bullets**: 22 Numbers rows had repeated skills at different ranges; the detailed K list
  (16 NS skills in learning order, 2-4 activities each, easiest first) replaced merging and keeps each activity primary once.
- **No revision skill at K**: K is the lowest level; revision (and "default mastery") starts at G1 and was deferred.
- **Introduce-only labelling** for age-inappropriate gates (skip counting, bridging, equal groups, quarters, local money).
- **Determinism and seeds**: `layoutSeed` and authored variants keep tests exact and kids' replays stable.
- **No penalty, replay the truth**: young children learn from the demonstration of the right answer (frog hops, balance tips,
  rows line up), so wrong answers are explained, not punished.
- **Non-motion reward and replay audio** for accessibility; no recorded audio, no mic.
- **Existing ids append-only**: `ACTIVITIES`, exercise definitions and competencies are only appended.
- **Rules not implemented**: 4-of-5 / 2-miss level rule; handwriting canvas; recording; real drag-to-bins audio.

---

## 11. Code map

- `subjects/mathematics/packages/syllabus-content-p/src/` — `competencies.ts` (69 competencies), `index.ts` (`ACTIVITIES`,
  `pPlugins`, `pExercises`, `WEIGHTS`), `content.ts` (plugin definitions), `kFluencyContent.ts`, `contentK071.ts`,
  `activities/*.ts` (older per-activity banks), `banks/*.ts` (scene banks: `helpers`, `sceneBank`, `tapBank`, `buildSet*`,
  `slotOrder`, `shapeBoard`, `gridMoves*`, `measure*`, `countingSkills`, `countingFoundation`, `numberSenseK`, `numberTrack`,
  `teenNumbers`, `tenFrameActivities`, `ordinals`, `zero`, `conservation`, `partsOfDay`, `timeActivities`, `kMeaTimMonNt`,
  `k071*`, `kFluencyOps`...); `tests/` one test per activity plus `all-activities`, `syllabus-coverage`, `index`.
- `subjects/mathematics/packages/baseline-*` — the six original flat modules (10 competencies).
- `subjects/mathematics/src/{curriculum,exerciseDefinitions,pluginRegistry}.ts` — wiring (`"P"` to grade 1 wrapper,
  append-only lists); `src/syllabus/syllabus.generated.json` (+ `fr/`, `enrichment/`, `slugAliases.ts`); `tests/pkCoreCoverage.test.ts`.
- `app/packages/core/plugin-engine/src/types.ts` — `Scene` union and `QuestionPresentationResult`.
- `app/apps/web/src/activity-engine/` — `SceneView.tsx` (registry), `ActivityStage.tsx` (stage, replay, stickers, confetti),
  `scenes/*Scene.tsx` (ten renderers), `scene-kit/` (drag-tap, tray, slot, announce, reveal), `art/`, `sceneTiming.ts`,
  `seededLayout.ts`, `useFlash.ts`, `useReducedMotion.ts`.
- `app/apps/web/src/domain/curriculum/` — `syllabus.ts`, `syllabusSkills.ts`, `skillGroups.ts` (legacy merged skills),
  `subjectPaths.ts` (`p` to `k` redirect), `topics.ts`, `skillEnrichment.ts`.
- `app/apps/web/src/i18n/strings.ts`, `preschoolLabels.fr.ts`, `keyParity.ts` — en/fr keys.
- `docs/syllabus-detailed/K.md`.

---

## 12. Not built / open work and unresolved items

Open, owned elsewhere: the Touch Once manual check T144 (`specs/feature/077-remaining-tasks`); package rename `syllabus-content-p` to `-k` (057); a revision skill and
"default mastery" from G1.

Not built at K: handwriting canvas, voice recording, microphone/motion input, sound with mute control (only replay speech),
drag of days in the ordering template, "how many dots without flash" as a separate activity, line-drawing pairing.

Level 4/5 banks (section 5.11) are authored but unreachable in the app while `gradeCount` stays 3. Ladders in section 5 are taken
from the bank sources; the bank files remain the authority on exact item lists.

---

## 13. Sources

Consolidated from (historical ids): `017-baseline-mastery-tracking` (baseline tier), `045-preschool-first-release`
(A01-A21 laddered set), `055-merge-preschool-number-skills` (merged number skills, now legacy fallback),
`preschool-second-release` (A22-A50), `059-k-number-sense-complete` (16-skill NS topic), `070-maternelle-pk-core-activities`
(>= 3 ludic activities per PK-core skill, shared scene/accessibility rules). Also read: `052-syllabus-row-titles`,
`050-touch-once-redesign`, `057-detailed-syllabus-migration`, `062-pv-maternelle-activities`.
`051-preschool-scene-redesigns` (includes former 050 Touch Once).
Coverage rule: `domain/mathematics`.
