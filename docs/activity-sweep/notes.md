# CORRECTIONS (read first)


# VERIFIED FINDINGS (2026-10-03, checked in code)

- RETRACTED: "correctIndex 0 on every item = position bias". `template-multiple-choice` shuffles options per question (seeded rng, `shuffle(rng, ids)`; correctness tracked by id). Position bias is NOT a bug. Ignore all such agent notes.
- CONFIRMED: `template-true-false` `toPresentation` emits `question.en.statement` and hardcoded English option labels "True"/"False" (no "Vrai"/"Faux" anywhere in app or subject sources). The question carries `fr.statement`, but the presentation never uses it; app-side localisation was not checked. Every true/false activity is affected (many pre-school and G1-G2 ones). Fix the template first.
- CONFIRMED: multiple-choice questions carry both en and fr (prompt + shuffled options), so MC localisation is structurally fine; only individual French strings are wrong (see notes above).
- In syllabus-content-g1..g5 banks, `grade: 1` / `grade: 2` on an entry means the competency's difficulty **level** (gradeCount 1..2), NOT a school grade. Agent notes saying "item tagged grade 1/2", "mis-tagged", "G1-level item in a G2 bank", or "no grade-3 entry so the factory throws" are **misreadings** and should be ignored. Briefs written so far may repeat that wording; ignore the "mis-tagged" claims.
- What remains TRUE for these activities: each has only ~2 hand-written items (one per level), so a session repeats the same question → they need seeded generators / larger banks, plus scene-based presentation, plus real en+fr strings.

- preschool-which-has-more: PickGroupScene `.pick-choice` buttons are emoji-only, no aria-label with the count (engine-wide a11y gap; 44px target unverified).
- preschool-holds-more: capacity is an extension beyond PK.MEA.2 (length/height/weight).
- preschool-longer-or-shorter: PK.MEA.1 and PK.MEA.3 not cross-checked against siblings.
- preschool-where-is-the-ball: behind / in front of not covered by this activity or siblings (candidate NEW for PK.POS.1).
- preschool-how-many-last-tag: existing French string has English "(moved around)" baked in (i18n bug, fix during redesign).
- NEW:trace-the-numeral: tracing scene with dotted numeral guide + stroke-order checkpoints for 0-20 (writing half of K.NUM.8). Brief is inside briefs/preschool-pick-the-right-way.md.
- preschool-empty-basket: French string for the empty case is untranslated (i18n bug).
- "last" position (K.NUM.14) uncovered by who-is-nth, ordinal-or-count, colour-the-nth; folded as EXTEND into who-is-nth / colour-the-nth briefs.
- Shared sequence-strip scene candidate: preschool-routine-order, preschool-days-in-order, preschool-day-after (foundational task in spec).
- preschool-sides-or-corners: content bug, for every polygon sides == corners so the question has no single correct answer. NEW:corners-and-curves brief is inside briefs/preschool-sides-or-corners.md.
- preschool-name-the-group: competency has no frameworkSkillId; mapped to PK.DAT.1 as closest (flag for syllabus-research).
- Scene gaps found so far (candidate foundational spec tasks): give-pile (move objects to a plate), MoveGridScene (robot on grid), matching scene, shape/solid scene, week-strip / sequence-strip, numeral-tracing, balance scene, display-only entry scenes in template-multiple-choice and template-true-false.
- NEW briefs: before-now-later (inside briefs/preschool-when-does-it-happen.md), preschool-sort-into-bins (optional L5 in briefs/preschool-odd-one-out.md), robot-grid-moves (inside briefs/preschool-robot-says.md).
- More scene needs: SeriationScene (order-objects), tap-to-fill mode on ten-frame (make-ten, ten-frame), give-pile shared by give-n and take-n, sharing/plates scene (fair-shares).
- NEW:g1-route-robot-grid likely merges with NEW:robot-grid-moves (same MoveGridScene); NEW:days-of-week-order overlaps the week-strip scene of preschool-days-in-order — consolidate in spec step.
- IMPORTANT FINDING (G1 content): many syllabus-g1-* activities are stubs with 1-3 hand-written static items (e.g. reads-writes-to-100 has ONE item per grade, so all 10 session questions are identical; time-hour-half-hour and months-and-seasons have 2 items, some tagged G2). These need generators/banks, not only a presentation redesign. Several competencies have no ref-ID comment (IDs inferred by agents) — flag for syllabus-research.
- Scene candidate: BalanceScene (g1-equals-means-the-same-as, also g1-mass-balance).
- Shared scene candidates: PatternRowScene (preschool-pattern-translate + g1-continues-repeating-pattern), hundred-chart / NumberLine for g1 number activities, base-ten blocks scene (tens-and-ones, adds-to-two-digit).
- syllabus-g1-certain-possible-impossible: French coin item uses "pile" for heads (check translation).
- Possible BUG to verify: many g1 static banks have correctIndex 0 for every item (g1-compares-masses, composite-shapes, left-and-right, orders-and-compares-lengths) — verify the multiple-choice factory shuffles options.
- Scene candidates (g1): ShopScene (money-play, counts-coins, pays-for-item), PourScene, shape-builder, CalendarScene, RoomPlanScene, ClockScene.
- G2.POS.1 (turns) has no activity at all per syllabus-g2-describes-grid-position audit (candidate NEW/gap for syllabus-research).
- syllabus-g2-metric-units-relationships: competency has no frameworkSkillId; content is really G3.MEA.2 (one grade ahead) — flag for syllabus-research.
- syllabus-g2-finds-missing-number-in-equation: French string identical to English (i18n bug).
- syllabus-g2-counts-in-steps: sibling package number-sense-skip-counting already has a seeded generator + number-line scene to reuse.
- I18N BUG (template): template-true-false hardcodes English "True"/"False" labels and the English statement in toPresentation for syllabus-g2-notices-and-tests-general-statements (no fr, no keys) — likely affects every true/false activity; verify and fix in the template first.
- Token-saving mode (from 2026-10-03): `scripts/activity-sweep-triage.ps1` snapshots unreviewed activities into `queue-groups.txt` (groups of ~6 neighbours, with template + item count + source line). One agent audits one whole group and writes ONE brief `briefs/group-<k>.md`.
- syllabus-g3-calculates-duration-within-hour: EN prompt says 2:10 while FR says 14h10 (en/fr mismatch bug). syllabus-g3-calculates... perimeter L-shape item states the answer (24 cm) in the prompt.
- Several G3 multiple-choice banks have correctIndex 0 on every item (position bias) — verify the factory shuffles.
- syllabus-g3-classifies-triangles has no G3 row in MATH-COMPETENCY-REFERENCE (candidate reference gap for syllabus-research).
- Reference gaps (G4): no G4 row for triangle-angle-sum-180 (only G5.GEO.2), none for mode/range (G4.DAT), none for percentage-as-out-of-100 (only G5.MM.2) — candidates for syllabus-research.
- I18N BUG (G5): syllabus-g5-reads-orders-numbers-to-ten-million fr strings use a comma as the thousands separator ("3 450,200"), which reads as a decimal in French; should be "3 450 200" (non-breaking space).
- g4 table-fact pair (instant-table-fact-recall / -judgment) are the only G4 KEEPs; each has only 2 bank items (seeded generation not checked).
- Possible position bias (correct option is index 0) in several G4/G5 multiple-choice banks (compares-orders-fractions-different-denominators, conjectures, outcomes, picks-method): verify the factory shuffles options.
