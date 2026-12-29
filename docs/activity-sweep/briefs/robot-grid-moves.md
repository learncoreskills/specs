# robot-grid-moves (grade p)
Refs: PK.POS.2 (grade fit questionable: K.POS.2 / G2.POS.3 fit planning better). Coverage: PARTIAL (up/down/left/right only; forwards/backwards and towards/away never shown).
Decision: REDESIGN (auto, 2026-10-11; designer REDESIGN for PK grade fit, UX TWEAK, QA IMPROVE). Owner to review.
Interaction is strong (tap arrow cards, undo, Go, robot hops; kind feedback; en+fr). Problem is grade and range.
Options:
1. Re-home L2/L3 (3-4 step routes, detours) to K.POS.2 or G2.POS.3; keep a one-step PK level.
2. New PK-native bank (e.g. robot-near-far-moves): one-step icon tap; "towards the star" vs "away"; forwards/backwards relative to facing token. 2x3 grid, no obstacle. Reuse scene (words: "fwd" / "icon" exists).
Also: read-aloud of prompt (pre-reader); reduced-motion snap verified in CSS; L1 more variants.
Strings: prompts are inline en/fr pairs; check whether translation-key convention applies.
