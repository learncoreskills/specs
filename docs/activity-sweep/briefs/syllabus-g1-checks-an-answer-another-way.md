# syllabus-g1-checks-an-answer-another-way (G1, refs G1.PSR.4)

Decision: REDESIGN (reading-only "Sam says 9 - 4 = 5. Which addition checks it?" quiz -> check-with-objects scene)

## Current state
- `createMultipleChoicePlugin`, bank at `syllabus-content-g1/src/content.ts:5062`. 9 static items: only 4 are grade 1, 5 are
  grade 2 (inverse-op checks to 15, "Zoe is wrong" items). A 10-question G1 session repeats items.
- Pure text prompt + 3 text options, correct always index 0 in source (shuffle must be verified). No scene, no teaching feedback.
- Names and sentences are baked per-item in en/fr (not keys), so no seeding or variety.
- Coverage of G1.PSR.4 "Explains how answer was found and checks with another method": checking by inverse op (partial),
  by objects (1 item), by counting back (1 item). "Explains how found" is uncovered; siblings (related-facts, finds-missing-number)
  do not cover checking. Verdict THIN.

## Objective
Child checks a claimed answer with a second method (objects or inverse operation) and notices when the claim is wrong.

## Target experience
- Template: reuse an engine counters scene (`CountersScene`, `TenFrameScene` for totals <=10); seeded generator replaces bank.
  Sums/differences within 20; item id includes (a, b, op, claimCorrect, rung).
- Interaction: a friend bubble claims "a + b = c" (sometimes wrong by 1 or 2). Child builds/moves counters to test it, then taps
  "Right" / "Not quite" (large icon buttons), then for wrong claims taps the fixed answer.
- Ladder: (1) objects, claim shown, true/false (2) pick the check that matches (undo with the inverse: 7 - 4 = 3) with counters
  visible (3) count back/on on a number line to check (4) no scene, choose the inverse sentence (the current format, last rung);
  include ~1 in 3 wrong claims. Drop grade-2 items from the G1 bank; G2 reuses the generator to 20+.
- Distractors: same op with swapped numbers (a - b vs b - a), adds the claimed sum to a part (9 + 4), off-by-one sum.

## Misconception feedback
- Chose a check using the wrong operation: counters re-play the story; "Undo it: take away what you added."
- Accepted a wrong claim: counters re-counted with tick marks, "Count them: we get {c}, not {claim}."
- Rejected a correct claim: show both methods land on the same number, "Two ways, same answer. It is right!"
- Correct: green tick, both methods shown side by side.

## String keys (en + fr, no baked text)
activity.checkAnswer.prompt.claim ("{name} says {a} + {b} = {c}."), prompt.check, prompt.fixIt, prompt.pickCheck
activity.checkAnswer.btn.right, btn.notQuite
activity.checkAnswer.feedback.correct, feedback.sameAnswer, feedback.undoIt, feedback.countThem, feedback.fixed
activity.checkAnswer.a11y.scene ("{n} counters, {x} red, {y} blue"), a11y.rightButton, a11y.notQuiteButton
Names via name list keys. Short text (<= 8 words en); French ~30% longer must fit.

## Reduced motion / a11y
- No slide/pulse; counters jump to checked state, tick marks are static outlined rings.
- Scene aria-label announces counts; buttons >= 44px with icon + text; claim bubble read aloud via TTS key.

## Acceptance
- 10 seeded G1 items show >= 8 distinct claims, includes wrong claims; deterministic per seed; ladder + distractor tests;
  en+fr keys complete; no grade-2 items in G1 pool.
- Mastery still emits for math.problem-solving.checks-an-answer-another-way.

## Repos touched
subjects/mathematics (syllabus-content-g1 generator, tests, i18n); app only if a right/not-quite check scene prop is needed.
