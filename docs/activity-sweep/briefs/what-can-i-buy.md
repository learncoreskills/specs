# what-can-i-buy (grade p)
Refs: K.MON.1. Coverage: PARTIAL alone (shopping role-play only, no money); family covered by coin-match-shop and coin-memory.
Decision: REDESIGN (auto, 2026-10-11; designer REDESIGN, QA REDESIGN, UX IMPROVE). Designer: if owner prefers fewer activities, MERGE as the L1 warm-up of a purse-based shop activity.
Current: emoji items sorted to stalls, no coins or prices. Correctness is per-zone counts, so a swapped item with the same counts passes (kMeaTimMonNt.ts:471, BuildSetScene.tsx:66). Feedback generic.
Target: each item has a price tag (1-5, coin glyphs) and a purse; child pays from the purse, or picks the stall whose goods they can afford. Per-item home stall check. Specific feedback ("The apple costs 3, you gave 2"). Till rings on success; reduced-motion = static.
Also: L2 >=8 variants; prompt to str() key en+fr.
