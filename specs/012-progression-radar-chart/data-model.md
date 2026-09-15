# Phase 1 Data Model: Progression Radar Chart

Derived from `spec.md` Key Entities, refined by `research.md`. All entities below are either a
small extension of an existing stored type, or a derived (computed, not stored) view.

## ChildProfile.currentGrade (extends `@learncoreskills/profiles`)

| Field | Type | Notes |
|---|---|---|
| `currentGrade` | `1 \| 2 \| 3 \| 4 \| 5 \| null` | New field on the existing `ChildProfile`. `null` means "not yet set" (spec FR-002's prompt state). Uses the same numeric domain as `Competency.level` so every comparison is a direct `===` (research.md). Parent-set and parent-changeable only — never derived automatically (spec Out of Scope). |

**Validation rules**:
- If present and non-null, MUST be an integer in `1..5`.
- A `ChildProfile` read from storage with no `currentGrade` key (i.e. a profile created before
  this feature, or a v1 export migrated per below) MUST be treated as `currentGrade: null`, not an
  error.

**State transitions**: `null → 1..5` (parent sets it, FR-001) and `1..5 → 1..5` (parent changes
it, User Story 2 AS-2). No transition back to `null` is required by the spec.

## ChildExportFileV2 (extends `@learncoreskills/child-export`)

| Field | Type | Notes |
|---|---|---|
| `schemaVersion` | `2` | Bumped from `1` (research.md). |
| `profile.currentGrade` | `1 \| 2 \| 3 \| 4 \| 5 \| null` | Carried through export/import unchanged, same domain as `ChildProfile.currentGrade`. |
| *(all v1 fields)* | — | Unchanged: `exportedAt`, `profile.id`, `profile.alias`, `profile.createdAt`, `masterySignals`. |

**Migration**: `{ fromVersion: 1, migrate }` sets `profile.currentGrade = null` on any v1 file
being imported (v1 files predate this field entirely — `null` is the only correct reading).

**Validation rules** (extends `isValidShape` in `parse.ts`):
- `profile.currentGrade` MUST be `null` or an integer in `1..5` — same rule as `ChildProfile`
  above, checked at parse time so a corrupted/hand-edited file with an out-of-range grade is
  rejected as `invalid-shape`, not silently accepted.

## MathematicsAreaProgress (derived, not stored)

One entry per top-level mathematics area (`docs/product/CURRICULUM.md`), computed fresh on every
render from `(competencies, masterySignals, currentGrade)`.

| Field | Type | Notes |
|---|---|---|
| `areaKey` | `string` | e.g. `"addition"` — the `curriculum.ts` mathematics-area registry key. |
| `nameKey` | `string` | Translation key for display label (Constitution Principle VII). |
| `status` | `"tracked" \| "not-applicable-at-grade"` | `"not-applicable-at-grade"` when zero competencies in this area target `currentGrade` (spec FR-005) — rendered distinctly from a real 0%. |
| `currentPercentage` | `number \| null` | Present only when `status === "tracked"`: the unweighted mean of `CompetencyMastery.percentage` (`@learncoreskills/mastery-engine`) across this area's competencies at `currentGrade`, treating an unattempted competency as 0% (research.md / spec Assumptions). `null` when `status === "not-applicable-at-grade"`. |
| `targetPercentage` | `100` | Always 100 — full mastery of the current grade's expected competencies in this area (spec FR-004). Present even when `status === "not-applicable-at-grade"` is not meaningful to render, but kept for a uniform shape. |

**Computed by**: `apps/web/src/radar/mathematicsRadar.ts` (pure function, per Constitution
Principle VI). Requires `currentGrade` to be non-null — callers (e.g. `AdvancementReport`) MUST
show the grade-selection prompt (FR-002) instead of calling this when `currentGrade` is `null`.

## WholeChildSkillMap entry (derived, not stored)

One entry per `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` domain (a fixed list of 20: A–T, from
`apps/web/src/skillsFramework.ts`).

| Field | Type | Notes |
|---|---|---|
| `domainKey` | `string` | e.g. `"mathematics"`, `"language-literacy"`, one entry per framework domain letter. |
| `nameKey` | `string` | Translation key for display label. |
| `status` | `"tracked" \| "not-tracked-yet"` | `"tracked"` for the mathematics domain only; every other domain is always `"not-tracked-yet"` (spec FR-007 — this is a static classification, not computed per child). |
| `currentPercentage` | `number \| null` | For the mathematics domain: the mean of every `MathematicsAreaProgress.currentPercentage` whose `status === "tracked"` (spec FR-007's "overall current mathematics mastery"). `null` for every `"not-tracked-yet"` domain — never a fabricated value (spec FR-008). |
| `targetPercentage` | `100 \| null` | `100` for the mathematics domain; `null` for `"not-tracked-yet"` domains (no target is meaningful for a domain with no tracked data). |

**Computed by**: `apps/web/src/radar/wholeChildRadar.ts` (pure function), taking the mathematics
domain's values from `MathematicsAreaProgress[]` and returning the other 19 as static
placeholders. Never reads or implies any `Subject`/`Competency` data for non-mathematics domains
(Constitution v1.5.0 exception's boundary).

## Relationships

```text
ChildProfile 1 ──── 1 currentGrade                        (new field, this feature)
Competency * ──── 1 mathematics area (via curriculum.ts lookup, not a stored relation)
MathematicsAreaProgress[] ──── (mathematics domain entry) ──── WholeChildSkillMap
```

- `MathematicsAreaProgress` and `WholeChildSkillMap` are views, recomputed on every render from
  existing stored data (`ChildProfile`, `MasterySignal` log, the static `curriculum.ts` /
  `skillsFramework.ts` registries) — neither is itself persisted, per Constitution Principle VI
  (recomputable from source of truth, never a mutable aggregate).

## Out of scope (confirmed from spec)

- Any per-competency grouping data model change (`@learncoreskills/competency-model` untouched —
  research.md).
- Any real `Subject`/`Competency` content for non-mathematics domains.
- Historical snapshots of either derived view (spec Out of Scope: no trend lines).
