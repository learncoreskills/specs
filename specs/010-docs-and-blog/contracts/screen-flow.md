# Screen-Flow Contract: Documentation & Blog

This feature adds a router to `apps/web` (previously single-screen, per `009`'s contract) and two
new content-loading module signatures. Its "contract" is the route map, plus those signatures.

## Routes

```text
/                actual practice app (009's existing screen flow, unchanged, still profile-gated)
/docs            DocsIndex — every DocumentationEntry, grouped by category, status-badged
/docs/:id        DocPage — one DocumentationEntry's full rendered content
/blog            BlogIndex — every BlogPost, newest first
/blog/:id        BlogPostPage — one BlogPost's full rendered content
```

- **`/` is unchanged** — `009-v1-app-shell`'s existing `Screen` state (`NoProfiles` /
  `ProfileActive` / `InSession` / `SessionSummary`) still governs everything under this route.
  This feature only adds a small "Documentation" nav link visible from `/`'s header (FR-008, User
  Story 3 AS-2) — it does not touch the profile-gate logic itself.
- **`/docs`, `/docs/:id`, `/blog`, `/blog/:id` are reachable with no profile required** (FR-011)
  — they render inside `DocsLayout`, never inside the profile-gated tree.
- **`DocsLayout` always renders a "Back to practice app" link** to `/` (FR-008, User Story 3 AS-1)
  and applies the professional/calm CSS theme (`docs.css`, FR-007) — the child-facing `App.css`
  theme is scoped so it never applies inside `DocsLayout`, and vice versa.
- **An unknown `:id`** (typo'd URL, or content removed in a future deploy) renders a "not found"
  state inside `DocPage`/`BlogPostPage` rather than crashing — same defensive posture as the
  malformed-markdown edge case below.

## New module signatures (`apps/web/src/content/`)

```ts
export type DocStatus = "shipped" | "in-progress" | "planned";

export interface DocumentationEntry {
  id: string;
  title: string;
  category: "spec" | "product" | "architecture";
  status?: DocStatus; // only for category "spec"
  content: string;
}

export interface BlogPost {
  id: string;
  date: string; // YYYY-MM-DD
  title: string;
  content: string;
}

/** Pure. tasksMdContent is the raw tasks.md text, or null if the file doesn't exist. */
export function deriveSpecStatus(tasksMdContent: string | null): DocStatus;

/** Pure. Returns null if filename doesn't match "YYYY-MM-DD-<slug>.md". */
export function parseBlogFilename(filename: string): { date: string; id: string } | null;

// Computed once at module load from bundled content (research.md Decision 1):
export const documentationEntries: DocumentationEntry[];
export const blogPosts: BlogPost[]; // pre-sorted newest first
```

## Consumer guarantees

- **`documentationEntries` and `blogPosts` are computed once, synchronously, at module load** —
  no loading state is ever shown for the index pages themselves (content is already bundled into
  the JS, per FR-009); only per-document rendering can show a (rare, error-only) failure state.
- **A malformed or unsupported markdown document never crashes the page.** Every rendered document
  goes through `MarkdownContent`, wrapped in a `MarkdownErrorBoundary` — a rendering failure shows
  a "this document couldn't be displayed" message scoped to that one document, leaving the rest of
  the index and the practice app fully usable (spec Edge Cases).
- **`deriveSpecStatus` and `parseBlogFilename` never throw** — every input either produces a valid
  result or (for `parseBlogFilename`) `null`, which callers filter out (data-model.md Validation
  rules).
- **No child/profile data is read or written anywhere in this feature's code** — `documentationEntries`
  and `blogPosts` are the same for every visitor, profile or no profile (Constitution IV).
