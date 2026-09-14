# Phase 1 Data Model: Documentation & Blog

## Entities

### DocumentationEntry

One piece of specs/docs content shown in the documentation area (FR-001–FR-004, FR-010).

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Stable, URL-safe identifier — the spec's folder name (e.g. `"005-daily-practice"`) for `category: "spec"`, or a slug derived from the file path for `"product"`/`"architecture"` (e.g. `"product-vision"`, `"product-curriculum"`, `"architecture-architecture"` for the top-level `ARCHITECTURE.md`, `"architecture-0006-client-only-architecture"` for a file under `decisions/`) — always `<category>-<filename-without-extension, lowercased>`. |
| `title` | `string` | The document's first `# Heading` line, extracted from its markdown content. |
| `category` | `"spec" \| "product" \| "architecture"` | `"spec"` = a `specs/specs/*/spec.md`; `"product"` = `specs/docs/product/*.md`; `"architecture"` = `specs/docs/architecture/**/*.md` (including ADRs under `decisions/`). |
| `status` | `DocStatus \| undefined` | Only meaningful for `category: "spec"` (per research.md Decision 3) — `undefined` for `"product"`/`"architecture"` entries, which have no shipped/planned notion. |
| `content` | `string` | The raw markdown source, rendered via `MarkdownContent` (FR-003). |

### DocStatus

```
type DocStatus = "shipped" | "in-progress" | "planned";
```

Derived per research.md Decision 2 from a spec's `tasks.md` (pure function
`deriveSpecStatus`, given the `tasks.md` file's raw text or `null` if absent):

| `tasks.md` state | `DocStatus` |
|---|---|
| File does not exist | `"planned"` |
| Exists, zero `- [ ]` (unchecked) task lines | `"shipped"` |
| Exists, one or more `- [ ]` (unchecked) task lines | `"in-progress"` |

### BlogPost

One entry from the `blog` repo (FR-005, FR-006).

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | The filename's slug portion (e.g. `"daily-practice-plan-and-implementation"` from `2026-09-14-daily-practice-plan-and-implementation.md`), via `parseBlogFilename`. |
| `date` | `string` | `YYYY-MM-DD`, parsed from the filename's date prefix via `parseBlogFilename`. Used for newest-first ordering (FR-005). |
| `title` | `string` | The post's first `# Heading` line. |
| `content` | `string` | The raw markdown source. |

Files in the `blog` repo that don't match the `YYYY-MM-DD-<slug>.md` naming convention (currently
`README.md` and `CLAUDE.md`) are excluded by `loadBlog`'s glob/filename filter — they are not
blog posts.

## Relationships

- `DocumentationEntry` and `BlogPost` are independent, read-only, in-memory collections computed
  once at module load from the bundled content (no runtime relationship or cross-referencing
  between them in v1 — Out of Scope per spec.md's Assumptions on search/authoring).
- Neither entity has any relationship to `ChildProfile`, `MasterySignal`, or any other existing
  domain entity — this feature is entirely decoupled from the child-facing practice loop's data
  (Constitution IV: no personal/child data involved).

## Validation rules

- `deriveSpecStatus` MUST treat a missing `tasks.md` (glob found no match) as `"planned"`, never
  throw.
- `parseBlogFilename` MUST reject (return `null`, not throw — callers filter out `null` results)
  any filename not matching `^\d{4}-\d{2}-\d{2}-.+\.md$`, so non-post files (`README.md`,
  `CLAUDE.md`) are silently excluded rather than crashing content loading.
- Every `DocumentationEntry`/`BlogPost`'s `title` MUST fall back to its `id` if the source
  markdown has no `# Heading` line as its first heading (defensive — no current file in either
  repo lacks one, but content loading must not crash if a future one does).

## State transitions

None — both collections are computed once at build/module-load time from static bundled content
(FR-009); there is no create/update/delete flow for either entity within the app itself.
