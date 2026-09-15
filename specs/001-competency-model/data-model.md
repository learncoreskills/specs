# Phase 1 Data Model: Competency Model

Derived from `spec.md` Key Entities and Functional Requirements, refined by `research.md`.

## Subject

The grouping a competency belongs to.

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Unique, permanent, stable slug (e.g. `mathematics`). Never reused for a different meaning (FR-001 analogue for subjects). |
| `nameKey` | `string` | Translation key resolved by react-i18next in `apps/web`; never a literal display string (FR-002, Principle VII). |

**Validation rules**:
- `id` MUST be non-empty and unique across all loaded subjects.

## Competency

The atomic unit of knowledge/skill tracked per child.

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Unique, permanent, human-readable slug (e.g. `math.addition.mental`). Never reused for a different meaning once assigned (FR-001). |
| `nameKey` | `string` | Translation key for display name (FR-002). |
| `descriptionKey` | `string` | Translation key for description (FR-002). |
| `subjectId` | `string` | References exactly one `Subject.id` (FR-003). Not a hardcoded union type — new subjects are data, not schema changes (FR-008, SC-001/002). |
| `targetGrade` | `1 \| 2 \| 3 \| 4 \| 5` | Target Grade, per FR-004. |
| `gradeCount` | `number` | Positive integer (`>= 1`), owned per-competency — not a shared global constant (FR-006). Typically 5, but a 1-grade competency is valid and MUST NOT require a placeholder. |
| `prerequisiteIds` | `string[]` | Zero or more `Competency.id` references (FR-005, FR-007). Empty array is the normal case for foundational competencies — no placeholder/sentinel value required. Soft signal only; MUST NEVER be interpreted as a hard gate by any consumer. |

**Validation rules** (pure functions in `src/validate.ts`, exercised by `tests/validate.test.ts`):
- `id` MUST be non-empty and unique across all loaded competencies.
- `subjectId` MUST reference an existing `Subject.id` in the same loaded set.
- `gradeCount` MUST be an integer `>= 1`.
- `targetGrade` MUST be an integer in `1..5`.
- Every id in `prerequisiteIds` MUST reference an existing `Competency.id` in the same loaded set
  (no dangling references).
- The `prerequisiteIds` graph across the full loaded competency set MUST NOT contain a cycle
  (direct or transitive self-reference). Detected by `detectCycles()`, reported as a list of
  offending competency IDs — rejection happens at content-authoring/build time, never silently
  at runtime (spec Edge Cases).

## Relationships

```text
Subject 1 ──── * Competency        (Competency.subjectId → Subject.id)
Competency * ──── * Competency     (Competency.prerequisiteIds → Competency.id, directed, acyclic)
```

- A `Subject` has zero or more `Competency` records; every `Competency` belongs to exactly one
  `Subject`.
- `Competency` prerequisites form a directed graph (not necessarily a tree) over `Competency`
  records within the same loaded set — see `research.md` for why a graph rather than a tree.

## State / Lifecycle

None. Both entities are static curriculum content (authored data), not stateful runtime records.
Per-child progress against a `Competency`+grade pair is recorded and owned entirely by
`specs/003-mastery-engine` — this package has no notion of a child, an attempt, or a mastery
value.

## Out of scope (confirmed from spec)

- The actual mathematics competency tree content (`docs/product/CURRICULUM.md`).
- Mastery calculation/storage (`specs/003-mastery-engine/spec.md`).
