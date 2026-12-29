# syllabus-g1-related-addition-subtraction-facts (G1, refs G1.AS.3)

Decision: REDESIGN (static text "3 + 4 = 7. So 7 - 3 = ?" quiz -> fact-family manipulation on counters/ten frame)

## Current state
- `createNumericAnswerPlugin`, bank at `syllabus-content-g1/src/content.ts:1880`. Only 5 G1 items (totals 7-9..., answers 3-6) and
  5 grade-2 items; a 10-question session repeats items. Child reads a sentence and types a number.
- No scene, no distractors, no teaching feedback. Not wired to any engine scene in app.
- Covers only half of G1.AS.3: "uses addition to solve subtraction" (partial). "Writes related facts" (the 4 sentences of a
  family) is uncovered; no sibling (swap-and-group, finds-missing-number, number-bonds) writes a full family.

## Objective
Child sees that one trio (a, b, total) gives two additions and two subtractions, and uses the known sum to find a difference.

## Target experience
- Template: numeric/choice via existing `CountersScene` (or `TenFrameScene` for totals <=10). Seeded generator replaces the bank:
  total 5..10 (G1 stretch to 12), a in 1..total-1; item id includes (a, b, rung).
- Interaction: counters of total T shown in two colours (a and b). Child taps/drags counters away ("take away b") and sees
  the remaining a, linked to the known sum line "a + b = T". Then answers "T - b = ?".
- Ladder: (1) counters visible, sum shown, one subtraction asked (2) counters visible, sum hidden (3) bare equation with sum
  given (the current format, keep as last rung) (4) complete the family: fill the 4 sentences from a trio (a+b, b+a, T-a, T-b).
  Include doubles trio (a = b) once so the family has 2 sentences, not 4.
- Remove grade-2 items from the G1 bank; G2 may use totals to 20 via the same generator.
- Distractors (choice mode): a + b (adds instead of subtracts), T - a when T - b asked is fine (same answer if a = b),
  b (repeats the shown part), T +/- 1.

## Misconception feedback
- Answered the total: "Take the counters away, do not add them. Look at what is left."
- Answered b (the number taken): counters taken away pulse; "That is how many you took. Count what stays."
- Off by one: remaining counters highlight to be counted.
- Correct: show the family strip "a + b = T / b + a = T / T - a = b / T - b = a".

## String keys (en + fr, no baked text)
activity.relatedFacts.prompt.counters, prompt.known ("{a} + {b} = {t}. So {t} - {b} = ?"), prompt.family, prompt.fillSentence
activity.relatedFacts.feedback.correct, feedback.tookNotAdded, feedback.countWhatStays, feedback.offByOne, feedback.double
activity.relatedFacts.a11y.scene ("{t} counters, {a} red, {b} blue"), a11y.answerButton, a11y.removeCounter
Short text (<= 8 words en); French ~30% longer must fit.

## Reduced motion / a11y
- Without motion, counters jump to taken state, no slide or pulse; highlighted counts use an outline ring.
- Scene aria-label announces counts per colour; targets >= 44px; number buttons labelled with numerals.

## Acceptance
- 10 seeded G1 items show >= 8 distinct trios; deterministic per seed; ladder and distractor tests; en+fr keys complete.
- Mastery still emits for math.addition.related-addition-subtraction-facts.

## Repos touched
subjects/mathematics (syllabus-content-g1 generator, tests, i18n); app only if CountersScene needs a two-colour/removable
counters prop.
