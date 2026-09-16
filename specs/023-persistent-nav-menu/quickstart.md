# Quickstart: Validating the Persistent Navigation Menu

Validation scenarios below map directly to the spec's Acceptance Scenarios and Success Criteria.
Run these against the `app` repo once implementation lands on this branch.

## Prerequisites

```bash
cd app
npm install
npm run dev --workspace=@learncoreskills/web   # or: cd apps/web && npm run dev
```

Open the printed local URL in a browser. Clear `localStorage` for that origin first (or use a
private window) to start from a clean first-run state.

## Scenario 1 — Menu present and current on every page (User Story 1, SC-001, SC-003)

1. Load `/`. Confirm a fixed nav is visible without scrolling, indicating "Home."
2. Create a child (see Scenario 2) and navigate to Mathematics (`/subjects/mathematics`). Confirm
   the same nav is present, now indicating "Mathematics," in the same on-screen position.
3. Navigate to `/docs`, `/blog`, `/parent` in turn. Confirm the same nav persists on each, with the
   current-page indicator updating to "Documentation" / "Blog" / "Parent Area" respectively, and
   confirm none of these pages renders a second/duplicate header alongside it.
4. On a long page (e.g. `/docs/<some-doc-with-scroll>` or `/blog/<some-post>`), scroll down.
   Confirm the nav stays fixed/visible while content scrolls (Acceptance Scenario 3).

## Scenario 2 — Active child, grade, and switch-kid (User Story 2, SC-002)

1. From a fresh (no-child) state on `/`, confirm the nav shows an "add or choose a child"
   invitation (not a blank child/grade area) — Acceptance Scenario 5.
2. Create a first child via the home page's existing add-child form (still inline pre-first-child,
   per FR-010's scope). Confirm the nav now shows that child's name and grade.
3. From any non-home page (e.g. `/docs`), open "switch kid" from the nav. Confirm the existing
   child appears as a choice, and an "add a new child" path is also offered — Acceptance Scenario
   2, and the Edge Case for switch-kid with only one existing child.
4. Add a second child from the switch-kid panel using the same fields/validation as today's
   children screen (alias required, grade optional). Confirm the new child becomes active
   everywhere (check another page) and appears in the nav — Acceptance Scenario 4, FR-009.
5. Open switch-kid again and choose the first (now inactive) child. Confirm it becomes active
   app-wide immediately, the nav updates, and this took 2 clicks or fewer (open switch-kid, choose
   child) — Acceptance Scenario 3, SC-002.
6. Confirm the home page no longer shows the children/add-child screen inline once a child is
   active (FR-010) — the only add/switch path from here on is the nav's switch-kid control.

## Scenario 3 — Documentation and Blog reachable from anywhere (User Story 3)

1. From a non-home page (e.g. `/parent`), click the nav's "Documentation" link. Confirm the same
   `/docs` content that today's home page link opens is shown.
2. Repeat for "Blog" → `/blog`.

## Scenario 4 — Language flag preference persists (User Story 4, SC-004)

1. On first load (clean `localStorage`), confirm the nav shows the English flag selected by
   default — Acceptance Scenario 1.
2. Select the French flag. Confirm the nav now shows French selected, and confirm no other visible
   text anywhere in the app changed — Acceptance Scenario 3, FR-013.
3. Reload the page (full browser refresh, not client-side navigation). Confirm the French flag is
   still shown as selected — Acceptance Scenario 2, SC-004.

## Scenario 5 — Narrow screen (Edge Case, FR-015)

1. Resize the browser (or use device emulation) to a narrow/phone width.
2. Confirm the current-page indicator remains visible, and confirm every other control (doc/blog
   links, child/grade display, switch kid, language flag) is still reachable — collapsed behind a
   secondary `<details>` disclosure is acceptable, hidden/unreachable is not.

## Scenario 6 — Active child removed mid-session (Edge Case)

1. With a child active on some page, remove/delete that child (via the parent area's existing
   export/delete flow, if present, or by clearing that child's profile in storage).
2. Confirm the nav falls back to the "no active child" invitation state rather than showing a stale
   name/grade.

## Automated coverage (run alongside manual validation)

```bash
cd app
npm run lint
npm run typecheck
npm test
npm run coverage
```

Or via the repo's existing `validate-before-commit` skill / `apps/web` pre-commit script, which
bundles the four commands above.
