# ten-pairs-match (grade p)
Refs: K.AS.4 (P.44). Coverage: FULL (recognition only; siblings preschool-make-ten and bridge-to-twenty are visual).
Decision: REDESIGN (auto, 2026-10-11, from UX + designer consensus; QA REBUILD). Owner to review.
Current: text MC "n and ? make 10", 9 distinct prompts, L3 repeats L1/L2. No scene, flat.
Target: ten-frame fill. Show n counters; child taps empty cells to reach 10 (reuse TenFrameScene).
Ladder: L1 n=1-5 with frame; L2 n=6-9 with frame; L3 symbol only + doubles; L4 mixed missing addend ("? and 7").
Feedback: on wrong tap, fill the chosen number in the frame and show gap/overflow ("3 more").
Reward: short chime + frame bloom; reduced-motion = static.
Variants: >=4 seeded per level (counter colour, object theme, layout). No Math.random.
Note: fr ideas text describes a memory game (K-OP-6, fr K.json:28). Decide: ship the game or fix the text.
Strings: en+fr keys for prompts, feedback, win message. Allow ~30% longer French.
