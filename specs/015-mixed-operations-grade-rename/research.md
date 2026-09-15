# Phase 0 Research: Mixed-Operation Practice Sessions & Grade Rename

## 1. How is "current tier" chosen today, and what does that mean for a per-operation grade
   control in a multi-select picker?

**Decision**: Each checked operation gets its own manual grade selector in the picker (defaulting
to Grade 1), exactly mirroring today's single global selector.

**Rationale**: `TierPicker.tsx` today holds `const [tier, setTier] = useState<Tier>(1)` — a purely
local, manually-chosen UI value with no auto-recommendation wired in (the `daily-practice`
package's `deriveCurrentTier`/recommendation logic exists but is not invoked from this picker
today). So "each operation's own current grade" (spec.md FR-006) has no existing recommended value
to fall back on for a second, third, or fourth checked operation — the only behavior-preserving
design is to keep the manual, per-operation, default-1 selector, just repeated once per checked
operation instead of shown once globally. This matches spec.md's Assumptions ("reusing existing
per-competency progression/recommendation logic unchanged").

**Alternatives considered**: Auto-deriving each operation's grade from its own mastery (wiring in
`daily-practice`'s recommendation logic for the first time) — rejected as out of scope; spec.md's
Assumptions explicitly say grade selection continues exactly as today, and wiring in a new
recommendation source is a materially different, undiscussed change.

## 2. How should 10 questions be allocated across N checked operations?

**Decision**: Round-robin allocation — walk the checked operations in a fixed order (the existing
`exercises` array order: addition, subtraction, multiplication, division, filtered to checked
ones), assigning one question to each in turn, cycling until 10 total questions are assigned. For
N checked operations this yields counts of either `floor(10/N)` or `ceil(10/N)` per operation, with
the earlier operations (in fixed order) getting the extra question(s) when 10 doesn't divide
evenly (e.g. 3 checked → 4/3/3).

**Rationale**: Deterministic without needing the RNG for the allocation step itself (only the
interleave order needs a seed) — simple, easy to test exhaustively for every 1–4 combination, and
satisfies the edge case in spec.md ("no operation checked is entirely excluded... total exactly
10").

**Alternatives considered**: Weighting by each operation's own attempt history/mastery (favor weak
operations with more questions) — rejected, out of scope per spec.md (no mastery-formula or
allocation-strategy change requested); proportional-with-largest-remainder gives the same counts as
round-robin for this case and adds complexity for no behavioral difference at N≤4, k=10.

## 3. How should the checked operations' questions be interleaved?

**Decision**: Build the per-operation slices (via each exercise's existing `createSession(grade,
seed)`, taking the first `k` of its 10 generated questions per operation's allocation), concatenate
them in fixed operation order, then apply one deterministic seeded shuffle (Fisher-Yates using the
same `mulberry32`-style local PRNG pattern every exercise package already uses) to the combined
list.

**Rationale**: Reuses each plugin's existing, already-tested `createSession` unchanged (Constitution
Principle V — no plugin contract change) rather than adding a new "generate exactly k questions"
entry point; a single seeded shuffle over the concatenated slice is easy to test for determinism
(same `(selections, seed)` → same order) and for the "not blocked by operation" acceptance
criterion (User Story 1).

**Alternatives considered**: A true round-robin interleave (alternate operations question-by-
question) instead of shuffling — rejected because it produces a rigid, predictable pattern (A, B,
C, A, B, C, ...) that stops looking "mixed" once a child notices the pattern, whereas a shuffle
better matches the spec's intent ("feels mixed rather than sequential"). Both are equally
deterministic; shuffling was preferred for UX, not for the determinism requirement.

## 4. How does the "tier"→"grade" rename get applied to the live, unversioned
   `mastery-signals` localStorage key, given it has no schema-version field?

**Decision**: A pure, idempotent `migrateStoredSignal` helper applied to every record inside
`readMasterySignals` immediately after `JSON.parse`: if a parsed record has a `tier` property and
no `grade` property, return a copy with `grade` set from `tier` and `tier` omitted; otherwise
return the record unchanged. No explicit schema-version marker is introduced for this key (unlike
`child-export`'s file format) because it is never read by anything other than this app itself, and
the check ("has `tier`, lacks `grade`") is unambiguous and cheap for the realistic data size
(tens–low hundreds of signals per child).

**Rationale**: Satisfies FR-011/FR-012 (automatic, transparent, idempotent) with the smallest
possible surface — a private, well-tested helper co-located with the only two read paths
(`readMasterySignals`, and indirectly `writeMasterySignals`/`appendMasterySignal` which only ever
write already-current-shape signals going forward once `createMasterySignal` in every exercise
package is updated to emit `grade`).

**Alternatives considered**: A one-time, explicit "migration run" at app startup that rewrites
localStorage in place — rejected as unnecessary extra surface (a startup hook, an extra "have I
migrated" flag) for a transform cheap enough to just apply on every read; also avoids any risk of a
partial/failed write leaving storage in a worse state than doing nothing.

## 5. How does the rename apply to the versioned `child-export` file format?

**Decision**: Follow the exact pattern `packages/core/child-export` already uses for its v1→v2
step: add `ChildExportFileV3` (`types.ts`, `masterySignals[].grade` instead of `.tier`), bump
`CURRENT_SCHEMA_VERSION` to `3`, register a `2 → 3` migration step in `migrations.ts` (maps every
signal's `tier` to `grade`), and add a `tests/fixtures/v3.json` fixture alongside the existing
`v1.json`/`v2.json`, mirroring `parse.test.ts`'s existing coverage shape (parses current version;
migrates v1 and v2 files up to current; rejects newer-than-current).

**Rationale**: This package already has exactly the versioning/migration mechanism this rename
needs (`Migration` type, `OLDEST_SUPPORTED_SCHEMA_VERSION`, a migration-chain loop in `parse.ts`) —
reusing it is both the path of least risk (it's shipped and tested) and the most consistent choice
(a second, ad hoc migration mechanism next to an existing one would itself be an inconsistency).

**Alternatives considered**: None seriously — this is a textbook use of the existing mechanism.

## 6. Does renaming `Competency.level` → `targetGrade` require a data migration?

**Decision**: No. `Competency.level` is a static field on hardcoded `Competency` object literals in
`apps/web/src/curriculum.ts` (source code, not per-child data) — it is never serialized to
`localStorage` or the export file. Renaming it is a source-only TypeScript change plus a
find-and-replace of its two consumers (`radar/mathematicsRadar.ts`'s `c.level === currentGrade`
comparison, and `specs/001-competency-model` / `specs/012-progression-radar-chart`'s spec
language).

**Rationale**: Confirmed by reading `curriculum.ts` (every `Competency` literal has a hardcoded
`level: 1`) and `child-export/src/types.ts` (`ChildExportProfile.currentGrade` — a *different*,
already-correctly-named field: the child's own real-world school grade, entered by a parent,
unrelated to `Competency.level`/`targetGrade`, and out of scope for this rename).

## 7. Scope boundary: `SkillsFrameworkTier` (spec 013, Competency Reference)

**Decision**: Out of scope for this feature. `apps/web/src/skillsFrameworkSkills.ts` defines
`SkillsFrameworkTier = "P" | "G1" | "G2" | "G3" | "G4" | "G5"` — a same-word, unrelated identifier
for the parent-facing skills-framework reference table's curriculum grade-band grouping. It already
displays "Grade"-shaped labels (`skillsFrameworkTierLabels`) despite the type/variable names still
saying "Tier"/"tier" (e.g. `CompetencySubjectSection`'s `tiers` prop, `tierLabel`). spec.md's
FR-008 explicitly scopes the rename to specs 001/002/003/004/005/014, not 013.

**Rationale**: Including it would be undiscussed scope expansion into a feature (013, already
shipped) not mentioned anywhere in this feature's clarified requirements. Noted here so it isn't
rediscovered mid-implementation and pulled in ad hoc.

**Alternatives considered**: Renaming it too, for full consistency — left as a flagged follow-up
for a future, separately-scoped spec/task rather than folded in silently.
