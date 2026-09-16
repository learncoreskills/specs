# Contract: Framework ↔ Subject (`@learncoreskills/subject-contract`)

This is the stable, versioned boundary FR-008 requires. It has two parts: the **manifest schema**
(static JSON, fetched before any subject code runs) and the **module contract** (what a subject's
JS bundle must export once `import()`-ed). Both are defined as TypeScript types in the
`@learncoreskills/subject-contract` package (research.md Decision 2) and published as its
semver-versioned public API — a breaking change to either shape is a major version bump of that
package, which is how the framework's compatibility check (FR-009) is grounded.

## 1. Manifest schema (JSON, fetched over HTTP)

```ts
/** Published at distrib/subjects/<subjectId>/manifest.json by a subject's own deploy workflow. */
export interface SubjectManifest {
  /** Stable id; matches the /subjects/:subjectId URL segment. */
  subjectId: string;
  /** Semver of @learncoreskills/subject-contract this subject was built against. */
  contractVersion: string;
  /** Root-relative or absolute URL of this subject's federated JS bundle. */
  entryUrl: string;
  /** User-facing label, e.g. "Mathematics". */
  displayName: string;
  /** Every Competency.id this subject may register — summary only, lets the framework list the
   *  subject before fetching its bundle. */
  competencyIds: string[];
  /** ISO date this manifest was published; diagnostic only. */
  builtAt: string;
}
```

## 2. Module contract (what `import(entryUrl)` must resolve to)

```ts
import type { Plugin } from "@learncoreskills/plugin-engine";
import type { Competency } from "@learncoreskills/competency-model";

/** The framework calls this once, immediately after a successful dynamic import(), before
 *  treating the subject as ready. MUST be synchronous or return a Promise that settles quickly
 *  (no network calls inside register() — all of a subject's own assets are already co-located in
 *  its own bundle). */
export interface SubjectModule {
  /** Same value as this subject's own manifest.subjectId — the framework MUST reject the subject
   *  (unavailable/incompatible) if these disagree, per FR-009's "detectable" requirement. */
  subjectId: string;
  /** Every competency this subject defines. MUST be a superset consistent with the manifest's own
   *  competencyIds summary (used for GradePicker/skillTable-style display, mirrors today's
   *  curriculum.ts exports). */
  competencies: Competency[];
  /** Every exercise plugin this subject registers, validated the same way today's
   *  createRegistry/validatePluginRegistry already validate plugins against competencies —
   *  reused unchanged, just fed subject-sourced data instead of statically-imported data. */
  plugins: Plugin[];
  /** Registration entrypoint. Called once per subject load; MUST be idempotent (framework may
   *  call it again on a retry after a transient failure). */
  register(): void | Promise<void>;
}

/** The subject bundle's default export — what the framework's dynamic import() resolves to. */
export type SubjectEntry = () => SubjectModule | Promise<SubjectModule>;
```

## 3. Framework-side compatibility check

```ts
/** Framework's own declared acceptance range — its own @learncoreskills/subject-contract semver
 *  dependency. A subject is compatible iff its manifest.contractVersion satisfies this range
 *  under normal semver rules (same major, framework's minor/patch >= subject's, or newer). */
export function isCompatible(subjectContractVersion: string, frameworkAcceptsRange: string): boolean;
```

**Failure behavior (FR-009)**: `isCompatible` returning `false`, an unparseable
`contractVersion`, a `subjectId` mismatch between manifest and module, or any error thrown by
`register()` all resolve to `SubjectLoadState = "unavailable"` (data-model.md) — never a partial
load, never silently omitted, never another subject's content shown in its place.

## 4. Versioning policy

- **MAJOR**: a breaking change to `SubjectManifest`, `SubjectModule`, or `SubjectEntry` (field
  removed/renamed, required field added, meaning of an existing field changed). Framework and
  subjects built against different majors are incompatible by definition.
- **MINOR**: an additive, backward-compatible change (new optional field). A subject built against
  an older minor within the same major remains compatible with a newer framework.
- **PATCH**: no shape change (docs/types cleanup only).

This mirrors how `@learncoreskills/plugin-engine`'s existing `Plugin` interface is already treated
as a stable contract within the monorepo (`packages/core/plugin-engine/src/types.ts`) — this
contract package extends the same discipline across a repo boundary.
