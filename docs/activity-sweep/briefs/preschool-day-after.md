# Brief: preschool-day-after (grade p)

**Decision:** REDESIGN (text MC -> week-strip scene). Refs: K.TIM.2 (via math.time.preschool-days-of-week); touches K.TIM.1 vocab (yesterday/tomorrow).

## Current state
- `createMultipleChoicePlugin`, bank `buildDayAfterBank()` in `syllabus-content-p/src/banks/days.ts`.
- Prompt is multi-line text: emoji+day name, "Which day comes AFTER Monday?" / "Today is Monday. Tomorrow is...?", legend line, 4 text options with school/house emoji.
- Levels: L1 Mon-Fri (after Mon-Thu, before Tue-Fri), L2 whole week no wrap (reverse day always a distractor), L3 all incl. Sun<->Mon wrap. 3 variants per day/direction; deduped.
- Child reads (pre-readers cannot) and taps a word. Sibling days-in-order is the same MC format, so the row is only partial (said in order, but no sequencing action).
- Range/ladder is good; format is flat: no scene, no teaching feedback, no TTS-friendly short text.

## Objective
Child places "tomorrow"/"yesterday" on a 7-day week strip and sees order and wrap, doing the skill instead of reading it.

## Target experience
- Reuse NumberLineScene (or a thin `WeekStripScene` variant of it) showing 7 day cards, school vs weekend shape cues (house/school icon, not colour only), day names as labels with audio on tap.
- Prompt is one short line + audio: "Today is [day]. Tap tomorrow." / "Tap yesterday." Today card highlighted with a sun/marker; child taps or drags a "tomorrow" token onto the correct card.
- L1: Mon-Fri, after only (tomorrow), neighbours greyed. L2: whole week, tomorrow and yesterday mixed, no wrap. L3: includes Sun->Mon and Mon->Sun; strip shows a looping arrow so wrap is visible.
- Seeded variants: day x direction x token wording (tomorrow/after, yesterday/before), keep >=40 distinct items.

## Misconception feedback
- Picked the reverse day: animate token sliding one step along the strip arrow ("Tomorrow is the next day ->").
- Picked 2 away / unrelated: show counting one step from today.
- Wrap error (Sun->Mon): arrow loops from Sunday back to Monday with a short "a new week" cue.

## Strings (en + fr, keys only; French ~30% longer)
`days.after.promptTomorrow`, `days.after.promptYesterday`, `days.after.hintNext`, `days.after.hintPrev`, `days.after.hintWrap`, `days.after.correct`, `days.after.tryAgain`, `days.after.legendSchool`, `days.after.legendWeekend`, `days.dayName.mon` ... `days.dayName.sun` (7 keys), `days.after.aria.strip`, `days.after.aria.today`, `days.after.aria.card`.

## Reduced motion / a11y
- Reduced motion: replace slide/loop animation with instant highlight plus static arrow.
- Targets >=44px (day cards min 48px; on narrow screens strip wraps to two rows or scrolls without hiding cards).
- Each card has aria-label "Monday, school day"; strip has group label; audio reads day names; no colour-only cue.

## Acceptance
- No baked text in bank; en/fr keys resolve; no emoji-in-string labels.
- All three levels, both directions and Sun/Mon wrap generated; distinct seeded items >=40.
- Wrong-answer feedback differs per misconception above.
- Axe/keyboard pass: cards focusable, Enter/Space selects.
- Sibling `preschool-days-in-order` unchanged (follow-up brief may convert it to drag-to-order on the same scene).

## Repos touched
- mathematics (bank + plugin + tests in syllabus-content-p), app (scene variant in activity-engine/scenes, i18n), specs (this brief).
