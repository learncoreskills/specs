# Contract: Framework ↔ Blog/Docs Content (runtime fetch)

Shared contract for both the blog and docs deployments (research.md Decision 6). Each is published
independently (`blog`'s own workflow → `distrib/blog/`, `specs`' own workflow → `distrib/docs/`)
but both expose the same index + per-entry shape, so the framework uses one fetch/render
implementation for both routes.

## 1. Index schema (JSON, fetched over HTTP)

```ts
/** Published at distrib/blog/index.json or distrib/docs/index.json. */
export interface ContentIndex {
  entries: ContentEntry[];
  /** ISO date this index was published; diagnostic only. */
  generatedAt: string;
}

export interface ContentEntry {
  /** Stable slug; matches the existing /blog/:id or /docs/:id URL segment (FR-012). */
  id: string;
  /** ISO date; blog only (sort key for listing order). Absent for docs entries. */
  date?: string;
  /** Computed the same way today's extractTitle() computes it, now at publish time. */
  title: string;
  /** Computed the same way today's extractSummary() computes it; blog only. */
  summary?: string;
  /** URL the framework fetches on demand for the detail view's full markdown body. */
  contentUrl: string;
}
```

## 2. Ordering

- Blog: `entries` consumers MUST sort by `date` descending for the listing view — same rule as
  today's `loadBlog()` (`b.date.localeCompare(a.date)`); the publish-time index generator MAY
  already emit them pre-sorted, but the framework MUST NOT assume so (no ordering guarantee is
  part of this contract — sort client-side to stay correct regardless of publish-time ordering).
- Docs: ordering is whatever `loadNarrativeDocs.ts`'s existing consumer expects today (unchanged by
  this feature — FR-010); this contract only relocates *where* the title/summary are computed, not
  how the docs area orders or groups them.

## 3. Failure behavior

- Index fetch failure (network error, non-2xx, malformed JSON): the blog/docs area reports itself
  unavailable (same loading → unavailable pattern as SubjectLoadState, data-model.md) rather than
  crashing the page or showing stale content — per the Edge Case: "blog/docs remain reachable and
  functional even if a framework deploy is mid-rollout, and the framework's own shell does not
  hard-fail merely because blog or docs content is momentarily unavailable."
- Per-entry `contentUrl` fetch failure (detail view): same unavailable treatment, scoped to that
  one entry — the listing itself (already loaded from the index) is unaffected.

## 4. Versioning policy

This is an additive-only contract for this feature's scope: adding an optional field is
non-breaking; removing or renaming `id`, `title`, or `contentUrl`, or changing `entries`'s meaning,
would be breaking and requires updating both the publishing workflow(s) and the framework's fetch
code together (unlike the subject contract, there is no separate "old index still being served by
an unrelated deploy" scenario to guard against at runtime, since blog/docs each publish from a
single source repo under this project's own control — no external/third-party index producers are
in scope).
