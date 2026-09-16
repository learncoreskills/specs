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

*(Updated by the 2026-09-16 menu-restructure amendment: child/grade now shows directly on the menu
bar without opening the menu, and "switch kid" is a Switch Kid card on the home page rather than an
in-menu popover.)*

1. From a fresh (no-child) state on `/`, confirm the menu bar shows an "add or choose a child"
   invitation directly (no menu-opening needed) — Acceptance Scenario 5 — and confirm the always-
   rendered Switch Kid card on the home page offers the add-child form.
2. Create a first child via the home page's Switch Kid card. Confirm the menu bar now shows that
   child's name and grade, still without opening the menu.
3. From any non-home page (e.g. `/docs`), open the menu and click "Switch kid." Confirm you land on
   the home page with the Switch Kid card in view, showing the existing child as a choice plus an
   "add a new child" path — Acceptance Scenario 2, and the Edge Case for switch-kid with only one
   existing child.
4. Add a second child from the Switch Kid card using the same fields/validation as before (alias
   required, grade optional). Confirm the new child becomes active everywhere (check another page)
   and appears on the menu bar — Acceptance Scenario 4, FR-009.
5. On the Switch Kid card, choose the first (now inactive) child. Confirm it becomes active
   app-wide immediately, the menu bar updates, and this took 2 clicks or fewer (menu → "Switch kid"
   link, then choose child) — Acceptance Scenario 3, SC-002.
6. Confirm the home page's Subjects area no longer shows an inline add-child form once a child is
   active (FR-010) — the Switch Kid card is the one place that flow lives, both before and after a
   child exists.

## Scenario 3 — Documentation and Blog reachable from anywhere (User Story 3)

1. From a non-home page (e.g. `/parent`), click the nav's "Documentation" link. Confirm the same
   `/docs` content that today's home page link opens is shown.
2. Repeat for "Blog" → `/blog`.

## Scenario 4 — Language flag preference persists (User Story 4, SC-004)

*(Updated by the 2026-09-16 menu-restructure amendment: the menu bar shows only the single
selected flag; the full English/French choice list now lives on the Switch Language card.)*

1. On first load (clean `localStorage`), confirm the menu bar shows the English flag selected by
   default, without opening the menu — Acceptance Scenario 1.
2. Open the menu and click "Switch language." Confirm you land on the home page with the Switch
   Language card in view, showing both flags. Select the French flag there. Confirm the menu bar
   now shows French selected, and confirm no other visible text anywhere in the app changed —
   Acceptance Scenario 3, FR-013.
3. Reload the page (full browser refresh, not client-side navigation). Confirm the menu bar still
   shows the French flag selected — Acceptance Scenario 2, SC-004.

## Scenario 5 — Narrow screen (Edge Case, FR-015)

*(Updated by the 2026-09-16 menu-restructure amendment: child/grade and the language flag are
never among the controls collapsed behind the disclosure.)*

1. Resize the browser (or use device emulation) to a narrow/phone width.
2. Confirm the current-page indicator, the active child/grade display, and the selected-language
   flag all remain directly visible on the menu bar (never collapsed away), and confirm every other
   control (Documentation/Blog links, "Switch kid," "Switch language") is still reachable —
   collapsed behind a secondary `<details>` disclosure is acceptable for those, hidden/unreachable
   is not, and it's never acceptable for child/grade or the language flag.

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
