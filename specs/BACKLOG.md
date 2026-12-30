# Feature backlog

Unspecced ideas and open follow-ups. Work that has a spec lives in `specs/feature/<NNN-slug>/tasks.md`
(owner-only open items: `077-remaining-tasks`). "Owner" = needs the site owner.

## Open follow-ups

| # | Item | Who | Notes |
|---|---|---|---|
| 1 | Redeploy, then re-run `node apps/web/scripts/smokeLive.mjs` in `app` | Owner deploys | Last run (2026-10-09) failed: `/docs/index.json` 404 (C1); only 2 `/fr/blog/` URLs in the sitemap, 12 expected (C2, also in the local build); terms-page blog post under 300 words in en and fr (C3); two en posts without an hreflang counterpart link (C6: kindergarten-number-sense, birth-year-and-clearer-progress); live build was stale |
| 2 | Mathematics depends on hand-packed `vendor/*.tgz` copies of the `app` core packages | Claude drafts, owner picks the publishing route | CI needs the `app` checkout and version skew goes undetected. Proposed: publish the packages to a registry (GitHub Packages) with semver and depend on versions; no change to the subject contract |
| 3 | Rewrite `docs/product/MATH-COMPETENCY-REFERENCE.md` from the detailed syllabus | `syllabus-research` (paused) | Singapore 2021 rows rest on secondary summaries and only the 2008 Japan guide was read: verify against the official documents then |
| 4 | Privacy-respecting audience measurement (baseline, returning learners) | Owner decision | See 077 O5 |
| 5 | Have one person follow the contributor guide and fix what blocks them (099 T035) | Owner | `docs/contributing/getting-started.md`. `subjects/_template` has no remote yet, so they cannot fetch it |
| 6 | Test the French and English seas with children; native-speaker read-through (099 T051) | Owner | |
| 7 | Legal review of the community, record it in ADR-0010, then switch it on (099 T063) | Owner | Must not open before the review. Steps in ADR-0010 |
| 8 | Enforce the content security policy (report-only today) | Claude, after a browser check | `app/apps/web/public/_headers` |

## P3 backlog entries (specs removed; substance kept here)

Both were never started (no plan, no tasks). When scheduled, run spec-kit specify/clarify afresh from these entries.
Related: the `activity-engine-and-plugins` and `mastery-and-scoring` domain specs. Printable mental-math and technique sheets already exist (`domain/mental-math`).

### Entry A - Printable worksheets (formerly spec 007)

**Goal**: a parent or teacher prints a worksheet generated from an exercise plugin, the child completes it on paper,
and the adult enters the results afterwards so paper practice still feeds the child's mastery.

**Requirements**
- Generate a printable set of N questions (one plugin, one tier) from the plugin's own question generation, using an
  optional printable format on the plugin. A plugin without that format must be refused (no malformed sheet).
- Manual result entry per question (right/wrong) after the paper session.
- Entered results become mastery signals of exactly the same shape as digital exercise results (indistinguishable in effect).
- No OCR, handwriting recognition or photo scanning in the first version (future: photo -> OCR -> auto-correction -> mastery).

**Edge cases**: partially entered results record signals only for entered questions; missing ones are NOT counted as incorrect.

**Entities**: Worksheet (N questions, one plugin, one tier); WorksheetResult (per-question correctness converted to a mastery signal on entry).

**Success**: any plugin with a printable format yields a printable, manually scorable sheet with zero missing questions;
signals from a worksheet match those from an equivalent digital session (verify with the mental-addition plugin).

### Entry B - Teacher mode, one-shot classroom sessions (formerly spec 008)

**Depends on**: Entry A. **Needs an owner product decision first** (classroom audience).

**Goal**: a teacher generates the same exercise for a whole class, prints worksheets for every child, enters results and
gets a simple class report, with no persistent classroom or roster.

**Requirements**
- Create a one-shot session for N children (no enforced upper bound; practical limits are a UI/printing concern); nothing persists as a roster after the session.
- Generate the same exercise/tier for all N children and produce N printable worksheets (via Entry A).
- Enter results per child.
- Produce a class report with per-child and aggregate results.

**Edge cases**: if only some children have results, the report shows only those and clearly flags children without results
(never treated as zero/incorrect).

**Entities**: ClassSession (non-persistent: N children, one exercise/tier, entered results); ClassReport (per-child and aggregate summary).

**Out of scope**: rosters and ongoing class tracking; photo scanning (shared future work with Entry A). Privacy implications
to review against the accounts/privacy policy before building.

**Success**: a teacher goes from creating a session to a printed set for N children without configuring a roster; the report
reflects every entered result and flags missing ones.
