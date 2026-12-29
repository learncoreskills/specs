# Brief: preschool-what-day-was-it (grade p)

**Decision:** REDESIGN (typed fill-in-blank sentence -> week-strip scene, shared with preschool-day-after). Refs: K.TIM.1 (yesterday/tomorrow vocab), K.TIM.2 (day order).

## Current state
- `createFillInBlankPlugin`, bank `buildWhatDayWasItBank()` in `syllabus-content-p/src/banks/yesterdayTodayTomorrow.ts`; competency `math.time.preschool-yesterday-today-tomorrow` (mathematics.P.55 = K.TIM.1), shared with `preschool-yesterday-today-tomorrow` (MC, 3-day strip labels).
- 21 items only: 7 days x 3 levels, one sentence each: "Today is Monday. Yesterday was ___." L1 yesterday, L2 tomorrow, L3 alternating. L3 is the same sentence as L1/L2, so there is no real ladder and no wrap-only level.
- Child must read a sentence and type a weekday word: a pre-reader cannot do either. Flat: no scene, no feedback, no audio-friendly text.
- Row K.TIM.1 is partial overall (3 days only, no 4-5 event sequencing, no before/after/then). This activity adds the yesterday/tomorrow-on-a-week skill but no new row.

## Objective
Child finds yesterday or tomorrow of a given day on a 7-day strip by tapping or dragging, not typing.

## Target experience
- Reuse the week-strip scene (NumberLineScene variant) planned in the preschool-day-after brief; do not build a second one.
- Today card marked with a sun; one short line + audio: "Today is Wednesday. What was yesterday?" Child taps/drags a token to the right card; answer card flips to show the name.
- L1: Mon-Fri, yesterday only, neighbours obvious. L2: Mon-Fri, tomorrow only. L3: whole week, both directions mixed, no wrap. L4 (optional): Sun/Mon wrap, looping arrow. Today is also sometimes unmarked ("Yesterday was Tuesday. What is today?") for variety.
- Seeded variants: day x direction x wording; target >=40 distinct items.

## Misconception feedback
- Swapped direction (picked tomorrow for yesterday): arrow slides back along the strip, "Yesterday is the day before".
- Two steps away: show counting one step from today.
- Wrap error: loop arrow from Sunday to Monday with "a new week" cue.

## Strings (en + fr, keys only; French ~30% longer)
`wdwi.promptYesterday`, `wdwi.promptTomorrow`, `wdwi.promptToday`, `wdwi.hintBefore`, `wdwi.hintAfter`, `wdwi.hintWrap`, `wdwi.correct`, `wdwi.tryAgain`, `days.dayName.mon` ... `days.dayName.sun` (shared), `wdwi.aria.strip`, `wdwi.aria.today`, `wdwi.aria.card`, `wdwi.aria.token`.
Bank holds ids/params only; no baked sentences (fr uses "hier"/"demain" with elision handled in keys).

## Reduced motion / a11y
- Reduced motion: no slide/loop/flip; instant highlight plus static arrow.
- Cards and token >=48px; strip wraps to two rows on narrow screens; keyboard Enter/Space picks a card.
- aria-labels "Wednesday, today"; audio reads prompt and day names; no colour-only cue; no typing required.

## Acceptance
- No typed input at P; en/fr keys resolve; no baked text in bank.
- >=40 distinct seeded items; ladder levels differ in structure, not just text.
- Wrong-answer feedback differs per misconception.
- Axe/keyboard pass; day order identical to days-in-order / day-after banks.
- Update `what-day-was-it.test.ts` (it asserts the FIB sentence format).

## Repos touched
- mathematics (bank + plugin type + tests in syllabus-content-p), app (scene variant, i18n), specs (this brief).
