# syllabus-g1-tens-and-ones-multiples-of-ten

Decision: REDESIGN. Grade G1. Reference: G1.PV.2 (mathematics.G1.10); G1.PV.1 only touched.
Source: subjects/mathematics/packages/syllabus-content-g1/src/content.ts:1773

## Current state
- createNumericAnswerPlugin (template-numeric-answer), fixed bank of 11 text prompts (6 at grade 1, 5 at grade 2).
- Examples: "20 is how many tens?", "7 tens make which number?". Child reads text and types or picks a number.
- Only multiples of 10 up to 90. No visual, no bundle or ten-block manipulation. No seeded generation, so repeats are quick.
- Coverage of G1.PV.2: PARTIAL (10 ones = 1 ten is one item; 10..90 as 1..9 tens covered, but only as symbols).
- Kid-friendliness: flat (reading and answering, no scene, no teaching feedback).

## Objective
Child bundles loose ones into tens and reads off the multiple of ten: 10 ones = 1 ten, 10/20/.../90 = 1..9 tens and 0 ones.

## Target experience
- Reuse the existing CountersScene or TenFrameScene (activity-engine/scenes); add a "bundle" interaction only if no existing scene can express it (new scene type "TensBundleScene" is then a separate task).
- Mode A "Bundle it": a tray of N loose ones (10..90). Child taps ten ones to snap them into a bundle (touch once per bundle), then answers "How many tens?" with big number buttons.
- Mode B "Build it": prompt "5 tens" shows 5 bundles; child picks the matching numeral (50) among distractors.
- Mode C "Zero ones": show bundles only; child picks "__ tens and 0 ones" and the number.
- Ladder: L1 10-30 (1-3 tens), L2 up to 60, L3 up to 90, mixed directions (tens to number, number to tens). Seed the bundle count so each session is distinct.
- Replace the 11 fixed items with a seeded generator, so there are 9 tens values by 3 modes (27+ distinct items).

## Misconception feedback
- 20 answered as "20 tens" or 2 as 20: show 2 bundles next to the 20 and count "10, 20".
- "0 ones" confused with "1 one": show an empty ones tray for the number.
- 50 answered as 5 or 15 (digit confusion): bundles highlight one at a time while counting by tens.
- Feedback is a worked bundle animation, never just "wrong".

## String keys (en + fr, no baked text)
tensOnes.bundle.prompt, tensOnes.howManyTens, tensOnes.howManyOnes, tensOnes.build.prompt (with {n} tens),
tensOnes.zeroOnes.prompt, tensOnes.hint.countByTens, tensOnes.hint.emptyOnes, tensOnes.feedback.correct,
tensOnes.feedback.bundleTen, tensOnes.a11y.bundle, tensOnes.a11y.looseOnes, tensOnes.a11y.tensCount.
French is about 30% longer ("dizaines", "unites"), so keep prompts to 6 words or fewer.

## Reduced motion and a11y
- reducedMotion: bundles snap instantly with no bounce wave or pop stagger; a static outline marks the grouped ten.
- Every bundle and loose-ones tray has an aria-label (a11y keys above); answer buttons are at least 44px.
- Announce "1 ten made, 3 left" to screen readers via a live region.

## Acceptance
- No fixed text-only bank remains; 27+ distinct seeded items across 3 levels.
- Child performs a bundling or building action in every item; en + fr keys exist and are tested.
- reducedMotion path tested; tap targets at least 44px; mastery signal unchanged (competency id math.place-value.tens-and-ones-multiples-of-ten).

## Repos touched
- subjects/mathematics (syllabus-content-g1 content + tests, template or scene data)
- app (activity-engine scene and CSS if a new scene is needed, i18n strings)
- specs (this brief, activity-sweep table)
