# line-up-the-cards (grade p)
Refs: K.NUM.12 (order 0-10; ID comment K-NS-11). Coverage: FULL across pair with missing-card-hard.
Decision: REDESIGN (auto, 2026-10-11; UX + designer REDESIGN, QA REBUILD). Owner to review.
Current: text MC picks one of 4 digit rows (numberSenseK.ts:208-235). Data is fine (L1 3 cards 0-5; L2 4 cards 0-10; L3 5 cards, biggest-first flip).
Target: drag-or-tap-to-place. Shuffled numeral cards (>=64px, dot-count chips at L1) into an empty track with 3-5 slots. Arrow icon for smallest/biggest first; one short prompt "Put them in order."
Feedback: wrong card bounces back ("Which comes just after 3?"); finished row read aloud, confetti; reduced-motion = static glow.
Keyboard: tap card then tap slot. Seeded sets, >=5 per level.
