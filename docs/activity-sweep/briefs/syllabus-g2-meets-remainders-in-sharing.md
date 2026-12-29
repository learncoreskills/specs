# Brief: syllabus-g2-meets-remainders-in-sharing (grade G2, G2.MD.5 / mathematics.G2.20)

Decision: REDESIGN (text word problem, numeric keypad, 3 fixed items per grade). Build together with the sibling brief syllabus-g2-division-sharing-grouping-remainders (same scene variant).

## Current state
- createNumericAnswerPlugin, inline bank in syllabus-content-g2/src/content.ts:1251. Prompts are baked en/fr text, not keys.
- Bank: 3 G1 items (7/2, 10/3, 14/5 -> 1, 1, 4) and 3 G2 items (17/5=2, 23/4=3, 19/6=1). A session of 10 repeats the same 3 questions.
- No picture, no distractors, no feedback, no ladder. Child reads a sentence and types a number. Rating: flat.
- Coverage: G2.MD.5 (meets remainders, says what is left over) partial: leftover only, contexts limited to sharing and grouping text, no visual leftover, divisors 2-6 only, no "can another group be made" check. Sibling division-sharing-grouping covers sharing vs grouping and a x/÷ link. Verdict THIN.

## Objective
Child sorts a pile into equal groups, sees the loose items that cannot make a full group, and says how many are left over.

## Target experience
- Reuse CountersScene (drag or tap counters) with a multi-target variant (plates or boxes); share the variant with the sibling brief and preschool-fair-shares.
- L1: N <= 12, divisor 2 or 3, child deals items one by one; leftover appears as loose pile; type or tap the leftover count.
- L2: N <= 20, divisor 2-5, grouping into boxes of k; leftover count.
- L3: N <= 30, divisors 2-6 and 10; no picture help until after one try, child picks leftover from a number strip.
- L4: "No leftover?" mix: some items are exact multiples (leftover 0); child decides yes/no then count.
- Seeded variety: object (cookies, marbles, children, beads), N, divisor, sharing vs grouping phrasing; >=40 generated items, leftover always < divisor (include 0 at L4). Keep the existing 6 items in the pool.

## Misconception feedback
- Answered the total N or the number of groups: highlight full groups, then the loose items "These are left over."
- Answered divisor: replay dealing, count each plate.
- Leftover >= divisor: "You can still fill another box," animate one more group.
- Counted exact multiple as leftover 1 or full group as leftover: highlight that everything fit.

## Strings (en + fr, keys only)
remShare.prompt.share, remShare.prompt.group, remShare.prompt.leftOver, remShare.prompt.noneLeft, remShare.btn.done, remShare.fb.leftOver, remShare.fb.keepFilling, remShare.fb.allFit, remShare.fb.countGroups, remShare.aria.group (index, count), remShare.aria.loose (count), remShare.object.* (cookie, marble, child, bead). One short sentence per prompt; French ~30% longer, check layout. Replace baked prompt text with keys.

## Reduced motion / a11y
- Dealing animation falls back to instant placement plus highlight.
- Tap-to-select and tap-to-place alternative to drag; targets >=44px.
- Groups and loose pile have screen-reader labels with counts; announce the leftover.

## Acceptance
- Child reads at most one short sentence (audio covers it).
- >=40 distinct seeded G2 items, ladder L1-L4 works, G1 grade still has items.
- Coverage test for mathematics.G2.20 / G2.MD.5 passes; en and fr keys present, no baked text.

## Repos touched
- app (scene variant, i18n), subjects/mathematics (syllabus-content-g2 bank/plugin), specs (test notes).
