# Contract change: `@learncoreskills/child-export` schema v3

No network boundary — this is the portable export/import JSON file format (spec 011), consumed by
`apps/web/src/io/exportChild.ts` (producer) and `apps/web/src/io/importChild.ts` (consumer via
`parseChildExport`). Extends the existing versioned contract (`ChildExportFileV1`/`V2`) with a
third version; v1→v2 behavior is unchanged.

## Types

```ts
export interface ChildExportFileV3 {
  schemaVersion: 3;
  exportedAt: number;
  profile: ChildExportProfile & { currentGrade: 1 | 2 | 3 | 4 | 5 | null }; // unchanged from V2
  masterySignals: MasterySignal[]; // MasterySignal now has `.grade`, not `.tier` — see plugin-engine-and-exercises.api.md
}

export const CURRENT_SCHEMA_VERSION = 3; // was 2
```

## Migration

```ts
// Registered in migrations.ts alongside the existing { fromVersion: 1, migrate: ... } step.
{
  fromVersion: 2,
  migrate: (v2: ChildExportFileV2): ChildExportFileV3 => ({
    ...v2,
    schemaVersion: 3,
    masterySignals: v2.masterySignals.map(({ tier, ...rest }) => ({ ...rest, grade: tier })),
  }),
}
```

## Functions (signatures unchanged, return/param types updated)

```ts
export function serializeChildExport(
  profile: ChildExportProfile,
  masterySignals: MasterySignal[], // now grade-shaped
): ChildExportFileV3; // was ChildExportFileV2

export function parseChildExport(raw: unknown): ParseResult;
// ParsedChildExport.masterySignals is now grade-shaped MasterySignal[].
// A v1 or v2 file is migrated through 1->2->3 automatically, same as today's 1->2 chain.
// A file newer than schemaVersion 3 still yields { ok: false, reason: "unsupported-newer-version" }.
```

## Consumer guarantees

- Exporting a child's data always writes schema v3 going forward (no "export as v2" mode, same as
  today's v1/v2 precedent).
- Importing a v1 or v2 file (produced by an older build of this app) MUST succeed and yield
  `grade`-shaped signals, with every signal's value preserved exactly (only the key name changes).
- Importing a v3 file produced by a version of this app newer than the importer's still fails with
  `"unsupported-newer-version"`, unchanged behavior from today's v2 boundary.
