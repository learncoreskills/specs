# Phase 1 Data Model: Parent Area — Advancement Report & Data Export/Import

This feature introduces one new persisted shape (the export file) and one derived, non-persisted
view (the advancement report). It does not change how `ChildProfile` or `MasterySignal` are
computed or stored — see `specs/006-accounts-privacy/spec.md` and
`specs/003-mastery-engine/spec.md` for those.

## ChildExportFileV1 (current schema, version 1)

The versioned, portable unit of export/import — one file per child. Defined in
`packages/core/child-export/src/types.ts`.

| Field | Type | Notes |
|---|---|---|
| `schemaVersion` | `1` | Literal discriminant for this shape. `CURRENT_SCHEMA_VERSION` in `child-export` points at whichever version is current. |
| `exportedAt` | `number` (unix ms) | When the file was produced. Informational only — never used for conflict resolution or migration decisions. |
| `profile` | `{ id: string; alias: string; createdAt: number }` | Mirrors `ChildProfile` from `@learncoreskills/profiles` (`specs/006-accounts-privacy`) as of schema v1. `id` is the field used for import conflict detection (research.md Decision 5). |
| `masterySignals` | `MasterySignal[]` | The child's full signal log, in the same shape `@learncoreskills/plugin-engine`'s `MasterySignal` already defines (`competencyId`, `tier`, `correct`, `timeMs`, `timestamp`, `questionId`). Copied verbatim from `readMasterySignals(childId)` — this feature does not transform or filter it. |

**Validation rules** (enforced by `parse`, per research.md Decision 2):
- `schemaVersion` MUST be present and a positive integer; anything else is a parse error, never a
  best-effort guess.
- `schemaVersion` MUST be within the app's supported range
  (`oldestSupportedSchemaVersion..CURRENT_SCHEMA_VERSION`); outside that range is a parse error
  with a message distinguishing "too old, no longer supported" from "too new, upgrade the app"
  (FR-007, spec User Story 3 AS-2).
- `profile.id` and `profile.alias` MUST be present; `profile.alias` MAY be an empty string only if
  the profile allowlist (`specs/006-accounts-privacy` FR-003) already allows that — this spec does
  not loosen that rule.
- `masterySignals` MUST be an array (possibly empty, per spec Edge Cases — exporting a child with
  no recorded signals yet is valid).
- No field beyond the table above is written or required — this keeps the file limited to exactly
  the data `specs/006-accounts-privacy` FR-003/FR-009 already permits collecting (FR-009 of this
  spec).

**Immutability across versions**: Once `schemaVersion: 1` ships, its shape above is frozen. A
future change to what's exported (a new field, a changed profile shape, etc.) ships as
`schemaVersion: 2` plus a `1 → 2` migration step in `packages/core/child-export/src/migrations.ts`
— never as a silent change to what a `schemaVersion: 1` file means.

## ParsedChildExport / ParseError (parse result, not persisted)

The result type `parse(raw: unknown)` in `child-export` returns — a discriminated union, not a
stored entity:

- `{ ok: true; data: { profile: ChildProfile; masterySignals: MasterySignal[] } }` — always at the
  *current* in-memory shape, regardless of which supported schema version the file was written at
  (older versions have already been migrated forward by the time this is returned).
- `{ ok: false; reason: "unreadable" | "unsupported-newer-version" | "unsupported-older-version" |
  "invalid-shape" }` — enough detail for the UI to show the three distinct messages spec User
  Story 3 (AS-2) and User Story 2 (AS-3) require, without leaking implementation detail (e.g. raw
  JSON parse exceptions) to the parent.

## AdvancementReport (derived view, not persisted)

Not a new stored entity — the parent-facing rendering of the existing mastery engine's output for
the active child, exactly as already computed by `useMastery`/`computeCompetencyMastery`
(`specs/003-mastery-engine`). Introduced here only because this spec is the first to expose it
outside the child-facing practice screens:

| Field | Type | Notes |
|---|---|---|
| `competencyMastery` | `CompetencyMastery \| null` | From `@learncoreskills/mastery-engine`, unchanged shape. `null`/empty signals ⇒ the "no progress yet" state (FR-003). |

## Relationships

```text
ChildProfile (packages/core/profiles)         MasterySignal[] (packages/core/plugin-engine)
        │  id                                          │  scoped by childId via childStorageKey
        └──────────────┬───────────────────────────────┘
                        ▼
              ChildExportFileV1.profile           ChildExportFileV1.masterySignals
                        │                                       │
                        └───────────────┬───────────────────────┘
                                         ▼
                              parse() → ParsedChildExport
                                         │
                     ┌───────────────────┴───────────────────┐
                     ▼                                        ▼
        upsertChildProfile(store, profile)      writeMasterySignals(childId, signals)
        (packages/core/profiles, NEW)           (apps/web/src/storage/masterySignals.ts, NEW)
```

`AdvancementReport` is a separate read path off the same two underlying stores (`ChildProfile`,
`MasterySignal[]`) via the existing `useMastery` hook — it does not participate in export/import.
