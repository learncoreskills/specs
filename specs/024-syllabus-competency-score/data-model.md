# Phase 1 Data Model: Mathematics Syllabus View & Competency Grade Score

Extends existing types in `@learncoreskills/competency-model` and
`@learncoreskills/mastery-engine` (see research.md §3–4 for rationale). No changes to the
persisted `MasterySignal` shape — this feature is additive configuration plus a new read-side
computation over existing signals.

## Entities

### Competency Grade Score *(new, computed — not stored)*

The evaluated score of one competency at one grade, 0–100 or `"not-evaluable"`.

| Field | Type | Notes |
|---|---|---|
| competencyId | `string` | References `Competency.id` |
| grade | `1 \| 2 \| ... \| competency.gradeCount` | The internal grade being scored (see Key Entities note on distinctness from School/Topic/Target Grade) |
| score | `number \| "not-evaluable"` | Weighted combination of `scoreInputs`, per research.md §3 |
| attemptsConsidered | `number` | Count of attempts feeding the fast-pass/rolling window (FR-004) |

Not a stored entity — always recomputed from `MasterySignal[]` + `Competency.scoreInputs` on
demand, the same way `GradeMastery` is today. Provisional formula (FR-012, research.md §6).

**Validation rules**:
- `score < 20 attemptsConsidered` → treated as not-evaluable for pass purposes (FR-004), never
  "Passed."
- No configured `scoreInputs` (empty/undefined) → `"not-evaluable"`, never an error (Edge Cases).

### Competency Score Input Weighting *(new, static config)*

```ts
interface CompetencyScoreInput {
  kind: "activity" | "competency";
  id: string;       // ExerciseDefinition.key when kind="activity"; Competency.id when kind="competency"
  weight?: number;   // relative weight, > 0; omitted = equal share among all inputs
}
```

Added as an optional field on `Competency`:

```ts
interface Competency {
  id: string;
  nameKey: string;
  descriptionKey: string;
  subjectId: string;
  targetGrade: "P" | 1 | 2 | 3 | 4 | 5;
  gradeCount: number;
  prerequisiteIds: string[];
  scoreInputs?: CompetencyScoreInput[];   // NEW — FR-006/FR-007
}
```

**Validation rules**:
- `weight`, if present, MUST be `> 0` (a zero/negative weight is a configuration error, validated
  alongside existing `validateCompetencyModel`).
- Every `kind: "competency"` input's `id` MUST resolve to an existing `Competency.id` — reuse
  `findCompetency` for the lookup; MUST NOT introduce new prerequisite cycles beyond what
  `detectPrerequisiteCycles` already guards against (a `scoreInputs` competency reference is
  additive graph data over the same node set as `prerequisiteIds`).
- Every `kind: "activity"` input's `id` MUST resolve to an existing `ExerciseDefinition.key` via
  `getExerciseByKey`.
- `scoreInputs` omitted or empty → equal-weight default over... nothing configured, which means
  "not-evaluable" (FR-007 default only applies once inputs exist; it does not invent inputs).

### Pass Status *(new label, live-computed)*

```ts
type PassStatus = "passed" | "not-yet";
```

Derived, never stored: `"passed"` iff Competency Grade Score's 20-then-50 evaluation (FR-004)
resolves ≥ 80%. Always recomputed at render/query time — never cached as a persisted flag
(spec's edge case: previously-passed competencies can revert).

### Syllabus View *(UI-only, no persisted state)*

Not a data entity — a per-grade projection over existing data:

```ts
interface SyllabusEntry {
  competency: Competency;
  passStatus: PassStatus;
}
interface SyllabusGrade {
  grade: "P" | 1 | 2 | 3 | 4 | 5;
  entries: SyllabusEntry[];   // every Competency with targetGrade === grade, from allCompetencies
}
```

Navigation state (`currentGrade`) is local component state seeded from `useChildGrade`
(or lowest available grade when `null`, per FR-003), not persisted.

## Relationships

```
Subject (existing)
  └─ Competency (existing, + new scoreInputs)
       ├─ targetGrade (existing) ── determines which SyllabusGrade a competency appears in
       ├─ scoreInputs[] (new)
       │    ├─ kind: "activity"    → ExerciseDefinition (existing, via exercises.ts)
       │    └─ kind: "competency"  → another Competency (existing prerequisite-shaped reference)
       └─ gradeCount (existing) ── bounds which internal grades a Competency Grade Score exists for

MasterySignal[] (existing, unchanged shape)
  → feeds activity-kind input scores (per grade, per existing signal-window convention)
  → Competency Grade Score = weighted combination of scoreInputs' scores at that grade
  → Pass Status = 20-then-50 rule applied to Competency Grade Score (replaces GradeMastery's old rule)
```

## State Transitions

Pass Status has no explicit state machine — it is a pure function of the signal log at query
time (`not-evaluable/not-yet ⇄ passed` in either direction as new signals are appended),
consistent with Constitution Principle II ("mastery... not a one-time... flag") and the spec's
explicit revert-on-regression edge case. No transition can be "stuck" — every recomputation is
independent of the prior displayed value.
