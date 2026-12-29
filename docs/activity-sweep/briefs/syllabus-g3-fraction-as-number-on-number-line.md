# Brief: syllabus-g3-fraction-as-number-on-number-line

Decision: REDESIGN. Ref G3.FR.2 (frameworkSkillId mathematics.G3.24). Date 2026-10-03.

## Current state
- createMultipleChoicePlugin, content.ts:244, bank of 2 hard-coded items (only 1/2 on 0-1, 3/2 on 0-2).
- Text-only prompts describing a number line the child never sees. 3 options, correct is always index 0 (guessable).
- No seeded generation, no ladder, no visual, no teaching feedback. Denominators 3,4,6,8,10 never appear.
- Coverage: PARTIAL/THIN. G3.FR.2 only touched at 1/2 and 3/2. Siblings (equivalent, add/sub fractions) do not place fractions on a line.

## Objective
Child places a/b on a line from 0 to 1 and beyond by dragging or tapping a tick, and reads a marked point as a fraction.

## Target experience
- Scene: reuse NumberLineScene (activity-engine/scenes). It steps by scene.step with numeric labels, so extend it (or add a prop) for fraction tick labels (whole-number labels at 0,1,2; equal-part ticks drawn unlabelled; marked point shown as a/b). This is the only engine change.
- Mode A (place): prompt "Put 3/4 on the line"; child taps one of the equal-part ticks (tap once, touch-once pattern, spec 050). Ticks >=44px target.
- Mode B (read): a flag sits on the line; choose a/b from 3 fraction tiles.
- Seeded generator: denominators 2,3,4,6,8,10 by level; numerator random.
- Ladder: L1 0-1, d=2,4, unit fractions; L2 0-1, d=3,6,8,10, any a/b; L3 0-2 with improper (5/4, 3/2); L4 read the point on an unlabelled-part line; whole numbers as fractions (4/4 = 1, 2/1 = 2).
- Show >=12 distinct seeded items per level; correct tick position randomised.

## Misconception feedback (distractors / hints)
- Counting marks instead of parts (3/4 placed at 3rd mark of 5 marks): animate the line splitting into equal parts, count parts.
- Numerator/denominator swapped (4/3 vs 3/4): highlight 0-1 segment, show a/b as a hops of 1/b.
- Treating 1/3 bigger than 1/2: show both unit hops on same line.
- Placing a/b past 1 as before 1 (5/4 inside 0-1): show hop crossing the 1 mark.
Feedback: hops of 1/b animate from 0 to the answer; one short line of text.

## Strings (en + fr, keys only; fr ~30% longer)
g3.fnl.place.prompt ({a},{b}); g3.fnl.read.prompt; g3.fnl.hint.equalParts; g3.fnl.hint.hops;
g3.fnl.hint.swap; g3.fnl.hint.compareUnit; g3.fnl.hint.pastOne; g3.fnl.feedback.correct;
g3.fnl.a11y.line ({min},{max},{parts}); g3.fnl.a11y.tick ({a},{b}); g3.fnl.a11y.flag.
Remove the old baked-text bank prompts.

## Reduced-motion / a11y
- Hops animation replaced by static arcs plus text when prefers-reduced-motion.
- Ticks are buttons with aria-label "{a} over {b}"; line has role="img"-style summary label; keyboard arrows move selection.
- Fraction text rendered as stacked numerator/denominator with aria spoken form.

## Acceptance
- Child never reads a verbal description of the line; the line is always drawn.
- All six denominators and values past 1 reachable; no repeated item in a session of 10.
- en+fr keys complete, validate.ps1 passes (lint, typecheck, tests, coverage).
- Bank item count and ladder unit tests; scene snapshot/a11y test.

## Repos touched
app (NumberLineScene fraction labels, plugin wiring), subjects/mathematics (syllabus-content-g3 content.ts, i18n strings), specs (this brief).
