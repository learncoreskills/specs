# missing-card-hard (grade p)
Refs: K.NUM.12 (missing-card half). Coverage: PARTIAL alone; FULL across competency with line-up-the-cards.
Decision: REDESIGN (auto, 2026-10-11; UX + designer REDESIGN, QA REBUILD). Owner to review.
Current: text MC on strings like "0 1 ? 3 4 5" (numberSenseK.ts:241-277); L3 is 8 fixed pairs.
Target: existing slot-order number-track scene (banks/numberTrack.ts, gapEntry, slotOrder.track.* hints): child taps or drags the missing card from a tray into the gap. L1 one middle gap; L2 end gap; L3 two gaps filled in order.
Feedback: distractors are neighbours (g-1, g+1); hint "Look at the card before and after".
Variants: seeded, >=4 per level (extend L3 to about 12 pairs).
Reduced-motion: snap and fade. Tests: correct, wrong bounce, gap at 0 and 10, two gaps.
