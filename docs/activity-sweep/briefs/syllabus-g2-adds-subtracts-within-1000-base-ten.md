# Brief: syllabus-g2-adds-subtracts-within-1000-base-ten (G2, ref G2.AS.5)

Decision: REDESIGN

## Current state
- createNumericAnswerPlugin, fixed bank of 8 text items (content.ts:1080): 3 "grade 1" flat/rod word problems
  (answers 570-870) + 5 G2 bare equations (256+138, 453-128, 340+270, 602-245).
- No seeded generation, no visuals, no blocks, no distractors (typed numeric answer), no regrouping feedback.
- The "base-ten models and drawings" half of G2.AS.5 is only described in words; "relates to written method" absent.
- Subtraction with zero (602-245) is the only hard regroup case; no carrying/bridging ladder.

## Objective
Child builds and combines/removes base-ten blocks (flats/rods/units) to add and subtract within 1000, sees
regrouping (10 units -> 1 rod, 10 rods -> 1 flat), then connects to the written column method.

## Target experience
- New engine scene `BaseTenScene` (new scene type; no existing one fits, CountersScene is closest to reuse for drag/tap mechanics).
- Add: two block piles shown; child drags/taps all into a mat; when 10 units appear they auto-bundle on tap ("trade") into a rod; child then types or taps the total with a place-value mat (H/T/O digit steppers).
- Subtract: start with minuend blocks; child taps blocks to remove subtrahend; when units are short, child taps a rod to "break" into 10 units.
- Ladder (seeded, generated, not fixed bank): L1 no regroup add, 3-digit by hundreds/tens (200+300 style); L2 add with one regroup (units); L3 add with two regroups; L4 subtract no regroup; L5 subtract with one regroup; L6 subtract across zero (602-245) with written column shown beside blocks.
- Range 100-999, results <=1000. Distinct seeded items per level, >=10 per level.
- Target size >=44px per block/button; blocks icon-only, number words minimal.

## Misconception feedback
- Forgot to carry (394 -> 384 style): bundle highlights the 10 units that were left unbundled.
- Subtract smaller from larger digit (453-128 -> 335): show the tens place shortage and the break animation.
- Zero stuck in 602-245: highlight hundreds->tens->units double break.
- Hundreds/tens confusion: place mat column colours match block colours.

## String keys (en + fr, no baked text)
activity.baseTen.add.prompt, .subtract.prompt, .tradeTen.hint, .breakRod.hint, .carry.feedback,
.borrow.feedback, .zeroBorrow.feedback, .place.hundreds/.tens/.ones (aria), .block.flat/.rod/.unit (aria),
.correct, .tryAgain, .writtenMethod.label. French ~30% longer; keep prompts <=8 words.

## Reduced-motion / a11y
- Trade/break animations replaced with instant swap + highlight ring when prefers-reduced-motion.
- Each block group has aria-label ("3 flats, 4 rods, 2 units"); live region announces trades.
- Keyboard: arrows to select pile, Enter to move; no drag-only interactions.

## Acceptance
- No text-only equation items; every item shows blocks first.
- 6 levels, seeded, regroup flags verified by unit test (carry count per level).
- Misconception detection tested for the three wrong-answer patterns.
- en + fr keys complete; coverage gate passes (validate.ps1 -Repo all).

## Repos touched
app (activity-engine scenes + web), subjects/mathematics (syllabus-content-g2 content.ts/index.ts, bank), specs (spec note).
