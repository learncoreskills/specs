# Phase 1 Data Model: Parent Competency Reference

All entities here are **static reference data**, bundled with the app — none of them are persisted
user data, none are computed, and none back a mastery/tracking feature for any subject other than
mathematics (see spec.md Key Entities and constitution v1.6.0).

## Subject / Domain

Already defined by `apps/web/src/skillsFramework.ts` (`SkillsFrameworkDomain`,
`skillsFrameworkDomains`), unchanged by this feature:

| Field | Type | Notes |
| --- | --- | --- |
| `domainKey` | `string` | Stable id, e.g. `"mathematics"`, `"language-literacy"`. Join key into the new skills data below. |
| `nameKey` | `string` | Reserved i18n key (not yet resolved by any i18n layer — see `curriculum.ts` for the same pre-existing convention). |
| `label` | `string` | Short display label used today (e.g. `"Language"`, `"Money"`). |

20 entries, in `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`'s A–T order. `domainKey === "mathematics"`
is the one entry the reference marks as app-tracked (FR-008); every other entry is marked
reference-only.

## Grade Tier

A fixed, ordered set of six tiers, matching the framework's own tags:

| Tier | Label |
| --- | --- |
| `P` | Pre-school baseline |
| `G1` | Grade 1 |
| `G2` | Grade 2 |
| `G3` | Grade 3 |
| `G4` | Grade 4 |
| `G5` | Grade 5 |

Defined as `SkillsFrameworkTier` (a union type) and `skillsFrameworkTierLabels` in the new
`apps/web/src/skillsFrameworkSkills.ts`.

## Skill (grade-tagged text)

The new data this feature adds, in `apps/web/src/skillsFrameworkSkills.ts`:

```ts
type SkillsFrameworkTier = "P" | "G1" | "G2" | "G3" | "G4" | "G5";

const skillsFrameworkSkillsByDomain: Record<
  string /* domainKey */,
  Partial<Record<SkillsFrameworkTier, string[]>>
>;
```

- Keyed by the same `domainKey` as `skillsFrameworkDomains` — every key in this map MUST also
  exist in `skillsFrameworkDomains`, and vice versa (all 20 domains are present, even ones with
  very few items, e.g. `general-knowledge` has 14 items total across its 6 tiers).
- A tier **key is omitted entirely** when the framework defines no items for that domain at that
  tier (e.g. `digital-literacy` has no `P` entry, `second-language` has no `P` entry) — this is
  what lets the component satisfy FR-007 (no empty tier sections) with a simple existence check
  rather than filtering empty arrays at render time.
- Each string is one framework checklist item's text, transcribed verbatim (bold emphasis markers
  from the source markdown stripped, since they carry no meaning outside the source document's own
  "this one is especially load-bearing" convention and would render as literal asterisks).
- No numeric ids, no ordering field beyond array order (source-document order is preserved as
  written).

### Validation / consistency rule

`Object.keys(skillsFrameworkSkillsByDomain)` MUST equal
`skillsFrameworkDomains.map(d => d.domainKey)` as a set (covered by a unit test in
`CompetencyReference.test.tsx` or a small dedicated test on the data module) — this is what
guarantees SC-004 (every domain represented, none silently dropped) stays true as either file is
edited in the future.

## Derived view model (component-internal, not separately persisted)

`CompetencyReference` combines the two static sources into what it renders:

```ts
interface SubjectViewModel {
  domainKey: string;
  label: string;
  isTracked: boolean; // true only for domainKey === "mathematics"
  tiers: Array<{
    tier: SkillsFrameworkTier;
    label: string;
    skills: string[]; // non-empty by construction (empty tiers are absent upstream)
  }>;
}
```

This is computed once (e.g. via `useMemo`, or simply as a module-level constant since the source
data never changes at runtime) and is not itself new data — it is a join of the two static sources
above, shaped for rendering.
