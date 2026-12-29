# Brief: preschool-doubles (grade P, K.AS.6)

Decision: REDESIGN (reading-and-picking text quiz -> doing-based scene). No NEW rows.

## Current state
- Plugin `preschool-doubles`, MC template, bank `buildDoublesBank` in `syllabus-content-p/src/banks/numberFacts.ts:244`.
- Range: doubles of 1-5 (sums 2-10), full range of K.AS.6 "Doubles to 5+5". Ref P.46.
- L1 doubles 1-3 with emoji rows (2 variants each), L2 doubles 4-5 (3 variants), L3 text only ("What is double n?", "n and n more make...").
- Distractors: n, 2n+1 (and 2n-1 at L3). Hit the "just n" and off-by-one errors; fine.
- Emoji text strings; question sentence is long ("Double 3: 3 and 3 more. How many in all?"). Child reads and taps a number button. No manipulation, no teaching feedback.

## Objective
Child discovers that a double is two equal groups: builds both sides, sees the match, recalls the total. Same competency/range (TWEAK-size content, new interaction).

## Target experience
- Reuse scene `CountersScene` (or `TenFrameScene` for the 5+5 frame: left five blue, right five red). No new scene type.
- L1 (1-3): "Copy it": a group of n counters is shown on the left; child taps/drags n counters onto the right so both sides match; total counts up aloud.
- L2 (4-5): ten frame shown; child fills the second row to mirror the first (double 4, 5); frame shows total.
- L3: no picture, "double n?" with number choices (>=44px), after answering the mirrored groups appear as feedback.
- Variants: seeded objects (OBJECTS pool), n 1-5, at least 3 distinct items per n per level; keep dedupe.
- Short child text: one line "Make the same!" / "Double 3 is how many?".

## Misconception feedback
- Answer n (forgot second group): show both groups, "Two groups of 3, count them all."
- Answer 2n+1 / 2n-1 (counted off by one): replay the count with a highlighted tap per counter.
- Wrong count of copies on the right: highlight the missing/extra counter, no penalty tone.

## String keys (en + fr required; no baked text; fr ~30% longer)
doubles.l1.prompt, doubles.l2.prompt, doubles.l3.prompt (with {n}), doubles.l3.alt ("{n} and {n} more make..."), doubles.hint.sameGroup, doubles.feedback.forgotSecond, doubles.feedback.offByOne, doubles.feedback.correct ("{n} and {n} make {total}"), doubles.aria.leftGroup, doubles.aria.rightGroup, doubles.aria.counter (with count).

## Reduced-motion / a11y
- Count-up and counter snapping use instant state change under prefers-reduced-motion; keep highlight outline as non-motion cue.
- Targets >=44px; each counter and group has aria-label with count; total announced via live region; voice reads prompt.

## Acceptance
- Child must act (copy/fill) in L1-L2, not just pick a button.
- All n 1-5 reachable; >=3 distinct seeded items per n; en/fr keys complete.
- Existing coverage test `syllabus-coverage.test.ts` (P.46) still passes; scene tests and reduced-motion test added.

## Repos touched
- subjects/mathematics (bank/content, competency stays), app (scene wiring/engine config), specs (spec note).
