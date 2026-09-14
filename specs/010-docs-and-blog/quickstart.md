# Quickstart: Documentation & Blog

Validates the feature end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app`, `learncoreskills/specs`, and `learncoreskills/blog` checked out as
  sibling directories (i.e. `../specs` and `../blog` relative to `app/`) — required for content
  bundling (research.md Decision 1). This matches the layout already assumed by each repo's
  `CLAUDE.md`.
- npm installed at the `app` workspace root.

## Setup

```bash
cd app
npm install
```

## Run

```bash
npm run dev --workspace apps/web
# then open http://localhost:5173/docs and http://localhost:5173/blog
```

## Run the new unit tests

```bash
npm test --workspace apps/web
npm run coverage --workspace apps/web   # ADR-0004's 70% bar for apps/web
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — documentation index shows every spec (User Story 1, AS-1)

Open `/docs`. Expect: an entry for every folder under `specs/specs/` (currently 10: `001`–`010`),
plus the narrative docs (`docs/product/vision.md`, `docs/product/CURRICULUM.md`,
`docs/architecture/ARCHITECTURE.md`, and each file under `docs/architecture/decisions/`) — 20+
entries total, grouped by category.

### Scenario 2 — an individual document renders fully (User Story 1, AS-2)

Open `/docs/003-mastery-engine`. Expect: the full `spec.md` content — headings, the Acceptance
Scenarios lists, the Functional Requirements list, and the `## Success Criteria` table-like list
— all rendered as structured HTML, not a wall of raw markdown syntax, in the `docs.css` theme
(not `App.css`).

### Scenario 3 — a planned (not-yet-built) spec is clearly marked (User Story 1, AS-3)

Open `/docs`. Expect: `007-printable-worksheets` and `008-teacher-mode` show a "Planned" badge
(no `tasks.md` exists for either — data-model.md `DocStatus` table); `001`–`006`, `009` show
"Shipped" (fully-checked `tasks.md`); `010` itself shows "Planned" or "In Progress" depending on
this feature's own `tasks.md` state at the time it's viewed.

### Scenario 4 — blog index lists posts newest first (User Story 2, AS-1)

Open `/blog`. Expect: `2026-09-14-daily-practice-plan-and-implementation` listed above
`2026-09-13-v1-app-shell-plan-and-implementation`, both above `2026-09-12-init-git-hub` — and
neither `README.md` nor `CLAUDE.md` appears as a post (`parseBlogFilename` excludes both).

### Scenario 5 — an individual blog post renders fully (User Story 2, AS-2)

Open `/blog/daily-practice-plan-and-implementation`. Expect: the full post content rendered in
the `docs.css` theme, with its title and date visible.

### Scenario 6 — navigation between the two visual worlds is always available (User Story 3, AS-1/AS-2)

From `/docs` or `/blog`, expect a visible "Back to practice app" link to `/`. From `/` (the
practice app header), expect a visible "Documentation" link to `/docs`. Confirm visiting each
doesn't leave any element of the other route's CSS theme applied (open dev tools, check no
`docs.css`-scoped class survives onto `/`, and vice versa) — SC-003's "distinguishable without
reading text" check.

### Edge case — malformed/unsupported markdown doesn't crash the page

Temporarily rename a document's `#` first line to invalid syntax the renderer chokes on (or
mock `MarkdownContent` to throw in a test) and confirm only that one document shows a
"couldn't be displayed" message — the rest of `/docs` (index, other documents, the practice app)
keeps working. Covered as an automated test via `MarkdownErrorBoundary`, not by hand-editing repo
content.

### Edge case — unknown `:id` shows a not-found state, not a crash

Open `/docs/does-not-exist` and `/blog/does-not-exist`. Expect a clear "not found" message with a
link back to the relevant index, not a blank page or thrown error.

### Edge case — deriveSpecStatus / parseBlogFilename never throw

```ts
import { deriveSpecStatus, parseBlogFilename } from "../src/content/index.js";

deriveSpecStatus(null);                          // "planned" — no tasks.md
deriveSpecStatus("- [ ] T001 ...\n- [x] T002 ..."); // "in-progress" — one unchecked
deriveSpecStatus("- [x] T001 ...\n- [x] T002 ...");// "shipped" — none unchecked
parseBlogFilename("README.md");                   // null
parseBlogFilename("2026-09-14-daily-practice-plan-and-implementation.md");
// { date: "2026-09-14", id: "daily-practice-plan-and-implementation" }
```

## Expected outcome

All scenarios above pass as Vitest + React Testing Library tests in `apps/web/tests/` (or
colocated `*.test.ts(x)` files, matching `009`'s convention), with `apps/web`'s existing 70%
coverage bar (ADR-0004) still cleared. `npm run build --workspace apps/web` succeeds and produces
a bundle containing the `/docs` and `/blog` routes with no runtime network calls.
