# Group 3 (G3) briefs

## syllabus-g3-draws-bar-model-to-represent-problem (REDESIGN, G3.PSR.2)
- Now: 2 text MC items, only part-whole subtraction and equal-share division; no comparison or "times as many"; nobody draws a bar.
- Objective: child builds the bar model (tap/drag unit blocks into a bar, label whole/parts) for part-whole, comparison, and "n times as many".
- Scene: new `BarModelScene` (CountersScene-style blocks on a strip); fall back to a number-sentence pick after the bar is built.
- Ladder: L1 part-whole (24 = 9 + ?); L2 equal bars (3 bars = 27) and comparison (Ana has 5 more) ; L3 "3 times as many". Seeded numbers, >=12 items.
- Feedback: wrong op (24 x 9) highlights the bar and shows the parts joined; "27 - 3" shows 3 equal blocks vs. 27 total.
- Keys: bar.prompt.partWhole, bar.prompt.equalBars, bar.prompt.compare, bar.prompt.timesAs, bar.hint.whole, bar.hint.part, bar.feedback.wrongOp, bar.feedback.ok, bar.aria.model (en+fr).
- a11y: blocks >=44px, tap-to-place alternative to drag, aria-live for totals, reduced motion = no slide animation.

## syllabus-g3-counts-in-multiples (TWEAK, G3.NUM.2)
- Now: 9 fill-in sequences, multiples 4,6,7,9,25,50,100,1000 and one count-back; text only, no 8 forward.
- Objective: same skill shown as hops on a path; add 8 forward and gaps in the middle.
- Scene: reuse `CountPathScene` / `NumberLineScene` with skip arcs; keep the numeric entry.
- Ladder: L1 4,6,25,100 next term; L2 7,8,9,50,1000, missing middle term, count back. Seeded generator, >=18 items.
- Feedback: wrong answer shows the constant step arc ("+7 each hop") and replays the last two hops.
- Keys: multiples.prompt.next, multiples.prompt.missing, multiples.prompt.back, multiples.hint.step, multiples.feedback.step (en+fr). Remove baked "counting back in 8s" text.
- a11y: aria label reads the sequence; reduced motion = static arcs.

## syllabus-g3-places-numbers-on-number-line-to-10000 (REDESIGN, G3.NUM.3)
- Now: 6 word-problem MC items about a line that is never shown; options are not placed on anything.
- Objective: drag/tap a marker to the right spot on a partially labelled line (0-1,000 up to 0-10,000).
- Scene: reuse `NumberLineScene` in place-the-point mode; tolerance by tick size.
- Ladder: L1 midpoint and tick = 1,000; L2 ticks of 100 between thousands, 250-style estimates, seeded targets, >=12 items.
- Feedback: 2,040 vs 2,400 confusion shows the ticks counted aloud; midpoint miss highlights halfway.
- Keys: line.prompt.place, line.prompt.midpoint, line.hint.ticks, line.feedback.close, line.feedback.tickCount, line.aria.line (en+fr).
- a11y: keyboard arrow-step marker (one tick), 44px handle, reduced motion = jump rather than glide.

## syllabus-g3-reads-roman-numerals-to-100 (REDESIGN, G3.NUM.4)
- Now: 7 text MC items ("What number is VI?"), options are text only, no clock for XII.
- Objective: read numerals on a clock face and build numerals from tiles (I V X L C).
- Scene: clock face (new `RomanClockScene`) plus tile tray; reuse MC pick for the reverse direction.
- Ladder: L1 clock I-XII; L2 XIV-XL, L, C, subtractive pairs (IX, XL). Seeded, >=14 items.
- Feedback: IX read as 11 shows I before X means take away one; XXXX shows the three-repeat rule.
- Keys: roman.prompt.clock, roman.prompt.read, roman.prompt.build, roman.hint.subtract, roman.feedback.repeat (en+fr).
- a11y: aria-label gives numeral and value; tiles >=44px; no motion needed.

## syllabus-g3-digit-value-and-partitioning-4-digit (TWEAK, G3.PV.1)
- Now: 6 numeric items, 4-digit value and partition; fully covered but text-only. Commas in fr "5,000 + 300" should use spaces.
- Objective: tap a digit in a place-value chart / drag base-ten tiles to partition.
- Scene: reuse `CountersScene` columns (Th/H/T/O); keep numeric answer as fallback.
- Ladder: L1 value of digit with no zeros; L2 zeros inside (6,053), missing part. Seeded generator, >=15 items.
- Feedback: answering 4 or 40 for the 4 in 3,456 shows the digit sitting in the hundreds column.
- Keys: pv.prompt.value, pv.prompt.partition, pv.hint.column, pv.feedback.digitVsValue (en+fr).
- a11y: columns labelled for screen readers; reduced motion off for tile drop.

## syllabus-g3-rounds-to-nearest-10-and-100 (TWEAK, G3.PV.3)
- Now: 7 numeric items, to 10 and 100; 1,000 (England) missing; no visual of "which is nearer".
- Objective: place the number on a line between two landmarks and choose the nearer one.
- Scene: reuse `NumberLineScene` (hill/halfway mark); keep numeric entry.
- Ladder: L1 nearest 10 below 100; L2 nearest 100 incl. exact halfway (650, 575 to 10), 4-digit. Seeded, >=14 items.
- Feedback: 575 -> 570 (truncating) shows the midpoint tick; 650 -> 600 reminds "halfway goes up".
- Keys: round.prompt.ten, round.prompt.hundred, round.hint.halfway, round.feedback.truncate, round.feedback.halfUp (en+fr).
- a11y: line labelled; reduced motion = marker snaps.
