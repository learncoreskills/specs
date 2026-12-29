# syllabus-g3-bridges-through-10-and-100 (G3, refs G3.MM.2; G2.MM.1 prerequisite)

Decision: REDESIGN (text numeric quiz -> number-line "hop to the ten/hundred, then the rest" scene)

## Current state
- `createNumericAnswerPlugin`, bank in `syllabus-content-g3/src/content.ts:225`. Bank has only TWO
  items: grade 1 ("8 + 5") and grade 2 ("96 + 7"). NO grade-3 entry, and the factory throws
  `no content bank entries for grade: 3` for grade 3 sessions (bankEntriesForGrade). Grade 1/2 sessions
  repeat the same item 10 times: no variety, no ladder, no distractors.
- toPresentation is `{kind:"equation"}` with the strategy baked in the prompt ("8 + 2 + 3"), so the
  answer to the bridge is given away; child types a number. No scene, no teaching feedback.
- Siblings: G3 "add-subtract-two-two-digit-mentally" (G3.MM.1) is a different strategy; G2 bridging
  covers 2-digit + 1-digit only. G3.MM.2 (deliberate bridge, to 10 and 100, add and subtract) is uncovered.

## Objective
Child deliberately splits an addend to land on the next 10 or 100, then adds the rest.

## Target experience
- Scene: existing `NumberLineScene` (empty-number-line with hops). Seeded generator replaces the bank.
- Interaction (two steps, touch once each): (1) tap how far to hop to the landing ten/hundred (button row
  of gap choices, big hop arc drawn); (2) tap/enter the remaining hop, then the final total.
- Ladder: (1) a in 6..9, b in 3..9, a+b crosses 10 (2) 2-digit + 1-digit crossing a ten (68+7)
  (3) 2-digit + 2-digit crossing a ten (68+15, hop 2 then 13) (4) crossing 100 (96+7, 88+15)
  (5) subtraction back through a ten/hundred (63-7, 102-5). Item id includes (a, b, rung); 10 seeded items
  give >=8 distinct sums; every item must actually cross the boundary.
- Grade handling: map G3 to rungs 2-5 (G3 is the target); G2 to rungs 1-2; drop the G1 entry.
- Distractors: wrong gap (to the next ten off by one, e.g. 68 -> 3), total off by 10 (carry forgotten:
  68+7=65), gap added to wrong place (a - gap), b itself.

## Misconception feedback
- Gap wrong: "How far from 68 to the next ten?" the ten tick pulses, gap counted in steps.
- Forgot carry (e.g. 65): the line shows landing at 70 first, then "70 + 5".
- Correct: two hops shown with `68 + 2 = 70`, `70 + 5 = 75`.

## String keys (en + fr, no baked text)
activity.bridge.prompt.add ("{a} + {b}"), prompt.sub, prompt.gap ("Hop to the next ten" / "Saute jusqu'à la prochaine dizaine"),
prompt.gapHundred, prompt.rest, prompt.total, feedback.correct ("{a} + {g} = {t}, then + {r}"),
feedback.gapWrong, feedback.forgotCarry, feedback.landing, feedback.subBack, a11y.numberLine
("Number line from {a}, hop {g} to {t}" / fr), a11y.gapButton

## Reduced motion / a11y
- Hops appear as static arcs with no animation; pulse replaced by a bold outline.
- Scene aria-label narrates start, landing point and remaining hop; buttons >=48px, labelled by numeral.
- Prompts <=8 words en; fr ~30% longer must fit the buttons.

## Acceptance
- Grade 3 sessions work (no throw); 10 seeded items >=8 distinct, deterministic per seed, all cross a 10 or 100.
- Uses NumberLineScene; en+fr keys complete; tests for ladder, boundary crossing, distractors, determinism.
- Mastery signals still emit for competency math.mental-mathematics.bridges-through-10-and-100.

## Repos touched
subjects/mathematics (syllabus-content-g3 generator + tests + i18n keys); app only if NumberLineScene needs
a hop-arc/landing-tick prop (plugin-engine scene type + renderer).
