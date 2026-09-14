# Screen-Flow Contract: Parent Area

This feature adds one new route to `apps/web`'s existing router (introduced by
`010-docs-and-blog`) and reuses that feature's `docs.css` professional theme rather than adding a
second one.

## Routes

```text
/                actual practice app (009's existing screen flow, unchanged)
/docs, /docs/:id, /blog, /blog/:id   unchanged, from 010-docs-and-blog
/parent          ParentArea — advancement report + export/import for the active child
```

- **`/parent`'s advancement report and export require an active child profile**, same reasoning
  as `/docs`/`/blog` not requiring one (per `010` FR-011) doesn't apply here — there's nothing
  meaningful to report or export without a child. If there is no active child when `/parent` is
  opened, it shows a short "create a child profile first" state with a link to `/` in place of the
  report/export. **Import is the one exception** — it must stay reachable even with zero existing
  profiles, since restoring a backup onto a brand-new device is exactly the "zero profiles" case
  (spec User Story 2, AS-2) — so `ImportChildButton` renders in both the no-active-child and
  active-child states.
- **`ParentArea` always renders a "Back to practice app" link** to `/`, and applies the existing
  professional/calm `docs.css` theme (same theme `010` introduced) — not a new one (FR-001).
- **A "Parent Area" nav link is added to `PracticeApp`'s header** (`apps/web/src/App.tsx`),
  alongside the existing "Documentation" link, so it's reachable in both directions (FR-001,
  User Story 1 AS-3).

## `ParentArea` composition

```text
ParentArea
├── AdvancementReport        — active child's per-competency mastery (FR-002), or a
│                               "no progress yet" state (FR-003)
├── ExportChildButton        — downloads the active child as a ChildExportFileV1 (FR-004)
└── ImportChildButton
    └── ImportConflictDialog — shown only when the imported file's profile.id matches an
                                existing local profile (research.md Decision 5); offers
                                "import as a new profile" vs "replace this profile's data"
                                (FR-008); not shown on a clean import with no id collision
```

- **`AdvancementReport`** takes no new props beyond what `useMastery`/`useProfiles` already
  provide — it is a parent-facing rendering of the same `CompetencyMastery` the child-facing
  `MasteryDisplay` already shows, not a new data source.
- **`ExportChildButton`** is disabled (or hidden) when there is no active child, since there is
  nothing to export.
- **`ImportChildButton`** opens a native file picker (research.md Decision 4). On a file that
  fails to parse (`parseChildExport` returns `ok: false`), it shows the reason-specific message
  from `contracts/child-export-file.md`'s four `reason` values — never a generic/blank error.
- On successful import (no conflict, or a conflict resolved by the parent), `ParentArea`'s child
  list/active-child state refreshes the same way `useProfiles`'s existing `createProfile` already
  triggers a refresh today — no separate refresh mechanism is introduced.

## Consumer guarantees

- Navigating `/` → `/parent` → `/` at least once never lands on a broken or blank page (mirrors
  `010`'s SC-004 for its own docs/blog round trip).
- `/parent` never renders any UI in the child-facing playful (`App.css`) style — it is fully
  contained within the `docs.css` theme boundary, same isolation `010`'s `DocsLayout` already
  established.
