# Brief: syllabus-g2-solves-two-step-addition-subtraction-problems

Decision: REDESIGN. Refs: G2.PSR.2 (partial). Coverage THIN. UX: flat.

## Current state
- createNumericAnswerPlugin, fixed bank of 6 text word problems (3 tagged grade 1 within ~50, 3 grade 2 within 100), typed numeric answer.
- Child reads a long sentence and types a number. No scene, no manipulation, no teaching feedback. Only 6 items, so repeats quickly.
- Sequences are narrow: +,- or -,+ (G1) and two subtractions (G2). Never two additions, never "a - b + c" with regrouping, never a mid-step result shown.
- Siblings (one-step word problem, finds-totals-and-change) do not cover two-step. No other activity covers G2.PSR.2.

## Objective
Child solves two-step add/subtract stories within 100 by acting out step 1, seeing the intermediate number, then step 2, and giving the final answer.

## Target experience
- Reuse CountersScene (tens and ones groups) with a NumberLineScene strip for the result of each step. Story in <=12 words per step with picture and read-aloud.
- Step 1: child adds or removes counters per the first sentence; a "mid" bubble shows the running total. Step 2: same for the second sentence. Then numeric pad for final answer. Number sentences assemble visibly (e.g. 45 - 18 = 27, 27 + 9 = 36).
- Ladder: L1 within 50, no regrouping; L2 within 100, one regrouping; L3 all four orders (+ +, + -, - +, - -), regrouping; L4 hidden-step: first step given as total, child supplies missing intermediate.
- Seeded generator (names, objects, numbers, order) giving 40+ distinct items; remove grade-1 items from the G2 plugin or move them to L1; final answer never negative, intermediate never negative.

## Misconception feedback
- Answers with only step 1 (e.g. 27): show the mid bubble and "one more step".
- Adds both numbers when story removes (45+18+9): replay counters leaving.
- Uses the wrong order/ignores "then": highlight the sentence order, replay both steps.
- Regrouping slip (off by 10): tens rods re-bundle animation, count by tens aloud.
- Distractors/hints derived from these slips, not random.

## Strings (en + fr, keys only; fr ~30% longer)
twostep.story.{add,take,arrive,leave,find,lose,spend}.template, twostep.object.{sticker,marble,apple,page,coin,child}, twostep.prompt.step1, twostep.prompt.step2, twostep.prompt.answer, twostep.mid.label, twostep.feedback.onlyOneStep, twostep.feedback.wrongDirection, twostep.feedback.regroup, twostep.feedback.retry, twostep.feedback.correct, twostep.a11y.scene, twostep.a11y.pad.

## Reduced-motion / a11y
- Counter moves are instant snaps; running total highlight uses outline not animation.
- Targets and pad keys >=44px; scene aria-label carries story and running total; story read aloud via TTS; each sentence announced as it builds.

## Acceptance
- Generator covers all four step orders and L1-L4 ranges; no negative intermediates; unit tests for ranges and slip-based hints.
- Child acts both steps before answering; en/fr parity test passes; validate.ps1 ALL PASS.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content.ts, new generator/bank, i18n en/fr), app (activity-engine: story mode with running-total bubble in CountersScene), specs (this brief).
