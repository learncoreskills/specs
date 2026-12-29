# preschool-one-more-less (grade P, K.NUM.9)

Decision: REDESIGN (scene/manipulation). No NEW rows.

## Current state
- Plugin: createMultipleChoicePlugin, bank buildOneMoreLessBank in syllabus-content-p/src/banks/countingSkills.ts:216.
- 32 items: L1 8 emoji-row word problems (totals 1-6), L2 12 numeral items (4-10), L3 12 numeral items (10-20).
- Item text is "One more X comes. How many now?" / "What number is one more than 12?" then 3 number buttons. No scene field.
- Distractors: n (no change) and n+2 / n-2 (overshoot). Fine, but only these.
- Coverage of K.NUM.9 (one more AND one less to 20, without counting from 1): covered in range, but via reading + pick.
  Children never add or remove an object; L2/L3 are pure text.
- Siblings (before-after, number-track, take-n) do not cover this row.

## Objective
Child adds or removes exactly one object and sees the number change, then answers the numeral without recounting.

## Target experience
- Reuse existing scenes: CountersScene (L1-L2) and NumberLineScene (L3), already in activity-engine/scenes. No new scene type.
- L1 (to 5): a tray shows n counters; prompt shows a +1 or -1 chip; child taps the "add one" / "take one" target (>=44px, ideally 64px) and the counter pops in or out, then picks the numeral.
- L2 (to 10): same on a ten-frame style tray; the numeral is hidden until child commits; answer by tapping a numeral.
- L3 (11-20): number line with a hopper on n; child taps the hop-right (+1) or hop-left (-1) arrow, then picks the landing numeral. Mix "one more" and "one less" 50/50.
- Ladder: L1 pictures to 5, L2 to 10 numerals only on the frame, L3 to 20 on the line; keep >=24 distinct seeded items (bank already 32; keep, add 'before 10' crossing items like 9->10, 10->11, 19->20).
- Variants: rotate OBJECTS per seed; alternate more/less.

## Misconception feedback
- Picked n (no change): "Count again. Did one get added?" and highlight the changed counter.
- Picked n+2 / n-2 (went two): replay the single hop and show only one step.
- More vs less reversed (picked n-1 for more): short "more means bigger" cue with arrow direction.

## Strings (en + fr, keys, no baked text; FR ~30% longer)
oneMoreLess.prompt.more, oneMoreLess.prompt.less, oneMoreLess.add, oneMoreLess.take, oneMoreLess.hopRight, oneMoreLess.hopLeft,
oneMoreLess.fb.noChange, oneMoreLess.fb.twoSteps, oneMoreLess.fb.wrongWay, oneMoreLess.fb.correct, oneMoreLess.aria.tray, oneMoreLess.aria.line.
Keep prompts <= 6 words (e.g. "One more?" / "Un de plus ?").

## Reduced-motion / a11y
- prefers-reduced-motion: counters appear/disappear instantly with a colour flash, hopper jumps without arc.
- Screen-reader labels: tray ("n counters"), hop buttons, result live-region announces the new count.
- Targets >=44px; text not the only cue (arrow icons + color).

## Acceptance
- Every item shows a scene; child performs the +1/-1 action before answering.
- Range to 20 preserved, 32+ distinct items, 3 levels, both en and fr present.
- Existing bank/plugin tests updated; app coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-p bank + scene payloads, i18n keys)
- app (CountersScene / NumberLineScene add +1/-1 step mode if missing)
