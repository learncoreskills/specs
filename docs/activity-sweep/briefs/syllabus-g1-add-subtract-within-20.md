# Brief: syllabus-g1-add-subtract-within-20 (G1)

Decision: REDESIGN (reading-and-typing text quiz -> strategy scene with manipulation). No NEW rows.
Refs: G1.MM.1 (primary), G1.AS.2 (strategies). G1.AS.1 bonds, G1.ALG.2 missing number, G1.MM.2 doubles are siblings/other.

## Current state
- Plugin built with `createNumericAnswerPlugin` (content.ts:107), competency `math.mental-mathematics.add-subtract-within-20` (frameworkSkillId mathematics.G1.21).
- Bank is 2 hard-coded items total: ONE G1 item ("12 + 5 = ?" -> 17) and one G2 item. Every G1 session of 10 questions is the same question. No generation, no ladder, no distractors.
- Presentation is `{kind:"equation"}` with the English prompt only; the child types a number. No scene, no teaching feedback, no strategy (make ten, count on, doubles). French is a copy of the equation.
- Coverage: MM.1 partial (one fact, no subtraction at G1, no crossing ten), AS.2 uncovered (no strategies).

## Objective
Child adds/subtracts within 20 and sees WHY via make-ten / count-on / take-away, then moves to mental (no objects) rounds.

## Target experience
- Generator replaces bank: seeded (a,b) pairs, 10 distinct items per session, G1 range 0..20 (G2 keeps its own wider facts through 20 from memory, different file bank).
- Ladder (by seed-stage in session): 1) no-bridge sums to 10-ish + 1-digit onto teen (12+5); 2) subtract within 10-20 without crossing (17-4); 3) bridge through 10 (8+5, 15-7); 4) near doubles (6+7); 5) mental-only: objects hidden after 2s (MM.1 "without fingers").
- Scene: reuse existing engine scenes (ten-frame / counters scene in app/apps/web/src/activity-engine/scenes/; check for a ten-frame or number-line type first). Two ten-frames: child drags counters to fill the first frame to 10 (make ten), remainder lands in second; subtraction = tap counters to remove. Answer entered via large number pad or tap-to-pick, not keyboard.
- Variants: ten-frame (add), number-line hop (count on), take-away counters (subtract), hidden-objects mental mode.
- Target >=44px, number pad keys >=56px.

## Misconception feedback
- Off by one (count on including start): show the hop count on the line.
- Operation swap (17 for 15-3... adds instead of subtract): highlight the sign and replay the take-away.
- Bridge error (8+5=12 or 14): animate the ten frame filling to 10 then +3.
- Distractors for pick mode: a+b+-1, a-b when adding, tens-digit slip.

## String keys (en + fr, keys only, no baked text)
activity.g1Within20.prompt.add / .subtract / .missing (with {a},{b})
.hint.makeTen / .hint.countOn / .hint.takeAway / .hint.double
.feedback.correct / .feedback.offByOne / .feedback.wrongOp / .feedback.bridge
.mental.hidden (cover/remember) / .a11y.scene (aria-label, e.g. "{a} counters and {b} counters")
.a11y.numpad / .a11y.frame. FR ~30% longer; keep sentences <=8 words.

## Reduced motion / a11y
- prefers-reduced-motion: counters snap into place, no animation; feedback via static highlight + text.
- Scene has aria-label and live-region reading of the equation; drag has tap-tap alternative.
- Spoken prompt (TTS) in en/fr.

## Acceptance
- Seeded session of 10 yields >=8 distinct equations at G1; deterministic per seed.
- Every G1 answer in 0..20, subtraction never negative; ladder rungs 1-5 all reachable.
- Mastery signal unchanged (competency id stable). Tests for generator, ladder, distractors; en/fr key parity check passes.
- Existing G2 behaviour not regressed.

## Repos touched
- subjects/mathematics (syllabus-content-g1 content.ts, possibly template-numeric-answer or a new generator + presentation mapping, i18n keys)
- app (activity-engine scene reuse/config; en/fr locale files)
- specs (this brief; update coverage doc)
