# Brief: preschool-bigger-number (grade P) - REDESIGN

Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:165 (A07, E14 A). Bank: src/banks/compareNumerals.ts `buildBiggerNumberBank`.
Competency: math.comparing-ordering.preschool-compare-numerals -> mathematics.P.35 = K.NUM.11 (compare numerals 1-10).

## Current state
- Plain multiple-choice text quiz: prompt "Which number is BIGGER/SMALLER?", two numeral buttons. No scene, no engine mapping
  (only PracticeSession test references a sibling). Child reads a sentence, taps a digit; no quantity is ever shown.
- Range: L1 numerals 1-5 (all pairs, bigger+smaller), L2 0-10 (alternating), L3 close pairs (diff 1-2) to 10. About 80 seeded items, 2 options, 50% guess rate, no misconception distractors.
- Coverage: K.NUM.11 covered 1-10 (FULL). K.NUM.10 (sets) is sibling `preschool-which-has-more`; K.NUM.13 zero is `preschool-zero`. No NEW rows.
- UX: flat. Long English/French sentence for a pre-reader, targets unverified, no teaching feedback, no reduced-motion need.

## Objective
Child connects numeral to quantity when comparing: tap the bigger/smaller numeral, then SEE why (dots/ten-frame, number-line position).

## Target experience
- Reuse existing scenes (CountersScene / TenFrameScene / NumberLineScene / PickGroupScene); no new scene type unless PickGroupScene cannot show numerals.
- Two big numeral cards (>=64px, >=44px targets), spoken prompt via audio plus a 2-3 word on-screen cue and an icon (up/down arrow) for BIGGER/SMALLER; no long sentence.
- Interaction: tap one card (touch-once). On answer, reveal ten-frame/dot sets under each card (matched pairs) or both positions on a number line; the larger one visibly extends further.
- Ladder: L1 1-5, far apart; L2 0-10 including 0, mixed bigger/smaller; L3 neighbours (diff 1-2) up to 10, reveal required before next item.
- Variants: shuffle left/right, vary BIGGER/SMALLER, optional "drag to put in order" for L3 only if scene supports it.
- Keep numerals in one plain font, no size cues (spec E14 section 5).

## Misconception feedback
- Picks by digit shape/first seen/left side: reveal dots, say "7 has more dots".
- 0 vs 1: show empty frame vs one dot.
- Close pairs 8 vs 9: number-line step highlight "one more".
- Smaller-question inversion: highlight word SMALLER with arrow before the reveal.

## i18n string keys (en + fr, French ~30% longer, no baked text)
activity.preschool-bigger-number.prompt.bigger / .prompt.smaller / .cue.bigger / .cue.smaller / .feedback.correct /
.feedback.reveal.moreDots / .feedback.reveal.fewerDots / .feedback.zeroVsOne / .feedback.oneMore / .aria.card ("number {n}") / .aria.reveal

## Reduced motion / a11y
- Reveal as static fade/instant swap under prefers-reduced-motion; no required animation.
- Each card has aria-label with number and quantity; audio prompt repeatable; colour never the only correct/incorrect cue; contrast AA.

## Acceptance
- Item generator keeps current ranges/levels and >=20 distinct seeded items per level; en+fr complete; lint/typecheck/test/coverage via scripts/validate.ps1 pass; existing banks.test.ts A07 expectations updated.
- Reference visual: specs/049-activity-engine, specs/domain/preschool/spec.md (section 5.12, Touch Once).

## Repos touched
subjects/mathematics (bank + plugin mapping + strings), app (engine scene mapping/props if needed), specs (spec/tasks), blog (write-up).
