# week-song (grade p)
Refs: K.TIM.2. Coverage: FULL; overlaps days-in-order L3 (rotation from any start).
Decision: TWEAK (auto, 2026-10-11; UX TWEAK, designer TWEAK, QA IMPROVE). Keep as the sung/spoken-sequence activity; drop the rotation overlap.
Changes: "Sing it" button speaking the seven names (en/fr) with slots lighting up (reduced-motion: keep audio, drop light); wrong submit highlights the first wrong slot and speaks its hint (replace the constant "After Monday comes Tuesday" fallback at kMeaTimMonNt.ts:421); chime on success; L2 needs >=4 distinct variants (currently 4 near-identical); per-day glyph or colour so pre-readers can tell days apart (days.ts:25); gap-song levels instead of L3 rotation.
