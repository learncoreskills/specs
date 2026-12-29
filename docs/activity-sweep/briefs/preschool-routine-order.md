# Brief: preschool-routine-order (grade P)

Decision: REDESIGN (text MC -> picture-card sequencing). Ref: PK.TIM.1 (PK.TIM.2 not touched).

## Current state
- `createMultipleChoicePlugin`, bank `syllabus-content-p/src/banks/dataLanguage.ts` `buildRoutineOrderBank` (mathematics.P.14).
- 6 fixed routines x 3 levels = 18 items, no seeding variety; same 3 cards shuffled the same way every time.
- Prompt is one long string: emoji + words list + "What do you do FIRST?"; options are emoji+text buttons.
- L1 first, L2 last/next (alternating by routine), L3 pick the row "A -> B -> C" among 3 swapped rows (reading arrows).
- Distractors are just the other steps; no misconception logic. The child never orders 3 pictures, which is the actual PK.TIM.1 skill.
- Child reads text and picks a button; no scene, no teaching feedback; text far too long for PK.

## Objective
Child puts 3 routine pictures in order using first / next / last by placing cards, not by reading.

## Target experience
- New scene `SequenceStripScene` (reuse tray/slot pattern of CountPathScene; same scene can serve preschool-days-in-order's WeekStrip, share a generic ordered-slots core).
- Three slots labelled by icon (1 dot, 2 dots, 3 dots + first/next/last audio), 3 big picture cards in tray. Tap card then slot (or drag). Correct snaps; wrong bounces gently.
- Ladder: L1 two cards given, place the one missing (first or last) among 2 options; L2 place 3 shuffled cards where slot order is hinted by a sun-arc/arrow; L3 3 cards, no arrow, plus 4-card routines and "what comes next" after tapping a done card.
- Expand pool to >=12 routines (add dress, tidy toys, make sandwich, bus, etc.) with seeded shuffles, >=20 distinct items per level; avoid the identity order as start.
- Audio: TTS reads step name on tap and "first, next, last" on placement.

## Misconception feedback
- Eat-after-sleep type reversal (end event first): show arrow left-to-right, "Wake up comes first".
- Last/first confusion: highlight slot with icon, "Last is the end of the story".
- Cause/effect steps (plant, water, flower): replay a tiny 3-frame animation of the correct sequence.

## i18n keys (en + fr mandatory, FR ~30% longer; short sentences)
activity.routineOrder.prompt, .hint, .slot.first, .slot.next, .slot.last, .step.<routineId>.<n> (>=12 routines x 3), .feedback.correct, .feedback.startFirst, .feedback.endLast, .feedback.replay, .card.aria, .slot.aria (with ordinal).

## Reduced-motion / a11y
- prefers-reduced-motion: no bounce/slide/replay animation; snap with highlight outline, replay as static filmstrip.
- Targets >=44px (cards >=64px); keyboard: arrows move focus, Enter places; never rely on emoji alone, aria-label per card.
- Live region announces "Placed wake up in first slot".

## Acceptance
- No baked text in scene; en+fr key parity test passes.
- Seeded generation deterministic, >=20 distinct items/level, >=12 routines.
- Coverage test mapping P.14 still points to a valid bank/plugin; siblings unaffected.
- Scene tests + a11y + reduced-motion tests; validate.ps1 ALL PASS.

## Repos touched
app (scene + registry + i18n), subjects/mathematics (syllabus-content-p bank/plugin, tests), specs (this brief).
