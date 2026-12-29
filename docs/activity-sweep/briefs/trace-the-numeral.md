# trace-the-numeral (grade p)
Refs: K.NUM.8 (0-9). Coverage: PARTIAL (recognition only; the "write" verb is not exercised). Second plugin with this competency: preschool-trace-the-numeral (separate stroke bank, banks/traceNumeral.ts).
Decision: REDESIGN (auto, 2026-10-11; designer MERGE, UX REDESIGN, QA REBUILD). OWNER DECISION: designer proposes merging both plugins into one trace scene (recognise rung, then trace rung, then free write), retiring this one once the 0-9 stroke-path art ships.
Problems: text-only stroke sentences a pre-reader cannot read; no scene; generic wrong-answer path; long inline en/fr strings.
Target: stroke-path art for 0-9 as shared data (polyline paths plus start points) used by the trace scene; animated pencil with numbered start dots (static arrows under reduced motion); ghost-pencil replay on a wrong trace; confusion-named hints (6 vs 9, 2 vs 5, 3 vs 8); seeded variants >=4 per level; en+fr keys.
