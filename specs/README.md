# Specs

Everything is spec-driven. The folder is split by lifecycle stage:

| Folder | Holds |
|---|---|
| [`domain/`](domain/) | **Implemented** product, one self-sufficient spec per domain (`domain/<name>/spec.md`). Requirements, behaviour, key decisions and pointers to code; detailed enough to reimplement the domain from scratch. No plan, no tasks. |
| [`feature/`](feature/) | **In progress**, standard spec-kit folders (`feature/<NNN-slug>/` with `spec.md`, `plan.md`, `tasks.md`, ...). New features are created here (`create-new-feature.sh`, `/speckit-specify`). |
| [`BACKLOG.md`](BACKLOG.md) | Ideas and remaining work that have no spec yet. |

Lifecycle: idea (BACKLOG) -> `feature/<NNN-slug>/` (specify, plan, tasks, implement, blog) -> merged into the
matching `domain/<name>/spec.md` -> feature folder deleted (done by the `spec-consolidator` agent).
Source ids cited in domain specs (such as `specs/062-pv-maternelle-activities`) are historical labels of folders that
no longer exist. **The next spec number is 099**; numbers are never reused (`create-new-feature.sh` enforces the floor).
Work happens on `main`; branches only when genuinely needed and owner-approved.

The app's `/docs` area lists every `domain/*/spec.md` (always "shipped") and every `feature/*/spec.md`
(status derived from its `tasks.md`).

## Domains (implemented)

| Domain | What it covers | Source specs |
|---|---|---|
| [competency-model-and-reference](domain/competency-model-and-reference/spec.md) | Competency model, validation, mathematics content structure, skills reference, row titles, detailed syllabus migration (ids, alias map, regrade) | 001, 013, 030, 031, 052, 057 |
| [mastery-and-scoring](domain/mastery-and-scoring/spec.md) | Mastery signals and formula, pass status and score fraction, timeouts, session shape, skill table, library-only grade progression and daily plan | 003, 005, 009, 016, 017, 018, 019, 024, 048 |
| [activity-engine-and-plugins](domain/activity-engine-and-plugins/spec.md) | Plugin contract, registry, templates, framework domain layer, animated scene engine | 004, 026, 034, 049 |
| [activity-formats-and-exercises](domain/activity-formats-and-exercises/spec.md) | Mental arithmetic, number sense, place value, template reworks (matching, ordering, find-the-quantity, ruler, pictogram, rule-finding) | 002, 014, 015, 020, 021, 033-039, 079, 081-085, 087 |
| [place-value-activities](domain/place-value-activities/spec.md) | Place-value activities per grade, Maternelle to G6, cross-grade rules, deferred items | 062, 064-069 |
| [profiles-and-persistence](domain/profiles-and-persistence/spec.md) | Child profiles, privacy, IndexedDB storage, single progress store, export/import file format, delete child | 006, 009, 011, 032, 043, 063, 090, 093 (practice notes only) |
| [navigation-and-urls](domain/navigation-and-urls/spec.md) | Persistent menu, home, subject page (Syllabus/Activity tabs), URL structure and breadcrumbs, fluid navigation | 009, 022, 023, 024, 025, 041, 047, 053, 060, 080, 088 |
| [i18n](domain/i18n/spec.md) | English/French chrome and content, language in the URL, fallback rules | 028 |
| [seo-and-deployment](domain/seo-and-deployment/spec.md) | Language routing, prerendered SEO, sitemap, independent deployment, subject contract, build footer | 027, 029, 042 |
| [homepage-and-content](domain/homepage-and-content/spec.md) | First-visit homepage and home marketing, help centre and guides, documentation area, blog area | 010, 040, 061, 075 |
| [ads-and-consent](domain/ads-and-consent/spec.md) | Ad placement (content screens only, never inside activities), consent and child-directed ads, AdSense publisher content and compliance | 058 |
| [parent-area-and-reports](domain/parent-area-and-reports/spec.md) | Parent area, radar charts, progress report and drill-down, skill table, export/import/delete UI | 011, 012, 013, 016, 056 |
| [preschool](domain/preschool/spec.md) | Pre-school (K) tier, laddered activities, merged number skills, second release, K number sense, Maternelle core activities, scene redesigns and Touch Once | 017, 045, 050, 051, 055, 059, 070, preschool-second-release |
| [mental-math](domain/mental-math/spec.md) | Printable daily mental-math sheets per level and the technique trainer (lessons, reviews, drill, print) | 073, 086, 089, 091, 092 |
| [mathematics](domain/mathematics/spec.md) | Mathematics subject: at least two playable activities per detailed-syllabus skill (K to G4) | 071, 076 |

## Features (in progress)

| Feature | What it is |
|---|---|
| [077-remaining-tasks](feature/077-remaining-tasks/spec.md) | Open owner and Claude tasks left from merged features (manual checks, AdSense review and resubmission, live deploy) |
| [078-framework-modularisation](feature/078-framework-modularisation/spec.md) | `apps/web` as a minimal framework shell with runtime-loaded modules |
| [094-activity-engine](feature/094-activity-engine/spec.md) | Standalone HTML games from a short request (draft for owner review) |
| [095-one-sea-redesign](feature/095-one-sea-redesign/spec.md) | The child side as one sea game; built, awaiting the test with children |
| [096-seas-collection-and-plugins](feature/096-seas-collection-and-plugins/spec.md) | All subjects, one collection page, real plugins |
| [097-island-quest-friends](feature/097-island-quest-friends/spec.md) | One friend per island |

Unstarted P3 ideas (printable worksheets, teacher mode) are in [BACKLOG.md](BACKLOG.md).
