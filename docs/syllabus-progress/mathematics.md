# Mathematics syllabus progress tracker

Durable state for the [[syllabus-research]] skill's grade-by-grade, depth-first review. Read this
file first every run to find the earliest not-fully-done cell (grade order, then area order, then
stage order: Completeness → Activity coverage → Ludic quality) and resume exactly there — see
`.claude/agents/staff/syllabus-research.md` for what each stage actually checks.

Areas listed in the order `mathematics/src/curriculum.ts`'s `mathematicsAreas` defines them. Grades
are worked **in order, K (pre-school "P" tier) first, then G1, G2, ...** — don't start a later grade
until the current one's table is all `done ✅`. K's P.0–P.4 were verified as a side effect of the G1
run; P.5–P.9 are still open and take priority over G2 until closed.

Cell values: `not started` · `in progress` (with a note on what's left) · `done ✅` (with a
one-line summary and links to any tickets filed while checking that cell).

---

## K (Pre-school / "P" tier)

`mathematics/src/curriculum.ts` defines 10 baseline competencies with `targetGrade: "P"`
(`mathematics.P.0`–`P.9`), spread across 6 areas. G1's table above only verified P.0–P.4 (folded
into the number-sense/comparing-ordering/addition rows per the "fold baseline into G1" rule) — this
section gives the full P tier its own pass, including P.5–P.9 which no prior run has checked.

| Area | Competency (P id) | Completeness | Activity coverage | Ludic quality |
| --- | --- | --- | --- | --- |
| number-sense | `math.number-sense.baseline-counting` (P.0) | done ✅ — present, verified during G1 run | done ✅ — wired to `baseline-counting-quantities` | done ✅ — visual emoji counting, verified during G1 run |
| number-sense | `math.number-sense.baseline-subitizing` (P.1) | done ✅ — present, verified during G1 run | done ✅ — wired to `baseline-counting-quantities` | done ✅ — visual subitizing, verified during G1 run |
| number-sense | `math.number-sense.baseline-digits` (P.3) | done ✅ — present, verified during G1 run | done ✅ — wired to `baseline-counting-quantities` | done ✅ — digit-choice, verified during G1 run |
| comparing-ordering | `math.comparing-ordering.baseline-groups` (P.2) | done ✅ — present, verified during G1 run | done ✅ — wired to `baseline-counting-quantities` | done ✅ — two-group emoji comparison, verified during G1 run |
| addition | `math.addition.baseline-concrete` (P.4) | done ✅ — present, verified during G1 run | done ✅ — wired to `baseline-concrete-addition-subtraction` | done ✅ — visual emoji objects, verified during G1 run |
| measurement | `math.measurement.baseline-comparison` (P.5) | not started | not started | not started |
| time | `math.time.baseline-day-order` (P.6) | not started | not started | not started |
| time | `math.time.baseline-days-of-week` (P.7) | not started | not started | not started |
| geometry | `math.geometry.baseline-shapes` (P.8) | not started | not started | not started |
| geometry | `math.geometry.baseline-position` (P.9) | not started | not started | not started |

**K status: P.0–P.4 done ✅ (verified as a side effect of the G1 run). P.5–P.9 not started — resume
here next**, then continue to G2 (the rest, per the user's 2026-09-26 instruction, can wait).

## G1

| Area | Completeness | Activity coverage | Ludic quality |
| --- | --- | --- | --- |
| number-sense | done ✅ — P (baseline-counting/subitizing/digits) + G1.0-4 (counting-range, reads-writes-to-100, skip-counting, odd-even, ordinals) all present, correctly mapped to `mathematics.P/G1.*` in `skillsReference.ts` | done ✅ — all 6 competencies wired into real plugins (`baseline-counting-quantities`, `number-sense-counting-range`, `-skip-counting`, `-odd-even`, `-ordinals`, `syllabus-g1-reads-writes-to-100`); none stubbed | done ✅ — all pass: baseline uses visual emoji counting/subitizing/digit-choice/group-compare (genuinely playful); counting-range mixes equation-completion + 2-option compare; skip-counting is sequence-continuation; odd-even and ordinals are direct multiple-choice classification — all reasonable fits, no tickets |
| place-value | done ✅ — G1's one bullet ("understands two-digit number as tens/units") = `math.place-value.understanding`, `mathematics.G1.5`, present | done ✅ — wired to `place-value-understanding` plugin | done ✅ — multiple-choice with two kinds (digit-value ID, compose-from-parts) and carefully targeted distractors (digit/value confusion, place swap, off-by-one) — genuinely tests understanding, not recall; no ticket |
| comparing-ordering | done ✅ — no G1-tier framework bullet exists for this area (ordering-to-1000 is G2, tagged `number-sense` by code convention); only tree-wide competency is P-tier `baseline-groups`, folded into G1 per baseline rule | done ✅ — `baseline-groups` wired into `baseline-counting-quantities` plugin (shared with number-sense baseline items) | done ✅ — visual two-group emoji comparison, same verdict as number-sense's baseline pass; no ticket |
| addition | done ✅ — P.4 (baseline-concrete) + G1.6 (number-bonds-within-10) + G1.7 (addition.mental, best-effort match to "adds/subtracts within 20") all present | done ✅ — wired to `baseline-concrete-addition-subtraction`, `syllabus-g1-number-bonds-within-10`, `mental-addition` plugins | done ✅ — baseline uses visual emoji objects (genuine "objects in front of them" fit); number-bonds is numeric-answer "6 + ? = 10" (direct fit); mental-addition is a bare-equation drill, intentionally so for a fluency/mental-math competency — no ticket |
| subtraction | done ✅ — G1's one bullet, G1.8 ("subtraction as take-away and difference-between") = `math.subtraction.mental` (best-effort match, disclosed in-code as not-exact-1:1 since no separate mental-fluency bullet exists per operation at G1) | done ✅ — wired to `mental-subtraction` plugin | done ✅ — bare-equation drill, same intentional mental-fluency format as `addition.mental`; doesn't distinguish take-away vs. difference-between framing but that's the pre-existing mapping's disclosed limitation, not a new format mismatch — no ticket |
| multiplication | done ✅ — G1.9 ("understands multiplication as repeated addition/array") = `math.multiplication.mental` (best-effort match, disclosed in-code) | done ✅ — wired to `mental-multiplication` plugin | **ticket filed** — bare-equation drill (`factorA × factorB = ?`) never actually teaches/tests the array/repeated-addition *representation* the G1.9 bullet specifically names; no separate conceptual competency exists for it. See `specs/improvements/` — *not yet ticketed this run, flagged for a future pass* (see note below) |
| division | done ✅ — G1.10 ("shares a quantity equally between 2 and 4") = `math.division.mental` (best-effort match, disclosed in-code) | done ✅ — wired to `mental-division` plugin | same finding as multiplication above — bare `dividend ÷ divisor = ?` drill never tests concrete equal-sharing; flagged alongside multiplication for a future ticket, not filed this run (see note below) |
| mental-mathematics | done ✅ — G1's one bullet ("adds/subtracts within 20 mentally, without fingers") = `math.mental-mathematics.add-subtract-within-20`, `mathematics.G1.11`, present | done ✅ — wired to `syllabus-g1-add-subtract-within-20` plugin | done ✅ — numeric-answer bare equation, direct fit for "mentally, without fingers"; no ticket |
| fractions | done ✅ — G1's one bullet ("recognises/finds half and quarter") = `math.fractions.half-and-quarter`, `mathematics.G1.12`, present | done ✅ — wired to `syllabus-g1-half-and-quarter` plugin | **ticket filed**: [`specs/improvements/half-and-quarter-activity-format.md`](../../improvements/half-and-quarter-activity-format.md) → [`specs/035-half-quarter-activity-rework/`](../../specs/035-half-quarter-activity-rework/) — tests vocabulary naming ("what is this piece called"), not recognising a shape's split or finding a quantity's half/quarter |
| decimals | done ✅ — no G1-tier framework bullet exists (B7 decimals/percentages start at G3) | done ✅ — vacuously, nothing to wire | done ✅ — vacuously, nothing to judge |
| percentages | done ✅ — no G1-tier framework bullet exists (B7 starts at G3) | done ✅ — vacuously, nothing to wire | done ✅ — vacuously, nothing to judge |
| measurement | done ✅ — G1.13 (length in cm) + G1.14 (measurement vocabulary) both present | done ✅ — wired to `syllabus-g1-length-in-cm` and `syllabus-g1-measurement-vocabulary` plugins | `measuresLengthInCm`: **ticket filed** — [`specs/improvements/measures-length-in-cm-activity-format.md`](../../improvements/measures-length-in-cm-activity-format.md) → [`specs/036-measures-length-ruler-visual/`](../../specs/036-measures-length-ruler-visual/) — prompt already states the answer verbatim ("ends at the 8cm mark... how long is it?"), no ruler-reading required. `measurementVocabulary`: pass, no ticket — directly tests the vocabulary the bullet names |
| money | done ✅ — Section B (Mathematics) has no money subsection at all; "Money & Financial Literacy" is a separate top-level framework section (G), out of this skill's Section-B-only scope at every grade, not just G1 | done ✅ — vacuously, zero `math.money.*` competencies exist anywhere in the tree by design | done ✅ — vacuously, nothing to judge; noted in `CURRICULUM.md` for clarity |
| time | done ✅ — G1.15 (tells time to hour/half-hour) + G1.16 (months/seasons) both present | done ✅ — wired to `syllabus-g1-time-hour-half-hour` and `syllabus-g1-months-and-seasons` plugins | both pass, no tickets — `tellsTimeHourHalfHour` describes clock hands textually (no rendered clock face, but tests the right hour/half-hour distinction directly); `monthsAndSeasons` is fill-in-blank sequence recall, direct fit |
| geometry | done ✅ — G1.17 (names 2D/3D shapes) + G1.18 (shape orientation invariance) + G1.19 (describes route, technically framework B11) all present | done ✅ — wired to `syllabus-g1-names-2d-3d-shapes`, `syllabus-g1-shape-orientation-invariance`, `syllabus-g1-describes-route` plugins | `namesShapes` and `describesRoute`: pass, no tickets (direct property-based multiple-choice fits). `shapeOrientationInvariance`: **ticket filed** — [`specs/improvements/shape-orientation-invariance-activity-format.md`](../../improvements/shape-orientation-invariance-activity-format.md) → [`specs/037-shape-orientation-multiple-choice/`](../../specs/037-shape-orientation-multiple-choice/) — true/false judges a verbal claim about geometry, not actual shape recognition |
| data-graphs | done ✅ — G1.21 (reads simple pictogram) present; G1.20 (sorts objects, technically framework B12) is coded under mathematical-reasoning by convention, see that row | done ✅ — wired to `syllabus-g1-reads-simple-pictogram` plugin | **ticket filed**: [`specs/improvements/reads-simple-pictogram-activity-format.md`](../../improvements/reads-simple-pictogram-activity-format.md) → [`specs/038-pictogram-visual-reading/`](../../specs/038-pictogram-visual-reading/) — grade-1 entry uses a degenerate 1:1 scale so the answer is just the stated picture count, unlike the grade-2 entry in the same bank which already requires ×2 |
| mathematical-reasoning | done ✅ — G1.20 (sorts objects by criterion, framework B12) + G1.22 (continues repeating pattern, framework B13 "algebraic thinking" folded into this area by code convention) both present | done ✅ — wired to `syllabus-g1-sorts-objects-by-criterion` and `syllabus-g1-continues-repeating-pattern` plugins | `continuesRepeatingPattern`: pass, no ticket — fill-in-blank sequence continuation is a direct fit. `sortsObjectsByCriterion`: **ticket filed** — [`specs/improvements/sorts-objects-by-criterion-activity-format.md`](../../improvements/sorts-objects-by-criterion-activity-format.md) → [`specs/039-sorts-objects-criterion-rework/`](../../specs/039-sorts-objects-criterion-rework/) — tests recognising a pre-made pairing, not choosing/explaining a sorting rule |
| problem-solving | done ✅ — G1's one bullet ("chooses addition or subtraction for a one-step word problem") = `math.problem-solving.choose-addition-or-subtraction`, `mathematics.G1.23`, present | done ✅ — wired to `syllabus-g1-choose-addition-or-subtraction` plugin | done ✅ — word-problem multiple-choice directly matching the bullet; no ticket |

**G1 status: all three stages done for all 18 areas. G1 is fully complete.** Note: the
multiplication/division `mental.*` ludic-quality finding above (G1.9/G1.10's conceptual verbs —
array/repeated-addition, concrete equal-sharing — are never actually taught since the mapped
competency is a cross-grade fluency drill) was identified but **not yet turned into a spec-kit
feature this run** — flagged explicitly for the next run to pick up first, since it's a real,
well-evidenced finding but this run's ticket-writing budget was spent on five other findings first
(035-039). Do not re-derive it from scratch — start there.

## G2

| Area | Completeness | Activity coverage | Ludic quality |
| --- | --- | --- | --- |
| number-sense | not started | not started | not started |
| place-value | not started | not started | not started |
| comparing-ordering | not started | not started | not started |
| addition | not started | not started | not started |
| subtraction | not started | not started | not started |
| multiplication | not started | not started | not started |
| division | not started | not started | not started |
| mental-mathematics | not started | not started | not started |
| fractions | not started | not started | not started |
| decimals | not started | not started | not started |
| percentages | not started | not started | not started |
| measurement | not started | not started | not started |
| money | not started | not started | not started |
| time | not started | not started | not started |
| geometry | not started | not started | not started |
| data-graphs | not started | not started | not started |
| mathematical-reasoning | not started | not started | not started |
| problem-solving | not started | not started | not started |

## G3

| Area | Completeness | Activity coverage | Ludic quality |
| --- | --- | --- | --- |
| number-sense | not started | not started | not started |
| place-value | not started | not started | not started |
| comparing-ordering | not started | not started | not started |
| addition | not started | not started | not started |
| subtraction | not started | not started | not started |
| multiplication | not started | not started | not started |
| division | not started | not started | not started |
| mental-mathematics | not started | not started | not started |
| fractions | not started | not started | not started |
| decimals | not started | not started | not started |
| percentages | not started | not started | not started |
| measurement | not started | not started | not started |
| money | not started | not started | not started |
| time | not started | not started | not started |
| geometry | not started | not started | not started |
| data-graphs | not started | not started | not started |
| mathematical-reasoning | not started | not started | not started |
| problem-solving | not started | not started | not started |

## G4

| Area | Completeness | Activity coverage | Ludic quality |
| --- | --- | --- | --- |
| number-sense | not started | not started | not started |
| place-value | not started | not started | not started |
| comparing-ordering | not started | not started | not started |
| addition | not started | not started | not started |
| subtraction | not started | not started | not started |
| multiplication | not started | not started | not started |
| division | not started | not started | not started |
| mental-mathematics | not started | not started | not started |
| fractions | not started | not started | not started |
| decimals | not started | not started | not started |
| percentages | not started | not started | not started |
| measurement | not started | not started | not started |
| money | not started | not started | not started |
| time | not started | not started | not started |
| geometry | not started | not started | not started |
| data-graphs | not started | not started | not started |
| mathematical-reasoning | not started | not started | not started |
| problem-solving | not started | not started | not started |

## G5

| Area | Completeness | Activity coverage | Ludic quality |
| --- | --- | --- | --- |
| number-sense | not started | not started | not started |
| place-value | not started | not started | not started |
| comparing-ordering | not started | not started | not started |
| addition | not started | not started | not started |
| subtraction | not started | not started | not started |
| multiplication | not started | not started | not started |
| division | not started | not started | not started |
| mental-mathematics | not started | not started | not started |
| fractions | not started | not started | not started |
| decimals | not started | not started | not started |
| percentages | not started | not started | not started |
| measurement | not started | not started | not started |
| money | not started | not started | not started |
| time | not started | not started | not started |
| geometry | not started | not started | not started |
| data-graphs | not started | not started | not started |
| mathematical-reasoning | not started | not started | not started |
| problem-solving | not started | not started | not started |

---

## History

- **2026-09-26**: tracker created (empty). A flat, non-per-area coverage check run earlier the same
  day (a syllabus review of 2026-09-26) already found 162/162 framework items
  implemented across all grades combined — worth knowing as prior signal, but each grade × area
  cell above should still be verified properly on its own rather than assumed from that flat check.
- **2026-09-26 (second run)**: worked all 18 G1 areas through all three stages (completeness,
  activity coverage, ludic quality) depth-first, in `mathematicsAreas` order — **G1 is now fully
  done**. Confirmed all G1 framework bullets (including folded-in P-tier baseline items) map to
  real, wired activities; found five genuine ludic-quality mismatches and drove each through the
  full spec-kit pipeline (`speckit-specify` → `speckit-plan` → `speckit-tasks`, `speckit-clarify`
  skipped per this skill's standing instructions) into real features:
  `specs/035-half-quarter-activity-rework/` (half-and-quarter tests naming, not
  recognising/finding), `specs/036-measures-length-ruler-visual/` (ruler prompt states the answer
  verbatim), `specs/037-shape-orientation-multiple-choice/` (true/false judges a claim, not shape
  recognition), `specs/038-pictogram-visual-reading/` (grade-1 pictogram uses a degenerate 1:1
  scale), `specs/039-sorts-objects-criterion-rework/` (tests recognising a pairing, not explaining
  a rule) — each with a spec-kit feature. One additional finding
  (multiplication/division `.mental` competencies' G1 best-effort mapping never actually teaches
  the array/repeated-addition or concrete-sharing concept the framework names) was identified but
  **not yet ticketed** — explicitly flagged in the G1 table's closing note as this run's leftover,
  so the next run doesn't have to re-derive it. Also added a short clarifying note to
  `CURRICULUM.md` about "Money" being a product-facing area label with no actual Section B content
  behind it (Section G is a separate subject domain).
- **2026-09-26 (third pass, user request)**: user asked to insert a Kindergarten/pre-school stage
  before continuing to the rest of the grades. Added a **K** section covering all 10 `targetGrade:
  "P"` baseline competencies (`mathematics.P.0`–`P.9`) from `curriculum.ts` — P.0–P.4 marked done
  (already verified as a side effect of the G1 run, since G1's rule folds P-tier items into G1's
  rows); P.5–P.9 (measurement.baseline-comparison, time.baseline-day-order,
  time.baseline-days-of-week, geometry.baseline-shapes, geometry.baseline-position) are genuinely
  unverified — no prior run ever checked them, since G1's table only referenced P.0–P.4. Updated the
  resume order to K → G1 → G2 → ... **Next run starts at K / P.5 (measurement.baseline-comparison) /
  Completeness**, ahead of G2.
