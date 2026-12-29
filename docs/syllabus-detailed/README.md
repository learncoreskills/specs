# Mathematics syllabus, detailed — K to G6

> Finer-grained version of [../syllabus/](../syllabus/README.md): about 10 skills per topic per grade, each with 2–4 activities.
> Same rules, IDs and legend as the coarse syllabus (`✔` existing + sweep decision · `＋` proposed · `↺` reused · `[app gN]` re-grade).
> Status: **authoritative (2026-10-16)**: migrated into the `mathematics` subject (feature 057); it supersedes the coarse [../syllabus/](../syllabus/README.md). Generated and audited 2026-10-05.

Files: [K](K.md) · [G1](G1.md) · [G2](G2.md) · [G3](G3.md) · [G4](G4.md) · [G5](G5.md) · [G6](G6.md)

## Skills per topic per grade

| Topic | K | G1 | G2 | G3 | G4 | G5 | G6 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| NS Number sense | 16 | 11 | 10 | 9 | 8 | 7 | 8 | 69 |
| PV Place value | 3 | 6 | 7 | 7 | 6 | 7 | 6 | 42 |
| OP Operations | 10 | 14 | 16 | 15 | 14 | 10 | 6 | 85 |
| FL Mental fluency | 4 | 10 | 11 | 9 | 7 | 8 | 5 | 54 |
| NT Number theory | 2 | 3 | 2 | 4 | 8 | 9 | 9 | 37 |
| FR Fractions | 4 | 8 | 11 | 12 | 11 | 11 | 8 | 65 |
| RP Decimals/percent/ratio | 0 | 0 | 0 | 8 | 6 | 11 | 9 | 34 |
| ALG Patterns & algebra | 5 | 7 | 7 | 7 | 7 | 9 | 10 | 52 |
| MEA Measurement | 6 | 8 | 9 | 12 | 10 | 9 | 9 | 63 |
| TIM Time | 7 | 8 | 7 | 8 | 6 | 6 | 0 | 42 |
| MON Money | 2 | 6 | 5 | 6 | 4 | 4 | 0 | 27 |
| GEO Shapes & angles | 10 | 9 | 10 | 11 | 12 | 10 | 9 | 71 |
| POS Position & movement | 6 | 5 | 6 | 6 | 7 | 8 | 3 | 41 |
| DAT Data | 4 | 4 | 7 | 10 | 8 | 9 | 6 | 48 |
| PRB Chance | 0 | 2 | 3 | 3 | 3 | 5 | 6 | 22 |
| PSR Problem solving | 4 | 7 | 9 | 11 | 6 | 9 | 6 | 52 |
| **Total** | **83** | **108** | **120** | **138** | **123** | **132** | **100** | **804** |

## Coverage

| Grade | Skills | Existing activities | New proposed |
| --- | --- | --- | --- |
| K | 83 | 104 | 81 |
| G1 | 108 | 60 | 153 |
| G2 | 120 | 74 | 238 |
| G3 | 138 | 54 | 153 |
| G4 | 123 | 73 | 179 |
| G5 | 132 | 68 | 209 |
| G6 | 100 | 0 | 204 |
| **Total** | **804** | **417** | **1,227** |

Every skill row has 2–4 activities, and each existing activity is primary in exactly one skill (script-checked).

## Completeness check (2026-10-05)

Every row of `MATH-COMPETENCY-REFERENCE.md` is cited, except G5.MON.3 (retired on purpose). A per-grade `competency-coverage-auditor` pass
then compared each row's range against the skills citing it. Round 1 found about 42 content gaps (new or extended skills) and about 35 wrong or
missing citations. Round 2 re-audited every grade and found no uncovered rows, a few partials, and mostly scope labelling and citation fixes. All
are applied; round-2 fixes were not audited again. Not checked: `PRIMARY-SKILLS-FRAMEWORK.md` (no row IDs). G6 has no reference rows, so it was
audited against the coarse G6 only. G1-FR-2..4 (thirds, ¾) are flagged as candidates to move to G2.

## Caveats

* **Not a flat 10.** Topics follow the content: Operations runs 9–16 per grade, Number theory and Money 2–9, and a topic with nothing in a grade is omitted (RP before G3, PRB at K, TIM/MON at G6). Padding was avoided on purpose.
* **Heavy cells:** K Number sense (14, 28 existing activities), G2 Operations (16), G3 Operations (15) and Fractions (12), G4 Shapes & angles (12). Merge candidates are in each file's Notes.
* **~1,230 new activity entries (some slugs repeat across grades as separate per-grade ideas)** is a large backlog; the slugs are unvetted ideas, each needs an activity-designer pass before becoming a spec.
* Source rules and grade placement are inherited from the coarse syllabus, with the same non-verified non-Numbers areas.
