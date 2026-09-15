# Quickstart: Advancement Report Skill Table

Validates the feature end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` checked out, npm installed at the workspace root. Builds on
  `specs/011-parent-area-export-import`'s `/parent` route and
  `specs/012-progression-radar-chart`'s `AdvancementReport` — no new sibling-repo dependency.

## Setup

```bash
cd app
npm install
```

## Run

```bash
npm run dev --workspace apps/web
# then open http://localhost:5173/, create a child profile, complete practice questions across
# one or more mathematics skills (mental addition/subtraction/multiplication/division), then
# open /parent
```

## Run the new/changed unit tests

```bash
npm test --workspace packages/core/mastery-engine
npm test --workspace apps/web
npm run coverage --workspace apps/web   # ADR-0004's 70% bar
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — table shows only the attempted grade tier (User Story 1, AS-1)

Practice `math.addition.mental` at grade tier 1 until at least 5 attempts are recorded (the
existing "not-started" threshold), leaving every other skill and grade tier untouched, then open
`/parent`. Expect: `SkillMasteryTable` shows one row ("Mathematics" / "Mental addition") with its
G1 column showing a percentage and every other grade-tier column blank.

### Scenario 2 — two attempted skills produce two independent rows (User Story 1, AS-2)

Also practice `math.subtraction.mental` at grade tier 1 (≥5 attempts). Expect: the table now shows
two rows, each with only its own G1 column filled; `math.multiplication.mental` and
`math.division.mental` (never attempted) still produce no rows.

### Scenario 3 — an untouched skill never appears (User Story 1, AS-3)

With the same child, confirm `math.multiplication.mental` and `math.division.mental` — never
practiced — do not appear as rows anywhere in the table.

### Scenario 4 — zero progress hides the table (User Story 1, AS-4)

Create a fresh child profile with zero practice attempts and open `/parent`. Expect: the existing
"no progress yet" empty state (011 FR-003) is shown; `SkillMasteryTable` does not render.

### Scenario 5 — sub-threshold attempts render blank, not 0% (User Story 1, AS-5)

Practice `math.addition.mental` at grade tier 2 exactly 3 times (below the 5-attempt threshold).
Expect: the row's G2 column is blank, not `"0%"`.

### Scenario 6 — mastery reflects the wider 50-attempt window (User Story 2, AS-1/AS-2)

Record 20 attempts for one competency+grade: the oldest 10 answered incorrectly, the most recent
10 answered correctly. Expect: the computed percentage reflects all 20 (75%: 15 of 20 correct), not
just the most recent 10 (which alone would show 100%). Then push the total past 50 attempts and
confirm only the most recent 50 affect the result — earlier attempts stop mattering once more than
50 exist.

### Scenario 7 — thresholds are unchanged by the window widening (User Story 2, AS-3/AS-4)

Confirm a competency+grade with 4 recorded attempts still shows "not-started" (threshold stays at
5), and a competency+grade whose computed percentage lands at exactly 90% is still marked
"mastered" (threshold stays at 90) — both before and after the window change, byte-for-byte
identical behavior at the threshold boundaries.

### Scenario 8 — existing displays pick up the wider window automatically (User Story 2, AS-5)

With enough recorded history for one competency+grade that its last-10 and last-50 percentages
would differ, compare the "Mental addition mastery: X%" text and the Mathematics Radar's
corresponding axis before and after the change. Expect: both now reflect the last-50 calculation,
with no separate code change required in either display (confirms FR-007's shared-calculation
guarantee).
