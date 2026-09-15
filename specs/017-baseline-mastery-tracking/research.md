# Phase 0 Research: Baseline (Pre-School) Tracked Mastery Tier

No `NEEDS CLARIFICATION` markers remained in the Technical Context — every open product question
was resolved directly with the user during `/speckit-specify` and `/speckit-clarify`, and the
constitution conflict they surfaced was resolved via a `/speckit-constitution` amendment (v1.7.0)
before this plan started. The items below are the technical decisions made while grounding the plan
in the actual `../app` codebase.

## Decision: three distinct "grade" concepts already exist — only one needs widening

**Decision**: `Competency.targetGrade` (and everything downstream of it: `ChildProfile.currentGrade`,
`useChildGrade`, `GradeSelector`, `computeMathematicsAreaProgress`'s `currentGrade` parameter) widens
from `1 | 2 | 3 | 4 | 5` to `"P" | 1 | 2 | 3 | 4 | 5`. Nothing else changes.

**Rationale**: The codebase already has three separate things called "grade", and this feature only
touches one of them:
1. `Competency.targetGrade` / profile `currentGrade` — which numbered tier a competency belongs to,
   and which tier a parent is currently viewing. This is the one the spec's Clarifications are
   about (baseline becomes a selectable value here, reusing "P").
2. `Competency.gradeCount` + the `grade` parameter of `Plugin.generateQuestion(grade, seed)` /
   `computeGradeMastery(signals, competencyId, grade)` — a per-competency internal difficulty index
   from `1` to `gradeCount`. Baseline competencies set `gradeCount: 1`, so this index is always `1`
   for them; no type change needed, `computeCompetencyMastery` already does
   `Array.from({ length: competency.gradeCount }, (_, i) => computeGradeMastery(..., i + 1))`
   (`packages/core/mastery-engine/src/competency-mastery.ts:15-17`), which works correctly for
   `gradeCount === 1` with zero modification.
3. `PracticeSessionSelection.grade` / `exercises.ts`'s `Grade` type — the difficulty level a child
   picks per exercise in `GradePicker`, fed straight into the plugin's `generateQuestion`. Same
   concept as (2), scoped to session composition. Baseline exercises always use `grade: 1` here too;
   no type change needed.
Conflating these while researching this feature was the main risk; keeping them explicit here is
why only (1) appears in the Project Structure changes.

**Alternatives considered**:
- Model baseline as `targetGrade: 0` instead of a new `"P"` literal: rejected — `"P"` already has
  public-facing meaning (`skillsFrameworkTierLabels.P`, spec 013), and `0` invites off-by-one bugs
  anywhere code does `grade - 1` array indexing (e.g. `GradeSelector`'s `GRADES` array, radar area
  filtering). A string literal wired through a widened union is no harder to implement and removes
  that failure mode entirely.

## Decision: no changes to `@learncoreskills/plugin-engine` or `@learncoreskills/mastery-engine`

**Decision**: All six new packages implement the existing `Plugin<TQuestion, TAnswer>` contract
as-is. `TAnswer` is already generic per plugin (`packages/core/plugin-engine/src/types.ts:33`), so a
plugin whose answer is a chosen option id (`string`) rather than a `number` needs no contract change.
`MasterySignal`, `computeGradeMastery`, and `computeCompetencyMastery` are untouched.

**Rationale**: Principle V forbids a new exercise requiring changes to the core engine or any other
plugin. The actual limitation blocking non-numeric baseline answers turned out to live entirely in
`apps/web` (`exercises.ts`'s `NormalizedQuestion` hardcoding `correctAnswer: number`, and
`PracticeSession.tsx` calling `Number(answer)` — see next decision), not in `plugin-engine` itself.

**Alternatives considered**:
- Add an `answerFormat` field to the `Plugin` contract itself: rejected — unnecessary, since
  `TAnswer` already lets each plugin define its own answer shape; the missing piece was purely the
  app's one-size-fits-all normalization layer.

## Decision: generalize `NormalizedQuestion` with a `presentation` field (`equation` | `choice`)

**Decision**: `NormalizedQuestion` (`apps/web/src/exercises.ts`) gains a `presentation` field:

```ts
type QuestionPresentation =
  | { kind: "equation"; equation: string }
  | { kind: "choice"; prompt: string; options: { id: string; label: string }[] };
```

`correctAnswer` becomes `number | string` (numeric for `equation`, the correct option's `id` for
`choice`). The four existing exercises are updated to emit `{ kind: "equation", equation }`
unchanged in behavior and appearance. `PracticeSession.tsx` branches on `presentation.kind`: the
existing numeric `<input type="number">` form for `"equation"`, and a row of tappable option buttons
for `"choice"` (submitting the tapped option's `id` as the answer, validated by
`plugin.validateAnswer` exactly as the numeric path validates `Number(answer)` today).

**Rationale**: This is the minimal change that lets every one of the ten baseline skills fit through
the existing session/mastery pipeline unchanged:
- **counting-quantities** (count to 20, subitize to 5) and **concrete-addition-subtraction** reuse
  `"equation"` as-is — the "equation" string is emoji objects instead of digits/operators (e.g.
  `"🍎🍎🍎 + 🍎 = ?"` or `"🍎🍎🍎🍎🍎🍎 = ?"`), answer is still typed as a number. No new presentation
  kind needed for these two modules.
- **comparing groups** (part of counting-quantities), **digit recognition** (part of
  counting-quantities), **direct-comparison**, **calendar-time-basics**, **shape-recognition**, and
  **positional-language** all use `"choice"` — each question is "which of these labeled options is
  correct", a natural fit for a small (2-4) fixed option set, deterministically generated and shuffled
  per `(grade, seed)` same as any other question field.
Only two presentation kinds are needed for all ten skills — no per-module bespoke UI.

**Alternatives considered**:
- A fully generic "renderer" plugins supply themselves (e.g. a render function per plugin): rejected
  as much larger surface area than the spec requires, and it would blur the plugin-engine's existing
  "opaque beyond `Question.id`" contract (`plugin-engine/src/types.ts:1-2`) by pushing rendering
  concerns into packages that today only do generation/validation.
- Keep `correctAnswer: number` and encode a `"choice"` answer as the option's index: rejected — an
  index is not stable if `options` order changes for any reason (e.g. future shuffling), whereas the
  option's own `id` is unambiguous and mirrors how `Question.id` already works.

## Decision: baseline visuals are emoji/Unicode glyphs, no new asset pipeline

**Decision**: Objects, shapes, and scenes needed for baseline questions (e.g. counted objects, the
four named shapes, day-part icons) are rendered as emoji/Unicode glyphs chosen deterministically by
each package's own generator, the same lightweight approach `exercises.ts` already uses for exercise
icons (➕➖✖️➗) and `PracticeSession.tsx` uses for feedback (🎉💛).

**Rationale**: No image/asset pipeline exists anywhere in `apps/web` today; introducing one would be
a large, unrequested addition. Emoji glyphs are plain string data, so they stay fully compatible with
Principle VI (deterministic generation — the glyph choice is just another generated field) and
Principle VII (not baked in as a hardcoded UI string separate from the data model — the glyph/label
pair travels with the question same as any other generated content).

**Alternatives considered**:
- SVG icon set bundled into `apps/web`: rejected as unnecessary scope for a v1 — emoji already cover
  every needed concept here (fruit/counters, ▲■●▭ shapes, 🌅🌞🌆🌙 day parts) legibly across the
  target platforms.

## Decision: ten competency ids, mapped to existing mathematics radar areas

**Decision**: New competency ids follow the existing `math.<areaKey>.<qualifier>` convention
(`getMathematicsAreaForCompetency`, `apps/web/src/curriculum.ts:112-116`, splits on `.` and matches
the second segment against `mathematicsAreas`):

| Skill (from spec FR-002) | Competency id | Area | Module (plugin) |
|---|---|---|---|
| Counts objects to 20 | `math.number-sense.baseline-counting` | number-sense | counting-quantities |
| Subitizes to 5 | `math.number-sense.baseline-subitizing` | number-sense | counting-quantities |
| Recognises digits 0-9 | `math.number-sense.baseline-digits` | number-sense | counting-quantities |
| Compares two groups | `math.comparing-ordering.baseline-groups` | comparing-ordering | counting-quantities |
| Adds/subtracts with objects | `math.addition.baseline-concrete` | addition | concrete-addition-subtraction |
| Direct comparison (length/weight/capacity) | `math.measurement.baseline-comparison` | measurement | direct-comparison |
| Order of the day | `math.time.baseline-day-order` | time | calendar-time-basics |
| Days of the week | `math.time.baseline-days-of-week` | time | calendar-time-basics |
| Names basic shapes | `math.geometry.baseline-shapes` | geometry | shape-recognition |
| Positional language | `math.geometry.baseline-position` | geometry | positional-language |

Every area used (`number-sense`, `comparing-ordering`, `addition`, `measurement`, `time`,
`geometry`) already exists in `mathematicsAreas` (`curriculum.ts:79-109`) — none needed adding, and
this directly implements the spec's positional-language-folds-into-geometry clarification.

**Rationale**: Reusing the existing area list means `computeMathematicsAreaProgress` and the radar
components need zero changes beyond the `currentGrade` type widening (decision #1) — the area
lookup, averaging, and "not-applicable-at-grade" logic are all already generic over whatever
competencies exist at whatever `targetGrade` is selected.

**Alternatives considered**:
- One competency per module (6) instead of one per skill (10): rejected — contradicts spec FR-002
  (all ten skills individually tracked) and FR-012 (a baseline skill and its Grade-1 counterpart must
  be distinct competencies); the existing `Plugin.competencyIds: string[]` already supports one
  plugin covering several competencies, so nothing is gained by collapsing them.
- A single `math.addition.baseline-concrete` split into separate addition/subtraction competencies:
  rejected — the spec's skill list (FR-002) states this as one bullet ("adds and subtracts small
  quantities with objects"), i.e. one skill, so it stays one competency; the module still generates
  both addition- and subtraction-style questions for it, same as how `mental-subtraction` is its own
  competency distinct from `mental-addition` today for the analogous Grade 1-5 skill.

## Decision: baseline is a soft, non-blocking prerequisite via the existing `prerequisiteIds` field

**Decision**: `math.addition.baseline-concrete` is added as a soft `prerequisiteIds` entry on
`mentalAdditionCompetency` and `mentalSubtractionCompetency` (alongside the addition→subtraction
soft prerequisite spec 014 already established). No other Grade 1-5 competency gains a
baseline prerequisite in this feature, since only the concrete-addition-subtraction skill has an
obvious same-topic Grade-1 counterpart today.

**Rationale**: Directly implements FR-006's "recommended starting content, never a hard gate" using
a mechanism that already exists and is already documented as "a soft recommendation signal only —
MUST NEVER be treated as a hard gate by any consumer" (`competency-model/src/types.ts:18-20`). No new
concept, no new consumer-side gating logic to write or to accidentally get wrong.

**Alternatives considered**:
- A new "recommended tier" flag or field: rejected — `prerequisiteIds` already means exactly this,
  and adding a parallel mechanism for the same idea would violate the "no separately-maintained
  parallel system" spirit of Principle III.

## Decision: `GradePicker`'s per-exercise grade `<select>` is left as-is for `gradeCount: 1` modules

**Decision**: No change to `GradePicker.tsx`. For a baseline exercise, `grades` evaluates to `[1]`
and the existing `<select>` renders one option, "Grade 1".

**Rationale**: No functional requirement calls for hiding a single-option control, and the component
is already fully data-driven off `competency.gradeCount` — handling `gradeCount: 1` as a special case
would be UI polish outside this feature's FRs, not a correctness gap. Flagging it here so it isn't
mistaken for an oversight during implementation review.

**Alternatives considered**:
- Hide the grade `<select>` entirely when `gradeCount === 1`: deferred, not rejected — a reasonable
  follow-up UI polish item, but not required by any FR/SC in spec.md.
