# Activity Engine and Exercise Plugins

**Status**: implemented
**Sources**: `specs/004-exercise-plugin-engine`, `026-web-domain-separation`, `034-ordering-activity-template`, `049-activity-engine`, `072-activity-plugin-catalogue` (section 15) (plus the scene vocabulary later added by 051 and the touch-once tap modes; plugin-facing parts of 002, 014, 029, 031, 054)
**Related domains**: `mastery-and-scoring` (what a `MasterySignal` becomes), `activity-formats-and-exercises` (which activity uses which template and its content), `seo-and-deployment` (subject module loading), `profiles-and-persistence` (where signals are stored), `i18n`.

## 1. Purpose and scope

Every practice activity is a **plugin** behind one stable, generic contract, so adding an activity needs no change to
the framework. The **activity engine** (in `apps/web`) draws a question as a declarative, animated **scene**
(counters, ten-frames, number lines, tap-the-group fields, lily-pad paths, drag/tap boards ...) with playful, no-blame
feedback, instead of emoji strings and plain buttons. Plugins and scenes are deterministic and testable; animation is
polish only and never affects generation, validation or scoring.

In scope: the plugin contract and registry; the six reusable plugin templates; the framework-free practice-session
domain layer (exercise registry, mixed-session composer, session rules); the scene vocabulary, canonical answer
encodings, renderers, stage and feedback behaviour. Out of scope: mastery maths, persistence formats, the content of
individual activities (see related domains).

## 2. Users and scenarios

Primary user: a child (pre-reader to Grade 6) practising a 10-question session. Secondary: a content author adding an
activity or a question bank entry; a developer adding a scene type.

| # | Scenario | Acceptance criteria |
|---|---|---|
| S1 | A child starts a session on one activity at a grade | Exactly 10 questions are generated; each is deterministic for its seed; the progress bar and "n of 10" show; a 30 s countdown runs per question. |
| S2 | A child selects several activities (mixed session) | 10 questions are split round-robin across the selections (no selection gets 0), then shuffled with the seed; each question still validates against its own plugin. A single-selection session is not shuffled. |
| S3 | The child answers a typed-number question | The equation shows as `<equation> = ?` (or its scene) with a number input and Submit; Submit is disabled when empty or during feedback. |
| S4 | The child answers a choice question | Options appear as buttons (or the scene's own controls); the pick is validated; correct gives confetti + "🎉" banner, wrong gives a gentle shake + "💛" banner naming the correct answer (in the page language). |
| S5 | The child answers inside a scene (tap a group, drag to slots, press Done) | The scene replaces the default answer controls and submits ONE string answer; the same validation and feedback path runs. |
| S6 | A question times out | The signal is recorded as a timeout (wrong), the correct answer is shown, and the session waits for the child to confirm "still here" before moving on, so an absent child does not burn through the session. |
| S7 | Reduced motion is on | No confetti, shake, pop-in, hop, or flash-hide timer; every element renders in its final state and the question is answerable without racing a clock. |
| S8 | An app build does not know a scene type (older app, newer subject) | The question degrades to its text form; it is still answerable with the default controls. |
| S9 | An author adds an activity | One new package + one manifest/definition entry; no edits to the framework or other packages. |

## 3. Entities and data shapes

### 3.1 Core contract (`@learncoreskills/plugin-engine`)

```ts
interface Question { id: string }                       // only field the engine relies on
interface PrintableQuestion { questionId: string }
interface Plugin<TQuestion extends Question = Question, TAnswer = unknown> {
  id: string;                         // unique in the registry
  competencyIds: string[];            // each must exist in the competency model
  generateQuestion(grade: number, seed: number): TQuestion;           // deterministic; throws on out-of-range grade
  validateAnswer(q: TQuestion, a: TAnswer): { correct: boolean };     // deterministic
  toPrintable?(q: TQuestion): PrintableQuestion;
  toPresentation?(q: TQuestion, lang?: "en" | "fr"): QuestionPresentationResult;  // lang default "en"
}
interface QuestionPresentationResult {
  presentation:
    | { kind: "equation"; equation: string; scene?: Scene }
    | { kind: "choice"; prompt: string; options: { id: string; label: string; icon?: string }[]; scene?: Scene };
  correctAnswer: number | string;     // number for equation, option id for choice
}
interface MasterySignal {
  competencyId: string;               // a Competency.id
  grade: number;                      // 1..competency.gradeCount, the grade generated at
  correct: boolean;
  timeMs: number;                     // non-negative integer
  timestamp: number;                  // epoch ms
  questionId: string;
  endReason?: "correct" | "wrong-answer" | "timeout";
  correctAnswer: number | string;
  submittedAnswer: number | string;   // "" for a timeout
  activityKey?: string;               // ExerciseDefinition.key; absent on legacy records = competency's default activity
}
```

Registry (`createRegistry(plugins, competencies): PluginRegistry`):
`getPlugin(id) -> Plugin | undefined` (never throws), `getPluginsForCompetency(id) -> Plugin[]` (`[]` if none),
`all() -> Plugin[]` (insertion order, a copy). `validatePluginRegistry(plugins, competencies) -> { valid, errors[] }` is a
pure function; error kinds: `{kind:"duplicate-plugin-id", id}` and `{kind:"unknown-competency-reference", pluginId,
competencyId}`. `createRegistry` throws ONE `Error("Invalid plugin registry: ...")` whose message lists every problem
(`duplicate plugin id: "x"`; `plugin "p" references unknown competency id: "c"`), joined by `; `.
`isValidGrade(competency, grade)`: `Number.isInteger(grade) && 1 <= grade <= competency.gradeCount`; pure, never throws.

### 3.2 Framework-side normalised shapes (`apps/web/src/domain/session/exerciseRegistry.ts`)

```ts
type Grade = "P" | 1 | 2 | 3 | 4 | 5 | 6;
interface NormalizedQuestion { raw: unknown; id: string; grade: Grade;
  presentation: QuestionPresentation; presentationFr?: QuestionPresentation;   // fr == en for plugins w/o French
  correctAnswer: number | string }
interface NormalizedSession { grade: Grade; questions: NormalizedQuestion[] }
interface ExerciseDefinition {
  key: string;              // stable UI/routing key (not a plugin or competency id)
  label: string; icon: string;
  pluginId: string;         // matches Plugin.id in the loaded subject
  competency: Competency;   // primary: grade-tier lookup, subjectId
  competencies: Competency[];       // all targets; always includes `competency`
  competencyLabels?: Record<string,string>;   // per-skill labels for multi-competency exercises
  weight?: number;          // relative size within its skill; used only if finite and > 0, else 1 (activityWeight)
  createSession(grade, seed): NormalizedSession;
  createMasterySignal(raw, correct, timeMs, timestamp, submittedAnswer, endReason?): MasterySignal;
}
```
`raw` keeps the plugin's own question so validation and `createMasterySignal` still receive the plugin's shape;
the engine is otherwise opaque to question/answer shapes (any plugin's own fields collapse to presentation + one
`correctAnswer`). The subject builds `NormalizedQuestion`s by calling `plugin.toPresentation(q)` (en) and
`plugin.toPresentation(q, "fr")` (fr, becomes `presentationFr`).

`QuestionPresentation` options may carry a decorative `icon` (aria-hidden). Grade `"P"` (pre-school tier) exists in the
framework `Grade`; template packages use `1..5` and a "P"-tier competency uses grade 1.

## 4. Functional requirements

### 4.1 Plugin contract (FR-PLUG)

- **FR-PLUG-001** A plugin has unique `id`, `competencyIds[]` (all existing in the competency model), `generateQuestion`, `validateAnswer`, optional `toPrintable`, optional `toPresentation`. A plugin lacking an optional method simply lacks the capability.
- **FR-PLUG-002** Difficulty is the trained competency's own `1..gradeCount` scale. `generateQuestion` throws for a grade outside it (first line: `isValidGrade`). Templates additionally throw `invalid grade: <g> (must be an integer in 1..5)` and `no content bank entries for grade: <g>` when the bank lacks that grade.
- **FR-PLUG-003** `generateQuestion` is deterministic: same `(grade, seed)` returns a deep-equal question. `validateAnswer` is deterministic. Each package uses its own local seeded PRNG (mulberry32, section 6.1); the PRNG module is deliberately duplicated per package, never shared.
- **FR-PLUG-004** Every answer yields a `MasterySignal` of the single shared shape regardless of plugin.
- **FR-PLUG-005** Registration is one static manifest/registry per subject, validated by `createRegistry`. Adding a plugin requires zero edits outside the new package and the manifest/definitions.
- **FR-PLUG-006** `toPresentation` feeds generic normalisation (section 3.2). French is produced alongside English.
- **FR-PLUG-007** Question and answer shapes are plugin-defined and opaque; question `id` has the form `${pluginId}-...` (templates: `${pluginId}-${grade}-${seed}`) because the framework finds a question's originating plugin by the `${pluginId}-` prefix. A plugin id must therefore never be a prefix-collision of another plugin's id plus `-`.
- **FR-PLUG-008** Plugins must be deterministic because question ids and signals are persisted; a non-deterministic generator breaks score attribution.

### 4.2 Plugin templates (FR-TPL)

Six factory packages in `subjects/mathematics/packages/template-*`: `multiple-choice`, `true-false`, `numeric-answer`,
`fill-in-the-blank`, `matching`, `ordering`. Each is its own package (95% coverage bar), depends only on
`plugin-engine` (no lateral dependency between templates), has `types.ts`, `factory.ts`, its own `rng.ts`, `index.ts`.
Each exposes `createXPlugin(config) -> { plugin, createSession(grade, seed), createMasterySignal(...) }`.

Common rules (all templates):
- **FR-TPL-001** Config: `{ pluginId (unique), competencyId, bank }`, with at least one bank entry per grade the competency spans. A bank entry carries `grade` (1..5) and bilingual `en`/`fr` content; content banks are the unit authors change.
- **FR-TPL-002** `generateQuestion(grade, seed)`: validate grade; filter the bank to that grade; `rng = createRng(seed)`; pick the entry with `randInt(rng, 0, n-1)`; `id = "${pluginId}-${grade}-${seed}"`. A question carries BOTH languages; the caller decides which to show.
- **FR-TPL-003** `createSession(grade, seed)`: rng from `seed`; 10 questions, each from `subSeed = floor(rng() * 0xffffffff)`.
- **FR-TPL-004** `createMasterySignal(question, correct, timeMs, timestamp, submittedAnswer, endReason?)` returns `{competencyId: config.competencyId, grade: question.grade, correct, timeMs, timestamp, questionId: question.id, correctAnswer, submittedAnswer, endReason?}` where `correctAnswer` equals the presentation's `correctAnswer`.
- **FR-TPL-005** Out-of-bank or non-integer grades throw; options/ids are stable across languages so an answer keyed by id is language-independent.

Per-template specifics:

| Template | Bank entry (per grade) | Question / presentation | Answer & validation |
|---|---|---|---|
| multiple-choice | `{grade, en:{prompt, options[], correctIndex}, fr:{...same}, scene?, feedback?}` | `choice`. Option ids are letters `a,b,c...` by index (see scene exceptions below); options shuffled with the rng (`shuffle(rng, ids)`), correctness tracked by id; `scene` is carried to the presentation. | answer = option id; correct iff `== correctOptionId` (scene exceptions below) |
| true-false | `{grade, en:{statement,isTrue}, fr:{...}, scene?, feedbackKey?}` | `choice` with options `true`/`false` labelled True/False (fr Vrai/Faux); optional display-only scene. | answer `"true"`/`"false"`; `correctAnswer = isTrue ? "true" : "false"` |
| numeric-answer | `{grade, en:{prompt}, fr:{prompt}, correctValue}` | `equation` (the prompt text); typed-number input. | answer is a number; correct iff `answer === correctValue` (strict) |
| fill-in-the-blank | `{grade, en:{promptWithBlank, answer}, fr:{...}}`; prompt contains exactly one `___` | `equation` (the prompt text), `correctAnswer = lang answer` | answer is a string; trimmed, case-insensitive exact match against the `en` OR the `fr` answer (validateAnswer has no locale, so a French answer is never marked wrong) |
| matching | `{grade, en:{pairs:[{left,right}...]}, fr:{...}}`, at least 2 pairs | Ids `l<i>` (left) and `r<i>` (right), stable across locales. Right options shuffled once per question, same order for both locales (shared `shuffleSeed = floor(rng()*0xffffffff)`); each left item gets the shuffled `rightOptions` and `correctRightId`. `toPresentation` surfaces only the first pair as a `choice` (prompt = left label, options = rightOptions). | `MatchingAnswer = Record<leftId, rightId>`; correct iff EVERY left maps to its right (all-or-nothing) |
| ordering | see 4.3 | `choice` over candidate orderings | see 4.3 |

multiple-choice scene handling (`resolveScene`):
- Entry scene types: `pick-group` (groups index-aligned with options), `count-path` (paths index-aligned with options), or any other engine `Scene` passed through untouched (language-neutral plain data; labels are i18n keys).
- `pick-group`: groups are turned into `{optionId, ...group}` listed in the question's shuffled order; `layoutSeed = seed >>> 0`; optional `allowSame/multi/reveal/prompts` pass through. With `allowSame` and one group fewer than options, the entry's LAST option takes the literal id `same` (answered via the scene's own "same" button).
- `count-path`: per-option `numbers` (and optional `noObject`) listed in shuffled option order; a `tap` entry becomes ONE path `{optionId:"tap", numbers: paths[0]}` plus `tap`, and the options stay the normal controls.
- Scenes that submit their own encoded answer use the option's English text as its id instead of letters: `build-set`, `slot-order`, `shape-board`, `grid-moves`, and `ten-frame` with `tapFill`. Validation then is scene-specific: `build-set` with a `target` (string, with `/` separating alternatives, or `{op:"sum"|"eq", value}`) uses `buildSetMatches`; `slot-order` uses `slotOrderMatches(answer, solution)` (ties allowed); `shape-board` uses `shapeTraceMatches` for mode `trace`, else `shapeBoardMatches`; `grid-moves` uses `gridMovesMatches` (simulation). Otherwise `answer === correctOptionId`.
- Optional per-option misconception feedback: `feedback` (index-aligned i18n keys; null/absent for the correct option) becomes `Record<optionId, key>`; the session UI shows that key, with `{picked}`/`{target}` params, under the generic banner when that wrong option was picked. `true-false` has a single `feedbackKey` shown when the entry is answered wrongly.

### 4.3 Ordering template (`template-ordering`)

- **FR-ORD-001** Generic: numbers, words or any labelled item. Order is defined by `correctPosition`, never by comparing labels, so duplicate display values are fine.
- **FR-ORD-002** Config `OrderingTemplateConfig { pluginId, competencyId, bank: OrderingContentEntry[] }`. `OrderingContentEntry { grade (1..5), direction: "ascending"|"descending", items }` with at least 3 items (fewer is no harder than a 2-option compare). `OrderingItem { id (unique in entry), label {en, fr}, correctPosition }`; positions in an entry are a contiguous 1..N. `direction` says whether position 1 is the smallest or the largest.
- **FR-ORD-003** `OrderingQuestion { id, grade, direction, en:{items:[{id,label}]}, fr:{items}, correctOrder: string[], choices: string[][], correctChoiceIndex }`. `en.items` and `fr.items` have the same shuffled order; `correctOrder` is the ids sorted by `correctPosition`.
- **FR-ORD-004** The shuffle (seeded; `shuffleSeed = floor(rng()*0xffffffff)`) must not equal the correct order: a degenerate result is re-shuffled (bounded at 1000 attempts). French items are the English shuffle mapped by id.
- **FR-ORD-005** Presentation (current behaviour): the framework presentation union has no "arrange" kind, so ordering renders as a **choice** of candidate orderings: `CHOICE_COUNT = 4` candidate lists = the correct order + up to 3 distractors drawn (seed-shuffled) from the unique set {presented (shuffled) order, reversed correct order, each adjacent-pair swap of the correct order}, then shuffled; option ids `c0..c3`, label = item labels joined by `, `. Prompt: ascending "Which list is in order from smallest to largest?" / fr "Quelle liste est rangée du plus petit au plus grand ?"; descending "...from largest to smallest?" / fr "...du plus grand au plus petit ?". `correctAnswer = "c<correctChoiceIndex>"`.
- **FR-ORD-006** `validateAnswer` accepts either the choice id string (correct iff `== "c"+correctChoiceIndex`) or an id array (correct iff identical length and element-wise equal to `correctOrder`): all-or-nothing, no partial credit.
- **FR-ORD-007** Why a template of its own: matching is a bijection between two sets, not a total order of one set; "number to rank" pairs were rejected as a workaround. The grade 1/2 ordering banks (e.g. `ordersNumbersTo1000`: G1 ascending 199/245/254, G2 descending 863/683/638/601) raise difficulty via item count and closeness of values.

### 4.4 Subject loading and the framework registries (FR-REG)

- **FR-REG-001** The framework imports no plugin statically. The subject module (`SubjectModule { subjectId, competencies, plugins, register() }`, `register` idempotent, no network) exposes `plugins` (already validated by `createRegistry` inside the subject's `register()`, so the app does not re-validate) and `exercises: ExerciseDefinition[]`. The subject module's `subjectId` must equal its manifest's or it is rejected.
- **FR-REG-002** `pluginRegistry` (`domain/session/pluginRegistry.ts`) is a read-through view over the loaded `math` module's `plugins`: empty (`getPlugin` undefined, `all()` `[]`) until the subject is `ready`.
- **FR-REG-003** `exercises` is a real array kept in sync with the loader by mutation (not a Proxy) so `Array.prototype` methods behave; it is empty until the subject has loaded. `getExerciseByKey(key)` throws `unknown exercise key: <key>`.
- **FR-REG-004** The mathematics subject composes its plugins from the `syllabus-content-g1..g6`, `-p`, `topic-kit`, `mental-*`, `baseline-*`, `number-sense-*`, `place-value-*` packages in `src/pluginRegistry.ts` and its definitions in `src/exerciseDefinitions.ts`.

### 4.5 Practice-session domain layer (FR-SES; `apps/web/src/domain/session`)

- **FR-SES-001** Session rules live in framework-free modules (no React): `practiceSession.ts`, `mixedSession.ts`, `exerciseRegistry.ts`, `pluginRegistry.ts`, `subjectLoader.ts`, plus `curriculum/*`. `PracticeSession.tsx` has no timer, validation or persistence logic; `usePracticeSession` is a thin React adapter (state, intervals, timeouts only).
- **FR-SES-002** Components never import `apps/web/src/storage/*`; persistence goes through the domain layer (`progress-store`'s `recordAnswer`, and the in-memory `progressCache.addSignal`). Components take subject/exercise identity as props; the offered subjects are data-driven.
- **FR-SES-003** `SESSION_LENGTH = 10`. `composeMixedSession(selections: {exerciseKey, grade}[], seed)`: throws if selections are empty, contain a duplicate key, or none match a loaded exercise. Selections are re-ordered to the `exercises` array order (not caller order). Allocation is round-robin one at a time (`allocateCounts`) until 10, so earlier-ordered selections get the remainder and none gets 0. Each exercise's `createSession(grade, seed)` is called with the SAME seed and its first `count` questions kept. One selection: returned as-is (no shuffle). Several: shuffled with a Fisher-Yates over a local mulberry32 seeded by `seed`. `NormalizedSession.grade` = the first ordered selection's grade (vestigial; each question carries its own grade).
- **FR-SES-004** `resolveExerciseForQuestion(raw, selections)`: the selection whose exercise `pluginId` satisfies `questionId.startsWith(pluginId + "-")`; falls back to `selections[0]` if none match.
- **FR-SES-005** `submitAnswer`: validate via the originating plugin's `validateAnswer(raw, answer)`; `timeMs = now - questionStartedAt`; build the signal with `endReason` `"correct"` or `"wrong-answer"`; then `persistSignal`: stamp `activityKey = exercise.key`, add to the in-memory cache immediately, and fire-and-forget `recordAnswer({childId, subjectId: exercise.competency.subjectId, competencyId, grade, questionId, correctAnswer, submittedAnswer, correct, timestamp, timeTakenMs, activityKey})`. A storage failure (unavailable, quota) is swallowed so practice never blocks.
- **FR-SES-006** Timeout: `QUESTION_TIMEOUT_MS = 30000`. A 100 ms tick computes `secondsRemaining = max(0, 30 - floor(elapsed/1000))`; at 30 s the timeout signal is recorded via `createMasterySignal(raw, false, 30000, now, "", "timeout")` and feedback `{correct:false, reason:"timeout"}` shows. The session then waits (`awaitingPresence`) for an explicit "I'm still here" confirmation (`continueAfterTimeout`) before advancing, resetting the clock to 30.
- **FR-SES-007** After a submitted answer: ignore further submits while feedback shows; feedback stays up `max(feedbackDelayMs = 1200, feedbackDelayFor(question))` ms, where `feedbackDelayFor = sceneFeedbackHoldMs(presentation)` (callers/tests may pin the delay), then the next question starts with a fresh clock, or `onComplete({correct, total: 10})` after the last. Timeouts count as not correct.
- **FR-SES-008** The live per-activity score shown in the session header ("Passed / Not yet" + `correct/total`) is `computeActivityScore(signals, competency, exercise.key, {isDefaultActivity})` and refreshes after every signal; display only.
- **FR-SES-009** Feedback text: correct "🎉 correct"; wrong "💛 incorrect, the answer is X"; timeout "⏱️ timeout, the answer is X", all `role="status"`. X is the raw number for an equation, or the correct option's LABEL (in the page language) for a choice, never a bare option id.
- **FR-SES-010** The page language picks `presentationFr` over `presentation` when fr and available.

## 5. Activity engine: scenes (FR-ENG)

Design decision: a **fixed, declarative scene vocabulary owned by the framework**, not per-activity rendering code.
A plugin's `toPresentation` may attach an optional `scene` to either presentation kind. A scene is plain JSON,
deterministic from the question (same seed gives a deep-equal scene), never code or markup, and language-neutral:
visible text inside scenes is an i18n key (`scene.*`) resolved by the app in en and fr; pictures are emoji or art keys.

### 5.1 General rules

- **FR-ENG-001** `Scene` is a discriminated union on `type` with ten members: `counters`, `ten-frame`, `number-line`, `pick-group`, `count-path`, `build-set`, `slot-order`, `shape-board`, `grid-moves`, `measure-compare`. All ten have registered renderers. Shared base `SceneBase { caption?, ariaLabel? }`: `caption` replaces a choice prompt next to the scene (or captions an equation scene); `ariaLabel` is an accessible name that includes displayed values; absent means the presentation text form is used.
- **FR-ENG-002** Scenes render through one registry `scene type -> renderer` (`SceneView.tsx`). A new activity that composes existing scene types needs no framework change; a new scene type is a framework change that serves many activities. `registerScene(type, renderer, {answering?})` / `unregisterScene` exist for extension and tests. A renderer receives `{scene, outcome: "pending"|"correct"|"wrong", reducedMotion, onAnswer?, onReady?, correctAnswer?}`.
- **FR-ENG-003** The text form (`equation` / `prompt`) stays mandatory: it is the fallback when `isSceneSupported(scene)` is false (type unknown or declared-but-unregistered) and the accessible label of the scene.
- **FR-ENG-004** *Answering scenes* replace the default answer controls; the child answers inside them via `onAnswer(string)`, which feeds the same `submitAnswer` path. Answering types: `pick-group`, `count-path` (unless `tap` is set), `build-set`, `slot-order`, `shape-board`, `grid-moves`, `measure-compare`, and `ten-frame` only when `tapFill` is set. All others are display scenes with the default controls beneath. They may receive `correctAnswer` to show the right choice after feedback.
- **FR-ENG-005** *Tap-gated* scenes (`counters` or `count-path` with `tap`): the default answer controls stay hidden while `outcome === "pending"` until the scene calls `onReady()` (all required taps made).
- **FR-ENG-006** Feedback: correct gives a canvas confetti burst (70 particles, 1.3 s, gravity 0.0012, 7 colours, fired once per question id) plus the scene's own celebration (bounce wave, frog hop) and a static `⭐⭐⭐` sticker row (`role="status"`); wrong or timeout gives the question card a gentle shake: no red flash, no blame wording. Every answer plays a soft chime (rising for correct, two low notes for wrong) from the shared stage, with a mute toggle (`scene.sound.on` / `scene.sound.off`) remembered per device; the toggle is the last focusable control in the stage, so it never changes the answer tab order. Wrong answers in several scenes name the mistake kindly (section 5.4).
- **FR-ENG-007** `prefers-reduced-motion: reduce` (`useReducedMotion`): no confetti, shake, pop-in, hop or flash timer; all elements in their final state. `useFlash(flashMs, reveal, reducedMotion)` hides flashed content after `flashMs` until feedback reveals it; under reduced motion it never hides.
- **FR-ENG-008** `ActivityStage` is re-keyed by question id so each question gets a fresh entrance animation and scene state. When speech synthesis exists it shows a 🔊 replay button reading the text form aloud (`en-US` / `fr-FR`; cancels any current utterance) for pre-readers. Interactive targets are `sk-target` (>= 44 px).
- **FR-ENG-009** Animation never touches generation, validation or mastery. Scenes are deterministic and JSON-serialisable; tests cover scene determinism per activity.
- **FR-ENG-010** `sceneFeedbackHoldMs(presentation)` = 0 except for a `count-path` scene: `2 * longestPath * 240 + 700 + 900` ms (`COUNT_PATH_HOP_MS = 240`, `COUNT_PATH_STUMBLE_MS = 700`, tail 900), so the frog animation finishes before the next question.

### 5.2 Display scenes

| Type | Fields | Rendering |
|---|---|---|
| `counters` | `groups[{emoji,count}]`, `operator? ("+"\|"-"\|"vs")`, `flashMs?`, `tap?`, `layout? ("row"\|"scatter"\|"clusters")`, `layoutSeed?`, `transform? ("spread"\|"squeeze"\|"add"\|"remove")`, `covered?` | Objects in trays of rows of five (so 6+ is countable at a glance), popping in one by one (70 ms stagger); operator chip between groups; an arithmetic scene ends with "= ?"; correct = bounce wave. `flashMs` hides objects after that time (subitizing) and restores them with feedback. `transform`/`covered` exist in the data model only; their animated renderer is not implemented. |
| `ten-frame` | `filled` (0..20 total), `emoji?`, `flashMs?`, `hidden?`, `tapFill?{target, prefilled?}` | One or two 5x2 frames (max 2 frames, 10 cells each) filled left to right, top row first. `flashMs` as above. `hidden` covers every cell after `filled` with a leaf that lifts after answering, showing `hidden` counters. `tapFill` is build mode (answering): tap an empty cell to add, tap an added counter to take back, press Done; counters already there (`prefilled`) stay; the frame never takes more than `target` (a full frame bounces softly, never errors); added counters use a second colour; submitted answer = counters ADDED (show 7 submits 7; fill to 10 with a there submits 10 - a). |
| `number-line` | `min,max,step, marked[], unknown?` | 600x140 SVG; ticks every `step` (ticks beyond 30 are skipped, so scenes should be a small window); hop arcs draw in turn (350 ms stagger) between `marked` values; a frog sits on the last known value; `unknown` shows "?" which turns into the value on feedback and the frog hops onto it when correct. |

### 5.3 Touch-once tap mode (`TapMode`, shared by `counters` and `count-path`)

`TapMode { tags: "numbers"|"none"; highlightLast?; target?; hidden?; direction?: "up"|"down"; remove? }`. The child taps objects (or stones) one at a time (each is a >= 44 px button); each tap says and shows its number once (`tags:"numbers"`), the last number glows (`highlightLast`: the number that tells "how many"). After `target` taps (default: all tappable objects / shown stones) the scene calls `onReady`. `counters`: the first `hidden` objects sit under a cloth with a count badge and counting starts after them; `direction:"down"` counts down from the total; `remove` makes a tapped object leave (fade with a strike) instead of being tagged; `layout` places them in a row (default), `scatter`ed over a field (seeded by `layoutSeed`), or two `clusters`. `count-path` in tap mode: ONE path (`paths[0]`) of stepping stones, the last `target` stones tapped in order, then a "?" stone awaits the answer controls; `direction:"down"` draws a countdown launch pad. It is not an answering scene.

### 5.4 Answering scenes and their answer encodings

Every answering scene submits ONE string, built and checked by shared pure helpers exported from plugin-engine
(`sceneAnswers.ts`) so scene and plugin always agree. Ids must not contain `,` `|` or `:`.

| Scene | Interaction | Answer string / helper | Correctness |
|---|---|---|---|
| `pick-group` | All groups' objects (`groups[{optionId, emoji, count, glyph?}]`) scattered without overlap in one larger field (stable via `layoutSeed`, `Math.floor` seed); tap an object to submit its group's `optionId` once. One large button per group underneath is the keyboard / screen-reader path. After answering, objects glide to one row per group paired one-to-one (35 ms stagger) with unpaired objects pulsing (reveal `pairing`, default; `align` lines up only; `none` stays scattered). Knobs: `allowSame` (extra "Same" button submitting literal `same`), `multi` (taps toggle, Done submits selected ids sorted and `,`-joined, `encodeIdSet`), `prompts[{emoji?,glyph?}]` exemplar cards above the field, `glyph` art key instead of emoji. | option id; multi: `encodeIdSet` (deduped, sorted, `,`) | `answer === correctOptionId` (multi: the id set equals) |
| `count-path` | One lane per option (`paths[{optionId, numbers:(number\|null)[], noObject?:number[]}]`), each a real button >= 76 px tall labelled with its numbers; pads share a column grid; `emoji` draws an object on each pad with the number beneath; `null` = object never touched (unlit), `noObject` pad indexes show a said number with no object. Numerals get a dot pattern up to 5 pads. Tap a lane: right lane = the frog hops pad by pad (240 ms/pad), lighting each number; wrong lane = the frog hops to where counting breaks and stumbles with a splash (a skipped number shows a ghost pad), a kind caption names the flaw (repeated, skipped, swapped, missed object, number said with no object), then the right lane plays. On timeout only the right lane plays. | option id | option id equals correct |
| `build-set` | Move counters between zones. `variant`: give, take, combine, split, deal, pair, sort, pay, sentence. `zones[{id, kind: pile\|plate\|tray\|bin\|basket\|hand\|person, capacity?, label?}]`, `emoji`, `items?[{id,glyph,zone}]` (initial placement), `target?`, `showCount?`, `layoutSeed`. Tap an object to send it to the next valid zone, tap a placed one to return it (drag works); one Done button submits. Wrong answers name what went wrong. | per-zone counts in declared zone order joined by `\|` (`encodeBuildSet`, e.g. `3\|2`); also used for pair (`pairs\|left`), sort (bin counts), pay (single total `7`) | `target` string (alternatives separated by `/`, e.g. `1\|4/4\|1`) or predicate `{op:"sum", value}` (sum of counts) / `{op:"eq", value}` (single count) via `buildSetMatches` |
| `slot-order` | Place cards in ordered slots. `variant`: strip, track, pattern, sky, size, chart (`columns` wraps slots into a grid, e.g. hundred-chart rows of 10). `slots[{id, fixed?, glyph?, label?}]` (some pre-filled), `cards[{id, glyph, label?, size? (~1-6), copies?}]`, `solution` (a `string[]`, or several arrays for ties), `background` (week, routine, sky, street, track), `hints{reversed,swapped,wrong}`, `misses` (exact wrong answer -> hint key, beats `hints`), `layoutSeed`. Tap a card then a slot (or drag); tap a filled slot to take the card back; Done submits. Wrong-answer hint order: `misses`, reversed (whole row back to front), two swapped, variant catch-all. | card ids in slot order `,`-joined, empty slot `_` (`encodeSlotOrder`, `mon,tue,_`) | equals any alternative in `solution` (`slotOrderMatches`) |
| `shape-board` | `mode`: `tap`/`hunt` (tap pieces or the `parts` of the one drawn piece), `trace` (tap `parts` in order), `sort`/`try` (put each piece in a bin; `try` shows what the solid does first), `match`/`inset` (bins drawn as the shape they must fit), `compose` (fill the bins = slots of a bigger shape). `pieces[{id, art, rotation?, x?, y?, label?, size? (default 72 px), tone? (0-4)}]` where `art` is a language-neutral key (`shape:rect:wide`, `solid:cone`, `vessel:tall`, `char:bear`), `parts[{id, kind: side\|corner\|curve}]`, `bins[...]`, `solution`, `single?` (one tap picks and submits), `allowNone?` (a None button), `hints/misses/ask/background/layoutSeed`. `tone` picks colour from five fills (#fca5a5 #93c5fd #fde68a #86efac #c4b5fd) so colour never gives the shape away. Each part tap counts aloud; a repeat says "already". Pictures come from the art module, never emoji. | tap/hunt: sorted ids `,`-joined, or literal `none` when empty (`encodeShapeTap`, `SHAPE_NONE`); trace: ids in tapped order (`encodeShapeTrace`); sort/match/inset/try: sorted `id:bin` pairs `,`-joined (`encodeShapeSort`); compose: `slot:kind` pairs where a piece's kind is its id minus trailing digits (`sq1`, `sq2` interchangeable) | tap/sort: equals the encoded `solution` (`shapeBoardMatches`: array = id set, record = id->bin); trace: `shapeTraceMatches` (order matters) |
| `grid-moves` | A small grid (`size{cols,rows}`) with a token. `mode`: `move` (arrow buttons hop one cell at a time), `route` (line up arrow cards, Go plays them, robot stops where the route ends), `paint` (tap cells to colour the model), `place` (put a toy on a cell, or copy a model tile by tile with a palette `tokens`). Fields: `start{cell, facing?}`, `goal` (cell or cells), `obstacles[]`, `model` (cell -> token), `tokens[{id, glyph}]`, `pad` (arrows offered, default U/D/L/R), `words` (`dir` = Up/Down/Left/Right, `fwd` = Up/Down/Back/Forward, right is forward), `marks` (cell -> art key), `hideGoal`, `maxMoves`, `hints/misses`, `layoutSeed`. Cell ids: row letter (`a` = top) + column number from 1 (`a1`, `c3`; `gridCellId`/`parseGridCell`); default start `a1`; default walker `char:robot`, goal `shape:star`. Wrong answers say why: hit the edge, bumped an obstacle, went past the goal, walked away, stopped short. | move/route: letters `U D L R` (plus `F`/`T` forward/turn) concatenated (`URRD`, `encodeGridMoves`); paint: sorted cell ids `,`; place: `cell:token` pairs (`encodeShapeSort`) | move/route: `simulateGridMoves` walks from start; correct iff the walk is not stopped (`wall`, `obstacle`, `invalid` all fail, a blocked move ends the walk where it stood) AND the end cell is a goal; ANY valid route counts; empty answer is wrong. paint: exactly the goal cells. place: with a `model` every tile matches it; else a single `cell:token` (no `,`) whose cell is a goal cell |
| `measure-compare` | Two big pictures `a`/`b` (`{id, art, value}`), `kind` (length, capacity, weight, duration, tool), `question` (more, less, longer, shorter, heavier, lighter, longer-time), `reveal` (`align`, `pour`, `tip` balance tilts toward the larger value, `race`, `apply` counts the same tool on each), `allowSame` (a tie button), `correctId`. Tap one, press Done. Reveal shows why; reduced motion jumps to the finished picture, which carries the same evidence. Picking "same" wrongly (or missing a real tie) gets its own hint first. | the option id as is (`a`, `b`, `same`; `encodeMeasureCompare`) | equals `correctId` |

Other helpers: `encodeTapCount(n)` (string of the tapped/filled count for tap-count answers); `decodeIdSet`, `decodeBuildSet`, `decodeSlotOrder`, `decodeGridMoves`.

Shared scene kit (`activity-engine/scene-kit`): `DoneButton`, `Slot`, `Tray`, `useAnnounce` (live-region announcements), `useDragTap` (tap-or-drag), `reveal`. Shared art (`activity-engine/art`): `Art` renders `ArtKey`s (shapes, solids, vessels, characters) with geometry helpers; colour contrast is unit-tested. Cross-scene tests cover accessibility and feedback behaviour for all scene types.

### 5.5 Accessibility and i18n rules for scenes

- Tap targets >= 44 px (lanes >= 76 px); every answering scene exposes a keyboard / assistive-technology path (large buttons, Done button, `role="group"` rather than `role="img"` so controls stay reachable; display-only scenes are one image labelled by `ariaLabel` or the text form).
- All visible scene text and hints are i18n keys with en and fr strings shipped together; scenes contain no literal text. Question banks carry both languages (`en` + `fr` fields); where a language is missing the English text is used.
- Wrong-answer hint wording is kind and specific (what went wrong), never blaming; the answer chime is the only sound, and the child can mute it.
- Colour is never the only carrier of meaning (e.g. shape `tone` is decorative and randomised).

## 6. Rules, formulas, constants

### 6.1 Seeded PRNG (identical in every template and in `mixedSession.ts`)

```ts
createRng(seed): state = seed >>> 0;
next(): state = (state + 0x6d2b79f5) >>> 0; t = state;
        t = Math.imul(t ^ (t >>> 15), t | 1);
        t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
        return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
randInt(rng, min, max) = min + floor(rng() * (max - min + 1))     // inclusive
shuffle(rng, items): Fisher-Yates from the end, j = randInt(rng, 0, i); non-mutating
```

### 6.2 Constants

| Constant | Value |
|---|---|
| Session length | 10 questions |
| Per-question timeout | 30 000 ms (100 ms tick) |
| Minimum feedback hold | 1200 ms (or scene hold if larger) |
| Count-path hop / stumble / tail | 240 / 700 / 900 ms |
| Count-path hold formula | `2 * longestPath * 240 + 700 + 900` |
| Counters pop stagger / pick-group pop / line-up stagger | 70 / 45 / 35 ms |
| Number-line hop stagger / max ticks | 350 ms / 30 |
| Ten-frame | 10 cells per frame, max 2 frames, `filled` 0..20 |
| Confetti | 70 particles, 1300 ms, 7 colours |
| Ordering choices | 4 (1 correct + up to 3 distractors) |
| Template grades | 1..5 (framework grade also allows `"P"` and 6) |

## 7. Edge cases and error states

- Out-of-range, non-integer grade, or bank without that grade: `generateQuestion` throws (templates, messages in FR-PLUG-002).
- Two plugins with one id, or a plugin naming an unknown competency: `createRegistry` throws one error listing all problems; `validatePluginRegistry` returns them without throwing.
- Subject not loaded: `pluginRegistry` and `exercises` are empty; `composeMixedSession` throws a clear error rather than hang when no selection matches a loaded exercise.
- Question with unmatched id prefix: attributed to `selections[0]`.
- Ordering shuffle equal to the correct order: re-shuffled; with fewer than 3 items the entry is invalid by contract.
- Timeout `submittedAnswer` is `""`; `endReason: "timeout"`; counts as wrong.
- Fill-in-the-blank is case- and whitespace-insensitive and accepts either language's answer.
- A learner may switch language mid-use; options keep the same ids and order in both languages.
- Storage write failure never blocks the loop; double submits during feedback are ignored.
- Duplicate display values in an ordering item list are fine (order is by `correctPosition`).
- A scene type unknown to the build degrades to the text form with default controls.
- Legacy signals without `activityKey` count for the competency's default activity.

## 8. Key decisions and rationale

- **One generic contract, opaque questions**: the engine knows only `id`; each package owns its shapes, so adding a plugin touches nothing else and plugins stay autonomous (share components, not logic or banks).
- **Local PRNG per package, duplicated deliberately**: no lateral coupling between packages; determinism is preserved even if one package changes.
- **Shared `MasterySignal` shape**: lets mastery/scoring consume any plugin uniformly; `activityKey` supports per-activity scores.
- **Domain layer without React** (spec 026): rules unit-testable without rendering; storage reachable only through the domain layer; no new user-facing behaviour from the refactor.
- **Declarative scene vocabulary instead of per-activity rendering code**: new activities are data; a new scene type benefits many. Scenes stay JSON so they are testable and serialisable.
- **Text form always mandatory**: graceful degradation across app/subject version skew and the accessible label.
- **Answering scenes submit one encoded string** with shared pure helpers: scene and plugin cannot drift; grid routes are validated by simulation so every valid route counts.
- **Ordering as choice-of-orderings**: the presentation union has no "arrange" kind, so ordering is rendered as a pick of candidate lists (distractors model common errors: unsorted presentation order, reversal, adjacent swap); drag-ordering scenes (`slot-order`) exist for activities that need hands-on arranging. `validateAnswer` still accepts a full id list.
- **No red flash / no confetti under reduced motion**: playful, no-blame feedback for small children; flash timers are never forced on reduced-motion users. The answer chime is not motion, so it plays regardless of reduced motion, unless muted.
- **Matching reduced to first pair in `toPresentation`**: the union has no multi-pair kind; callers needing the whole sequence iterate `question.en.pairs`.

## 9. Code map

- `app/packages/core/plugin-engine/src/`: `types.ts` (contract, `MasterySignal`, all `Scene` types, `TapMode`), `registry.ts`, `grade.ts`, `sceneAnswers.ts` (encodings/matchers), `index.ts`.
- `app/packages/core/subject-contract/src/`: `SubjectModule`, `SubjectManifest`, `isCompatible`.
- `app/apps/web/src/domain/session/`: `exerciseRegistry.ts`, `pluginRegistry.ts`, `practiceSession.ts`, `mixedSession.ts`, `subjectLoader.ts`, `subjectLoadState.ts`, `subjectsIndex.ts`.
- `app/apps/web/src/hooks/usePracticeSession.ts`; `app/apps/web/src/components/PracticeSession.tsx`.
- `app/apps/web/src/activity-engine/`: `ActivityStage.tsx`, `SceneView.tsx` (registry, `isAnsweringScene`, `isTapGated`, `registerScene`), `sceneTiming.ts`, `sceneTypes.ts`, `Confetti.tsx`, `useReducedMotion.ts`, `useFlash.ts`, `seededLayout.ts`, `scenes/*Scene.tsx` (ten renderers), `scene-kit/`, `art/`, `activityEngine.css`.
- `subjects/mathematics/src/`: `pluginRegistry.ts`, `exerciseDefinitions.ts`, `topicActivities.ts`; `packages/template-{multiple-choice,true-false,numeric-answer,fill-in-the-blank,matching,ordering}`; content banks in `packages/syllabus-content-g1..g6`, `-p`, `topic-kit`, and the per-skill `mental-*`, `baseline-*`, `number-sense-*`, `place-value-*` packages.

## 10. Sources

- `specs/004-exercise-plugin-engine`
- `specs/026-web-domain-separation`
- `specs/034-ordering-activity-template`
- `specs/049-activity-engine`
- Also drawn on: `specs/017-baseline-mastery-tracking` (presentation kinds), `specs/015-mixed-operations-grade-rename` (mixed-session composer), `specs/018-question-timeouts`, `specs/054-per-activity-scores`, `specs/050-touch-once-redesign` (tap mode), and the 051/070 scene work as implemented in code.

## 15. Standalone activity units and subject catalogues (merged from 072)

**Status**: implemented. Code: `app/packages/core/activity-kit` (interface, base, conformance, vendored to subjects),
`subjects/mathematics/activities/<id>/` (activity units), `subjects/mathematics/catalogue/` (catalogue),
`subjects/mathematics/playground` (preview). Decision record: ADR 0008 (activity folders and subject catalogue).
This section supersedes the earlier model where activities lived in topic packages, grade bundles
(`syllabus-content-p`, `-g1` ... `-g6`), shared `template-*`/`topic-kit` logic and hand-edited registries
(`pluginRegistry.ts`, `topicActivities.ts`, `exerciseDefinitions.ts`).

### 15.1 Goal and user value

Each activity is independent (almost deployable alone, testable alone); a subject is just a catalogue of topics and
activities. Adding an activity touches two places (the unit and one catalogue entry); moving or reordering touches one
(the catalogue). Children and parents must see no regression: same topics, activities, order, URLs, mastery.

### 15.2 Actors and scenarios

- **Activity developer**: runs one activity's tests from its own folder and plays it in the preview playground at every
  tier, in en and fr, with a fixed seed giving identical questions. A unit that breaks the interface (missing tier,
  missing fr string, non-deterministic generation) fails its tests with a message naming what is missing. Deleting any
  other activity does not affect it.
- **Curriculum maintainer**: edits only the catalogue to move, reorder or regrade an activity or change its competency
  reference rows; rebuild shows the new arrangement with no code change.
- **App**: reads each subject's catalogue and resolves activities by id; no hand-maintained activity list exists.
- **Shipping**: each activity carries its own version; a change validates only that activity plus the catalogue checks.
- **Starter**: a new activity is created from a starter with base wiring, en + fr string files and passing baseline tests,
  playable in the playground before any custom code, and appears on the site after one catalogue entry.

### 15.3 Functional requirements (current)

Activity unit
- Each activity is a self-contained folder `subjects/<subject>/activities/<activity-id>/` holding generation, answer
  checking, presentation/scene, `strings.en.json`, `strings.fr.json`, `activity.json` manifest and tests. Dropping the
  folder in is enough for discovery, build, tests and preview; no registry. To reach the site it needs a catalogue entry.
- Every activity implements one shared, versioned interface (identity, version, competency ids, tiers, generate, check,
  present, strings); it is the only contract with the app. Each declares its own version and the interface version it
  targets; an incompatible interface version is detected at build time (not at runtime).
- An activity may import only the activity kit, the plugin engine (types, scene encoders), shared UI components and
  relative paths in its own folder. No other activity, no subject code, no app code. Enforced by a lint/boundary check on
  every validation run (0 violations).
- Shared code is limited to (a) the **base activity**, owning session mechanics (question count, timing,
  question -> answer -> feedback flow, result reporting) which each activity extends, and (b) UI components. Question
  generation, answer checking and banks are never shared. One generator that used to feed many activities becomes one
  unit per activity. Generic scenes used by many activities (ten-frame, clock face, count path, number chart) become
  shared UI components in the shared core; single-use scenes stay in the activity.
- An activity may override base defaults (question count 1-30, time limit >= 0 where 0 = untimed) within base limits; a
  catalogue entry may override again per placement.
- `Math.random`, `Date` and globals are forbidden in `activities/**` (lint); use the seeded `rng` the base provides.
- A shared conformance suite (`runConformance(activity, { seeds = 20 })`) checks every activity: all declared tiers
  generate, same seed gives deep-equal output, correct answer validates, a known-wrong answer is rejected (when the
  format base can produce one), en/fr presentation has no missing keys, en and fr key sets are equal, `manifest.id`
  equals the folder name, interface version supported.
- A missing en or fr string fails activity validation; never a silent fallback to an id or the other language.
- Each subject has one preview playground that auto-lists every activity in `activities/` (catalogued or not); play at
  any declared tier, in en or fr, with a chosen seed, without the full site.

Catalogue
- One declarative JSON catalogue per subject (format not mathematics-specific): topics, activities per topic by id,
  level/grade, competency reference ids, ordering, per-entry settings, topic en + fr text. Outside `activities/` a
  subject holds only the catalogue and catalogue-level content, no generation or checking logic.
- Automatic catalogue validation fails with a message naming the entry for: unknown activity id, unknown competency id,
  unknown reference row, tier outside the activity's declared tiers, duplicate ordering, missing en/fr text.
- Validation can run for a single activity, the catalogue alone, or everything
  (`scripts/validate.ps1 -Repo mathematics -Activity <id>`).
- The app builds subject/topic/activity structure from catalogues and resolves by id. Activity ids, competency ids,
  skill ids and URLs are preserved, so stored progress and mastery are unchanged. Removing a catalogue entry keeps
  children's progress; the activity just stops being offered.
- Activities remain bundled at build time (no runtime download; client-only, no backend).
- Agent/skill docs that say where activities live (activity-implementer, activity-qa, activity-sweep) use the new layout.

### 15.4 Data model

**Activity manifest** (`activities/<id>/activity.json`)

| Field | Type / rules |
|---|---|
| `id` | kebab-case; equals folder name; unique in subject; equals legacy plugin id / syllabus slug |
| `version` | semver; bumped on behaviour change |
| `interfaceVersion` | integer; must be supported by activity-kit `INTERFACE_VERSION` |
| `format` | `"choice"`, `"numeric"` or `"scene"` (which answer-format base it extends) |
| `competencyIds` | string[] (>= 1), each in the subject's competency pool |
| `tiers` | integer[] (>= 1) within each competency's own 1..gradeCount scale |
| `icon` | emoji or art key |
| `defaults` | `{ questionCount?, timeLimitMs? }` within base limits |
| `settings` | optional JSON Schema fragment for settings a catalogue entry may pass (e.g. `range`, `variant`) |

Strings: flat key -> string maps with identical key sets in en and fr; `label` (activity name) required; no user-facing
text in `index.ts` or `activity.json`.

**Authoring API** (`index.ts` default export):
`defineActivity({ manifest, strings: {en, fr}, generate(tier, rng, settings), check?(question, answer), present(question, t) })`.
`generate` returns JSON-serialisable question data; `present` returns `{ prompt, scene?, options?, correctAnswer }`
using `t(key, vars)` bound to the activity's own strings. `check` is optional for choice/numeric (base derives it).

**Runtime shape**: `ActivityModule extends Plugin` plus `manifest`, `strings`,
`createSession(tier, seed, opts?) -> { grade, questions }` and
`createMasterySignal(q, correct, timeMs, timestamp, submitted, endReason?) -> MasterySignal`;
`SessionOptions = { questionCount?, timeLimitMs?, settings? }`. Base guarantees: `generateQuestion(grade, seed)` is
deterministic, throws for a tier not in `manifest.tiers`, stamps `id`, `grade`, `competencyId`; `createSession` returns
exactly `questionCount` questions (precedence: entry override, manifest default, base default 10) with seeds derived
from the session seed; `toPresentation(q, lang)` throws on a missing key; `createMasterySignal` returns the shared shape.

**Catalogue** (`catalogue/`):
- `subject.json`: `subjectId` (matches `SubjectModule.subjectId`), `catalogueVersion`, `levels[] {id, ageBand, gating,
  order}` (K, G1..G6), `topics[] {code (unique, e.g. NS, PV, OP), order, title{en,fr}, intro{en,fr}}`.
- `<level>.json` (one per level, to keep diffs small): `level` (a `levels[].id`), `skills[]` with `id` (unique across
  the catalogue, e.g. `G1-NS-3`, preserved from the syllabus), `topic` (a topic code), `order` (unique per level+topic),
  `competencyId`, `referenceRows` (ids in the competency reference), `title`/`description` `{en,fr}` non-empty,
  `prerequisites` (skill ids), `activities[]`.
- Entry: `activity` (discovered id), `role` (same enum as the legacy syllabus, e.g. `primary`), optional
  `status`/`decision` (`built`, `KEEP`, `REDESIGN` ... for the activity sweep), `order` (unique per skill), optional
  `tier` (in the activity's `tiers`), `settings` (validates against the activity's schema), `overrides
  {questionCount?, timeLimitMs?}`.
- Relationships: Subject 1-* Topic; Level 1-* Skill; Skill *-1 Topic; Skill 1-* Entry; Entry *-1 Activity. The
  competency reference stays the source of truth for competency ids; the catalogue references, never redefines them.

### 15.5 Validation states and edge cases

| Condition | Result |
|---|---|
| folder != manifest.id, bad manifest, incompatible `interfaceVersion` | activity invalid; conformance fails; build fails only if a catalogue entry references it |
| entry references unknown activity / competency / reference row / tier | catalogue invalid; build fails naming level/skill/entry |
| activity discovered but unreferenced | "unlisted" warning (playground only, not shipped to site pages) |
| en/fr key mismatch | activity invalid |

- The same activity may appear in two entries (e.g. two grades with different settings); each entry's settings must be
  within the activity's declared range.
- A broken unit dropped in affects only itself until it is catalogued.

### 15.6 Key decisions

- One unit per activity (not per generator); common session behaviour is written once in the base.
- Activities folder lives inside each subject; the base, interface and shared UI stay subject-independent in the core.
- Standalone mode is one shared playground per subject that auto-discovers units, not per-activity dev servers.
- The contract evolves the existing `Plugin`/`MasterySignal` rather than replacing them, so old progress stays valid.
- The catalogue is the evolved syllabus JSON (replaces the generated syllabus JSON as source of subject structure).
- Folder (not npm package) per activity: independent tests and versioning without per-activity publishing.

### 15.7 Success criteria

100% of mathematics activities test from their own folder and play in the playground; 0 activity-to-activity or
activity-to-subject dependencies; built site pages, order and URLs identical before/after; stored progress shows
identical mastery for all competencies in a test profile; validating one activity takes under a minute without
re-running others; 0 hand-maintained activity registries. Out of scope: new activities or redesigns, runtime remote
plugin loading, non-mathematics content.
