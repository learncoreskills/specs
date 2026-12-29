# Brief: syllabus-g2-add-subtract-two-digit-with-regrouping (G2)

Decision: REDESIGN (typed text equation -> base-ten regrouping manipulation).
NEW: g2-add-within-1000-models (G2.AS.5), g2-add-four-2digit (G2.AS.4) - see bottom.
Refs: G2.AS.3 (primary), G2.AS.2 (partial, place-value strategy). Frame skill mathematics.G2.12.

## Current state
- `createNumericAnswerPlugin` (content.ts:188), competency math.addition.add-subtract-two-digit-with-regrouping.
- Bank = 2 hard-coded items: one tagged grade 1 (37+26, which is not G1 content) and one G2 (82-47). Every G2 session repeats 82-47.
- Presentation is the bare equation, EN prompt copied to FR, child types a number. No regrouping shown, no feedback, no distractors, no ladder.
- Coverage: AS.3 partial (2 facts, written method never shown), AS.2 partial. Siblings: bonds-within-20, one-digit-to-two-digit mental; none teach regrouping.

## Objective
Child adds/subtracts 2-digit numbers and performs the regroup (10 ones <-> 1 ten) themselves, then links it to the column method.

## Target experience
- Generator replaces bank: seeded a,b in 11..99, 10 distinct items per session, result 0..100 (add) and never negative (subtract). Remove the grade-1 item.
- Scene: new "base-ten" scene config on existing CountersScene/TenFrameScene (tens rods + ones cubes, place-value columns). Add: tap/drag ones into the ones column; at 10 they snap into a tens rod (child taps "trade"). Subtract: tap a tens rod to break into 10 ones when ones are too few, then remove. Answer via big tap number pad (keys >=56px), not keyboard; written column shown beside blocks with carry/borrow digit filled by the child.
- Ladder: 1) no regroup add (34+25); 2) no regroup subtract (68-34); 3) add with carry (37+26); 4) subtract with borrow (82-47); 5) mixed, blocks hidden (written only); 6) carry that makes 100 (58+49, 100-37).
- Variants: blocks-guided, column-only, "find the mistake" (a shown worked sum with forgotten carry; child taps wrong column).

## Misconception feedback
- Forgot carry (37+26=53): replay ten ones snapping into a rod.
- Smaller-from-larger (82-47=45): show 2 ones cannot lose 7, animate the borrow.
- Borrow without reducing tens (=45/55): highlight tens column dropping 8 -> 7.
- Distractors in pick mode: no-carry sum, smaller-from-larger, off by 10, add instead of subtract.

## String keys (en + fr; keys only, no baked text; sentences <=8 words)
activity.g2Regroup.prompt.add / .subtract / .findMistake (with {a},{b})
.hint.tenOnes / .hint.breakTen / .hint.tensColumn
.feedback.correct / .feedback.forgotCarry / .feedback.smallerFromLarger / .feedback.tensNotReduced
.action.trade / .action.breakTen / .col.tens / .col.ones
.a11y.scene ("{t} tens and {o} ones") / .a11y.numpad / .a11y.column / .a11y.trade

## Reduced motion / a11y
- prefers-reduced-motion: blocks swap instantly, static highlight on affected column plus text.
- aria-label on scene, live region reads running tens/ones; every drag has tap-tap alternative; targets >=44px.
- TTS prompts en/fr; FR ~30% longer, test column labels do not wrap.

## Acceptance
- Seeded session: >=9 distinct equations, deterministic per seed, answers 0..100, no negatives, ladder rungs 1-6 reachable.
- Each misconception distractor generated from the formula for its error and never equals the answer.
- Competency id and score input unchanged. Tests: generator, ladder, distractors, en/fr key parity.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content.ts + generator, template-numeric-answer presentation mapping)
- app (activity-engine base-ten scene config, en/fr locale)
- specs (this brief, coverage doc)

## NEW: g2-add-within-1000-models (G2.AS.5)
3-digit +/- with hundreds flats, tens rods, ones cubes, then link to column. Needs a larger base-ten scene; extends this scene's component. No sibling covers it.

## NEW: g2-add-four-2digit (G2.AS.4)
Add up to four 2-digit numbers: child groups tens first then ones (drag number cards into a tens/ones tally). Different action (sequential accumulation); no sibling covers it.
