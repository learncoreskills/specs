# Phase 1 Data Model: Mixed-Operation Practice Sessions & Grade Rename

## 0. Disambiguating three "grade"-shaped numbers

This feature makes the product use the word "Grade" for **two** existing 1–5 concepts that were
previously named differently, and there is a **third**, pre-existing, already-correctly-named
"grade" concept that must not be confused with either. All three coexist after this change and
MUST stay visibly distinct (spec.md FR-010):

| Concept | Type/field (after this change) | What it means | Set by | Persisted per child? |
|---|---|---|---|---|
| **Grade** *(renamed from "tier")* | `GradeMastery.grade`, exercise packages' `Grade` type, session selections | The 1–5 difficulty rung a child is currently practicing **for one specific operation** (addition/subtraction/multiplication/division) | Chosen per-operation in the practice-session picker (manually, exactly as "tier" is chosen today) | Yes, indirectly — every answered question's `MasterySignal.grade` is stored |
| **Target Grade** *(renamed from `Competency.level`)* | `Competency.targetGrade` | A fixed, hardcoded classification of *which curriculum year a whole competency belongs to* — used only to filter the progression radar chart | Hardcoded in `curriculum.ts` content (currently `1` for all four math competencies) | No — static source content, never serialized |
| **Current Grade** *(pre-existing, unchanged)* | `ChildProfile.currentGrade` | The child's own real-world school grade, as entered by a parent | Parent, via profile settings (012-progression-radar-chart) | Yes — part of the child profile record |

`radar/mathematicsRadar.ts` compares the second and third of these (`c.targetGrade ===
currentGrade`) — that comparison's *meaning* is unchanged by this feature; only `Competency.level`'s
name changes to `targetGrade`.

## 1. Renamed entities (behavior unchanged, name/shape only)

### Grade (was `Tier`)
- Exported from each exercise package (`mental-addition`, `mental-subtraction`,
  `mental-multiplication`, `mental-division`) and from `apps/web/src/exercises.ts`.
- `export type Grade = 1 | 2 | 3 | 4 | 5;` (was `Tier`).
- Every question/session interface's `tier` field becomes `grade` (e.g.
  `AdditionQuestion.grade`, `AdditionSession.grade`, and the equivalents in the other three
  packages).
- `generateQuestion(tier, seed)` → `generateQuestion(grade, seed)` on the `Plugin` contract
  (`@learncoreskills/plugin-engine`) and on every concrete plugin's `createSession`.
- `isValidTier(competency, tier)` (plugin-engine, exported) → `isValidGrade(competency, grade)`.
  Each exercise package's own private, unexported `isValidTier(tier: number)` helper →
  `isValidGrade(grade: number)` — same name after rename, but keep in mind (per research.md #1)
  these are two structurally different, independent functions today; renaming both to the same
  new name doesn't merge them, they still live in separate packages.

### Competency.tierCount → Competency.gradeCount
- `@learncoreskills/competency-model`'s `Competency.tierCount: number` → `gradeCount: number`.
  Same meaning ("how many grades this competency exposes", currently always 5) — renamed for
  consistency now that the underlying scale is called Grade.
- `validate.ts`'s `"invalid-tier-count"` error kind → `"invalid-grade-count"`.

### Competency.level → Competency.targetGrade
- `@learncoreskills/competency-model`'s `Competency.level: 1|2|3|4|5` → `targetGrade: 1|2|3|4|5`.
  Same meaning (see §0 table). `validate.ts`'s `"invalid-level"` error kind →
  `"invalid-target-grade"`.
- Sole production consumer: `apps/web/src/radar/mathematicsRadar.ts`'s
  `c.level === currentGrade` → `c.targetGrade === currentGrade`.

### GradeMastery (was `TierMastery`)
- `@learncoreskills/mastery-engine`'s `TierMastery` interface → `GradeMastery`, its `tier: number`
  field → `grade: number`. Same meaning/threshold rules (§3 of spec 003, unchanged).
- `CompetencyMastery.tiers: TierMastery[]` → `CompetencyMastery.grades: GradeMastery[]`.
- `computeTierMastery(signals, competencyId, tier)` → `computeGradeMastery(signals, competencyId,
  grade)`. Same filtering/threshold/window logic, verbatim — only names change.
- Consumers needing a mechanical update: `computeCompetencyMastery` (iterates
  `competency.gradeCount`, calls `computeGradeMastery`, builds `{ ..., grades }`),
  `apps/web/src/components/parent/AdvancementReport.tsx` (`mastery.tiers.every(...)` →
  `mastery.grades.every(...)`), `packages/core/daily-practice` (below).

### DailySessionBlock / daily-practice internals
- `DailySessionBlock.tier: number` → `.grade: number`.
- `GenerateDailySessionOptions.forcedTier?: number` → `.forcedGrade?: number`.
- Internal helpers renamed for consistency (not part of the package's public contract, but keep
  paired with their doc comments so the "swing" allocation logic stays legible):
  `deriveCurrentTier` → `deriveCurrentGrade`, `clampSwingTarget`'s `tierCount`/`currentTier`
  parameters → `gradeCount`/`currentGrade`, `selectSwingTiers` → keeps its name but its
  `currentTier`/`tierCount` locals → `currentGrade`/`gradeCount`, `CURRENT_TIER_BLOCK_COUNT` →
  `CURRENT_GRADE_BLOCK_COUNT`.
- No behavioral change: still 3 blocks at the current grade + 2 "swing" blocks chosen by the same
  not-started/not-mastered/mastered rule.

### MasterySignal.tier → MasterySignal.grade (the one persisted field)
- `@learncoreskills/plugin-engine`'s `MasterySignal.tier: number` → `.grade: number`. This is the
  **only** renamed field that is ever written to `localStorage` or an export file — see §2.

## 2. Migration: `MasterySignal.grade` (persisted data)

### 2a. Live localStorage (`mastery-signals` key, unversioned)

New helper in `apps/web/src/storage/masterySignals.ts`:

```
function migrateStoredSignal(raw: unknown): MasterySignal {
  // raw is a parsed JSON object. Pre-rename records have `tier`, no `grade`.
  // Post-rename records have `grade` already. Idempotent either way.
}
```

Applied to every element inside `readMasterySignals` right after `JSON.parse`. Detection rule: an
object with a numeric `tier` property and no `grade` property is pre-rename → copy `tier`'s value
into `grade`, drop `tier`. An object that already has `grade` (or lacks `tier` entirely — shouldn't
happen, but must not throw) passes through unchanged. `appendMasterySignal`/`writeMasterySignals`
need no migration-side change — going forward every `MasterySignal` they're given already has
`grade` (once every exercise package's `createMasterySignal` is updated per §1), so new records are
written in the new shape directly.

### 2b. `@learncoreskills/child-export` file format

- Add `ChildExportFileV3` (`types.ts`): identical to `ChildExportFileV2` except
  `masterySignals: MasterySignal[]` now carries the new `MasterySignal` shape (`.grade`, not
  `.tier`). `CURRENT_SCHEMA_VERSION` becomes `3`.
- Add a `migrations.ts` step `{ fromVersion: 2, migrate: (v2) => ({ ...v2, schemaVersion: 3,
  masterySignals: v2.masterySignals.map(({ tier, ...rest }) => ({ ...rest, grade: tier })) }) }`,
  registered alongside the existing `1 → 2` step so `parseChildExport`'s existing migration-chain
  loop (`parse.ts`) carries a v1 file all the way to v3 (v1 → v2 → v3) with no change to that loop
  itself.
- `serialize.ts`'s `serializeChildExport` return type becomes `ChildExportFileV3`; its body is
  otherwise unchanged (still passes `masterySignals` through as given — the caller,
  `apps/web/src/io/exportChild.ts`, already reads already-migrated, `grade`-shaped signals via
  `readMasterySignals`).
- `parse.ts`'s `isValidShape` continues to only check `Array.isArray(candidate.masterySignals)` —
  no new deep validation of `grade` vs `tier` inside each signal is required, since the migration
  chain guarantees the shape by the time `isValidShape` runs.
- New fixture `tests/fixtures/v3.json`, alongside the existing `v1.json`/`v2.json`, mirroring their
  existing content but with `grade` instead of `tier` in each signal and `schemaVersion: 3`.
  `parse.test.ts` gains cases: parses a v3 file as-is; migrates the existing v1 and v2 fixtures up
  to v3 (extending, not replacing, its current v1→v2 coverage).

### 2c. What does NOT need migration

`Competency.targetGrade`/`gradeCount` (static source content, §1), `ChildProfile.currentGrade`
(already correctly named, untouched), and the flat `learncoreskills.profiles` key (`profiles.ts`,
no `tier`/`grade`-bearing fields at all).

## 3. New entities: mixed-session composition

### PracticeSessionSelection
```
interface PracticeSessionSelection {
  exerciseKey: string;   // "addition" | "subtraction" | "multiplication" | "division"
  grade: Grade;           // 1-5, chosen manually per checked operation (research.md #1)
}
```
Replaces the picker's previous single `(exerciseKey: string, tier: Tier)` pair. One or more
`PracticeSessionSelection`s are produced by the renamed `GradePicker` (was `TierPicker`) and passed
to `onStart`.

### Mixed session composition (`apps/web/src/mixedSession.ts`, new file)
```
function composeMixedSession(
  selections: PracticeSessionSelection[],  // 1..4 entries, each exerciseKey unique
  seed: number,
): NormalizedSession   // same shape PracticeSession already consumes today
```
Pure, deterministic (Constitution Principle VI). Steps (research.md #2/#3):
1. Allocate 10 total questions round-robin across `selections`, in the fixed order
   `["addition","subtraction","multiplication","division"]` filtered to the checked ones — cycle
   assigning one question at a time until 10 are allocated.
2. For each selection, call that operation's existing `createSession(grade, seed)` (unchanged
   plugin call) and take the first *k* of its 10 questions, where *k* is that operation's
   allocation from step 1 — each question is tagged with which `exerciseKey`/competency it came
   from (already implicit in `NormalizedQuestion.raw`/`createMasterySignal`, no new field needed).
3. Concatenate all selections' slices (in the same fixed operation order), then apply one seeded
   Fisher-Yates shuffle (reusing the `mulberry32`-style local RNG pattern already used inside each
   exercise package) to interleave them.
4. When `selections.length === 1`, steps 1–3 degenerate to exactly today's single-operation
   session (`k = 10`, nothing to interleave with) — this is the behavioral-parity requirement
   (spec.md User Story 2 / SC-002), and MUST be covered by a test asserting output equivalence with
   calling that operation's `createSession` directly.

`PracticeSession.tsx` changes from taking a single `exerciseKey`/`grade` pair to taking
`selections: PracticeSessionSelection[]`, building its session via `composeMixedSession` instead of
calling one exercise's `createSession` directly. Per-question submission (`handleSubmit`) already
operates on `question.raw` to build a `MasterySignal` via that question's own exercise's
`createMasterySignal` — this still works unchanged as long as each `NormalizedQuestion` retains
enough information to know which exercise it belongs to (it does today, via `raw`'s shape; no
schema change needed there, just routing per-question by matching `raw`'s originating exercise
instead of assuming a single fixed `exercise` for the whole session).

## 4. UI: `GradePicker` (was `TierPicker`)

- Renders one row per operation (`exercises` array, unchanged source), each with a checkbox
  ("Addition"/"Subtraction"/"Multiplication"/"Division", replacing the single `<select
  id="exercise-select">`) and, only when that row is checked, a small "Grade" `<select>` (1..5,
  default 1) replacing the single global `<select id="tier-select">` labeled "Tier".
- "Start session" is disabled (or otherwise prevented, per spec.md FR-002) while zero operations
  are checked.
- `onStart` becomes `onStart: (selections: PracticeSessionSelection[]) => void`.
- `App.tsx`'s `Screen` type: `{ name: "session"; exerciseKey: string; tier: Tier }` →
  `{ name: "session"; selections: PracticeSessionSelection[] }`.
- `MasteryDisplay` (unchanged component) is shown for the currently-highlighted single exercise as
  today (out of scope: no combined mixed-operation mastery view, spec.md Out of Scope) — `App.tsx`
  keeps a `selectedExerciseKey` for that display purpose, independent of which operations are
  checked for the next session.

## 5. Out-of-scope identifiers confirmed untouched

- `SkillsFrameworkTier`, `skillsFrameworkTierLabels`, `CompetencySubjectSection`'s `tiers` prop,
  `.competency-tier`/`.competency-tier-label` CSS classes (spec 013) — research.md #7.
- `ChildProfile.currentGrade` (already correctly named) and its setter — untouched, only compared
  against the renamed `Competency.targetGrade`.
- Orphaned `.tier-grid`/`.tier-hint` CSS classes in `App.css` (dead, unreferenced by any `.tsx`
  today) — left as-is; not part of this feature's functional scope, flagged as an unrelated cleanup
  opportunity, not a task.
