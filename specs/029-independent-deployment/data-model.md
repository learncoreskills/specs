# Phase 1 Data Model: Independent Deployment of Framework, Subjects, Blog, and Docs

This feature is architectural: it does not add, change, or remove any *product* data entity
(competencies, mastery signals, profiles — all owned by existing packages and unchanged by
FR-010/FR-011). The entities below are new **deployment/runtime-discovery** entities introduced to
make FR-001 through FR-009 possible: they describe how the framework finds and validates
independently-deployed units, not how the product's own domain data is shaped.

## SubjectManifest

The per-subject descriptor the framework fetches before loading a subject's bundle. Published by a
subject's own deploy workflow (research.md Decision 5) to `distrib/subjects/<subjectId>/
manifest.json`.

| Field | Type | Notes |
|---|---|---|
| `subjectId` | string | Stable identifier (e.g. `"math"`), matches the URL segment used to route to it (`/subjects/:subjectId`, FR-012 URL stability). |
| `contractVersion` | string (semver) | The `@learncoreskills/subject-contract` version this subject was built against (FR-008). |
| `entryUrl` | string (URL) | Absolute/root-relative URL of the subject's federated JS bundle, dynamically `import()`-ed by the framework (research.md Decision 1). |
| `displayName` | string | User-facing subject label (e.g. "Mathematics"). |
| `competencyIds` | string[] | Summary list, used by the framework to know a subject *exists* and what it claims to cover before its bundle is fetched — enables listing the subject (User Story 2, Acceptance Scenario 4) without executing its code. |
| `builtAt` | string (ISO date) | Diagnostic/traceability only — when this manifest was published. |

**Validation rules**:
- `subjectId` MUST be unique within the subjects index (SubjectsIndex, below) — a duplicate is a
  publish-time error for that subject's own workflow, not a framework runtime concern.
- `contractVersion` MUST be a valid semver string the framework's loader can parse; an unparseable
  value is treated identically to an incompatible version (FR-009: unavailable/incompatible).

## SubjectsIndex

The list of currently-deployed subjects, fetched once by the framework shell on startup (not
blocking shell render — FR-002) to know what to *offer*, before any individual subject's manifest
or bundle is fetched.

| Field | Type | Notes |
|---|---|---|
| `subjects` | SubjectManifest[] (summary fields only: `subjectId`, `displayName`, `competencyIds`) | Zero entries is valid and expected (User Story 1: "no subjects available" is not an error). |
| `generatedAt` | string (ISO date) | Diagnostic only. |

**State transitions** (framework's runtime view of this index):
`not-yet-fetched` → `loading` → `loaded` (zero or more subjects) | `unavailable` (index fetch
failed — framework shell still renders per the Edge Case "framework's own shell does not hard-fail
merely because [dependent] content is momentarily unavailable"; the subjects area itself reports
unavailable).

## SubjectLoadState

Per-subject runtime state, scoped to one subject the visitor has navigated into (`/subjects/
:subjectId`). Drives the three UI states from research.md Decision 4.

| State | Meaning | Triggers |
|---|---|---|
| `loading` | Manifest and/or bundle fetch in flight. | Visitor navigates to `/subjects/:subjectId`. Shown immediately, no delay (FR-002a). |
| `ready` | Manifest fetched, `contractVersion` compatible, bundle `import()`-ed and its registration function executed successfully. | Both fetches resolve and the compatibility check (below) passes. |
| `unavailable` | Manifest missing/fetch failed, bundle fetch/execution failed, `contractVersion` incompatible, or the 10s timeout (research.md Decision 4) elapsed. | Any failure path; terminal state, no silent fallback to stale/other-subject content (FR-009, Edge Cases). |

**Validation / transition rules**:
- `loading` → `ready` or `loading` → `unavailable` are the only transitions; there is no path back
  to `loading` without a fresh navigation (re-entering the route resets state).
- Compatibility check: the framework's loader declares a range of `contractVersion` values it
  accepts (its own `@learncoreskills/subject-contract` dependency's version, per normal semver
  compatibility — a subject built against a lower minor/patch version within the same major is
  compatible; a different major is not). A failed check MUST short-circuit to `unavailable` without
  attempting to execute the subject's bundle code.

## ContentIndex (Blog / Docs)

Shared shape for both the blog and docs runtime content indexes (research.md Decision 6),
published by `blog`'s and `specs`' own workflows respectively to `distrib/blog/index.json` and
`distrib/docs/index.json`. This replaces the fields `loadBlog.ts`/`loadNarrativeDocs.ts` compute
today via `import.meta.glob` + `extractTitle`/`extractSummary`/`parseBlogFilename` — same fields,
now precomputed at publish time instead of at framework build time.

| Field | Type | Notes |
|---|---|---|
| `entries` | ContentEntry[] | One per post (blog) or page (docs). |
| `generatedAt` | string (ISO date) | Diagnostic only. |

### ContentEntry

| Field | Type | Notes |
|---|---|---|
| `id` | string | Stable slug, used in the existing URL shape (`/blog/:id`, `/docs/:id` — FR-012). |
| `date` | string (ISO date, blog only) | Sort key for blog listing ordering (existing behavior, unchanged per FR-010). |
| `title` | string | Extracted at publish time (same logic as today's `extractTitle`). |
| `summary` | string (blog only) | Extracted at publish time (same logic as today's `extractSummary`). |
| `contentUrl` | string (URL) | Where the framework fetches this entry's full markdown body on demand (detail view), rather than shipping every body in the index. |

**Validation rules**:
- `id` MUST be unique within one `ContentIndex` (duplicate slugs are a publish-time error for that
  content repo's own workflow).
- The framework MUST treat a fetch failure for `contentUrl` (detail view) the same as a subject
  bundle failure — a visible unavailable state, never silently blank or stale content (Edge Cases).

## Relationships

```
Framework shell
  ├─ fetches (startup, non-blocking) ──> SubjectsIndex ──contains──> SubjectManifest[] (summary)
  ├─ on navigate to a subject ────────> SubjectManifest (full) ──validates──> contractVersion
  │                                                                  │
  │                                                          compatible? ── no ──> SubjectLoadState=unavailable
  │                                                                  │ yes
  │                                                                  v
  │                                                          import() entryUrl ──> SubjectLoadState=ready
  │
  ├─ fetches (blog route) ────────────> ContentIndex (blog) ──contains──> ContentEntry[]
  └─ fetches (docs route) ────────────> ContentIndex (docs) ──contains──> ContentEntry[]
```

No entity here touches local-first profile/progress storage (Constitution Principle IV, FR-011) —
that remains entirely owned by the existing `@learncoreskills/profiles`/`@learncoreskills/
mastery-engine` packages and their existing on-device storage shape, untouched by this feature.
