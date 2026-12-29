# Brief: preschool-days-in-order (grade P)

Decision: REDESIGN (text MC -> week-strip manipulation). Ref: K.TIM.2 (PK.TIM.1/K.TIM.1 only via siblings).

## Current state
- `createMultipleChoicePlugin`, bank `syllabus-content-p/src/banks/days.ts` `buildDaysInOrderBank`.
- Prompt is emoji/text string "Mon - Tue - ? " + "Which day is missing?" + legend; 4 text options.
- Levels: L1 Mon-Fri runs, L2 whole week no wrap, L3 weekend-wrapping runs (Sat-Sun-Mon, Sun-Mon-Tue).
- Distractors = random unshown days (no misconception logic). No ordering action despite "in order" title.
- Child reads text and picks a button; no scene, no teaching feedback; legend text too long for PK.

## Objective
Child says/builds the week in order (K.TIM.2) by placing day cards, not by reading a question.

## Target experience
- New scene `WeekStripScene` (reuse tray/slot pattern of CountPathScene; check for drag/tap-to-place reuse first).
- Seven slots Mon..Sun (school = house/school icon shape + colour, never colour alone). Day cards in tray.
- Tap card then tap slot (or drag); one touch-once placement; auto-snap on correct, gentle bounce back on wrong.
- Ladder: L1 fill 1 gap in Mon-Fri strip with 2 cards; L2 fill 2-3 gaps, full week, 4 cards; L3 whole shuffled week in order, plus
  wrap item (Sun then Mon, new week arrow). Seeded gap positions: >=20 distinct items per level.
- Keep missing-day MC as L1 fallback only if scene reuse is blocked.
- Audio: read day name on tap (TTS, locale-aware).

## Misconception feedback
- Sat/Sun swapped with weekdays: highlight house icon, "Weekend days come together".
- Reversed order (Wed before Tue): show arrow left-to-right, "Tuesday comes first".
- Sunday->Monday wrap: show loop arrow, "After Sunday, a new week starts with Monday".

## i18n keys (en + fr mandatory, FR ~30% longer; short sentences)
activity.daysInOrder.prompt, .hint, .day.mon..sun (7), .schoolLabel, .weekendLabel,
.feedback.correct, .feedback.weekendTogether, .feedback.order, .feedback.wrap, .slot.aria (with day), .card.aria.

## Reduced-motion / a11y
- prefers-reduced-motion: no bounce/slide, snap with highlight outline only.
- Targets >=44px (cards >=56px); keyboard: arrows move focus, Enter places.
- Slot/card aria-labels via keys; live region announces "Placed Tuesday in slot 2".

## Acceptance
- No visible baked text in scene; en+fr key parity test passes.
- Seeded generation deterministic, >=20 distinct items/level, wrap item in L3.
- Existing sibling plugins (day-after, what-day-was-it) unaffected.
- Scene tests + a11y + reduced-motion tests; validate.ps1 ALL PASS.

## Repos touched
app (scene + registry + i18n), subjects/mathematics (syllabus-content-p bank/plugin), specs (this brief).
