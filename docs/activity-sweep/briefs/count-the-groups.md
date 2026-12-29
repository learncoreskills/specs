# count-the-groups (grade p)
Refs: K.DAT.1 ("counts each, orders categories by count"). Coverage: PARTIAL (sort + count only).
Decision: TWEAK (auto, 2026-10-11; designer TWEAK, UX TWEAK leaning REDESIGN, QA IMPROVE). OWNER: the count/order step is the real gap.
Changes: after the sort, one count question ("Which row has the most?" / "Put the rows fewest to most") built from the same seeded counts (dataPsr.ts:209); count each row aloud (tap items) at L1-L2; L3 counts up to 8-10 with 3-4 rows and a spacing-trap variant; row-specific feedback ("Row 2 has one too many"); zone label "Row"/"Rangée". Fix IDs: K-DAT-3 (content.ts:1107, dataPsr.ts:189) and PK.DAT.2 (test rows) to K.DAT.1. Do not make a separate order-the-rows activity.
