# Brief: preschool-yesterday-today-tomorrow (grade p)

**Decision:** REDESIGN (text MC -> 3-card day strip, tap/drag the marker). Refs: K.TIM.1 (math.time.preschool-yesterday-today-tomorrow; mathematics.P.55). Sibling `preschool-what-day-was-it` (FIB) covers weekday naming; `preschool-routine-order` covers PK.TIM.1.

## Current state
- `createMultipleChoicePlugin`, bank `buildYtTBank()` in `syllabus-content-p/src/banks/yesterdayTodayTomorrow.ts`.
- Prompt is a text strip "[Monday] -> Tuesday -> Wednesday" plus "What do we call the highlighted day?"; options are the 3 words Yesterday/Today/Tomorrow. Brackets mark the highlight (text-only cue).
- L1 simple strip (3 per weekday), L2 event on one day (1 per weekday, "event is on Tuesday"), L3 reversed strip. About 49 items before dedupe; only 3 answer words, so chance is 33%.
- Child reads weekday names (pre-readers cannot) and picks a word. Coverage: before/after/yesterday/today/tomorrow vocabulary covered; "sequence 4-5 events of a story or day" is covered only by routine-order siblings. Row PARTIAL.
- L3 reverses the strip, which contradicts left-to-right time and teaches the wrong mental model. L2 bank text "is on" is wrong in French ("est mardi").

## Objective
Child places yesterday/today/tomorrow on a timeline of real-life pictures and feels the order of time.

## Target experience
- Reuse NumberLineScene (3-slot variant). Scene: left card = moon/bed (night passed), middle = sun (now, highlighted), right = new sunrise. Weekday names are small, optional, with audio on tap; picture and arrow carry the meaning.
- Prompt is one short line plus audio: "Tap TOMORROW." / "Where is the birthday? Yesterday, today or tomorrow?". Child taps or drags a marker token onto the card.
- L1: three cards, no names, tap the word-token called out (yesterday/today/tomorrow). L2: event picture (cake, ball, pool) sits on one card; child answers "when" by dragging the matching label. L3: today named, child chooses card for "yesterday" or "tomorrow" with weekday names shown; later items add a "was / will be" tense cue. Never reverse the strip; keep time left to right with an arrow.
- Variants: today (7) x event (6) x asked label (3) x level; keep >=40 distinct seeded items.

## Misconception feedback
- Swaps yesterday/tomorrow: arrow animates along the timeline ("Yesterday is before today").
- Picks today for an event on another day: sun marker pulses on the middle card ("Today is now").
- Event past vs future: past card dimmed with a check mark, future card with a sparkle.

## Strings (en + fr, keys only; French ~30% longer)
`ytt.promptTap.yesterday`, `ytt.promptTap.today`, `ytt.promptTap.tomorrow`, `ytt.promptEvent`, `ytt.label.yesterday`, `ytt.label.today`, `ytt.label.tomorrow`, `ytt.event.birthday`, `ytt.event.football`, `ytt.event.swimming`, `ytt.event.art`, `ytt.event.music`, `ytt.event.beach`, `ytt.hintBefore`, `ytt.hintNow`, `ytt.hintAfter`, `ytt.correct`, `ytt.tryAgain`, `ytt.aria.strip`, `ytt.aria.card`, `ytt.aria.marker`, plus the existing `days.dayName.mon`..`sun` (7).

## Reduced motion / a11y
- Reduced motion: instant highlight and static arrow instead of slide and pulse.
- Targets >=48px, cards and tokens focusable; Enter/Space selects; keyboard alternative to drag.
- Labels read by screen reader ("Yesterday, Monday"); no colour-only cue (icon plus shape).
- Text kept to <=6 words; audio reads prompt.

## Acceptance
- No baked English/emoji text in bank; en/fr keys resolve.
- Levels 1-3 generated; no reversed strip; distinct seeded items >=40; distractor order randomised.
- Feedback differs per misconception above.
- Existing tests in `syllabus-content-p/tests/yesterday-today-tomorrow.test.ts` updated; sibling what-day-was-it unchanged.

## Repos touched
- mathematics (bank, plugin, tests), app (scene variant, i18n), specs (this brief).
