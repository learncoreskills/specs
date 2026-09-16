# Phase 1 Data Model: Per-Subject Syllabus Pages

Introduces one new derived (not persisted) type family plus a shared row shape consumed by the
existing syllabus rendering. No changes to `@learncoreskills/competency-model` types, no changes
to `Competency`/`Subject`, and no new stored data anywhere — everything here is computed from
existing static source arrays (`skillsFrameworkDomains`, `skillsFrameworkSkillsByDomain`,
`allSubjects`, `allCompetencies`, `exercises`) at render time, per the constitution's
illustrative-only exception (spec FR-013).

## Entities

### Reference Syllabus Item *(new, computed — not stored)*

One row in a non-Mathematics subject's Syllabus tab at one grade tier.

| Field | Type | Notes |
|---|---|---|
| id | `string` | `` `${domainKey}.${tier}.${index}` ``, positional within the existing skill-text array (research.md §3) |
| domainKey | `string` | References `SkillsFrameworkDomain.domainKey` |
| tier | `SkillsFrameworkTier` (`"P" \| "G1" \| "G2" \| "G3" \| "G4" \| "G5"`) | Existing type from `skillsFrameworkSkills.ts` |
| label | `string` | Verbatim skill text, read directly from `skillsFrameworkSkillsByDomain[domainKey][tier][index]` — never rewritten (FR-003) |

**Validation rules**:
- `id` MUST be unique within a domain/tier's item list (guaranteed by construction — it is the
  array index).
- `label` MUST be sourced only from `skillsFrameworkSkillsByDomain`; this feature MUST NOT
  introduce a second, independently-authored copy of the same text anywhere (FR-003, FR-014).
- The count of `ReferenceSyllabusItem`s for a given `(domainKey, tier)` MUST equal
  `skillsFrameworkSkillsByDomain[domainKey][tier].length` exactly (FR-004) — this holds
  automatically as long as items are derived, never filtered or deduplicated.

### Syllabus Row *(new, shared UI shape — not stored)*

The common shape both the existing Mathematics syllabus data and the new
`ReferenceSyllabusItem`s are projected into before reaching `SyllabusView`'s row markup
(research.md §4):

```ts
interface SyllabusRowActivity {
  key: string;             // ExerciseDefinition.key
  icon: string;
  label: string;
  onSelect: () => void;
}

interface SyllabusRow {
  id: string;                        // Competency.id, or ReferenceSyllabusItem.id
  label: string;                     // Competency's skillLabelFor(...) text, or ReferenceSyllabusItem.label
  statusLabel: "Passed" | "Not yet" | "Reference";
  statusIcon: "✓" | "○" | null;      // null for "Reference" rows — no pass/fail concept (FR-013)
  activities: SyllabusRowActivity[]; // empty ⇒ render "Coming soon" (FR-006)
  allowRandom: boolean;              // true iff activities.length > 1 (existing Mathematics rule)
}
```

**Validation rules**:
- `statusIcon` MUST be `null` exactly when `statusLabel === "Reference"`, and non-null for
  `"Passed"`/`"Not yet"` — a `ReferenceSyllabusItem` MUST NOT be assigned a synthetic Passed/Not-yet
  value (FR-013, research.md §5).
- `activities` MUST be derived the same way for both row sources: every `ExerciseDefinition` in
  `exercises.ts` whose `competencies` includes a competency matching this row's `id` — for a
  `ReferenceSyllabusItem`, this is always `[]` today, since no exercise references any
  non-Mathematics competency, but the lookup itself MUST NOT hardcode "always empty" so a future
  activity is picked up automatically (spec Edge Cases, "future subject gains a real activity").

### Subject Page Resolution *(new, computed — not stored)*

What `/subjects/:id` resolves `id` to, replacing the current `allSubjects.find(...)`-only lookup:

```ts
type SubjectPageSource =
  | { kind: "tracked"; subject: Subject }               // existing Mathematics path, unchanged
  | { kind: "reference"; domain: SkillsFrameworkDomain } // NEW — the other 19 domains
  | { kind: "not-found" };
```

**Validation rules**:
- A `"tracked"` match (found in `allSubjects`) MUST always take precedence over a `"reference"`
  match for the same id (research.md §2) — relevant only in principle today, since `"mathematics"`
  is the sole id present in both lists.
- `"not-found"` MUST behave exactly as today's redirect-to-`/`, unchanged.

## Relationships

```
SkillsFrameworkDomain (existing)
  └─ domainKey ── resolves a non-Mathematics /subjects/:id (NEW usage)
       └─ skillsFrameworkSkillsByDomain[domainKey][tier][] (existing array)
            └─ ReferenceSyllabusItem (NEW) ── one per array element, id = positional key
                 └─ projected into → SyllabusRow (NEW shared shape)
                      └─ activities[] ── exercises.ts lookup (existing pattern, reused verbatim)

Subject "mathematics" (existing, unchanged)
  └─ Competency[] (existing, unchanged) ── targetGrade groups into a SyllabusGrade (existing, 024)
       └─ projected into → SyllabusRow (NEW shared shape, same as above)
            ├─ statusLabel/statusIcon ← existing PassStatus (024-syllabus-competency-score, unchanged)
            └─ activities[] ── exercises.ts lookup (existing, unchanged)
```

The `SyllabusRow` projection is the seam: Mathematics's existing `SyllabusEntry` (`{competency,
passStatus}`, from `024-syllabus-competency-score`'s data-model.md) and the new
`ReferenceSyllabusItem` both map into it, so `SyllabusView`'s row rendering (and its CSS classes)
is written once against `SyllabusRow`, not once per data source.

## State Transitions

None. Every entity here is a pure, stateless projection over existing static/local data,
recomputed on each render — consistent with how the existing Mathematics `SyllabusEntry`
projection already behaves (024-syllabus-competency-score data-model.md, "State Transitions").
Tab selection (Practice vs Syllabus) and current-grade navigation remain local component state in
`SubjectPracticePage.tsx`, unchanged in kind by this feature — only the set of subjects that can
reach the "syllabus" screen state grows from one to twenty.

## Amendment (2026-09-16): `Competency.frameworkSkillId`

Mathematics's syllabus tab originally kept reading only `curriculum.ts`'s tracked `Competency`
list (unchanged by this feature per the original Assumptions section below), which turned out to
silently violate FR-004/SC-002 for Mathematics itself: several grades (e.g. Grade 2) have zero
tracked competencies and were unreachable in grade navigation, and others (e.g. Grade 4) showed a
small fraction of the parent-page reference's item count.

To fix this while still never fabricating a Passed/Not-yet status for an untracked skill, `Competency`
(in `@learncoreskills/competency-model`) gains one new optional field:

| Field | Type | Notes |
|---|---|---|
| frameworkSkillId | `string?` | `` `${domainKey}.${tier}.${index}` ``, same id scheme as `ReferenceSyllabusItem.id` above — names the exact framework bullet this competency represents. Omitted for a competency with no matching bullet (none exist today). |

Mathematics's syllabus rows are now built the same way as every other subject's (full framework
list, one row per bullet), with a row substituted for the tracked `Competency` wherever some
competency's `frameworkSkillId` equals that row's `${domainKey}.${tier}.${index}` — see
`buildMathematicsSyllabusGrade` in `syllabus.ts`. A handful of `frameworkSkillId` values are
best-effort matches (documented inline in `curriculum.ts`) where the framework describes a skill at
a coarser grain than the tracked competency (e.g. per-operation G1 mental-arithmetic fluency vs. a
single "Adds and subtracts within 20" bullet) — this is a content-authoring judgment call, not a
derivable 1:1 mapping, and may be revisited if the framework text itself is later split more finely.
