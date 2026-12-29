# Brief: preschool-quantity-words ("Say It with Words", PK.PSR.1)

Decision: REDESIGN. Grade p. Reference: PK.PSR.1 (spontaneous quantity/comparison words).

## Current state
- Bank: `subjects/mathematics/packages/syllabus-content-p/src/banks/dataLanguage.ts` `buildQuantityWordsBank()` (P.23). `createMultipleChoicePlugin`.
- About 20 fixed items, no seeding. L1 more/fewer/same (6 emoji-row pairs), L2 too big/too small/just right (6 text sentences with fill-in blank), L3 all/some/none (8 basket emoji strings).
- Child reads sentences ("The elephant is ___ for the box") and picks a word button. Long text for age 3-4, emoji rows in text, no scene, no teaching feedback, no spoken audio. Rating: flat.
- Coverage is partial: all/some/none and size words are covered, but "I have more" is only recognised, never produced or acted on. No sibling covers it.

## Objective
Child uses quantity words by acting: places, compares and then taps a spoken word, hearing the word in context.

## Target experience
- Reuse `PickGroupScene` (L1: "Which group has more / fewer?" tap the group, then confirm the word "more") and `CountersScene` (L3: drag counters into the basket; the prompt says "all", "some" or "none", and the child makes it true).
- L2 too big/small/just right: a PickGroupScene variant with two sized objects (picture assets, not emoji sentences), and tap the one that fits. If no size-aware scene exists, add it as a small PickGroup option and do not create a new scene type.
- Prompts of at most 6 words, read aloud by TTS. Word shown as an icon plus a label.
- Ladder: L1 counts 1-5 with a clear gap, then close gaps and "same" up to 8. L2 three sizes. L3 all/some/none with 1-5 counters.
- Seeded generation: at least 12 distinct items per level, pair counts and objects drawn from the seed, no duplicate prompt in a session.

## Misconception feedback
- "More" means the bigger objects, not the larger count. When a larger-looking group has fewer items, show both rows lined up one-to-one, with the leftover items highlighted.
- Taps "none" for a nearly empty basket. Show the one item and say "some".
- Confuses "same" with "more" when counts are equal. Pair the items with lines.

## Strings (en+fr keys, no baked text)
qw.prompt.more, qw.prompt.fewer, qw.prompt.same, qw.prompt.tooBig, qw.prompt.tooSmall, qw.prompt.justRight, qw.prompt.all, qw.prompt.some, qw.prompt.none, qw.fb.lineUp, qw.fb.leftover, qw.fb.someNotNone, qw.fb.correct, qw.aria.groupN, qw.aria.basket. French is about 30% longer, so labels must wrap.

## a11y / reduced motion
- Targets at least 44px. aria-label per group ("group of 3") and for the basket. Spoken prompt plus a replay button.
- Reduced motion: counters snap, and the line-up animation is replaced by a static highlight.

## Acceptance
- No sentence with a blank remains. All items are seeded. Every wrong answer has a specific feedback key. en and fr key parity test passes. Coverage test P.23 still maps to the bank. Validate script ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-p bank + i18n), app (scene options only if needed).
