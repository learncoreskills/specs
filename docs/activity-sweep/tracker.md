# Activity sweep tracker

Dedup memory for the `activity-sweep` skill (`.claude/skills/activity-sweep/SKILL.md`). One row per
activity, added the moment analysis starts. **Never re-analyse a row that is here.**
`scripts/activity-sweep.ps1 -Next` lists the activities not yet in this table; `-Status` summarises it.

- **Decision**: `analysing` · `KEEP` · `TWEAK` · `REDESIGN` · `ADD` (new activity proposed by the coverage
  audit, pluginId `NEW:<slug>`).
- **Coverage**: `FULL` / `PARTIAL` / `THIN` from `competency-coverage-auditor`.
- **UX**: ux-expert + activity-designer consensus verdict.
- **Spec**: path of the spec that carries this row's task (`-` until `spec` mode runs).
- Design briefs for TWEAK/REDESIGN/ADD live in `docs/activity-sweep/briefs/<pluginId>.md`.
- Every redesign must ship English and French strings together.

Already redesigned before the sweep (seeded so they are not re-analysed):

| Activity | Grade | Refs | Coverage | UX | Decision | Spec | Date |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `preschool-count-in-order` | p | PK.NUM.1 | FULL | delightful | KEEP | specs/049-activity-engine | 2026-10-02 |
| `preschool-one-to-one` | p | PK.NUM.2 | FULL | flat → REDESIGN | REDESIGN | specs/domain/preschool/spec.md | 2026-10-02 |
| `preschool-flash-dots` | p | PK.NUM.5 | FULL | flat → REDESIGN | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-which-has-more` | p | PK.NUM.7 | FULL | delightful | KEEP | - | 2026-10-03 |
| `preschool-same-or-not` | p | PK.NUM.7 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-bigger-number` | p | K.NUM.11 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-all-together` | p | PK.AS.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-bigger-smaller-same` | p | K.NUM.11 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-numeral-twins` | p | PK.NUM.6 | FULL | flat | TWEAK | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-show-the-number` | p | K.NUM.7 | PARTIAL | ok | TWEAK | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-number-hunt` | p | PK.NUM.6, K.NUM.7 | PARTIAL | flat | TWEAK | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-how-many-altogether` | p | PK.AS.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-how-many-left` | p | PK.AS.1 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-what-comes-next` | p | PK.ALG.1, K.ALG.1 | PARTIAL | ok | TWEAK | - | 2026-10-03 |
| `preschool-days-in-order` | p | K.TIM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-longer-or-shorter` | p | PK.MEA.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-shape-hunt` | p | PK.GEO.1, K.GEO.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `preschool-day-after` | p | K.TIM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-holds-more` | p | PK.MEA.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-is-it-a-rectangle` | p | PK.GEO.1, K.GEO.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-which-picture` | p | PK.AS.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `preschool-where-is-the-ball` | p | PK.POS.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-heavy-or-light` | p | PK.MEA.2, PK.MEA.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `preschool-how-many-last-tag` | p | PK.NUM.3 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-ordinal-or-count` | p | K.NUM.14 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-story-plus-or-minus` | p | K.AS.2, PK.AS.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-neighbour-houses` | p | PK.NUM.8 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-how-many-all-together` | p | PK.NUM.3 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-solve-it` | p | K.AS.2, PK.AS.1, PK.AS.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-still-the-same` | p | K.NUM.4 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-which-row-has-more` | p | K.NUM.4 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-empty-basket` | p | K.NUM.13 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-two-hands` | p | K.AS.3 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-another-way` | p | K.AS.3 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-pick-the-right-way` | p | K.NUM.8 | THIN | flat | TWEAK | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `NEW:trace-the-numeral` | p | K.NUM.8 | - | - | ADD | - (created) | 2026-10-03 |
| `preschool-hidden-bag` | p | K.NUM.2 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-who-is-nth` | p | K.NUM.14 | PARTIAL | flat | TWEAK | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-colour-the-nth` | p | K.NUM.14 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-is-zero-a-number` | p | K.NUM.13 | THIN | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-quantity-words` | p | PK.PSR.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-match-shapes` | p | PK.GEO.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-routine-order` | p | PK.TIM.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-yesterday-today-tomorrow` | p | K.TIM.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-count-the-sides` | p | K.GEO.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-name-the-group` | p | PK.DAT.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `preschool-what-day-was-it` | p | K.TIM.1, K.TIM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-roll-or-stack` | p | PK.GEO.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `preschool-sides-or-corners` | p | K.GEO.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:corners-and-curves` | p | K.GEO.3 | - | - | ADD | - (created) | 2026-10-03 |
| `preschool-name-the-thing` | p | K.GEO.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-solid-or-flat` | p | K.GEO.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-count-to-thirty` | p | K.NUM.1 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-goes-in-the-middle` | p | PK.MEA.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `preschool-when-does-it-happen` | p | PK.TIM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:before-now-later` | p | PK.TIM.2 | - | - | ADD | - (created) | 2026-10-03 |
| `preschool-odd-one-out` | p | PK.DAT.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:preschool-sort-into-bins` | p | PK.DAT.1 | - | - | ADD | - (created) | 2026-10-03 |
| `preschool-fill-the-gap` | p | PK.ALG.1, K.ALG.1 | PARTIAL | ok | TWEAK | - | 2026-10-03 |
| `preschool-robot-says` | p | PK.POS.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:robot-grid-moves` | p | PK.POS.2 | - | - | ADD | - (created) | 2026-10-03 |
| `preschool-name-shapes` | p | PK.GEO.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `preschool-solid-match` | p | K.GEO.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-give-n` | p | PK.NUM.4 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-money-play` | p | K.MON.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-what-to-measure` | p | K.MEA.1 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-number-sentences` | p | K.AS.7 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-fair-shares` | p | K.MD.1 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-count-backward` | p | K.NUM.3 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-doubles` | p | K.AS.6 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-how-long` | p | K.TIM.3 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-make-ten` | p | K.AS.4 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-measuring-tools` | p | K.MEA.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-ten-frame` | p | K.PV.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-pattern-translate` | p | K.ALG.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-one-more-less` | p | K.NUM.9 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-pairs` | p | K.ALG.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-take-n` | p | K.NUM.5 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-order-objects` | p | PK.MEA.3, K.MEA.3 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-facts-within-five` | p | K.AS.5 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-act-out-add-take` | p | K.AS.1 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-number-track` | p | K.NUM.12 | PARTIAL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-compare-groups` | p | K.NUM.10 | FULL | flat | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-03 |
| `preschool-teen-numbers` | p | K.PV.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `preschool-enough-for-all` | p | K.PSR.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-describes-route` | g1 | G1.POS.1, G1.POS.2, G1.POS.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:g1-route-robot-grid` | g1 | G1.POS.2, G1.POS.3 | - | - | ADD | - | 2026-10-03 |
| `preschool-picture-graph` | p | K.DAT.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-months-and-seasons` | g1 | G1.TIM.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:days-of-week-order` | g1 | G1.TIM.2 | - | - | ADD | - | 2026-10-03 |
| `preschool-estimate` | p | K.PSR.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-sort-and-count` | p | K.DAT.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-shape-orientation-invariance` | g1 | G1.GEO.3, G1.GEO.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-names-2d-3d-shapes` | g1 | G1.GEO.1, G1.GEO.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `preschool-copy-build` | p | K.POS.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-sorts-objects-by-criterion` | g1 | G1.DAT.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-time-hour-half-hour` | g1 | G1.TIM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-measurement-vocabulary` | g1 | G1.MEA.1, G1.MEA.3, G1.MEA.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-reads-writes-to-100` | g1 | G1.NUM.2, G1.NUM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `preschool-explain-answer` | p | K.PSR.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-bigger-shape` | p | K.GEO.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `preschool-shapes-around` | p | K.GEO.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-length-in-cm` | g1 | G1.MEA.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:g1-compare-order-length` | g1 | G1.MEA.1 | - | - | ADD | - | 2026-10-03 |
| `NEW:g1-nonstandard-units` | g1 | G1.MEA.2 | - | - | ADD | - | 2026-10-03 |
| `NEW:g1-mass-balance` | g1 | G1.MEA.3 | - | - | ADD | - | 2026-10-03 |
| `NEW:g1-capacity-pouring` | g1 | G1.MEA.4 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g1-add-subtract-within-20` | g1 | G1.MM.1, G1.AS.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-number-bonds-within-10` | g1 | G1.AS.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `preschool-routes` | p | K.POS.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-estimates-up-to-50` | g1 | G1.NUM.9 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-finds-missing-number` | g1 | G1.ALG.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-one-more-less-ten-more-less` | g1 | G1.NUM.5 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-equals-means-the-same-as` | g1 | G1.ALG.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-number-words-to-20` | g1 | G1.NUM.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-doubles-and-near-doubles` | g1 | G1.MM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-reads-simple-pictogram` | g1 | G1.DAT.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:pictogram-build` | g1 | G1.DAT.2 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g1-related-addition-subtraction-facts` | g1 | G1.AS.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-orders-numbers-to-100` | g1 | G1.NUM.7 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-half-and-quarter-of-a-set` | g1 | G1.FR.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-adds-subtracts-ten-mentally` | g1 | G1.MM.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-doubles-and-halves` | g1 | G1.MD.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-orders-and-compares-lengths` | g1 | G1.MEA.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-choose-addition-or-subtraction` | g1 | G1.PSR.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-continues-repeating-pattern` | g1 | G1.ALG.3, K.ALG.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-adds-to-two-digit-number` | g1 | G1.AS.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-swap-and-group-addends` | g1 | G1.AS.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-tens-and-ones-multiples-of-ten` | g1 | G1.PV.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-subtracts-multiples-of-ten` | g1 | G1.AS.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-compares-two-digit-numbers` | g1 | G1.NUM.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-counts-reads-writes-to-1000` | g2 | G2.NUM.3, G2.NUM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-straight-and-curved-lines` | g1 | G1.GEO.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:ruler-line-draw` | g1 | G1.GEO.6 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g1-certain-possible-impossible` | g1 | G1.PRB.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-represents-problem-as-number-sentence` | g1 | G1.PSR.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-pays-for-an-item` | g1 | G1.MON.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-compares-masses-on-a-balance` | g1 | G1.MEA.3, K.MEA.2, K.MEA.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-counts-coins-to-20` | g1 | G1.MON.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-builds-composite-shapes` | g1 | G1.GEO.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-compares-capacities` | g1 | G1.MEA.4, K.MEA.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-left-and-right` | g1 | G1.POS.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-finds-date-on-calendar` | g1 | G1.TIM.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-locates-objects-on-a-plan` | g1 | G1.POS.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-orders-numbers-to-1000` | g2 | G2.NUM.4 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g1-checks-an-answer-another-way` | g1 | G1.PSR.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-copies-a-figure-on-a-grid` | g1 | G1.GEO.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-matches-3d-shapes-to-objects` | g1 | G1.GEO.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-recognises-coins-and-values` | g1 | G1.MON.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-partitions-three-digit-numbers` | g2 | G2.PV.1, G2.NUM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-compares-and-orders-durations` | g1 | G1.TIM.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g1-unknown-start-change-or-result` | g1 | G1.PSR.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-describes-grid-position` | g2 | G2.POS.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:grid-token-route` | g2 | G2.POS.3 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-counts-shape-properties` | g2 | G2.GEO.1, G2.GEO.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:sort-shapes-by-properties` | g2 | G2.GEO.3 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-addition-commutative-subtraction-not` | g2 | G2.AS.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:g2-check-subtraction-with-addition` | g2 | G2.AS.6 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-doubles-halves-to-50` | g2 | G2.MM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-digit-value-in-three-digit-number` | g2 | G2.PV.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-solves-one-step-word-problem` | g2 | G2.PSR.1, G1.PSR.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-mass-and-capacity` | g2 | G2.MEA.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-recognises-line-of-symmetry` | g2 | G2.GEO.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-finds-missing-number-in-equation` | g2 | G2.ALG.1, G1.ALG.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-metric-units-relationships` | g2 | G2.MEA.1, G2.MEA.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-tally-chart-bar-chart` | g2 | G2.DAT.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-number-bonds-within-20` | g2 | G2.AS.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-division-sharing-grouping-remainders` | g2 | G2.MD.3, G2.MD.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-counts-in-steps-of-2-3-5-10` | g2 | G2.NUM.2, G2.NUM.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-thirds-quarters-fifths` | g2 | G2.FR.1, G2.FR.4, G2.FR.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:g2-count-halves-quarters` | g2 | G2.FR.5 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-add-subtract-two-digit-with-regrouping` | g2 | G2.AS.3, G2.AS.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:g2-add-within-1000-models` | g2 | G2.AS.5 | - | - | ADD | - | 2026-10-03 |
| `NEW:g2-add-four-2digit` | g2 | G2.AS.4 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-times-tables-2-5-10` | g2 | G2.MD.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-time-five-minutes-quarter-hour` | g2 | G2.TIM.1, G1.TIM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-days-weeks-months-counts` | g2 | G2.TIM.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:days-in-each-month` | g2 | G2.TIM.2 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-add-subtract-one-digit-to-two-digit` | g2 | G2.MM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-meets-remainders-in-sharing` | g2 | G2.MD.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-adds-subtracts-multiples-of-10` | g2 | G2.MM.2, G1.AS.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-writes-equal-groups-and-arrays-as-multiplication` | g2 | G2.MD.1, G1.MD.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-counts-in-halves-and-quarters` | g2 | G2.FR.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-uses-number-facts-to-10-to-know-multiples-of-10` | g2 | G2.MM.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-splits-shapes-into-equal-shares` | g2 | G2.FR.1, G1.FR.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:shape-splitter` | g2 | G2.FR.1, G1.FR.1 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-adds-subtracts-10-or-100` | g2 | G2.PV.4, G1.NUM.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-arrays-show-multiplication-commutative` | g2 | G2.MD.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-estimates-sum-to-nearest-10` | g2 | G2.MM.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-finds-fraction-of-a-quantity` | g2 | G2.FR.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-adds-subtracts-within-1000-base-ten` | g2 | G2.AS.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-places-numbers-on-number-line-0-1000` | g2 | G2.NUM.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-odd-even-numbers-and-doubles` | g2 | G2.NUM.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-reads-writes-fractions-and-matches-pictures` | g2 | G2.FR.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-adds-up-to-four-two-digit-numbers` | g2 | G2.AS.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-reads-writes-numbers-digits-words-expanded` | g2 | G2.NUM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-partitions-in-non-standard-ways` | g2 | G2.PV.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-adds-subtracts-within-100-fluently` | g2 | G2.AS.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-recognises-right-angles` | g2 | G2.GEO.7 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-draws-shapes-with-given-attributes` | g2 | G2.GEO.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:draw-on-dot-grid` | g2 | G2.GEO.4 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-splits-rectangle-into-rows-and-columns` | g2 | G2.GEO.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-finds-totals-and-change-within-100` | g2 | G2.MON.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:money-coin-shop-scene` | g2 | G2.MON.3 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-pictograms-block-graphs-bar-graphs` | g2 | G2.DAT.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:build-graph-from-data` | g2 | G2.DAT.2 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-reads-temperature-in-celsius` | g2 | G2.MEA.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-counts-faces-edges-vertices-of-3d-shapes` | g2 | G2.GEO.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-continues-sequences-and-states-rule` | g2 | G2.ALG.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-makes-amounts-with-different-coins-fewest` | g2 | G2.MON.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:coin-combinations-same-amount` | g2 | G2.MON.2 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-describes-turns-quarter-half-three-quarter` | g2 | G2.POS.1, G1.POS.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-measures-lengths-chooses-tool-and-unit` | g2 | G2.MEA.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-finds-how-much-longer-in-standard-units` | g2 | G2.MEA.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-line-segments-and-points-on-a-straight-line` | g2 | G2.GEO.8 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `NEW:draw-segment-ruler` | g2 | G2.GEO.8 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g2-finds-durations-in-whole-and-half-hours` | g2 | G2.TIM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-writes-moves-to-reach-grid-target` | g2 | G2.POS.3, G2.POS.2, G1.POS.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-describes-polygons-by-sides-and-vertices` | g2 | G2.GEO.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-lengths-and-differences-on-number-line` | g2 | G2.MEA.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-estimates-lengths-in-cm-and-m` | g2 | G2.MEA.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-compares-expressions-by-reasoning` | g2 | G2.ALG.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-uses-currency-symbols-and-writes-amounts` | g2 | G2.MON.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-reads-writes-orders-to-10000` | g3 | G3.NUM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-checks-answers-with-inverse-and-estimating` | g2 | G2.PSR.4, G2.AS.6, G2.MM.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-solves-two-step-addition-subtraction-problems` | g2 | G2.PSR.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-checks-subtraction-with-inverse-addition` | g3 | G3.AS.2, G2.AS.6, G2.PSR.4, G1.AS.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-describes-events-certain-likely-unlikely-impossible` | g2 | G1.PRB.1, G2.PRB.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-finds-equivalent-fractions-simplifies` | g3 | G3.FR.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-records-measurements-on-line-plot` | g2 | G2.DAT.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-add-subtract-fractions-same-denominator` | g3 | G3.FR.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-finds-all-combinations-in-small-problems` | g2 | G2.PSR.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-multiplication-commutative-division-not` | g3 | G3.MD.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-uses-part-whole-and-comparison-bar-models` | g2 | G2.PSR.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-notices-and-tests-general-statements` | g2 | G2.PSR.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-times-tables-3-4-8` | g3 | G3.MD.1, G3.MM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-fraction-as-number-on-number-line` | g3 | G3.FR.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-multiplies-two-digit-by-one-digit-written` | g3 | G3.MD.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-reads-decimal-in-price-and-measurement` | g3 | G3.DEC.1, G3.MON.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-bridges-through-10-and-100` | g3 | G3.MM.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-add-subtract-two-two-digit-mentally` | g3 | G3.MM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g2-answers-total-and-comparison-questions-from-graph` | g2 | G2.DAT.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-add-subtract-three-digit-columns` | g3 | G3.AS.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-uses-organised-lists-to-find-all-solutions` | g3 | G3.PSR.6, G2.PSR.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-finds-quarter-and-three-quarters-of-20` | g3 | G3.FR.7 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-solves-missing-number-equations` | g3 | G3.ALG.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-explains-patterns-in-tables` | g3 | G3.ALG.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-completes-function-machine-tables` | g3 | G3.ALG.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-compares-adds-subtracts-metric-measures` | g3 | G3.MEA.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-reads-scales-with-intervals` | g3 | G3.MEA.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:g3-finds-machine-rule` | g3 | G3.ALG.3 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g3-reads-line-plots-in-halves-and-quarters` | g3 | G3.DAT.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-plans-a-simple-investigation` | g3 | G3.DAT.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-compares-likelihood-of-outcomes` | g3 | G3.PRB.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-judges-whether-an-answer-makes-sense` | g3 | G3.PSR.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-spots-missing-or-unneeded-information` | g3 | G3.PSR.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-explains-a-method-and-compares-methods` | g3 | G3.PSR.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-identifies-right-angles` | g3 | G3.GEO.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-uses-compass-directions-quarter-half-turns` | g3 | G3.POS.1, G3.GEO.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-reads-bar-chart-pictogram-scale` | g3 | G3.DAT.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-answers-comparison-questions-from-table` | g3 | G3.DAT.2, G3.DAT.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-continues-number-sequence-states-rule` | g3 | G3.ALG.4 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-solves-two-step-word-problem` | g3 | G3.PSR.1 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-identifies-parallel-perpendicular-lines` | g3 | G3.GEO.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-splits-shapes-into-equal-parts-unit-fractions` | g3 | G3.GEO.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-recognizes-3d-shapes-from-views` | g3 | G3.GEO.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-relates-turns-to-right-angles` | g3 | G3.POS.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-uses-grid-references-and-routes` | g3 | G3.POS.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-answers-how-many-more-fewer-and-total-questions` | g3 | G3.DAT.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-converts-between-adjacent-metric-units` | g3 | G3.MEA.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-measures-perimeter-rectangle-compound` | g3 | G3.MEA.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-tells-time-to-minute-converts-12-24` | g3 | G3.TIM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-calculates-duration-within-hour` | g3 | G3.TIM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-classifies-triangles` | g3 | - | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-classifies-quadrilaterals` | g3 | G3.GEO.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-finds-area-by-counting-squares` | g3 | G3.MEA.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-estimates-measures-with-benchmarks` | g3 | G3.MEA.6 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-converts-hours-minutes-seconds` | g3 | G3.TIM.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-writes-money-in-decimal-notation` | g3 | G3.MON.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-adds-subtracts-money-and-gives-change` | g3 | G3.MON.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-compares-prices-and-decides-affordability` | g3 | G3.MON.3 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-recalls-table-facts-quickly` | g3 | G3.MM.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-multiplies-by-10-100-mentally` | g3 | G3.MM.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-estimates-by-rounding` | g3 | G3.MM.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-understands-unit-and-non-unit-fractions` | g3 | G3.FR.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-compares-fractions-same-numerator-denominator` | g3 | G3.FR.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-counts-in-tenths` | g3 | G3.FR.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-draws-bar-model-to-represent-problem` | g3 | G3.PSR.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-counts-in-multiples` | g3 | G3.NUM.2 | FULL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-places-numbers-on-number-line-to-10000` | g3 | G3.NUM.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-reads-roman-numerals-to-100` | g3 | G3.NUM.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-digit-value-and-partitioning-4-digit` | g3 | G3.PV.1 | FULL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-rounds-to-nearest-10-and-100` | g3 | G3.PV.3 | FULL | flat | TWEAK | - | 2026-10-03 |
| `NEW:g3-bar-model-comparison-times-as-many` | g3 | G3.PSR.2 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g3-adds-subtracts-1-10-100-1000` | g3 | G3.PV.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-times-tables-6-7-9` | g3 | G3.MD.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-all-facts-to-10-x-10` | g3 | G3.MD.3, G3.MD.4 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g3-multiplies-by-multiple-of-10` | g3 | G3.MD.5, G3.PV.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-divides-with-remainder` | g3 | G3.MD.7 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g3-divides-by-thinking-multiplication` | g3 | G3.MD.8 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-identifies-points-lines-segments-rays-parallel-perpendicular` | g4 | G4.GEO.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-names-acute-right-obtuse-straight-reflex-angles` | g4 | G4.GEO.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-classifies-triangles-by-sides-and-angles` | g4 | G4.GEO.5 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-distinguishes-regular-from-irregular-polygons` | g4 | G4.GEO.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-finds-lines-of-symmetry` | g4 | G4.GEO.7 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-names-parts-of-a-circle` | g4 | G4.GEO.8 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `NEW:symmetric-completion` | g4 | G4.GEO.7 | - | - | ADD | - | 2026-10-03 |
| `NEW:compass-circle` | g4 | G4.GEO.8 | - | - | ADD | - | 2026-10-03 |
| `syllabus-g4-reads-scale-with-unlabelled-divisions` | g4 | G4.MEA.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-calculates-durations-crossing-hours-midnight` | g4 | G4.TIM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-uses-calendar-date-weeks-ahead` | g4 | G4.TIM.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-measures-draws-angle-with-protractor` | g4 | G4.GEO.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-angles-on-line-and-around-point` | g4 | G4.GEO.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-triangle-angles-sum-180` | g4 | G5.GEO.2 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-rounds-decimals-to-given-places` | g5 | G5.PV.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-adds-subtracts-whole-decimals-columns` | g5 | G5.AS.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-multiplies-four-digit-by-two-digit` | g5 | G5.MD.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-divides-by-two-digit-expresses-remainder` | g5 | G5.MD.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-knows-divisibility-tests` | g5 | G5.NUM.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-applies-order-of-operations` | g5 | G5.MD.3 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-plots-reads-coordinates-first-quadrant` | g4 | G4.POS.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-translates-reflects-shape-on-grid` | g4 | G4.POS.2, G4.POS.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-draws-reads-line-graph-trend` | g4 | G4.DAT.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-finds-mode-range-data-set` | g4 | - | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-uses-symbol-box-for-unknown` | g4 | G4.ALG.2 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-describes-relationship-between-columns` | g4 | G4.ALG.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-poses-questions-collects-data-picks-graph` | g4 | G4.DAT.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-lists-outcomes-and-judges-equally-likely` | g4 | G4.PRB.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-uses-bar-models-for-multiplicative-comparison-and-fractions` | g4 | G4.PSR.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-makes-conjectures-and-finds-counterexamples` | g4 | G4.PSR.5 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-finds-fraction-of-quantity` | g4 | G4.FR.7 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-tenths-hundredths-as-decimals-number-line` | g4 | G4.FR.8, G4.DEC.1, G4.DEC.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-add-subtract-decimals-two-places` | g4 | G4.DEC.4 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-understands-percentage-as-out-of-100` | g4 | G5.MM.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-calculates-area-rectangle-compound` | g4 | G4.MEA.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-estimates-length-mass-volume` | g4 | G4.MEA.5, G4.MEA.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-multiplies-two-digit-by-one-digit-mentally` | g5 | G5.MM.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-finds-common-percentages-mentally` | g5 | G5.MM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-estimates-before-calculating` | g5 | G5.MM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-adds-subtracts-fractions-different-denominators` | g5 | G5.FR.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-multiplies-fraction-by-whole-or-fraction` | g5 | G5.FR.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-converts-fluently-fractions-decimals-percentages` | g5 | G5.DEC.2 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-names-parts-of-circle` | g5 | G5.GEO.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-identifies-net-of-cube-solids` | g5 | G5.GEO.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-plots-coordinates-all-four-quadrants` | g5 | G5.POS.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-rotates-shape-about-point` | g5 | G5.POS.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-uses-scale-on-plan-or-map` | g5 | G5.POS.5 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-calculates-mean` | g5 | G5.DAT.1 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-describes-prisms-and-pyramids-by-faces-edges-vertices` | g4 | G4.GEO.9 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-reflects-point-in-mirror-line-on-grid` | g4 | G4.POS.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-uses-compass-points-and-turns` | g4 | G4.POS.4 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-reads-bar-charts-and-double-bar-charts` | g4 | G4.DAT.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-reads-two-way-tables-and-timetables` | g4 | G4.DAT.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-draws-line-plots-with-fractions-of-a-unit` | g4 | G4.DAT.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-multiplies-divides-by-10-100-1000` | g4 | G4.PV.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-checks-results-rounding-inverse` | g4 | G4.AS.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-decides-what-to-do-with-remainder` | g4 | G4.MD.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-tells-times-as-many-from-more-than` | g4 | G4.MD.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-uses-distributive-associative-properties` | g4 | G4.MD.6 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-uses-divisibility-rules-2-5-10` | g4 | G4.MD.7 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-uses-perimeter-and-missing-sides` | g4 | G4.MEA.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-solves-measurement-problems-four-operations` | g4 | G4.MEA.4 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-converts-12-hour-and-24-hour-times` | g4 | G4.TIM.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-reads-timetables-and-plans-journeys` | g4 | G4.TIM.2, G4.TIM.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-solves-multi-step-shopping-problems-decimals` | g4 | G4.MON.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-estimates-total-cost-and-checks-change` | g4 | G4.MON.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-calculates-tens-and-thousands-mentally` | g4 | G4.MM.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-uses-doubling-and-halving-to-simplify` | g4 | G4.MM.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-estimates-products-and-quotients` | g4 | G4.MM.4 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-generates-equivalent-fractions-and-simplifies` | g4 | G4.FR.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-adds-subtracts-related-denominator-fractions` | g4 | G4.FR.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-decomposes-fraction-into-sum` | g4 | G4.FR.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-multiplies-divides-decimals-by-whole-numbers` | g5 | G5.MD.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-finds-any-percentage-of-quantity` | g5 | G5.DEC.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-calculates-percentage-increase-decrease` | g5 | G5.DEC.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-understands-ratio-shares-quantity` | g5 | G5.DEC.7 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-solves-simple-scaling-problems` | g5 | G5.DEC.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-calculates-volume-cuboid` | g5 | G5.MEA.2, G5.MEA.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-divides-three-digit-by-one-digit-with-remainder` | g4 | G4.MD.3, G4.MD.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-rounding-compensation-mentally` | g4 | G4.MM.1 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-instant-table-fact-recall` | g4 | G3.MM.3 | PARTIAL | ok | KEEP | - | 2026-10-03 |
| `syllabus-g4-instant-table-fact-judgment` | g4 | G3.MM.3 | PARTIAL | ok | KEEP | - | 2026-10-03 |
| `syllabus-g4-compares-orders-fractions-different-denominators` | g4 | G4.FR.2 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-converts-improper-fractions-mixed-numbers` | g4 | G4.FR.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-converts-metric-units-two-steps` | g5 | G5.MEA.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-knows-imperial-metric-rough-equivalence` | g5 | G5.MEA.6 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-has-reliable-body-ruler` | g5 | G5.MEA.7 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-converts-seconds-minutes-hours-days-years` | g5 | G5.TIM.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-handles-time-zone-differences` | g5 | G5.TIM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-draws-shape-accurately-from-specification` | g5 | G5.GEO.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-multiplies-fraction-by-whole-number` | g4 | G4.FR.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-says-value-of-decimal-digits-to-hundredths` | g4 | G4.DEC.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-compares-orders-decimals-to-two-places` | g4 | G4.DEC.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-rounds-decimals-to-nearest-whole-number` | g4 | G4.DEC.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-generates-pattern-from-rule` | g4 | G4.ALG.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-knows-metric-unit-relationships` | g4 | G4.MEA.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-orders-negatives-intervals-across-zero` | g5 | G5.NUM.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-picks-method-mental-written-calculator` | g5 | G5.AS.2, G5.PSR.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-calculates-simple-decimals-mentally` | g5 | G5.MM.4 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-interprets-fraction-as-division` | g5 | G5.FR.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-divides-unit-fractions-and-wholes` | g5 | G5.FR.4 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-simplifies-fractions-lowest-terms` | g5 | G5.FR.5 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-solves-multi-step-mixed-operations-units` | g4 | G4.PSR.1 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-works-systematically-all-solutions` | g4 | G4.PSR.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-explains-method-aloud` | g4 | G4.PSR.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-finds-factor-pairs-recognizes-multiples` | g4 | G4.NUM.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-decides-prime-or-composite-to-100` | g4 | G4.NUM.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-reads-roman-numerals-to-1000` | g4 | G4.NUM.5 | PARTIAL | ok | TWEAK | - | 2026-10-03 |
| `syllabus-g5-reads-pie-chart-fractions-percentages` | g5 | G5.DAT.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-uses-language-of-chance` | g5 | G5.PRB.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-spots-misleading-graph` | g5 | G5.DAT.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-uses-letter-for-unknown-substitutes` | g5 | G5.ALG.2, G5.ALG.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-solves-one-step-equation-checks` | g5 | G5.ALG.3 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-expresses-general-rule-for-sequence` | g5 | G5.ALG.4 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-judges-whether-answer-reasonable` | g5 | G5.PSR.5, G3.PSR.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-finds-own-mistake-in-wrong-answer` | g5 | G5.PSR.4 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-solves-problem-missing-surplus-info` | g5 | G5.PSR.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-tackles-unfamiliar-problem` | g5 | G5.PSR.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-uses-calculator-correctly-checks-estimate` | g5 | G5.PSR.5 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-reads-orders-numbers-to-ten-million` | g5 | G5.NUM.1 | PARTIAL | ok | TWEAK | - | 2026-10-03 |
| `syllabus-g5-compares-orders-fractions-mixed-numbers` | g5 | G5.FR.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-compares-orders-decimals-three-places` | g5 | G5.DEC.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-understands-percent-out-of-100` | g5 | G5.DEC.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-writes-expressions-with-a-letter` | g5 | G5.ALG.1 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-finds-pairs-two-unknowns` | g5 | G5.ALG.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-generates-two-patterns-pairs-terms` | g5 | G5.ALG.6 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-classifies-2d-shapes-in-hierarchy` | g5 | G5.GEO.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-finds-unknown-angles-angle-sums` | g5 | G5.GEO.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-uses-first-quadrant-coordinates-real-world` | g5 | G5.POS.1 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-translates-reflects-shapes-on-grid` | g5 | G5.POS.3 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-finds-median-mode-range` | g5 | G5.DAT.2 | FULL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-reads-line-graphs-with-two-series` | g5 | G5.DAT.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-compares-observed-frequencies-with-prediction` | g5 | G5.PRB.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-solves-multi-step-fraction-decimal-percent-problems` | g5 | G5.PSR.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-refutes-statements-with-counterexamples` | g5 | G5.PSR.6 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-uses-bar-models-for-fractions-ratios-percentages` | g5 | G5.PSR.7 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-relates-millilitres-cubic-centimetres` | g5 | G5.MEA.3 | FULL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-area-triangles-parallelograms` | g5 | G5.MEA.4 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-area-perimeter-compound-rectilinear` | g5 | G5.MEA.5 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-plans-multi-leg-journey-timetables` | g5 | G5.TIM.2 | PARTIAL | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-compares-offers-by-unit-price` | g5 | G5.MON.1 | FULL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-stays-within-budget-after-discount` | g5 | G5.MON.2 | PARTIAL | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-reads-writes-orders-to-million` | g4 | G4.NUM.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-extends-place-value-to-millions` | g4 | G4.PV.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g4-add-subtract-four-digit-across-zeros` | g4 | G4.AS.1 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g4-knows-tables-to-12x12` | g4 | G4.MD.1 | THIN | ok | TWEAK | - | 2026-10-03 |
| `syllabus-g4-multiplies-three-digit-by-one-digit` | g4 | G4.MD.2 | THIN | flat | TWEAK | - | 2026-10-03 |
| `syllabus-g5-finds-factors-common-multiples` | g5 | G5.NUM.3 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `syllabus-g5-extends-place-value-right-of-decimal` | g5 | G5.PV.1 | THIN | flat | REDESIGN | - | 2026-10-03 |
| `count-the-teens` | p | PK.NUM.1, K.NUM.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `dot-pattern-snap` | p | PK.NUM.5, K.NUM.6 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `ten-frame-flash` | p | PK.NUM.5, K.NUM.6 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `grab-a-handful` | p | PK.NUM.4, K.NUM.5 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `pop-up-one-more` | p | PK.NUM.8, K.NUM.9 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `snack-nibbles` | p | PK.AS.1, K.AS.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `one-more-one-less` | p | PK.AS.1, K.AS.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `ab-bead-string` | p | PK.ALG.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `clap-stomp-copy` | p | PK.ALG.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `pattern-train` | p | PK.ALG.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `size-word-sort` | p | PK.MEA.1, K.MEA.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `size-word-match` | p | PK.MEA.1, K.MEA.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `line-up-the-ends` | p | PK.MEA.2, K.MEA.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `build-a-longer` | p | PK.MEA.2, K.MEA.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `balance-play` | p | PK.MEA.2, K.MEA.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `heavy-light-bins` | p | PK.MEA.2, K.MEA.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `size-train` | p | PK.MEA.3, K.MEA.2, K.MEA.3 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `story-strip-order` | p | PK.TIM.1, K.TIM.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `what-comes-next` | p | PK.TIM.1, K.TIM.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `before-now-later` | p | PK.TIM.2, K.TIM.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `before-after-pairs` | p | PK.TIM.2, K.TIM.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `time-word-sort` | p | PK.TIM.2, K.TIM.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `sun-moon-sort` | p | PK.TIM.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `sky-clock-order` | p | PK.TIM.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `shape-bingo` | p | PK.GEO.1, K.GEO.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `shape-sorter-box` | p | PK.GEO.1, K.GEO.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `shape-pairs-trail` | p | PK.GEO.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `shape-shadow-match` | p | PK.GEO.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `solids-roll-bins` | p | PK.GEO.3 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `stack-the-tower` | p | PK.GEO.3 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `tangram-two` | p | PK.GEO.2, K.GEO.4 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `two-make-one` | p | PK.GEO.2, K.GEO.4 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `teddy-room-tidy` | p | PK.POS.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `find-the-toy` | p | PK.POS.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `move-like-me` | p | PK.POS.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `robot-dance-moves` | p | PK.POS.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `preschool-sort-into-bins` | p | PK.DAT.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `sort-the-laundry` | p | PK.DAT.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `shoe-shop-pairs` | p | PK.DAT.2, K.DAT.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `bigger-smaller-basket` | p | PK.PSR.1 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `bridge-builder` | p | PK.PSR.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `build-it-again` | p | PK.PSR.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `puzzle-try-again` | p | PK.PSR.2 | FULL | ludic | ADD | 070 | 2026-10-10 |
| `preschool-trace-the-numeral` | p | K.NUM.8 (PK.NUM.6 tbc) | PARTIAL | flat → REDESIGN (QA REBUILD) | REDESIGN | - (pending) | 2026-10-11 |
| `ten-pairs-match` | p | K.AS.4 | FULL (recognition only) | flat → REDESIGN (QA REBUILD) | REDESIGN | - (pending) | 2026-10-11 |
| `corner-pop` | p | K.GEO.3 | THIN alone (FULL across family) | flat → REDESIGN (QA REBUILD) | REDESIGN | - (pending) | 2026-10-11 |
| `solid-bingo` | p | K.GEO.2 (P.60 mapping unverified) | PARTIAL | flat → REDESIGN (QA REBUILD) | REDESIGN | - (pending) | 2026-10-11 |
| `corners-and-curves` | p | K.GEO.3 | PARTIAL alone (FULL across family) | ok → TWEAK (QA PASS) | TWEAK | - (pending) | 2026-10-11 |
| `robot-grid-moves` | p | PK.POS.2 (grade fit questionable) | PARTIAL | ok → REDESIGN (QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `preschool-count-in-order-5` | p | PK.NUM.1 | THIN alone (PARTIAL pair) | ok → REDESIGN (QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `preschool-count-in-order-10` | p | PK.NUM.1 | PARTIAL | ok → REDESIGN (QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `same-in-a-circle` | p | K.NUM.4 | FULL | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `line-up-the-cards` | p | K.NUM.12 | FULL across pair | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `missing-card-hard` | p | K.NUM.12 (missing-card half) | PARTIAL alone (FULL with siblings) | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `preschool-count-on-from` | p | K.NUM.2 | PARTIAL (range to 10 only) | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `rocket-countdown` | p | K.NUM.3 | PARTIAL (recognition only) | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `decompose-to-ten` | p | K.AS.3 (P.43 comp.) | PARTIAL (totals 1-4 missing) | flat → REDESIGN (designer TWEAK/merge; QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `number-showdown` | p | K.NUM.11 | FULL | flat → REDESIGN (designer: MERGE into tap-the-bigger; QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `trace-the-teens` | p | K.NUM.8 | PARTIAL | flat → REDESIGN (designer: MERGE as teens rung of trace scene) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `tens-staircase` | p | K.NUM.1 (tens half) | PARTIAL | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `skip-count-hops` | p | K.NUM.1 (2s/5s may be G1.NUM.4) | PARTIAL (tens to 90) | flat → REDESIGN (QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `fill-the-frame` | p | K.PV.1 | PARTIAL alone (FULL across competency) | flat → REDESIGN (designer TWEAK; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `make-ten-friends` | p | K.PV.1 | FULL | flat → REDESIGN (designer TWEAK/REDESIGN split; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `which-frame-is-right` | p | K.PV.1 | PARTIAL alone (FULL across competency) | ok → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `hide-the-counters` | p | K.PV.1 | PARTIAL alone (FULL across competency) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `how-many-left` | p | PK.AS.1 | PARTIAL (take-away only) | ok → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `count-the-groups` | p | K.DAT.1 (IDs drift: K-DAT-3, PK.DAT.2) | PARTIAL (no count/order step) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `make-it-fair` | p | PK.PSR.1 (mapping questionable) | THIN | ok → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `pour-and-see` | p | PK.MEA.2 (capacity only) | PARTIAL (duplicates holdsMore) | flat → REDESIGN (designer: MERGE with holdsMore; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `tool-match` | p | K.MEA.2 (mapping: attribute-to-tool is K.MEA.1) | THIN | ok → TWEAK (rename; QA PASS) | TWEAK | - (pending) | 2026-10-11 |
| `calendar-corner` | p | K.TIM.1 (range 2-3 events only) | PARTIAL | ok → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `race-the-timer` | p | K.TIM.3 | FULL | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `week-song` | p | K.TIM.2 | FULL (overlaps days-in-order L3) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `what-can-i-buy` | p | K.MON.1 (shop sort, no money) | PARTIAL alone (family covered) | flat → REDESIGN (QA REDESIGN) | REDESIGN | - (pending) | 2026-10-11 |
| `coin-match-shop` | p | K.MON.1 | FULL | ok → TWEAK (designer: L3 leans REDESIGN; QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `coin-memory` | p | K.MON.1 | PARTIAL alone (family covered) | flat → REDESIGN (designer: MERGE into coin-match-shop; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `pair-up-partners` | p | K.ALG.3 | PARTIAL alone (FULL across family) | ok → REDESIGN (designer: MERGE with left-over-sock; QA PASS) | REDESIGN | - (pending) | 2026-10-11 |
| `left-over-sock` | p | K.ALG.3 | FULL family, THIN plugin (2-10 only) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `even-odd-sort` | p | K.ALG.3 | FULL | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `tilted-shapes` | p | K.GEO.1 | PARTIAL (square absent; no naming) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `side-tapper` | p | K.GEO.3 (sides only) | PARTIAL alone (family covered) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `shadow-guess` | p | K.GEO.2 (flat/solid half) | PARTIAL | flat → REDESIGN (designer: MERGE into preschool-solid-or-flat; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `hide-the-teddy` | p | K.POS.1 (follow side only) | PARTIAL (describe half absent) | flat → TWEAK (QA IMPROVE; designer proposes NEW describe-the-spot, not added) | TWEAK | - (pending) | 2026-10-11 |
| `behind-or-in-front` | p | K.POS.1 (PK.POS.1 unmapped) | PARTIAL alone (FULL family) | ok → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `tell-the-robot` | p | K.POS.2 (ID labels disagree: K-POS-6a / K-POS-2) | PARTIAL alone (FULL family) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `treasure-map-route` | p | K.POS.2 | PARTIAL alone (FULL family) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `guess-my-rule` | p | PK.DAT.1 (competency has no reference row) | PARTIAL | flat → TWEAK (QA IMPROVE; say-the-rule proposed as NEW, not added) | TWEAK | - (pending) | 2026-10-11 |
| `real-object-graph` | p | K.DAT.2 (code label K-DAT-4 not in reference) | PARTIAL (build only, no read step) | flat → REDESIGN (QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `show-me-how` | p | K.PSR.1 (file labels say K-PSR-2) | PARTIAL (shares row with how-do-you-know) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `party-table` | p | K.PSR.2 (file label K-PSR-3) | FULL but duplicate of enough-for-all | ok → REDESIGN (designer/UX: MERGE into enough-for-all; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `syllabus-g2-adds-subtracts-100` | g2 | G2.PV.4 | PARTIAL (duplicate of tower and odometer) | flat → REDESIGN (designer: RETIRE; QA IMPROVE) | REDESIGN | - (pending) | 2026-10-11 |
| `trace-the-numeral` | p | K.NUM.8 (0-9 recognition; teens in trace-the-teens) | PARTIAL | flat → REDESIGN (designer: MERGE as recognition rung of the trace scene; QA REBUILD) | REDESIGN | 079 (merged: domain/activity-formats-and-exercises) | 2026-10-11 |
| `copy-my-layout` | p | K.POS.3 (tile layout only; no block construction) | PARTIAL (FULL across competency) | flat → TWEAK (QA IMPROVE) | TWEAK | - (pending) | 2026-10-11 |
| `mystery-box-multiply` | g3 | G3.ALG.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `division-detective` | g3 | G3.ALG.1, G3.MD.8 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `table-pattern-spotter` | g3 | G3.ALG.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `g3-finds-machine-rule` | g3 | G3.ALG.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sequence-detective` | g3 | G3.ALG.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `rule-in-a-sentence` | g3 | G3.ALG.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `multiple-hunt` | g3 | G4.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `factor-pair-rectangles` | g3 | G4.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `factor-pair-sweep` | g3 | G4.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `factor-or-multiple-sorter` | g3 | G4.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-word-fits` | g3 | G4.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `true-or-trap-facts` | g3 | G3.MM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ten-bridge-hop` | g3 | G3.MM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hundred-bridge-hop` | g3 | G3.MM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `partition-or-compensate` | g3 | G3.MM.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tens-table-twist` | g3 | G3.MD.5, G3.MM.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ballpark-bingo` | g3 | G3.MM.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-and-multiply-guess` | g3 | G3.MM.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `carry-the-crate` | g3 | G3.AS.1, G4.AS.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `exchange-station` | g3 | G3.AS.1, G4.AS.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zero-bridge-subtract` | g3 | G3.AS.1, G4.AS.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `table-gap-puzzle` | g3 | G4.MD.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-out-leftovers` | g3 | G3.MD.7 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `short-division-stack` | g3 | G4.MD.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `area-model-multiplier` | g3 | NEW | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `partial-products-sum-race` | g3 | NEW | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bracket-first` | g3 | NEW | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bracket-or-not-pairs` | g3 | NEW | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `three-factor-shortcut` | g3 | G3.MD.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `split-and-multiply` | g3 | G3.MD.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zero-and-one-facts` | g3 | G3.MD.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `vanishing-multiplier` | g3 | G3.MD.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `number-word-builder` | g3 | G3.NUM.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `thousands-sorting-race` | g3 | G3.NUM.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `midpoint-finder` | g3 | G3.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zoom-line-lander` | g3 | G3.NUM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `skip-count-frog` | g3 | G3.NUM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `quarter-coin-count` | g3 | G3.NUM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `thermometer-hop` | g3 | G4.NUM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `colder-or-warmer-cards` | g3 | G4.NUM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `below-zero-lift` | g3 | G4.NUM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zero-crossing-count` | g3 | G4.NUM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hundredths-grid-count` | g3 | NEW | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ten-hundredths-make-a-tenth` | g3 | NEW | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-line-lander` | g3 | G3.FR.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-hop-past-one` | g3 | G3.FR.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-wall-match` | g3 | G3.FR.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tenths-to-hundredths-zoom` | g3 | G3.FR.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bigger-slice-duel` | g3 | G3.FR.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-order-line` | g3 | G3.FR.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pizza-pieces-add` | g3 | G3.FR.6 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `over-the-whole-wall` | g3 | G4.FR.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-take-away` | g3 | G3.FR.6 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-the-stickers-fractions` | g3 | G3.FR.7 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `build-the-fraction` | g3 | G3.FR.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `parts-of-one-over-b` | g3 | G3.FR.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `whole-as-fraction-match` | g3 | G3.FR.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `whole-wall-slices` | g3 | G3.FR.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `point-meaning-sort` | g3 | G3.DEC.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-place-value-mat` | g3 | G4.DEC.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-duel` | g3 | G4.DEC.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-number-line-jump` | g3 | G4.DEC.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-whole-snap` | g3 | G4.DEC.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-to-decimal-match` | g3 | G4.FR.8 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `quarter-coin-decimals` | g3 | G4.FR.8 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `half-quarter-decimal-cards` | g3 | G4.FR.8 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tenths-tape-measure` | g3 | G4.DEC.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-match-memory` | g3 | G3.MEA.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `measure-order-lineup` | g3 | G3.MEA.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-holds-more` | g3 | G3.MEA.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ribbon-cut-lengths` | g3 | G3.MEA.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-converter-machine` | g3 | G3.MEA.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ruler-and-jug-reader` | g3 | G3.MEA.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `missing-labels-scale` | g3 | G3.MEA.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fence-the-garden` | g3 | G3.MEA.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mystery-side` | g3 | G3.MEA.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `cover-the-floor` | g3 | G3.MEA.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `array-to-area` | g3 | G3.MEA.5, G4.MEA.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tile-the-floor` | g3 | G4.MEA.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `l-shape-split` | g3 | G4.MEA.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `clock-minute-hunt` | g3 | G3.TIM.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `roman-face-clock` | g3 | G3.TIM.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `time-match-three-ways` | g3 | G3.TIM.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `clock-jump-line` | g3 | G3.TIM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `timeline-across-the-hour` | g3 | G3.TIM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `when-does-it-end` | g3 | G3.TIM.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `leap-year-detective` | g3 | G3.TIM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `calendar-day-count` | g3 | G3.TIM.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `price-tag-writer` | g3 | G3.MON.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `cents-dollars-swap` | g3 | G3.MON.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shopping-basket-total` | g3 | G3.MON.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shop-till-change` | g3 | G3.MON.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `best-buy-pair` | g3 | G3.MON.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `can-i-buy-it` | g3 | G3.MON.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `rectangle-club` | g3 | G3.GEO.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `square-is-a-rectangle` | g3 | G3.GEO.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `lean-the-rectangle` | g3 | G3.GEO.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `kite-and-trapezoid-spot` | g3 | G3.GEO.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `quad-sorting-hoops` | g3 | G3.GEO.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `name-the-piece` | g3 | G3.GEO.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fair-share-cutter` | g3 | G3.GEO.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `same-area-different-look` | g3 | G3.GEO.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `corner-checker-hunt` | g3 | G3.GEO.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `angle-compare-sort` | g3 | G3.GEO.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `horizon-and-plumb` | g3 | G3.GEO.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `line-drawing-challenge` | g3 | G3.GEO.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `straws-and-clay-build` | g3 | G3.GEO.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `build-and-view` | g3 | G3.GEO.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bond-bubble-pop` | g2 | G2.AS.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `column-carry-machine` | g2 | G2.AS.2,G2.AS.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shopping-list-total` | g2 | G2.AS.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `g2-add-within-1000-models` | g2 | G2.AS.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zero-trouble-columns` | g2 | G2.AS.5,G3.AS.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `table-tennis-2-5-10` | g2 | G2.MD.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `three-and-four-array-builder` | g2 | G3.MD.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `turn-the-array` | g2 | G2.MD.4,G3.MD.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `equal-groups-to-times` | g2 | G2.MD.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `array-to-sentence` | g2 | G2.MD.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `story-to-number-sentence` | g2 | G2.PSR.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `equal-groups-stories` | g2 | G2.PSR.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-step-shop-story` | g2 | G2.PSR.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bar-model-builder` | g2 | G2.PSR.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `compare-bars-story` | g2 | G2.PSR.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `outfit-maker` | g2 | G2.PSR.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `list-it-in-order` | g2 | G2.PSR.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `always-sometimes-never-sort` | g2 | G2.PSR.6 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bridge-the-ten-hops` | g2 | G2.MM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `back-through-ten-frog` | g2 | G2.MM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tens-jump-line` | g2 | G2.MM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mental-hundreds-hop` | g2 | NEW | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-digit-changes` | g2 | NEW | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `double-trouble-mirror` | g2 | G2.MM.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `halving-machine` | g2 | G2.MM.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-to-ten-hop` | g2 | G2.MM.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `midpoint-five-rule` | g2 | G2.MM.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `estimate-then-add` | g2 | G2.MM.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-then-times` | g2 | G3.MM.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `answer-detective` | g2 | G2.MM.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fact-grows-tens` | g2 | G2.MM.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `derived-fact-match` | g2 | G2.MM.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hundreds-odometer-count` | g2 | G2.NUM.1,G3.NUM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `number-name-match` | g2 | G2.NUM.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `number-line-darts` | g2 | G2.NUM.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `skip-count-rhythm-track` | g2 | G2.NUM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `four-and-eight-train` | g2 | G2.NUM.2,G3.NUM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hundred-hop-rocket` | g2 | G2.NUM.1,G3.NUM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `meet-ten-thousand` | g2 | G3.NUM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `big-number-slide-reader` | g2 | G3.NUM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `roman-clock-faces` | g2 | G3.NUM.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `roman-numeral-builder` | g2 | G3.NUM.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `odd-even-pairing-party` | g2 | G2.NUM.6 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `last-digit-odd-even-sort` | g2 | G2.NUM.6 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `multiples-hundred-chart` | g2 | G2.NT.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `multiple-or-not-bingo` | g2 | G2.NT.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `table-pattern-hunt` | g2 | G2.NT.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `even-or-odd-product-predict` | g2 | G2.NT.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pizza-slice-names` | g2 | G2.FR.1,G3.FR.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `colour-the-fraction` | g2 | G2.FR.2,G3.FR.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-ruler-slider` | g2 | G3.FR.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `whole-as-fraction-sort` | g2 | G3.FR.2,G3.FR.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fold-and-match-halves` | g2 | G2.FR.4,G3.FR.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-order-train` | g2 | G3.FR.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-pizza-more` | g2 | G3.FR.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tenths-strip-count` | g2 | G3.FR.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-strip-join` | g2 | G3.FR.6 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-in-four-groups` | g2 | G2.FR.3,G3.FR.7 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `quarter-step-line-hop` | g2 | G2.FR.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `half-step-staircase` | g2 | G2.FR.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hidden-weight-scale` | g2 | G2.ALG.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `times-mystery-box` | g2 | G2.ALG.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sequence-train` | g2 | G2.ALG.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hundred-stairs-sequence` | g2 | G2.ALG.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sequence-rule-detective` | g2 | G2.ALG.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `greater-lesser-equal-flip` | g2 | G2.ALG.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `equal-sides-scale` | g2 | G2.ALG.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-tool-sort` | g2 | G2.MEA.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ruler-snap-measure` | g2 | G2.MEA.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `guess-then-measure` | g2 | G2.MEA.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `longer-by-how-much` | g2 | G2.MEA.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ruler-as-number-line` | g2 | G2.MEA.6 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `kitchen-scale-reader` | g2 | G2.MEA.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `jug-fill-reader` | g2 | G2.MEA.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-sort-kitchen` | g2 | G2.MEA.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `thermometer-weather-report` | g2 | G2.MEA.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `set-the-clock-quarter` | g2 | G2.TIM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `count-fives-clock` | g2 | G2.TIM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `am-or-pm-day-sort` | g2 | G2.TIM.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `time-unit-ladder` | g2 | G2.TIM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `days-in-each-month` | g2 | G2.TIM.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `how-long-timeline` | g2 | G2.TIM.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `half-hour-train-trip` | g2 | G2.TIM.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `write-the-amount` | g2 | G2.MON.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `coin-purse-fill` | g2 | G2.MON.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fewest-coin-challenge` | g2 | G2.MON.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `money-coin-shop-scene` | g2 | G2.MON.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `count-up-change-till` | g2 | G2.MON.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `polygon-name-match` | g2 | G2.GEO.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mystery-shape-clues` | g2 | G2.GEO.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `solid-sticker-count` | g2 | G2.GEO.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sort-shapes-by-properties` | g2 | G2.GEO.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shape-recipe-draw` | g2 | G2.GEO.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fold-and-mirror-butterfly` | g2 | G2.GEO.6 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `corner-checker` | g2 | G2.GEO.7 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `draw-segment-ruler` | g2 | G2.GEO.8 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `connect-the-straight-dots` | g2 | G2.GEO.8 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tile-the-rectangle` | g2 | G2.GEO.5 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `robot-turn-trainer` | g2 | G2.POS.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `spinner-turn-code` | g2 | G2.POS.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `treasure-grid-find` | g2 | G2.POS.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `map-landmark-refs` | g2 | G2.POS.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `grid-token-route` | g2 | G2.POS.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `route-debug-robot` | g2 | G2.POS.1,G2.POS.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tally-the-playground` | g2 | G2.DAT.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pictogram-key-builder` | g2 | G2.DAT.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `label-the-bars` | g2 | G2.DAT.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fill-the-survey-table` | g2 | G2.DAT.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `how-many-more-bars` | g2 | G2.DAT.3 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pencil-length-plot` | g2 | G2.DAT.4 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `build-graph-from-data` | g2 | G2.DAT.1,G2.DAT.2 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `certain-or-impossible-sort` | g2 | G2.PRB.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `chance-word-line` | g2 | G2.PRB.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `coin-and-dice-outcomes` | g2 | G2.PRB.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `all-the-outcomes-list` | g2 | G2.PRB.1 | PARTIAL (placeholder) | flat → REDESIGN (ludic scene) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `robot-turn-commands` | g3 | G3.POS.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `map-square-finder` | g3 | G3.POS.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `route-describer` | g3 | G3.POS.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `across-then-up-hop` | g3 | G4.POS.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `treasure-point-plot` | g3 | G4.POS.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `outcome-lister` | g3 | G3.PRB.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `spinner-lab` | g3 | G3.PRB.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fair-or-rigged-dice` | g3 | G3.PRB.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tally-then-compare` | g3 | G3.PRB.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `symbol-worth-reader` | g3 | G3.DAT.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `draw-the-pictogram` | g3 | G3.DAT.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `scale-bar-builder` | g3 | G3.DAT.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `gap-finder` | g3 | G3.DAT.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-step-chart-quest` | g3 | G3.DAT.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `plot-reader-puzzle` | g3 | G3.DAT.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `measure-and-plot-leaves` | g3 | G3.DAT.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `survey-sticker-wall` | g3 | G3.DAT.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `investigation-report` | g3 | G3.DAT.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-step-story-equation` | g3 | G3.PSR.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-operation-sorter` | g3 | G3.PSR.1 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bar-model-match` | g3 | G3.PSR.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `g3-bar-model-comparison-times-as-many` | g3 | G3.PSR.2 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sensible-or-silly` | g3 | G3.PSR.3 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `missing-piece-problems` | g3 | G3.PSR.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `extra-facts-eraser` | g3 | G3.PSR.4 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-ways-compare` | g3 | G3.PSR.5 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `all-the-outfits-table` | g3 | G3.PSR.6 | FULL | ludic (071 G3) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `number-word-match` | g4 | G4.NS.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bigger-number-duel` | g4 | G4.NS.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `population-lineup` | g4 | G4.NS.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `group-by-three-reader` | g4 | G4.NS.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `how-big-is-a-billion` | g4 | G4.NS.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `big-number-zoom-line` | g4 | G4.NS.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `halfway-hunt` | g4 | G4.NS.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `roman-clock-tower` | g4 | G4.NS.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `lakh-crore-reader` | g4 | G4.NS.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `comma-style-compare` | g4 | G4.NS.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `thermometer-walk` | g4 | G4.NS.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `temperature-swing-cards` | g4 | G4.NS.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `column-regroup-blocks` | g4 | G4.OP.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `inverse-check-detective` | g4 | G4.OP.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `line-up-the-point` | g4 | G4.OP.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `area-model-builder` | g4 | G4.OP.4, G4.OP.5, G4.OP.14 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-times-whole-grid` | g4 | G4.OP.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-out-long-division` | g4 | G4.OP.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `remainder-sort-stories` | g4 | G4.OP.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `chunking-by-tens` | g4 | G4.OP.9 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `times-or-more-sort` | g4 | G4.OP.10 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `regroup-factors-race` | g4 | G4.OP.11 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `order-of-operations-error-hunt` | g4 | G4.OP.12 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `operation-order-race` | g4 | G4.OP.12 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bracket-bonanza` | g4 | G4.OP.13 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bracket-or-not-match` | g4 | G4.OP.13 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-by-two-box-method` | g4 | G4.OP.14 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zero-count-sprint` | g4 | G4.FL.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `near-ten-jump` | g4 | G4.FL.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `double-half-machine` | g4 | G4.FL.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-then-multiply-bet` | g4 | G4.FL.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `compatible-numbers-match` | g4 | G4.FL.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `strategy-picker` | g4 | G4.FL.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mental-or-paper-sort` | g4 | G4.FL.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `times-table-fact-sprint` | g4 | G4.FL.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fact-family-match` | g4 | G4.FL.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `factor-rainbow` | g4 | G4.NT.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `multiple-hopper` | g4 | G4.NT.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `common-factor-venn-sort` | g4 | G4.NT.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shared-factor-match` | g4 | G4.NT.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sieve-sweep` | g4 | G4.NT.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `divisible-sort-chutes` | g4 | G4.NT.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `square-and-cube-builder` | g4 | G4.NT.6, G4.NT.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `square-number-spotter` | g4 | G4.NT.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `cube-stack-counter` | g4 | G4.NT.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `common-multiple-hopper` | g4 | G4.NT.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shared-multiple-grid` | g4 | G4.NT.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `factor-peel-simplifier` | g4 | G4.FR.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `half-or-more-sort` | g4 | G4.FR.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-duel-cards` | g4 | G4.FR.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `common-denominator-lineup` | g4 | G4.FR.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mixed-number-stack` | g4 | G4.FR.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-strip-add` | g4 | G4.FR.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `wholes-and-parts-puzzle` | g4 | G4.FR.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `denominator-match-builder` | g4 | G4.FR.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `recipe-mixed-totals` | g4 | G4.FR.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-split-puzzle` | g4 | G4.FR.9 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-groups-builder` | g4 | G4.FR.10 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-duel-cards` | g4 | G4.RP.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-number-line-pins` | g4 | G4.RP.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-between-hunt` | g4 | G4.RP.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-the-price-tag` | g4 | G4.RP.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `measure-sum-lab` | g4 | G4.RP.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hundred-grid-painter` | g4 | G4.RP.5, G4.RP.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `percent-fraction-decimal-match` | g4 | G4.RP.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pattern-machine-builder` | g4 | G4.ALG.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pattern-feature-hunt` | g4 | G4.ALG.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `rule-or-not-sort` | g4 | G4.ALG.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `growing-matchstick-patterns` | g4 | G4.ALG.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shape-pattern-predictor` | g4 | G4.ALG.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `balance-the-mystery-box` | g4 | G4.ALG.4, G4.ALG.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `undo-the-steps-solver` | g4 | G4.ALG.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `function-machine-tables` | g4 | G4.ALG.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-step-machine` | g4 | G4.ALG.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `length-ladder-converter` | g4 | G4.MEA.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `kg-g-l-ml-matchup` | g4 | G4.MEA.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `estimate-then-measure-lab` | g4 | G4.MEA.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `scale-reader-dials` | g4 | G4.MEA.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `recipe-and-ribbon-problems` | g4 | G4.MEA.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `area-formula-tiles` | g4 | G4.MEA.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `square-metres-floor-plan` | g4 | G4.MEA.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `split-the-l-shape` | g4 | G4.MEA.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `rectilinear-perimeter-trace` | g4 | G4.MEA.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `missing-side-detective` | g4 | G4.MEA.9 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `same-area-different-fence` | g4 | G4.MEA.10 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fence-budget-puzzle` | g4 | G4.MEA.10 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `clock-twins-match` | g4 | G4.TIM.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `timetable-lookup-cards` | g4 | G4.TIM.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `plan-my-trip` | g4 | G4.TIM.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `elapsed-time-number-line` | g4 | G4.TIM.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `finish-time-finder` | g4 | G4.TIM.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `night-train-duration` | g4 | G4.TIM.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `calendar-jump` | g4 | G4.TIM.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `cashier-counter` | g4 | G4.MON.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `change-count-back` | g4 | G4.MON.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `price-times-quantity-shop` | g4 | G4.MON.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `split-the-bill` | g4 | G4.MON.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `party-shopping-list` | g4 | G4.MON.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `change-detective` | g4 | G4.MON.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `line-family-sort` | g4 | G4.GEO.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `parallel-perpendicular-hunt` | g4 | G4.GEO.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `angle-type-sort` | g4 | G4.GEO.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `protractor-reader` | g4 | G4.GEO.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `straight-line-missing-angle` | g4 | G4.GEO.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `triangle-sides-sort` | g4 | G4.GEO.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `triangle-angle-sort` | g4 | G4.GEO.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `regular-or-not-checker` | g4 | G4.GEO.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fold-and-find-mirrors` | g4 | G4.GEO.9 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `symmetric-completion` | g4 | G4.GEO.10 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `diagonal-mirror-puzzle` | g4 | G4.GEO.10 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `compass-circle` | g4 | G4.GEO.11 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `solid-sorter` | g4 | G4.GEO.12 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `treasure-map-coordinates` | g4 | G4.POS.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `connect-the-vertices` | g4 | G4.POS.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `compass-rose-navigator` | g4 | G4.POS.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `robot-turn-routes` | g4 | G4.POS.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `slide-the-shape` | g4 | G4.POS.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mirror-point-hop` | g4 | G4.POS.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mirror-grid-shapes` | g4 | G4.POS.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bar-chart-scale-builder` | g4 | G4.DAT.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `compare-two-groups-double-bars` | g4 | G4.DAT.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `temperature-line-drawer` | g4 | G4.DAT.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `trend-story-match` | g4 | G4.DAT.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fill-the-two-way-table` | g4 | G4.DAT.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ruler-measure-line-plot` | g4 | G4.DAT.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `question-sharpener` | g4 | G4.DAT.7 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `survey-to-graph-studio` | g4 | G4.DAT.8 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `spinner-fairness-lab` | g4 | G4.PRB.2 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `build-an-unfair-game` | g4 | G4.PRB.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fair-share-spinner-builder` | g4 | G4.PRB.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-step-story-chain` | g4 | G4.PSR.1 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-bar-story` | g4 | G4.PSR.3 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `all-the-outfits-lister` | g4 | G4.PSR.4 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `explain-it-to-a-friend` | g4 | G4.PSR.5 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `always-sometimes-never-cards` | g4 | G4.PSR.6 | FULL | ludic (071 G4) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `place-value-billion-reader` | g5 | G5.NS.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `billion-scale-explorer` | g5 | G5.NS.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `how-long-is-a-billion-seconds` | g5 | G5.NS.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `big-number-duel` | g5 | G5.NS.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `population-ranking-board` | g5 | G5.NS.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-the-headline` | g5 | G5.NS.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `about-how-many-sign` | g5 | G5.NS.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `temperature-ladder-order` | g5 | G5.NS.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `integer-lift-game` | g5 | G5.NS.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hop-the-line-integers` | g5 | G5.NS.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `one-line-zoom` | g5 | G5.NS.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-number-is-hiding` | g5 | G5.NS.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `partial-products-grid` | g5 | G5.OP.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `money-times-whole-machine` | g5 | G5.OP.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-scaling-machine` | g5 | G5.OP.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `area-of-a-decimal-rectangle` | g5 | G5.OP.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `long-division-error-hunt` | g5 | G5.OP.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `remainder-in-the-story` | g5 | G5.OP.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-the-leftover` | g5 | G5.OP.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `equal-quotient-pairs` | g5 | G5.OP.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `how-many-quarters-fit` | g5 | G5.OP.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `expression-tower-puzzle` | g5 | G5.OP.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `power-first-spotter` | g5 | G5.OP.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `method-matchmaker` | g5 | G5.OP.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `line-up-the-point-columns` | g5 | G5.OP.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `column-slip-hunt` | g5 | G5.OP.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `split-and-multiply-race` | g5 | G5.FL.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `zeros-sidestep` | g5 | G5.FL.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tens-and-hundreds-blitz` | g5 | G5.FL.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-pairs-to-one` | g5 | G5.FL.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `known-fact-derive-puzzle` | g5 | G5.FL.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-fraction-first` | g5 | G5.FL.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `quarter-and-three-quarters-shop` | g5 | G5.FL.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `halve-the-halve` | g5 | G5.FL.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `round-then-calc-estimator` | g5 | G5.FL.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ten-times-too-big-spotter` | g5 | G5.FL.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `answer-in-the-right-ballpark` | g5 | G5.FL.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `prime-sieve-race` | g5 | G5.NT.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `prime-or-composite-sorter` | g5 | G5.NT.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `factor-tree-builder` | g5 | G5.NT.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `prime-factor-fingerprint` | g5 | G5.NT.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `tile-the-floor-hcf` | g5 | G5.NT.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `coprime-matchmaker` | g5 | G5.NT.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `hcf-lcm-word-puzzles` | g5 | G5.NT.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `lcm-lights-flash` | g5 | G5.NT.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `divisible-or-not-sorter` | g5 | G5.NT.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `explore-divisible-by-8-and-11` | g5 | G5.NT.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `divisibility-detective` | g5 | G5.NT.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `square-cube-staircase` | g5 | G5.NT.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `square-and-cube-flashmatch` | g5 | G5.NT.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `triangular-number-stairs` | g5 | G5.NT.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `handshake-triangle-numbers` | g5 | G5.NT.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `common-denominator-matcher` | g5 | G5.FR.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-wall-find-the-match` | g5 | G5.FR.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-sum-race` | g5 | G5.FR.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mixed-number-error-hunt` | g5 | G5.FR.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-number-line-sorter` | g5 | G5.FR.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-pizzas-fairly` | g5 | G5.FR.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-of-a-crowd` | g5 | G5.FR.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `times-whole-bar` | g5 | G5.FR.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `area-model-fraction-grid` | g5 | G5.FR.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-a-slice-fairly` | g5 | G5.FR.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-strip-division` | g5 | G5.FR.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `how-many-fit-tracks` | g5 | G5.FR.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `find-the-whole-bar-puzzle` | g5 | G5.FR.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `part-to-whole-restorer` | g5 | G5.FR.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `simplify-with-common-factors` | g5 | G5.FR.11 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `lowest-terms-fraction-wall` | g5 | G5.FR.11 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fraction-to-decimal-machine` | g5 | G5.RP.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fdp-ranking-ladder` | g5 | G5.RP.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `closest-to-half-sorter` | g5 | G5.RP.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `percent-by-building-blocks` | g5 | G5.RP.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sale-sign-puzzle` | g5 | G5.RP.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `what-percent-spinner` | g5 | G5.RP.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `test-score-percent-cards` | g5 | G5.RP.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `percent-detective` | g5 | G5.RP.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `reverse-the-sale` | g5 | G5.RP.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ratio-tower-match` | g5 | G5.RP.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `ratio-simplify-race` | g5 | G5.RP.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `share-the-prize-ratio` | g5 | G5.RP.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `recipe-ratio-mixer` | g5 | G5.RP.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `speed-and-rate-race` | g5 | G5.RP.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-rate-grocery` | g5 | G5.RP.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-conversion-ratio-puzzle` | g5 | G5.RP.11 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `conversion-chain-builder` | g5 | G5.RP.11 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `expression-story-match` | g5 | G5.ALG.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `formula-machine` | g5 | G5.ALG.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `balance-scale-equation-puzzle` | g5 | G5.ALG.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `two-step-mystery-number` | g5 | G5.ALG.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `undo-the-steps-machine` | g5 | G5.ALG.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sum-ten-pairs-grid` | g5 | G5.ALG.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `matchstick-pattern-rule` | g5 | G5.ALG.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `term-fifty-predictor` | g5 | G5.ALG.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `rule-to-term-machine` | g5 | G5.ALG.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `twin-pattern-table` | g5 | G5.ALG.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `plot-the-twin-patterns` | g5 | G5.ALG.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pair-relationship-spotter` | g5 | G5.ALG.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-unit-converter` | g5 | G5.MEA.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `unit-ladder-climb` | g5 | G5.MEA.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-unit-matchmaker` | g5 | G5.MEA.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pound-or-kilo-guess` | g5 | G5.MEA.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pace-it-out-estimator` | g5 | G5.MEA.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shear-the-rectangle` | g5 | G5.MEA.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `base-and-height-hunt` | g5 | G5.MEA.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `half-a-rectangle-triangle` | g5 | G5.MEA.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `l-shape-garden-planner` | g5 | G5.MEA.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `stack-the-unit-cubes` | g5 | G5.MEA.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fill-the-tank-capacity` | g5 | G5.MEA.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `decimal-hours-converter` | g5 | G5.TIM.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `minutes-to-hours-and-minutes` | g5 | G5.TIM.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `timetable-detective` | g5 | G5.TIM.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `journey-duration-calculator` | g5 | G5.TIM.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `overnight-train-planner` | g5 | G5.TIM.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `world-clock-sun-map` | g5 | G5.TIM.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `schedule-the-call` | g5 | G5.TIM.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `time-difference-ruler` | g5 | G5.TIM.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `best-buy-shelf` | g5 | G5.MON.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sale-price-calculator-shop` | g5 | G5.MON.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `discount-ladder` | g5 | G5.MON.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `twenty-euro-basket` | g5 | G5.MON.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `receipt-error-hunt` | g5 | G5.MON.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `change-check-till` | g5 | G5.MON.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shape-family-tree-builder` | g5 | G5.GEO.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mystery-shape-twenty-questions` | g5 | G5.GEO.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `diagonal-detective` | g5 | G5.GEO.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `circle-label-and-measure` | g5 | G5.GEO.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `radius-diameter-flipper` | g5 | G5.GEO.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `circle-in-a-box-measure` | g5 | G5.GEO.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `missing-angle-triangle-puzzle` | g5 | G5.GEO.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `quad-angle-tear-and-fit` | g5 | G5.GEO.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `crossing-lines-angle-pairs` | g5 | G5.GEO.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `find-the-crossed-angle` | g5 | G5.GEO.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `protractor-triangle-builder` | g5 | G5.GEO.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `net-fold-tester` | g5 | G5.GEO.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `top-front-side-match` | g5 | G5.GEO.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `build-from-views` | g5 | G5.GEO.10 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `four-quadrant-battleship` | g5 | G5.POS.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `complete-the-rectangle` | g5 | G5.POS.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mirror-point-hunt` | g5 | G5.POS.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `map-distance-measurer` | g5 | G5.POS.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `scale-a-room-plan` | g5 | G5.POS.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `scale-ratio-match` | g5 | G5.POS.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `slide-to-target-grid` | g5 | G5.POS.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `mirror-line-grid-reflector` | g5 | G5.POS.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `reflect-in-axes-coordinates` | g5 | G5.POS.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `turn-it-90-explorer` | g5 | G5.POS.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `data-set-mode-range-cards` | g5 | G5.DAT.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `level-the-towers-mean` | g5 | G5.DAT.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `outlier-mean-trap` | g5 | G5.DAT.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `which-average-best` | g5 | G5.DAT.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `median-line-up-queue` | g5 | G5.DAT.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pie-slice-percent-match` | g5 | G5.DAT.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `build-a-pie-from-percentages` | g5 | G5.DAT.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `pie-from-fractions-strip` | g5 | G5.DAT.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `estimate-between-points` | g5 | G5.DAT.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `best-graph-chooser` | g5 | G5.DAT.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `same-data-three-graphs` | g5 | G5.DAT.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `truncated-axis-lens` | g5 | G5.DAT.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `probability-line-sorter` | g5 | G5.PRB.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `spinner-fraction-maker` | g5 | G5.PRB.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `bag-of-marbles-fraction` | g5 | G5.PRB.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fair-spinner-designer` | g5 | G5.PRB.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fair-or-unfair-sorter` | g5 | G5.PRB.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `predict-then-roll-lab` | g5 | G5.PRB.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `trials-slider-lab` | g5 | G5.PRB.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `fair-or-rigged-detective` | g5 | G5.PRB.5 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `work-backwards-puzzles` | g5 | G5.PSR.1 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `try-a-simpler-case` | g5 | G5.PSR.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `look-for-a-pattern-puzzles` | g5 | G5.PSR.2 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `what-do-we-need-to-know` | g5 | G5.PSR.3 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `spot-the-slip-worked-solution` | g5 | G5.PSR.4 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `shop-trip-puzzles` | g5 | G5.PSR.6 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `draw-the-bar-first` | g5 | G5.PSR.7 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sense-check-stamp` | g5 | G5.PSR.8 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `calculator-keystroke-detective` | g5 | G5.PSR.9 | FULL | ludic (071 G5) | REDESIGN | specs/domain/mathematics | 2026-10-17 |
| `sign-rules-tug-of-war` | g6 | G6.NS.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sign-pattern-detective` | g6 | G6.NS.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `divide-and-check-machine` | g6 | G6.NS.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sign-slip-hunt` | g6 | G6.NS.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sign-sprint` | g6 | G6.NS.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sign-chain-relay` | g6 | G6.NS.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `rational-line-lander` | g6 | G6.NS.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `order-the-rationals` | g6 | G6.NS.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `rational-arithmetic-relay` | g6 | G6.NS.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `rational-jump-walk` | g6 | G6.NS.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `number-family-sort` | g6 | G6.NS.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `which-family-wall` | g6 | G6.NS.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `between-any-two` | g6 | G6.NS.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `midpoint-hunt` | g6 | G6.NS.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `distance-across-zero` | g6 | G6.NS.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `elevator-gap` | g6 | G6.NS.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `bracket-bandit` | g6 | G6.OP.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `order-chain-builder` | g6 | G6.OP.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `power-order-puzzle` | g6 | G6.OP.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `which-first-sort` | g6 | G6.OP.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `column-why` | g6 | G6.OP.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `distribute-detective` | g6 | G6.OP.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `binomial-area-lab` | g6 | G6.OP.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `match-area-to-product` | g6 | G6.OP.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `index-law-machine` | g6 | G6.OP.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `index-law-slip-hunt` | g6 | G6.OP.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `square-sprint` | g6 | G6.FL.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `square-memory-pairs` | g6 | G6.FL.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `doubling-ladder` | g6 | G6.FL.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `chessboard-grains` | g6 | G6.FL.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fermi-quest` | g6 | G6.FL.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fermi-chain-builder` | g6 | G6.FL.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `ballpark-bouncer` | g6 | G6.FL.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `estimate-before-you-press` | g6 | G6.FL.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `three-way-check` | g6 | G6.FL.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `undo-to-verify` | g6 | G6.FL.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `square-garden` | g6 | G6.NT.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `root-or-not-wall` | g6 | G6.NT.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `cube-stack-builder` | g6 | G6.NT.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `root-match-up` | g6 | G6.NT.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `root-squeeze` | g6 | G6.NT.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `guess-and-square` | g6 | G6.NT.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `factor-tree-forest` | g6 | G6.NT.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `prime-or-break` | g6 | G6.NT.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `overlap-circles-hcf` | g6 | G6.NT.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `biggest-tile` | g6 | G6.NT.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `gear-meet` | g6 | G6.NT.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `overlap-circles-lcm` | g6 | G6.NT.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `root-by-factors` | g6 | G6.NT.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `perfect-power-test` | g6 | G6.NT.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `euclid-rectangles` | g6 | G6.NT.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `factor-count-predictor` | g6 | G6.NT.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `clock-remainders` | g6 | G6.NT.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sieve-and-pattern-hunt` | g6 | G6.NT.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `nines-check-clock` | g6 | G6.NT.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fraction-balance-signs` | g6 | G6.FR.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `signed-fraction-walk` | g6 | G6.FR.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `how-many-quarters` | g6 | G6.FR.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sign-fraction-slip-hunt` | g6 | G6.FR.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `signed-decimal-mixer` | g6 | G6.FR.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fraction-of-fraction-folds` | g6 | G6.FR.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `overlap-grid-fractions` | g6 | G6.FR.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `stacked-fraction-solver` | g6 | G6.FR.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `complex-match` | g6 | G6.FR.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `slow-snail-rates` | g6 | G6.FR.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `rate-per-one-cards` | g6 | G6.FR.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `cross-multiply-duel` | g6 | G6.FR.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `cross-why-explorer` | g6 | G6.FR.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `recurring-detective` | g6 | G6.FR.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `terminate-or-repeat-sort` | g6 | G6.FR.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `is-point-nine-nine-one` | g6 | G6.FR.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `five-faces-of-a-fraction` | g6 | G6.FR.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `multiplier-machine` | g6 | G6.RP.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `percent-to-multiplier-match` | g6 | G6.RP.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `why-not-back-to-start` | g6 | G6.RP.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `chain-the-change` | g6 | G6.RP.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `undo-the-percent` | g6 | G6.RP.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sale-detective` | g6 | G6.RP.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `percent-error-dartboard` | g6 | G6.RP.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `estimate-then-error` | g6 | G6.RP.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `ratio-simplifier` | g6 | G6.RP.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `which-mix-is-stronger` | g6 | G6.RP.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `three-part-share` | g6 | G6.RP.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `ratio-recipe-split` | g6 | G6.RP.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `find-the-k` | g6 | G6.RP.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `proportion-table-fill` | g6 | G6.RP.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `direct-or-inverse` | g6 | G6.RP.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `workers-and-days` | g6 | G6.RP.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `recipe-scaler-trap` | g6 | G6.RP.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `add-or-multiply-sort` | g6 | G6.RP.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `word-to-expression-match` | g6 | G6.ALG.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `function-machine-build` | g6 | G6.ALG.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `like-terms-sorter` | g6 | G6.ALG.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `algebra-tiles-lab` | g6 | G6.ALG.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `tile-collector` | g6 | G6.ALG.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `simplify-slip-hunt` | g6 | G6.ALG.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `substitution-scavenger` | g6 | G6.ALG.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `value-or-not` | g6 | G6.ALG.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `negative-sub-sprint` | g6 | G6.ALG.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `bracket-your-negative` | g6 | G6.ALG.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `bracket-boxes` | g6 | G6.ALG.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `expand-slip-hunt` | g6 | G6.ALG.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `function-machine-reverse` | g6 | G6.ALG.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `mystery-machine-guess` | g6 | G6.ALG.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `balance-scales-two-step` | g6 | G6.ALG.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `check-your-x` | g6 | G6.ALG.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `equation-from-story` | g6 | G6.ALG.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `think-of-a-number` | g6 | G6.ALG.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `nth-term-matchsticks` | g6 | G6.ALG.10 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `difference-detective` | g6 | G6.ALG.10 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `wheel-roll-pi` | g6 | G6.MEA.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `string-around-it` | g6 | G6.MEA.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fence-the-circle` | g6 | G6.MEA.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `circumference-estimate-check` | g6 | G6.MEA.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `circle-cut-and-unroll` | g6 | G6.MEA.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `radius-or-diameter-hunt` | g6 | G6.MEA.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `pizza-or-two` | g6 | G6.MEA.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `which-circle-bigger` | g6 | G6.MEA.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `prism-stack` | g6 | G6.MEA.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `layer-counter` | g6 | G6.MEA.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `prism-or-not-sort` | g6 | G6.MEA.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `slice-the-prism` | g6 | G6.MEA.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `tent-volume` | g6 | G6.MEA.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `can-or-box` | g6 | G6.MEA.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `stack-of-coins` | g6 | G6.MEA.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sprinter-vs-cyclist` | g6 | G6.MEA.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `dst-triangle-sort` | g6 | G6.MEA.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `speed-converter-race` | g6 | G6.MEA.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `unit-chain-puzzle` | g6 | G6.MEA.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `angle-chase` | g6 | G6.GEO.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `line-and-point-fill` | g6 | G6.GEO.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `cross-lines-explorer` | g6 | G6.GEO.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `opposite-or-not` | g6 | G6.GEO.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `parallel-lines-explorer` | g6 | G6.GEO.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `f-or-z-hunt` | g6 | G6.GEO.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `angle-chain-puzzle` | g6 | G6.GEO.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `co-interior-check` | g6 | G6.GEO.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `reason-or-wrong` | g6 | G6.GEO.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `reason-card-match` | g6 | G6.GEO.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `compass-studio` | g6 | G6.GEO.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `treasure-by-bisector` | g6 | G6.GEO.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `arc-triangle-builder` | g6 | G6.GEO.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `stick-triangle-lab` | g6 | G6.GEO.7 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `will-it-close` | g6 | G6.GEO.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `longest-side-limit` | g6 | G6.GEO.8 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `same-triangle-sorter` | g6 | G6.GEO.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `flexible-frame` | g6 | G6.GEO.9 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `height-vs-armspan` | g6 | G6.DAT.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `scatter-builder` | g6 | G6.DAT.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `correlation-sort` | g6 | G6.DAT.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `story-to-scatter` | g6 | G6.DAT.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `best-fit-slider` | g6 | G6.DAT.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `estimate-from-the-line` | g6 | G6.DAT.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `correlation-or-cause` | g6 | G6.DAT.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `hidden-third-thing` | g6 | G6.DAT.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `which-team-is-better` | g6 | G6.DAT.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `same-mean-different-spread` | g6 | G6.DAT.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `weighted-grade-lab` | g6 | G6.DAT.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fair-average-or-not` | g6 | G6.DAT.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `outcome-lister` | g6 | G6.PRB.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `missing-outcome-hunt` | g6 | G6.PRB.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `two-dice-grid` | g6 | G6.PRB.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `sum-frequency-chart` | g6 | G6.PRB.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `tree-diagram-maze` | g6 | G6.PRB.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `grow-the-tree` | g6 | G6.PRB.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `probability-card-match` | g6 | G6.PRB.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `all-outcomes-add-up` | g6 | G6.PRB.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `roll-it-many-times` | g6 | G6.PRB.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `lucky-streak-detective` | g6 | G6.PRB.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fair-game-designer` | g6 | G6.PRB.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `rigged-or-fair` | g6 | G6.PRB.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `prove-it-with-dots` | g6 | G6.PSR.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `picture-proof-match` | g6 | G6.PSR.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `letters-prove-it` | g6 | G6.PSR.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `consecutive-sum-lab` | g6 | G6.PSR.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `counterexample-court` | g6 | G6.PSR.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `true-or-find-a-counter` | g6 | G6.PSR.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `pattern-claim-lab` | g6 | G6.PSR.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `enough-evidence-sort` | g6 | G6.PSR.4 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `mistake-museum` | g6 | G6.PSR.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `error-type-sort` | g6 | G6.PSR.5 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `fix-the-student` | g6 | G6.PSR.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `teach-it-back` | g6 | G6.PSR.6 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `enlarge-from-centre` | g6 | G6.POS.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `ray-and-measure` | g6 | G6.POS.1 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `shrink-ray` | g6 | G6.POS.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `similar-or-not` | g6 | G6.POS.2 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `photocopier-puzzle` | g6 | G6.POS.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
| `square-count-grow` | g6 | G6.POS.3 | FULL | ludic (071 G6) | REDESIGN | specs/domain/mathematics | 2026-10-18 |
