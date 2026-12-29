## syllabus-g3-uses-organised-lists-to-find-all-solutions (REDESIGN)
- Current: NumericAnswer, 6 fixed text word problems (3 per level), no scene, no teaching feedback; child types a count and never builds the list.
- Objective: child builds an organised list/table and sees when all solutions are found (G3.PSR.6; G2.PSR.5 reinforces).
- Scene/template: reuse engine drag/tap-to-place scene: item chips (shirts x shorts, flavours x toppings) dropped into a grid/table whose rows are systematic; counter "found n of N". Fallback NumericAnswer for the final total.
- Ladder: L1 two-way 2x2, 2x3 outfits with grid pre-labelled; L2 digit arrangements (3 digits -> 6 numbers), pairs summing to n (unordered), three-way choice 3x2x2 with table scaffold. Seeded variants: swap item sets/numbers.
- Misconception feedback: duplicates (3+7 vs 7+3) highlight the matching pair and say "same pair"; missed combos flash the empty grid cell; unsystematic order prompts "fix the first item, try each second item".
- Keys (en+fr): list.outfit.prompt, list.icecream.prompt, list.pairs.prompt, list.digits.prompt, list.meal.prompt, list.found, list.allFound, list.duplicate, list.missing, list.tryOrder, list.total.ask, list.item.<name> (per chip). French about 30% longer; no baked text in scene.
- A11y: chips and cells >=44px, keyboard/tap alternative to drag, aria-live for "found n of N", reduced-motion: no fly-in, instant placement.
- Acceptance: child places items; duplicates rejected with teaching message; en+fr complete; seeded variants distinct; existing 6 items kept as fallback bank.
- Repos: mathematics (syllabus-content-g3), app (activity-engine scene config only if new grid scene needed).
