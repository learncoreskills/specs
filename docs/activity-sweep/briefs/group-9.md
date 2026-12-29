# Group 9 (G3) briefs
Common: all text via en+fr keys (fr ~30% longer), >=44px targets, reduced-motion = no animation (instant snap + static highlight), aria-label on every scene object and live-region for feedback. Reuse existing engine scenes first.

## syllabus-g3-reads-line-plots-in-halves-and-quarters (G3.DAT.4) REDESIGN
Objective: read (then build) a line plot on a 0..2 axis in halves/quarters. Now: numeric answer, plot only described in prose (Xs not shown).
Scene: number-line scene with stacked X tokens; render the plot from seed data. Child taps X column / drags Xs onto ticks, then types or taps a count.
Ladder: L1 halves, count at one tick; L2 quarters, "shorter than", difference, total. Seed counts so items vary (6 fixed now).
Feedback: highlight the column the child skipped; "total" error = counted ticks not Xs.
Keys: lineplot.prompt.{total,at,fewer,diff}, lineplot.unit.{cm,m}, lineplot.hint.countXs, lineplot.fb.*
a11y: each tick labelled "1/2 cm, 2 Xs".

## syllabus-g3-plans-a-simple-investigation (G3.DAT.5) REDESIGN
Objective: sequence question, collect, represent, interpret and match a step to its action. Now: text MC, all correctIndex 0.
Scene: ordering/sort scene: drag 4 step cards (icon + 2 words) into slots; second tier: pick a good question card, or a real tally to chart.
Ladder: L1 place next step; L2 full order + judge question + interpret a chart.
Feedback: wrong slot shows why ("you need data before a chart"). Shuffle options (position bias now).
Keys: investigation.step.{question,collect,represent,interpret}, investigation.prompt.*, investigation.fb.*
a11y: keyboard reorder buttons.

## syllabus-g3-compares-likelihood-of-outcomes (G3.PRB.1) REDESIGN
Objective: compare likelihood by seeing the set and trying it. Now: text MC; correct always index 0; no scene.
Scene: bag/spinner scene from seed counts; child draws/spins a few times, then taps more/less/equally likely. Count outcomes by tapping.
Ladder: L1 5:1 bags, L2 equal, die, least likely, outcome count. Randomize ratios and option order.
Feedback: "equally likely" confusion when counts differ; "red because it is first" misconception.
Keys: chance.prompt.{more,least,outcomes}, chance.opt.{equal,...}, chance.draw, chance.fb.*
a11y: spinner result spoken; no spin animation under reduced motion.

## syllabus-g3-judges-whether-an-answer-makes-sense (G3.PSR.3) TWEAK
Format fine (estimate then choose); add number-line scene showing the rounded estimate and a bar for each option. Randomize correct index. Add distractors: wrong-operation, place-value slip (870, 1,001). Keys: sense.prompt.*, sense.fb.{tooBig,tooSmall,ok}, sense.hint.round. fr needs short phrases.

## syllabus-g3-spots-missing-or-unneeded-information (G3.PSR.4) REDESIGN
Objective: tap the fact in a picture problem that is missing or surplus. Now: long text MC.
Scene: illustrated story (stickers, eggs, train) with tappable fact chips; child taps the unneeded chip (greys out) or a "?" slot for missing info.
Ladder: L1 surplus, 1-digit; L2 missing, multi-step. Seeded numbers/themes for variety.
Feedback: "number of pencils does not change the stickers"; name which fact was needed.
Keys: info.prompt.{unneeded,missing}, info.fact.*, info.fb.*
a11y: chips are buttons with state announced.

## syllabus-g3-explains-a-method-and-compares-methods (G3.PSR.5) REDESIGN
Objective: see two strategies on a number line/array and match the described method. Now: dense reading MC, "both correct" always index 0.
Scene: number-line jump scene animating two methods; child taps jumps to rebuild a method, then picks "same answer?" Include a wrong method sometimes so "both correct" is not always the key.
Ladder: L1 add by tens/ones, count up vs back; L2 round-and-adjust, split multiplication.
Feedback: show both end at 42/56. Keys: method.prompt.*, method.name.{split,roundAdjust,countUp,doubling}, method.fb.*
a11y: jumps announced as equations; animation off with reduced motion.
