# Brief: syllabus-g2-describes-events-certain-likely-unlikely-impossible

Decision: REDESIGN. Reference rows: G1.PRB.1, G2.PRB.1 (frameworkSkillId mathematics.G2.61, grades 1-2).

## Current state
- createMultipleChoicePlugin with a fixed 7-item inline bank (content.ts:3149), no generator, no seeded variety.
- Pure text quiz: child reads a sentence and taps a word. No scene, no picture.
- Defects: prompt names 4 choices (certain/likely/unlikely/impossible) but every item offers only 3, and "likely" is rarely the answer; no item has "likely" correct. Distractors are not misconception-driven.
- Two items ("how many outcomes for coin/die") are outcome-listing, not likelihood. They are covered only as a single count.
- Coverage: certain/impossible/unlikely partial, likely uncovered, outcome listing partial (counts only, not listing). Verdict THIN. No sibling activity on this competency.
- Kid-friendliness: flat. Long text for G1-G2, no feedback, no visual.

## Objective
Child judges how likely something is by looking at a concrete chance scene, and lists outcomes of a coin or die.

## Target experience
- Scene: reuse PickGroupScene / CountersScene (no new scene type first). Show a bag or jar of coloured counters; ask "Pick without looking: will you get red?" Child drags/taps one of four chance cards on a 4-step track (impossible, unlikely, likely, certain) with an icon each.
- Variants (seeded): bag contents generated (0 of colour = impossible, all = certain, 1 of 10 = unlikely, 8 of 10 = likely); spinner and die variants.
- Ladder: L1 all vs none (certain/impossible); L2 adds likely/unlikely with extreme ratios (1/9, 9/1); L3 closer ratios, die and spinner; L4 tap all possible outcomes of a coin/spinner/die (listing task).
- Also keep everyday-event items (sun rises, wings) as picture cards at L1 only.
- Optional "try it": a tap-to-pick animation draws 10 times, showing results match the word.

## Misconception feedback
- Picks "impossible" for a small count of the colour: show the one counter and say it can still happen.
- Picks "certain" for a majority colour: show the minority counters still in the bag.
- Mixes up likely and certain: highlight the counters that are not the colour.
- Outcome listing: if a face is missed, flash the unused face.

## String keys (en + fr, no baked text; French ~30% longer)
chance.prompt.pick, chance.prompt.event, chance.label.impossible, chance.label.unlikely, chance.label.likely, chance.label.certain, chance.fb.correct.{impossible,unlikely,likely,certain}, chance.fb.smallStillPossible, chance.fb.majorityNotAll, chance.fb.listMissing, chance.prompt.listOutcomes, chance.object.bag, chance.object.coin, chance.object.die, chance.object.spinner, chance.a11y.bag (counts of each colour), chance.a11y.card.

## Reduced motion / a11y
- Draw animation replaced by a static result row under prefers-reduced-motion.
- Targets >=44px; each chance card has icon plus word plus aria-label; scene has a text description with counts; colours paired with shapes (not colour-only).

## Acceptance
- Seeded generator yields >=20 distinct items across 4 levels; every one of the four words is the correct answer at least once.
- Options always include all four words.
- Both languages complete; text under ~8 words per prompt.
- Tests cover generator ratios to label mapping and the misconception feedback.

## Repos touched
subjects/mathematics (syllabus-content-g2 plugin and bank, i18n), app (activity-engine config or scene reuse, locale files), specs (this brief).
