# Brief: syllabus-g2-number-bonds-within-20

Decision: REDESIGN (text quiz, 2-item bank -> generated scene with manipulation). No NEW rows.

## Current state
- Plugin built by `createNumericAnswerPlugin` (template-numeric-answer), `syllabus-content-g2/src/content.ts:169`.
- Bank has exactly ONE G2 item ("17 = 9 + ?") and one G1 item ("14 + ? = 20"). Every G2 session = 10 copies of the same question.
- Fixed bank, no generator, no levels, no distractors; presentation is `kind: "equation"` with the EN prompt only (FR not used by toPresentation).
- Prompt text "What two numbers make 17?" is wordy for G2 and is typed numeric entry.
- Competency `math.addition.number-bonds-within-20` -> G2.AS.1 (all add/subtract facts within 20 from memory). Sibling G1 plugin covers G1.AS.1/AS.2 only to 10/20 lightly; no other G2 activity covers facts within 20. G2.AS.1 is THIN: missing subtraction facts, missing totals 11-20, missing missing-addend variety.

## Objective
Child fluently recalls and builds all addition/subtraction facts within 20 (missing addend, missing total, subtraction as missing part), using make-ten and doubles strategies.

## Target experience
- Reuse `TenFrameScene` (two frames for 11-20) and `CountersScene`; `NumberLineScene` for subtraction jumps.
- Interaction: scene shows total T and one part; child taps/drags counters to fill the other part (touch once), frame colours the two parts; equation `9 + ? = 17` updates live; confirm by filling.
- Generator (seeded, replaces bank): total 11-20 from seed; part a 1..T-1; forms: a + ? = T, ? + b = T, T - ? = a, T - a = ?.
- Ladder: L1 totals to 10 (G1 carry-over); L2 totals 11-14 with make-ten frame; L3 totals 15-20 any form; L4 subtraction missing part, no frame hint (counters hidden until tapped).
- Variants: >= 60 distinct (total, part, form) items; no repeat within a 10-item session.

## Misconception feedback
- Answer = total or = a (copied number): show frame, highlight "the whole is 17, the part you know is 9".
- Off-by-one (counting on including start): animate counting the empty cells one by one.
- Subtraction answered as sum (17 - 9 = 26): show counters removed from the full frame.
- Crossing ten errors: show fill-to-ten then the remainder (9 + 1 + 7).

## Strings (en + fr, keys only, no baked text)
- activity.numberBonds20.title / .instruction.missingPart / .instruction.missingTotal / .instruction.takeAway
- activity.numberBonds20.hint.makeTen / .hint.countEmpty / .hint.wholeVsPart / .hint.takeAwayShown
- activity.numberBonds20.feedback.correct / .feedback.tryAgain
- activity.numberBonds20.a11y.frame (e.g. "{filled} of {total} counters") / .a11y.counter
- French ~30% longer; instruction <= 6 words EN.

## Reduced motion / a11y
- Counter fly/animation replaced by instant state change under `prefers-reduced-motion`; hints shown as static highlights.
- Targets >= 44px; counters are buttons with aria-labels; live region announces the equation after each tap; keyboard: arrows+Enter to add/remove counters.

## Acceptance
- Seeded generator deterministic; >= 4 levels; every item verified (a+b=T, T<=20); presentation uses scene kind, not equation text.
- en+fr keys present, tests for distinct-item count per level and distractor/misconception mapping.
- Mastery signal keeps competency id and grade; existing numeric validateAnswer semantics preserved.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content/index, possibly a bonds generator in template-numeric-answer or new bank), app (scene wiring in activity-engine, i18n en/fr), specs (spec note).
