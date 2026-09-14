# Implementation Plan: Parent Area — Advancement Report & Data Export/Import

**Branch**: `011-parent-area-export-import` | **Date**: 2026-09-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/011-parent-area-export-import/spec.md`

## Summary

Add a professional, parent-facing area (`/parent`) to `apps/web`, reachable from the practice app
and reusing the calm/professional theme already introduced by `010-docs-and-blog`. It shows a
minimal advancement report for the active child (real per-competency mastery via the existing
mastery engine — no new computation) and lets a parent export that child (profile + full
mastery-signal log) to a single JSON file, and import such a file back in — on the same device or
a different one. The file format carries an explicit `schemaVersion` integer so future app
versions can keep reading old files (migrating forward) while refusing files newer than they
understand. All export/import logic that touches the file's shape is pure and lives in a new
`packages/core/child-export` package, mirroring how `mastery-engine` and `profiles` already
separate pure computation from `apps/web`'s localStorage I/O.

## Technical Context

**Language/Version**: TypeScript ^7.0.2, React 19 (matches `apps/web` today)

**Primary Dependencies**: None new. Export/import uses native browser APIs only — `Blob` +
`URL.createObjectURL` + an `<a download>` element for export, `<input type="file">` +
`File.text()` for import. The parent area reuses `react-router-dom` (already a dependency, added
by `010-docs-and-blog`) for the `/parent` route and the existing `docs.css` professional theme
for styling — no second theme file needed.

**Storage**: Reads/writes the same two localStorage keys that already exist
(`learncoreskills.profiles` via `@learncoreskills/profiles`, and
`learncoreskills.child.<id>.mastery-signals` via `apps/web/src/storage/masterySignals.ts`). Two
small write-path additions are needed for import: an upsert-by-id profile write (today's
`createChildProfile` always mints a fresh id) and a bulk signal-log write (today's
`appendMasterySignal` only appends one signal at a time). No new storage key is introduced.

**Testing**: Vitest + React Testing Library (matches `009`/`010`'s pattern). The
`child-export` package's `serialize`/`parse`/`migrate` functions are pure and get direct unit
tests per Constitution VI, including one fixture file per released schema version so a future
migration can't silently break an older format without a failing test.

**Target Platform**: Browser, client-side only (ADR-0006) — export/import round-trips entirely
on-device; no network call is introduced.

**Project Type**: One new pure package (`packages/core/child-export`) plus an `apps/web`-only UI
addition (`/parent` route and its components) — same split `009`/`010` already established
between portable core logic and app-only presentation/wiring.

**Constraints**: Schema migrations (FR-005) MUST be pure, unit-tested functions, never applied
silently without a corresponding fixture test (Constitution VI). Import MUST reject a
newer-than-supported `schemaVersion` and any malformed/unreadable file (FR-007) rather than
guess. The parent area MUST use the existing calm/professional `docs.css` theme, not the
child-facing playful one (Product Constraints, two-audience split).

**Scale/Scope**: One new package (`packages/core/child-export`, ~4 source files), two small
additions to existing `apps/web/src/storage` and `packages/core/profiles` write paths, and
~6 new `apps/web` components/routes under a new `apps/web/src/components/parent/` directory. No
CI workflow change (unlike `010`, this feature has no external-repo content dependency).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | Parent area is reachable from, and returns to, the practice app but never gates or interrupts it | PASS |
| II. Mastery Over Completion | Advancement report displays the existing mastery engine's output unchanged — no new mastery formula | PASS |
| III. Progressive, Non-Linear Difficulty | No tier/competency logic changes | N/A |
| IV. Local-First Privacy | Export/import satisfies the constitution's explicit "export, backup, and restore of a child's progress MUST be supported" requirement; both operations are fully on-device, no server involved | PASS |
| V. Plugin Architecture for Exercises | No exercise plugin involved | N/A |
| VI. Determinism & Testability | Serialize/parse/migrate functions in `child-export` are pure and directly unit-tested, including a fixture per schema version (see Constraints above) | PASS |
| VII. Multilingual, Multi-Subject by Design | UI strings hardcoded English, matching the rest of `apps/web` today (pre-existing project-wide gap, not newly introduced here) | PASS (pre-existing gap) |
| VIII. Free Core, Paid Convenience | Advancement report and export/import are free, ungated core-product capabilities per Principle IV, not monetized features | PASS |
| Product Constraints — two-audience look-and-feel split | Parent area reuses the calm/professional `docs.css` theme from `010`, distinct from the child-facing practice loop | PASS |
| Product Constraints — no backend/API/DB for V1 | Export/import is a client-side file download/upload; no backend surface added | PASS |

No violations requiring justification. Complexity Tracking table is not needed.

*Post-Phase-1 re-check*: Design artifacts below (research.md, data-model.md, contracts/) introduce
no dependency, storage key, or backend surface beyond what's assumed above. Gates still pass
unchanged.

## Project Structure

### Documentation (this feature)

```text
specs/011-parent-area-export-import/
├── plan.md               # This file (/speckit-plan command output)
├── research.md           # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md         # Phase 1 output (/speckit-plan command)
├── contracts/            # Phase 1 output (/speckit-plan command)
│   ├── child-export-file.md
│   └── screen-flow.md
└── tasks.md              # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root: `learncoreskills/app`)

```text
packages/core/child-export/            # NEW — pure package, no I/O
├── package.json
├── src/
│   ├── types.ts                       # ChildExportFile (versioned union), CURRENT_SCHEMA_VERSION
│   ├── serialize.ts + .test.ts        # pure: (ChildProfile, MasterySignal[]) -> ChildExportFile (current version)
│   ├── migrations.ts + .test.ts       # pure: ordered per-version migration steps
│   ├── parse.ts + .test.ts            # pure: unknown -> ParsedChildExport | ParseError; runs migrations, rejects newer versions
│   └── index.ts                       # barrel export
└── tests/fixtures/                    # one sample export file per released schema version

packages/core/profiles/
├── src/
│   ├── profiles.ts                    # MODIFIED — add upsertChildProfile(store, profile) for import
│   └── profiles.test.ts               # MODIFIED — cases for upsert-new vs upsert-existing

apps/web/
├── src/
│   ├── storage/
│   │   └── masterySignals.ts          # MODIFIED — add writeMasterySignals(childId, signals) bulk overwrite
│   ├── io/
│   │   ├── exportChild.ts + .test.ts  # builds ChildExportFile from storage for a childId, triggers browser download
│   │   └── importChild.ts + .test.ts  # reads a File, calls child-export's parse, writes via upsertChildProfile + writeMasterySignals
│   ├── components/parent/
│   │   ├── ParentArea.tsx + .test.tsx         # /parent — layout using docs.css theme + "Back to practice app"
│   │   ├── AdvancementReport.tsx + .test.tsx  # reuses useMastery; "no progress yet" state per FR-003
│   │   ├── ExportChildButton.tsx + .test.tsx  # triggers exportChild for the active child
│   │   ├── ImportChildButton.tsx + .test.tsx  # file picker + conflict-resolution UI (FR-008)
│   │   └── ImportConflictDialog.tsx + .test.tsx  # "new profile" vs "replace existing" choice, shown only on id collision
│   └── App.tsx + App.test.tsx         # MODIFIED — adds /parent route + a "Parent Area" nav link from PracticeApp
```

**Structure Decision**: The versioned file format and its migration logic are the part of this
feature with a real compatibility contract to keep (per spec User Story 3) — that's exactly the
kind of portable, pure logic the existing `packages/core/*` packages are for, so it gets its own
package (`child-export`) rather than living inline in `apps/web`, consistent with how
`mastery-engine` and `profiles` are already split out. Everything else (routes, buttons, the
report view, and the small storage read/write additions) is `apps/web`-only presentation/wiring,
following the same reasoning `009`/`010` used for their own app-only additions.

## Complexity Tracking

*No Constitution Check violations — this section is intentionally empty.*
