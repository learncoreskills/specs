# Brief: syllabus-g2-measures-lengths-chooses-tool-and-unit (G2)

Decision: REDESIGN. Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:1911. Ref: G2.MEA.1 (frameworkSkillId mathematics.G2.34).

## Current state
- createMultipleChoicePlugin, fixed bank of 6 text items, 3 options each, no picture, no seeding. Half the items are grade 1 (cm for pencil, read 0-start ruler, ruler for book).
- Only one real ruler-reading item with an offset start (5 to 12). No tape, no metre stick measuring, no mm distractor beyond one item.
- Siblings cover estimating (MEA.2), how much longer (MEA.3), number-line model (MEA.6). They do not cover actually measuring.

## Objective
Child measures a pictured object with a ruler / metre stick / tape, including an offset start, and picks the right tool and unit (cm, m).

## Target experience
- Scene: new small RulerScene (the NumberLineScene already renders ticks, so extend it as a ruler skin first; add RulerScene only if drag handles do not fit).
- Interaction A (measure): object drawn above a ruler; child drags the end handle (or taps the tick) where the object ends, then reads the length. Ladder: 1) starts at 0, whole cm to 10; 2) starts at 0, to 30 cm; 3) offset start (end minus start); 4) metre-stick object, answer in m or cm.
- Interaction B (tool and unit): object picture plus three tool pictures (15 cm ruler, metre stick, tape); child taps the tool, then the unit chip (cm / m). Pool of >=10 objects per size band (eraser, desk, door, hallway, playground).
- Seeded generation, >=20 distinct items per seed; remove grade 1 items and the single fixed text prompts.

## Misconception feedback
- Reads the end mark when the start is not 0: slide object to 0 with a ghost copy and count the cm gaps; "Count the gaps, not the marks."
- Counts tick marks instead of gaps: highlight the gaps.
- Unit mismatch (m for pencil, cm for corridor): show a pencil laid along a metre stick (tiny) or 100 pencils-of-1cm bar; "100 cm make 1 m."
- Wrong tool (scale or jug): grey out with the picture of what it measures.

## String keys (en + fr required, short, read-aloud)
activity.measTool.prompt.measure, .pickTool, .pickUnit, .readLength
tool.ruler, tool.metreStick, tool.tape, tool.scale, tool.jug
unit.cm, unit.m
feedback.correct, feedback.countGaps, feedback.startAtZero, feedback.hundredCm, feedback.wrongTool
aria.object.<id>, aria.tool.<id>, aria.handle, aria.tick (with value)
FR about 30% longer ("règle de 15 cm", "mètre ruban"); no text baked into images.

## Reduced motion and a11y
- Slide-to-zero and ghost animations become a static before/after picture under prefers-reduced-motion.
- Targets >=44px, handle also movable by arrow keys and +/- buttons; prompt spoken (TTS); every object and tool has aria-label; do not rely on colour alone.

## Acceptance
- Every item has a picture; no text-only choice.
- Range: 0-30 cm rulers, offset starts, metre stick in m and cm, tool + unit picks.
- Seeded variety, en/fr parity test, no hard-coded strings, reduced-motion and aria tests, coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-g2 plugin and bank/generator).
- app (RulerScene or NumberLineScene skin, i18n en/fr, tests).
- specs (this brief, sweep table).
