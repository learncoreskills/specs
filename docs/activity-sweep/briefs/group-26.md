# Group 26 (g5) briefs. Decisions: 1 REDESIGN, 2 TWEAK, 3 REDESIGN, 4 TWEAK, 5 REDESIGN, 6 REDESIGN

## syllabus-g5-converts-metric-units-two-steps (G5.MEA.1) REDESIGN
Objective: convert across 2 steps and with decimals (mm->m, ml->l, km<->m) by moving a value on a place-value ladder.
Scene: reuse existing measurement/number-line scene; child slides a unit ladder (mm, cm, m, km), each hop shows x10/x100/x1000, then types answer. Only 2 items today, add a seeded generator.
Ladder: L1 one hop with whole numbers; L2 two hops; L3 decimals both directions (2.35 km = 2350 m).
Feedback: wrong direction (multiplied instead of divided) -> ladder replays hops; wrong zero count -> highlight hop factor.
Keys: metric.ladder.prompt, metric.ladder.hop, metric.ladder.wrongDirection, metric.ladder.zeros, metric.ladder.done (en+fr).
A11y: hops are 44px+ buttons with aria-labels ("divide by 10"); reduced motion = instant jump with text.

## syllabus-g5-knows-imperial-metric-rough-equivalence (G5.MEA.6) TWEAK
Objective: know inch, foot, mile, pound, pint approximations (currently only mile and lb, 2 items).
Template: keep MultipleChoice, add pictured items (ruler, bottle, bag) and 6+ seeded items covering all five units.
Ladder: L1 inch/foot vs cm; L2 mile, pound, pint; options differ by x10 (magnitude errors).
Feedback: show real-object picture beside the right option ("a pint is about a big mug, ~470 ml").
Keys: imperial.q.<unit>, imperial.opt.<unit>.*, imperial.hint.<unit> (en+fr). A11y: image alt text, 44px options.

## syllabus-g5-has-reliable-body-ruler (G5.MEA.7) REDESIGN
Objective: calibrate a body benchmark (hand span, pace) then use it to estimate a length.
Current: both items are TRUE statements (answer always "true"), reading only, no doing.
Scene: reuse measuring/ruler scene; child lays hand-span icons along a table, counts, multiplies by calibrated cm, then picks nearest estimate.
Ladder: L1 count spans to table; L2 calibrate then estimate; L3 pace over long distance and why one pace is unreliable.
Feedback: if estimate off by >20% show a real ruler overlay and say to re-calibrate.
Keys: bodyRuler.calibrate, bodyRuler.place, bodyRuler.estimate, bodyRuler.tooFar, bodyRuler.good (en+fr). A11y: drag has tap-to-place alternative; reduced motion = no sliding.

## syllabus-g5-converts-seconds-minutes-hours-days-years (G5.TIM.1) TWEAK
Objective: widen to weeks, months, decades, centuries and multi-step (2 items now, only s->min and years->days).
Template: keep NumericAnswer, add seeded generator and a small unit-chain visual (s -> min -> h -> day -> week -> year).
Ladder: L1 s/min/h; L2 days/weeks, hours in days; L3 multi-step (2 h in seconds), years/decades.
Feedback: show the chain with factors; misconception 100 min = 1 h, 10 days = 1 week.
Keys: timeConv.q.<pattern>, timeConv.chain, timeConv.hint (en+fr). A11y: chain text-equivalent list.

## syllabus-g5-handles-time-zone-differences (G5.TIM.3) REDESIGN
Objective: find the local time elsewhere, including crossing midnight.
Current: answer "900"/"1700" as a number is awkward and unfriendly.
Scene: reuse clock scene; two clocks, child drags/taps the hour hand +/- N hours or taps a 24h timeline, shows day change.
Ladder: L1 whole hours same day; L2 crossing midnight (next/previous day); L3 two zones from a map offset.
Feedback: wrong direction (behind vs ahead) -> show sun/moon on the far clock and re-ask.
Keys: tz.prompt.ahead, tz.prompt.behind, tz.nextDay, tz.prevDay, tz.wrongDir (en+fr). A11y: clock aria-label with time; reduced motion = jump hands.

## syllabus-g5-draws-shape-accurately-from-specification (G5.GEO.4) REDESIGN
Objective: construct a shape from sides and angles with ruler, protractor, compasses.
Current: true/false about tools; the child never draws (item 2 is purely a tool fact).
Scene: reuse angle/protractor scene if present, else a drawing-canvas scene: place ruler to 5 cm, protractor at 40 deg, snap-tolerance check.
Ladder: L1 draw segment of given length; L2 angle of given size; L3 triangle from side-angle-side.
Feedback: show deviation (off by 3 deg, 2 mm) and where to realign; misconception reading the wrong protractor scale.
Keys: draw.step.ruler, draw.step.protractor, draw.step.compass, draw.offBy, draw.good (en+fr). A11y: keyboard nudge for points, 44px handles, reduced motion = no snapping animation.
