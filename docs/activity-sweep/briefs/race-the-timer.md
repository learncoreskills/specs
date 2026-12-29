# race-the-timer (grade p)
Refs: K.TIM.3. Coverage: FULL (sibling preschool-how-long covers the literal longer/shorter).
Decision: TWEAK (auto, 2026-10-11; designers TWEAK, UX TWEAK, QA IMPROVE). Keep separate from preschool-how-long (race is the ranking and watch-the-race skill).
Changes: real race in L1/L2 (two lanes, Start button, runners or sand timers; reduced-motion = finished state with the slower one marked running); drop Done step; make the RACE_STILL feedback reach L1/L2 wrong answers (MeasureCompareScene.tsx:66 uses flaw.duration instead); name the activities in feedback ("Blinking is over in a second. A bath keeps going."); replace dot glyphs with 1st/2nd/3rd medals; close pairs at L2; remove dead "First/Second" option strings; tests for correct index and wrong hint. en+fr.
