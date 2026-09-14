# File Format Contract: Child Export File

This is this feature's real, durable contract — the promise spec User Story 3 exists to make.
Anything that reads or writes `.json` files produced by this feature (this app, any future
version of it) must honor it. See `data-model.md` for the full field table; this document is the
compatibility contract that table lives under.

## The contract, in one sentence

**A file written by schema version N imports correctly on every app release until that app
release's changelog explicitly says version N is no longer supported; a file written by a schema
version newer than the running app understands is always refused, never guessed at.**

## Producer side (export)

```ts
// packages/core/child-export/src/serialize.ts
export function serializeChildExport(
  profile: ChildProfile,
  masterySignals: MasterySignal[],
): ChildExportFileV1; // always the CURRENT schema version — a producer never writes an old shape
```

- Always writes `schemaVersion: CURRENT_SCHEMA_VERSION`. There is no "export as an older version"
  mode.
- Pure — takes already-loaded data, does no localStorage/File I/O itself. The `apps/web`
  `exportChild.ts` caller is responsible for reading `profile`/`masterySignals` from storage and
  for turning the returned object into a downloadable file.

## Consumer side (import)

```ts
// packages/core/child-export/src/parse.ts
export type ParseResult =
  | { ok: true; data: { profile: ChildProfile; masterySignals: MasterySignal[] } }
  | { ok: false; reason: "unreadable" | "unsupported-newer-version" | "unsupported-older-version" | "invalid-shape" };

export function parseChildExport(raw: unknown): ParseResult;
```

- `raw` is the result of `JSON.parse`-ing the file's text (or the raw string itself — the
  implementation may accept either; `apps/web`'s `importChild.ts` decides which). Invalid JSON
  text itself is caught by the `apps/web` caller and surfaced as `"unreadable"`, matching the
  shape of every other error case here so the UI has one place to render all four.
- On any supported version (current or migrated-forward), returns `ok: true` with data in the
  *current* in-memory shape — a caller never has to know which schema version the file was
  actually written at.
- Never throws. A malformed/unexpected shape is a returned `ok: false`, not an exception — this is
  what makes `apps/web`'s import UI able to show a clear message (FR-007) instead of an
  unhandled error.

## Migration chain

```ts
// packages/core/child-export/src/migrations.ts
interface Migration {
  fromVersion: number;
  migrate(data: unknown): unknown; // fromVersion's shape -> fromVersion+1's shape
}
export const migrations: Migration[]; // ordered, one entry per version bump ever shipped
export const OLDEST_SUPPORTED_SCHEMA_VERSION: number;
export const CURRENT_SCHEMA_VERSION: number;
```

- `parse` walks `migrations` from the file's declared version up to `CURRENT_SCHEMA_VERSION`,
  applying each step in order, before handing the result to shape validation.
- Dropping support for an old version means removing its migration step *and* bumping
  `OLDEST_SUPPORTED_SCHEMA_VERSION` — both in the same change, both called out in that change's
  description, per FR-005's "deliberate, documented decision" requirement. It is never a side
  effect of an unrelated change.
- Adding a new field to the current shape that a producer should always fill going forward is a
  new schema version (`CURRENT_SCHEMA_VERSION + 1`) plus a migration step that fills a sensible
  default for files written before that field existed — never a silent, unversioned shape change
  to the existing current version.

## Fixture tests

`packages/core/child-export/tests/fixtures/` holds one real, byte-for-byte example export file
per schema version ever released (starting with `v1.json` for this feature). `parse.test.ts`
asserts every fixture still parses successfully against the *current* `CURRENT_SCHEMA_VERSION` —
this is the test that actually enforces the contract above; a migration change that breaks an old
fixture fails CI, not just a future manual check.
