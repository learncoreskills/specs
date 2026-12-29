# preschool-count-in-order-5 (grade p)
Refs: PK.NUM.1 ("recites" implies production; open question for owner). Coverage: THIN alone; PARTIAL with count-in-order-10.
Decision: REDESIGN (auto, 2026-10-11; designer REDESIGN, UX TWEAK, QA IMPROVE). Owner to review.
Current: choose 1 of 4 lily-pad lanes (count-path scene). Only ~6 distinct items: buildCountInOrderBank(5) gives L1=1, L2=2, L3=3 (countingSkills.ts:27-29, index i=1+k%(n-2)). Prompt text "Count to 3. Which counting is right?" is not pre-reader readable.
Target: production. Child taps pads 1..n in order (CountPathTap mode already exists, SceneView.tsx:79-88); frog hops per tap. Keep 4-lane picker as later "spot the frog's mistake".
Ladder: L1 count to 2-3, fill one missing pad; L2 to 4; L3 to 5. Wrong-path kinds: skip, repeat, swap, starts at 2, stops early.
Feedback: name the mistake ("You jumped from 3 to 5"), announce via useAnnounce; reduced-motion = pads light in sequence.
Variants: >=4 per level (vary flaw position, emoji, which lane is right).
Strings: en+fr keys for prompt, feedback; spoken prompt for pre-readers.
