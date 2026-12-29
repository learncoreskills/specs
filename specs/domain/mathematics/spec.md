# Mathematics Activity Layout (Topic/Grade Folders)

**Status**: layout migration in progress (pilot slice: number sense, G1; remaining slices ordered by the owner); minimum-two-playable-activities coverage (section 11) implemented.
**Source specs**: `074-activity-topic-grade-folders` (layout; activity folders have since moved to `islands/<island>/activities/`, spec 096); merged from 071 and 076 (section 11).
**Scope**: where mathematics activity folders live in the mathematics repository (`subjects/mathematics`), how discovery maps a folder path to an activity id, how duplicates and changed files are handled. Layout only: activity logic, manifests, ids, catalogue mappings and scores are specified elsewhere (`domain/activity-engine-and-plugins`, `domain/mastery-and-scoring`, `domain/competency-model-and-reference`).

## 1. Purpose

The mathematics repository kept about 1,682 activities in one flat folder, `activities/<id>/`. Finding an activity by grade and topic meant searching the catalogue. The folder path itself now shows where an activity belongs, and activities migrate one topic and grade at a time without breaking anything.

## 2. The layout rule

Two layouts coexist until the last slice has moved.

Nested (target):

```
activities/<topic>/<grade>/<activity-id>/
  activity.json  index.ts  strings.en.json  strings.fr.json  bank.json  *.test.ts
```

Example: `activities/number-sense/g1/count-on-hop-chart/`.

Flat (legacy, still valid): `activities/<activity-id>/activity.json` and the same files beside it.

- Topic folder names are the catalogue topic titles in English, lowercased and hyphenated (`number-sense`, `place-value`).
- Grade folder names are the level ids in lowercase: `pk`, `k`, `g1` to `g6`.
- A nested folder is recognised when its second path segment (under `activities/`) is a grade id; otherwise the first segment is a flat activity id.
- Folders whose name starts with `_` are templates and are skipped at any depth.
- The home topic and grade of an activity are its folder path. No duplicate `home` field is added to `activity.json`.
- An activity with a primary skill in more than one topic keeps its first primary topic as its home.

## 3. Path-to-id mapping

- The activity id is the `id` field in `activity.json`, and it MUST equal the activity folder name (the last path segment), at either depth.
- Moving a folder never changes its id. Catalogue entries (`catalogue/*.json`), manifests, competency ids, scores, stored progress and generated output reference the id and are unaffected.
- Mapping examples:
  - `activities/count-back-rocket/activity.json` -> id `count-back-rocket` (flat).
  - `activities/number-sense/g1/count-back-rocket/activity.json` -> id `count-back-rocket` (nested).

## 4. Duplicate-id rule

If the same id appears in both a flat folder and a nested folder (or in two nested folders), discovery MUST report a duplicate id as a validation problem. It never silently picks one. A move is therefore a real move: the old flat folder is removed as the nested one is created.

## 5. Changed-activity detection

`activities:changed` maps a changed file to its activity id under either layout, by finding the nearest ancestor folder containing `activity.json` (or, equivalently, the folder named by the id), so a change under `activities/number-sense/g1/<id>/` and a change under `activities/<id>/` both report `<id>`. Files outside any activity folder report no activity.

## 6. Requirements

- **FR-001** Discovery MUST accept `activities/<id>/activity.json` (flat) and `activities/<topic>/<grade>/<id>/activity.json` (nested).
- **FR-002** A nested folder is recognised when its second segment is a grade id (`pk`, `k`, `g1`-`g6`); otherwise it is a flat activity.
- **FR-003** The activity id is the `id` in `activity.json` and MUST equal the folder name. Duplicate ids across layouts are a validation problem.
- **FR-004** Activity folders starting with `_` remain templates and are skipped at any depth.
- **FR-005** `activities:changed` maps a changed file to its activity id under either layout.
- **FR-006** Vitest projects run each activity's tests at either layout.
- **FR-007** The catalogue, manifests, competency ids and generated output are unchanged by a move. Only the folder path changes.
- **FR-008** The home topic and grade are the folder path. No duplicate `home` field is added to `activity.json`.
- **FR-009** A new activity created under `activities/<topic>/<grade>/` is discovered without any registry edit.
- **FR-010** Migration is incremental: any mix of flat and nested activities passes `scripts/validate.ps1 -Repo mathematics` with the same activity count as before the move.

## 7. User scenarios

1. **Find by topic and grade.** An activity with home topic `number-sense` and grade `g1` lives at `activities/number-sense/g1/<id>/`; a developer finds it without consulting the catalogue. A flat legacy folder is still discovered and validated.
2. **Migrate in slices.** With some activities nested and some flat, `scripts/validate.ps1 -Repo mathematics` passes with an unchanged count. An id present in both layouts is reported as a duplicate.
3. **Changed-activity detection.** `activities:changed` reports the activity id for a changed file under either layout.

## 8. Pilot slice (number sense, G1)

The 22 activities with a primary G1 number-sense skill in `catalogue/G1.json` move to `activities/number-sense/g1/`: count-on-hop-chart, missing-number-chart-patch, count-back-rocket, backwards-stairs, skip-count-frog-hops, ten-jump-hundred-square, five-hand-count, three-step-tracks, syllabus-g1-reads-writes-to-100, numeral-match-dash, syllabus-g1-number-words-to-20, word-number-snap, count-and-ordinal-race, ordinal-queue-puzzle, syllabus-g1-one-more-less-ten-more-less, ten-more-chart-slide, syllabus-g1-compares-two-digit-numbers, crocodile-mouth-compare, syllabus-g1-orders-numbers-to-100, number-line-lander, syllabus-g1-estimates-up-to-50, guess-jar-check.

## 9. Out of scope

- Generated topic and grade pages (a later spec).
- Standalone HTML activities, per-activity bundles and the score contract.
- Moving every activity at once; the owner decides the order of slices.

## 10. Success criteria

- **SC-001** The pilot slice moves 22 folders with no change to their contents other than the path.
- **SC-002** `scripts/validate.ps1 -Repo mathematics` passes before and after each move, with the same activity count.
- **SC-003** A new activity can be created under `activities/<topic>/<grade>/` and is discovered without a registry edit.
- **SC-004** A duplicate id across layouts is reported as a validation problem, never resolved silently.
- **SC-005** `activities:changed` returns the same id for a changed file whether the activity is flat or nested.

## 11. Minimum two playable activities per skill (implemented)

Merged from specs 071 (K, G1, G5, G6) and 076 (G2, G3, G4). Supersedes the stale 071 header "Not started".

**Goal.** Every skill of the detailed syllabus (levels K, G1-G6, 801 skills) has at least 2 PLAYABLE activities (status `built` in `subjects/mathematics/src/syllabus/syllabus.generated.json`), each in en and fr. Planned entries ("Bientot disponible") never count. Baseline on 2026-10-10: 74 skills with 2+ built, 454 with 1, 273 with 0 (727 skills, about 1000 activities to add). G6 (`gating:false`) stays in scope.

**Requirements.**
- FR-M1 `npm run syllabus:gap` (subjects/mathematics, `scripts/syllabusGapReport.ts`) reports skills with fewer than 2 built activities by level and topic; target 0 (reached; G2-G4 verified 2026-10-21).
- FR-M2 Prefer promoting existing planned entries; add a new activity only if a skill has no usable planned idea. A multiple-choice-only idea is redesigned.
- FR-M3 Activities are ludic, not multiple choice (drag, build, order, trace, hop, sort, memory); a wrong answer replays the truth, no penalty, hint after 2 misses.
- FR-M4 en and fr strings ship together; layoutSeed, no `Math.random`; reducedMotion honoured; aria-labels; 44px targets; mastery 5/6 (rules in `domain/activity-engine-and-plugins`).
- FR-M5 Each activity is an autonomous plugin owning its logic; only components are shared, never logic or banks.
- FR-M6 Each activity has a plugin, tests, a syllabus data entry (status `built`) and a tracker row in `docs/activity-sweep/tracker.md`.
- FR-M7 One blog write-up per batch or level (en + fr, `reviewed: false` until owner sign-off).

**Method (one batch per level, order K, G1..G6, one owner gate per batch).** Design with `activity-designer` per topic (`docs/activity-sweep/07x-<level>-designs.md`); `ux-expert` review folded into the design; owner approves or trims before any implementation; implement per topic; validate with `scripts/validate.ps1` and a zero gap report for the level; blog write-up.

**Decisions.** Reuse existing scenes; the architect cleared at most `number-chart` and `clock-face` as new scenes, any other new scene needs an architect check first. Results: K 37 skills/50 activities; G1 136 of 140 rows (ruler, month grid and spinner deferred); G2-G4 all 381 skills at 2+; G5 175 activities; G6 189 activities.

**Known gaps outside this work.** `app/test` failed at load (installed subject-math tgz could not resolve topic-kit) and the 057 alias-map double-credit failures; not caused by these batches.

**Out of scope.** Changing grade fit or moving skills between levels; deploy; AdSense.
