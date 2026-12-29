# preschool-picture-graph (P.68, K.DAT.2)

Decision: REDESIGN (reading-and-picking text quiz -> build/tap-the-graph scene). No NEW rows.

## Current state
- Plugin: createMultipleChoicePlugin; bank buildPictureGraphBank in syllabus-content-p/src/banks/dataLanguage.ts:347.
- 20 items: L1 two bars (which has more, 6), L2 three bars (most, 6), L3 fewest (4) + "how many more" (4). Counts 1-5.
- Bars are emoji text rows (category emoji + blue squares) inside the prompt string; answers are emoji buttons.
- Distractors: other categories only; "how many more" uses top, low, diff+1.
- Seeded variety is low: fixed count tuples, 4 category sets; bars always show the same 🟦 not the category object.
- Coverage: K.DAT.2 "makes a graph with real objects or pictures and says which group has more" = PARTIAL
  (compare is covered; MAKING the graph is not). Sibling preschool-sort-and-count (K.DAT.1) sorts/counts only, so it
  does not cover graph construction.

## Objective
Child builds a simple object graph from a scattered set, then says which column has more/fewer.

## Target experience
- Scene: reuse PickGroupScene / CountersScene (activity-engine/scenes). Step 1 (touch once): tap each scattered item
  and it flies into its column (stacked in aligned cells, same emoji, not blue squares). Step 2: tap the tallest/shortest
  column (or the "more" side). Columns light up with a count bubble as they fill.
- Ladder: L1 two columns, 1-5 items, build then pick more; L2 three columns, most; L3 fewest and "how many more"
  (show the matching pairs with lines between columns); L4 optional 6-8 items.
- Variants: seeded counts (random tuples, never all equal, unique max/min), 6+ category sets, random scatter layout.
- Keep the existing read-a-ready-graph items as a final L3 "read" step (about 1/3 of items).

## Misconception feedback
- Picks the longest-looking row due to spacing: show columns snapping to aligned cells and counting aloud.
- Picks wrong because counted instead of comparing: draw matching lines pairing one to one, leftovers glow.
- "How many more" answers with the top count: highlight the extra cells only.

## String keys (en + fr; no baked text, FR ~30% longer)
picturegraph.build.prompt, picturegraph.more.prompt, picturegraph.most.prompt, picturegraph.fewest.prompt,
picturegraph.howManyMore.prompt, picturegraph.feedback.aligned, picturegraph.feedback.paired,
picturegraph.feedback.extra, picturegraph.feedback.correct, picturegraph.aria.column, picturegraph.aria.item,
picturegraph.aria.count. Category names (apples, bananas, ...) as keys too, used for audio/aria.

## Reduced motion and a11y
- Reduced motion: items appear in their cell instantly, highlight via outline, no flight animation.
- Targets >=44px (item and column buttons); aria-label per column "N apples"; live region announces count; audio prompt reads
  the key (no text needed for PK).

## Acceptance
- No emoji bar text in prompts; the child performs the sort/tap; en+fr complete; >=40 distinct seeded items;
  every distractor tied to a misconception; coverage test (syllabus-coverage.test.ts P.68) updated; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-p bank + tests), app (scene config/reuse, i18n en/fr), specs (this brief).
