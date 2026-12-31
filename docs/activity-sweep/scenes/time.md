# Chronia: scene designs for the time island

Draft for the owner (2026-12-31). Same shape as [proportia.md](proportia.md). Design only. Folder `islands/time`, island code `tim`, world `chronia` (exists), friend **Tictac** the owl. Where a plan or engine had a maths or design problem, the design below already contains the fix; see [Check](#check).

## The island in one page

Chronia is a cosy golden-hour railway town. Tictac keeps the village on time: clocks, calendars, timetables.

| Grade | Place | Where Tictac is | How the island grows |
|---|---|---|---|
| K | Sunny Cottage | on the windowsill, watching the day go round | sky dial, picture paths, week stones, sand timer |
| G1 | Bell Tower Square | on the tower ledge beside the big clock | o'clock and half past, song box, wall calendar |
| G2 | Chronia Station | on the platform under the station clock | quarters and five minutes, little trips, month pages |
| G3 | Clockmaker's Lane | in the workshop among open clocks | minutes, Roman dials, wedges of time, scales |
| G4 | Timetable Junction | in the signal box | 24-hour boards, night trains, weekly dates |
| G5 | Sky Harbour | on the lighthouse, with a world map | decimals of an hour, connections, other time zones |

86 activity folders: 85 become games (K 17, G1 16, G2 18, G3 11, G4 12, G5 11), and
`baseline-calendar-time-basics` stays as it is (no grade, unlisted). No G6 activities.

## Shared by all games

- **Screen (390x700):** goal card with Tictac's request and a speaker button, one scene in the middle where the maths happens, controls under it, large "Check". No scrolling.
- **Controls:** real `<button>` elements for everything: tap a card then its place; clock hands move with "hour +/-" and "minute +/-" buttons (tapping a numeral or dragging is optional); markers on lines use - / + buttons. `answer()` is non-null as soon as anything is chosen, moved or typed.
- **Tictac:** brings the request, stays off the objects, never hints.
- **Right:** the bells chime and the village moves on. **Wrong:** Tictac tilts his head; the scene shows what the child's setting means (the child's clock, path or total beside the request), the child tries again. The right answer is shown only after the 3rd try.
- **No live readout of the judged quantity.** A hand-set clock has no digital twin on screen; blocks, hops, jars and scales show no running total until Check.
- **Rounds:** 10 per game, all different, no time limit. Nothing is judged on reflexes or chance; sand timers and growing bars are replays.
- **Colour:** never the only clue (red dot, blue square, green triangle, yellow star, purple diamond).
- **K (no reading needed):** pictures (emoji or drawn SVG) on every card; every word on screen has a speaker button or reads aloud when its card is tapped; the goal is spoken. Day names are words, so each day tile reads itself when tapped. No typing.
- **Clocks:** analogue face with brass ticks, short thick hour hand, long thin `--hot` minute hand; the hour hand moves with the minutes. Digital times sit on a dark amber departure board.
- **French formats:** times `14 h 05`, `3 h` for o'clock; durations `1 h 30 min`; decimals `1,25 h`; `a.m./p.m.` becomes "du matin / de l'après-midi / du soir"; dates "1er mars", "3 mars"; weeks start on Monday in both languages. English: `2:05 p.m.`, `14:05`, `1.25 h`. Judged strings are language-neutral.

### Build conventions

- `Fair.play({competency: <first competencyIds entry in activity.json>, make(tier, roundIndex)})`. Tier 1 to 3, written T1 | T2 | T3.
- **id** = game key plus every number, card and variant of the question (`setH:7`). Widened sources below give at least 10 per tier.
- **Answer strings:** 12-hour time `H:MM` (`3:05`); 24-hour `HH:MM`; duration = whole minutes (`90`) unless stated; day of week `0..6` (Monday 0); month `0..11`; date = day number; sorter `card:bin,...`; ordering `a,b,c`; multi-select = ids sorted, comma-joined, `none` if empty is allowed.
- **Numbers:** judge numerically; a typed `,` counts as `.`; leading zeros ignored (`03:00` = `3:00` on 12-hour games).
- "Engine" is `shared/world-games/chronia.ts` and the per-game files beside it: a source of ranges and picture lists only. `index.ts` is deleted.
- Frame helpers (`F.clock`, `F.time`, `F.say`, `F.slots`, `F.calendar`, `F.timeline`, `F.board`, `F.pad` ...): see implementation.md.

## Keepsakes: one tiny clock per skill

| Grade | Clocks (skill order 1, 2, 3 ...) |
|---|---|
| K (1-7) | egg timer, sun dial, moon clock, cuckoo, snail timer, seven-bell, lily clock |
| G1 (1-8) | tower bell, half-moon watch, twin watch, sand glass, stopwatch, week wheel, season clock, calendar clock |
| G2 (1-7) | pocket watch, ticking pin, breakfast alarm, ladder clock, knuckle clock, platform clock, train watch |
| G3 (1-8) | minute lens, Roman clock, keyhole clock, wedge dial, bridge clock, show bell, balance clock, leap frog |
| G4 (1-6) | twin dial, board flaps, ticket clock, hop watch, night lantern, date stamp |
| G5 (1-6) | gear clock, pie clock, signal clock, express bell, sun-map clock, call bell |

---

## K: Sunny Cottage (17)

K-TIM-1 order; K-TIM-2 before/after; K-TIM-3 parts of day; K-TIM-4 yesterday/today/tomorrow; K-TIM-5 longer; K-TIM-6 week; K-TIM-7 day before/after. Picture lists live in the engine files named; copy them into the game.

Shared routine list for games 1-3 (each game keeps its own copy): egg-crack-chick-hen, pencil-envelope-postbox-mailbox, seed-water-sprout-tulip, bath-shirt-bed-sleep, sleep-clock-bowl-bus-school, cart-egg-bowl-fire-yum, bag-taxi-takeoff-cloud-landing, list-shop-pay-home-table, plus the nine `STORY_PICS` of `mixup.ts`.

### 1. First, Next, Last · `preschool-routine-order`
- **Scene:** a garden path with three flagstones (drawn with one, two, three flowers).
- **Friend:** Tictac drops three pictures on the grass.
- **Play:** tap a picture, tap a stone; tap again to lift it. Each picture and stone speaks.
- **Right / Wrong:** right, Tictac hops along the path as the story plays. Wrong, the story plays in the child's order so the odd step shows.
- **Harder / 10:** T1 everyday, 3 far-apart steps | T2 any routine | T3 four steps, four stones. Three/four consecutive steps taken from the 17 stories.
- **Build:** routine; K-TIM-1. Answer `0,1,2` (step indices in placed order). id = story + first step + size.

### 2. Spot the Mix-Up · `story-strip-order`
- **Scene:** a film strip with sprocket holes on a washing line.
- **Friend:** the wind blew one frame out of place.
- **Play:** tap the wrong frame, then tap the gap where it belongs; big "undo" button.
- **Right / Wrong:** right, the film runs. Wrong, it runs in the child's order.
- **Harder / 10:** T1 3 frames | T2 4 | T3 5, moved at least two places.
- **Build:** mixup (`STORY_PICS`); K-TIM-1. Answer = frame ids in final order. id = story + start order.

### 3. Next Stop Picture · `what-comes-next`
- **Scene:** a little traveller on a path of stops; seen stops show pictures, one empty stop glows.
- **Friend:** Tictac flies ahead and waits at the glowing stop.
- **Play:** tap one of three picture cards.
- **Right / Wrong:** right, the traveller walks on. Wrong, the card sits on the stop, the story plays, the card flies back.
- **Harder / 10:** T1 4 pictures, next or last | T2 5, two seen | T3 starts at the second picture, adds "first".
- **Build:** caravan (`CARAVAN_STORIES`); K-TIM-1. Answer = picture index. id = story + kind.

### 4. Now Spotlight · `before-now-later`
- **Scene:** a small stage with a lamp; a Before bench on the left, a Later bench on the right.
- **Friend:** Tictac works the lamp.
- **Play:** tap an event card, tap Before, Now or Later.
- **Right / Wrong:** right, curtain call in day order. Wrong, the day strip lights up in order with the child's cards in their places.
- **Harder / 10:** T1 2 cards far from now | T2 3, one next door | T3 empty light: two pinned cards, child also finds "now".
- **Build:** spotlight (`SPOT_DAY`, 9 moments, waking to sleep); K-TIM-2. Answer = sorter `wake:b,...`. id = now + cards.

### 5. Who Comes After? · `before-after-pairs`
- **Scene:** two train wagons coupled; one holds an event, the other is empty, before or after it (arrow drawn and spoken).
- **Friend:** Tictac is the guard with a whistle.
- **Play:** tap one of three picture cards to load the empty wagon.
- **Right / Wrong:** right, the train pulls out. Wrong, the day strip shows where the card really sits.
- **Harder / 10:** T1 card far from the given one, distractors on the other side | T2 closer | T3 neighbours. Exactly one of the three is on the asked side.
- **Build:** `SPOT_DAY` moments; K-TIM-2 (engine family `routine` is not used). Answer = event id. id = event + before/after + cards.

### 6. Fill the Time Word · `time-word-sort`
- **Scene:** a short day path, a traveller marking "now", speech bubbles with a gap between two pictures.
- **Friend:** Tictac says each sentence.
- **Play:** tap a word bubble (before, after, now, later), tap a gap. Every bubble and sentence speaks.
- **Right / Wrong:** right, sentences are read back. Wrong, the two pictures jump on the path in their real order.
- **Harder / 10:** T1 4 moments, 2 sentences | T2 5, 3 | T3 no path, 4.
- **Build:** timewords (`TW_DAY`); K-TIM-2. Answer = words in sentence order `before,later`. id = moments + now + sentences.

### 7. Turn the Sky Dial · `preschool-when-does-it-happen`
- **Scene:** a big round sky disc in the window: sunrise, high sun, sunset, moon.
- **Friend:** Tictac yawns or stretches as the dial turns (never a hint: he mirrors the dial, not the card).
- **Play:** one activity card; turn the dial with left/right buttons, press "Set" for each card.
- **Right / Wrong:** right, the little house lights follow the sky. Wrong, the card appears under the child's sky so the clash shows.
- **Harder / 10:** T1 day/night, 3 cards | T2 morning/evening, 4 | T3 four parts, 5. One round = the set of cards.
- **Build:** skydial (`SKY_POOLS`); K-TIM-3. Answer = settings in card order `day,night,day`. id = cards.

### 8. Sky Clock Order · `sky-clock-order`
- **Scene:** a round table with four places joined by a circling arrow; one place already filled.
- **Friend:** Tictac puts the first picture down.
- **Play:** tap a picture, tap a place, to fill the other three in the order a day goes.
- **Right / Wrong:** right, the sun travels round. Wrong, the sun travels and stops where the sky jumps.
- **Harder / 10:** T1 sky pictures, start at morning | T2 activity pictures, any start | T3 activity pictures only, any start, less obvious events. Pictures drawn from the clear pools of `SKY_POOLS[3]`.
- **Build:** K-TIM-3. Answer = parts in clockwise order from the filled place `day,evening,night`. id = start + the four pictures.

### 9. Sun Moon Sort · `sun-moon-sort`
- **Scene:** baskets with a drawn sun and moon (and horizon shapes at T2-T3); the wind has mixed the pictures.
- **Friend:** Tictac flaps and tips the baskets.
- **Play:** tap a picture, tap the right basket; some already sit correctly.
- **Right / Wrong:** right, the sky over each basket lights. Wrong, the misplaced pictures wobble after Check.
- **Harder / 10:** as engine: 2, 2 (morning/evening), 4 baskets; 5 or 6 cards.
- **Build:** sunmoon (`SUN_POOLS`); K-TIM-3. Answer = sorter string. id = cards + start places.

### 10. Calendar Corner · `calendar-corner`
- **Scene:** a wall calendar with a ring round today and stickers on squares.
- **Friend:** Tictac sticks the stickers.
- **Play:** tap a sticker, tap a word card: yesterday, today, tomorrow (another day at T2-T3). Words speak.
- **Right / Wrong:** right, the day pages flip. Wrong, arrows count one day back or forward from the ring.
- **Harder / 10:** T1 2 stickers in one row | T2 3, across rows | T3 no ring: one spoken clue sentence places today (child taps the day first).
- **Build:** calcorner (`CAL_EVENTS`); K-TIM-4. Answer as engine `ring=9,kite:yesterday,...` (ring only at T3). id = today + stickers.

### 11. Three Day Doors · `preschool-yesterday-today-tomorrow`
- **Scene:** three doors: moon behind (yesterday), open sun (today), rising sun (tomorrow), each with its spoken name.
- **Friend:** Tictac reads each picture's sentence.
- **Play:** tap a picture (it speaks), tap a door.
- **Right / Wrong:** right, the doors close with a chime. Wrong, a little bed shows the sleeps between the event and now.
- **Harder / 10:** T1 "we slept since" clues | T2 earlier or later today | T3 meal and waking stories.
- **Build:** daydoors (`DOOR_EVENTS`, `DOOR_CLUES`); K-TIM-4. Answer = sorter string. id = events + clues.

### 12. Which Takes Longer? · `preschool-how-long`
- **Scene:** lanes with a friend and an activity each, empty ribbons above.
- **Friend:** Tictac holds the start flag.
- **Play:** tap the pictures in order from shortest to longest (T1: three of them). Then the ribbons grow as a replay.
- **Right / Wrong:** right, ribbons line up like stairs. Wrong, the replay shows which ribbon ends first.
- **Harder / 10:** T1 3 activities two sizes apart | T2 3 with neighbouring sizes | T3 4, one per size.
- **Build:** howlong (`LONG_THINGS`, 4 sizes); K-TIM-5. Never two of one size. Answer = ids shortest first. id = set of ids.

### 13. Race the Timer · `race-the-timer`
- **Scene:** a sand timer labelled with a picture, two or three friends each with an activity.
- **Friend:** Tictac flips the timer after Check.
- **Play:** tap every friend who will finish before the sand runs out (flag toggle), or tap "nobody".
- **Right / Wrong:** right, the race replays and flags fly. Wrong, the replay shows who was still busy.
- **Harder / 10:** T1 2 friends, sizes far apart | T2 neighbours | T3 3 friends.
- **Build:** dunerace (`RACE_THINGS`); K-TIM-5. Answer = sorted ids or `none`. id = timer + friends.

### 14. Day Stepping Stones · `preschool-days-in-order`
- **Scene:** seven stones across a pond, day tiles floating beside them.
- **Friend:** Tictac waits on the far bank.
- **Play:** tap a day tile (it speaks), tap a stone.
- **Right / Wrong:** right, a friend crosses as the week is sung. Wrong, the friend stops at the first wrong stone.
- **Harder / 10:** T1 any first day, first 3 or 4 stones given | T2 first stone only | T3 one middle stone only.
- **Build:** daystones; K-TIM-6. Widened: T1 any of 7 start days x 2 (engine had only 2 questions). Answer = seven days `0,1,...`. id = start + given.

### 15. Catch the Week Song · `week-song`
- **Scene:** notes hang from a music wire (no falling), each with a day word and a speaker.
- **Friend:** Tictac sings the days caught so far.
- **Play:** each step, tap a note to hear it, press "Catch" on the next day; six steps.
- **Right / Wrong:** right, the whole song plays. Wrong, the song stops at the first wrong note.
- **Harder / 10:** T1 2 notes, any start day, 4 days long | T2 3 notes, 6 days | T3 4 notes, caught days hidden.
- **Build:** weeksong; K-TIM-6. Widened: T1 start any of 7 days, length 4 or 5 (engine had 2 questions). Answer = days `1|2|3|4`. id = start + length + note sets.

### 16. Lily Pad Days · `preschool-day-after`
- **Scene:** seven lily pads in a ring, each with its day; the frog on one.
- **Friend:** Tictac says "Hop to the day after" (or before), with an arrow.
- **Play:** hop buttons left and right (or tap a pad), then "Check".
- **Right / Wrong:** right, the pad flowers. Wrong, the frog recites from the start pad so the neighbour is heard.
- **Harder / 10:** T1 after | T2 after or before, over the week end | T3 two days after or before, pads show words only when tapped.
- **Build:** weekday; K-TIM-7. 7 days x 2 = 14. Answer = day `0..6`. id = day + direction + step.

### 17. Torn Calendar Page · `preschool-what-day-was-it`
- **Scene:** a week strip with torn holes, scraps in a tray.
- **Friend:** Tictac found the scraps in the grass.
- **Play:** tap a scrap, tap a hole.
- **Right / Wrong:** right, tape seals the page. Wrong, the three days are read aloud in the child's order.
- **Harder / 10:** T1 hole between two pages | T2 hole beside one page | T3 a hole each side.
- **Build:** tornpage; K-TIM-7. T1 hole may be any day (engine allowed 5 only). Answer = hole days `2` or `1,3`. id = named day + shape.

---

## G1: Bell Tower Square (16)

### 18. Set the Clock · `set-the-clock-hour` (reference game)
- **Scene:** the big tower clock, minute hand resting on 12.
- **Friend:** Tictac calls the o'clock time from the ledge.
- **Play:** turn the hour hand with - / + buttons (or tap a numeral).
- **Right / Wrong:** right, the bell strikes that many times. Wrong, the child's time is written beside the asked one.
- **Harder / 10:** T1 digits ("7:00") | T2 words ("seven o'clock") | T3 a clue ("one hour after 11 o'clock").
- **Build:** clockSet grain 60; G1-TIM-1. Hour 1-12. Answer `7:00`. id = hour + clue form.

### 19. Clock Shop Fixer · `syllabus-g1-time-hour-half-hour`
- **Scene:** a shop shelf of four clocks, analogue and digital; a sign gives today's time.
- **Friend:** Tictac runs the shop.
- **Play:** tap the wrong clock, then fix it with - / + hour buttons.
- **Right / Wrong:** right, all four tick together. Wrong, the tapped clock and the sign glow side by side.
- **Harder / 10:** T1 o'clock | T2 half past | T3 the wrong one is a near miss (hour hand right, minute hand not).
- **Build:** clockRead grain 30; G1-TIM-1. Hour 1-12, minute 0 (T1) or 0/30. Answer `clock;time` e.g. `c2;7:00`. id = time + wrong position + kind.

### 20. Half Past, Please · `half-past-clock-set`
- **Scene:** the tower clock with both hands loose; hour hand between-numbers is visible.
- **Friend:** Tictac asks for a half past (or o'clock) time.
- **Play:** minute buttons jump 12 / 3 / 6 / 9; hour buttons move in half-hour steps. Both hands move separately in this game.
- **Right / Wrong:** right, a single bell for half past. Wrong, a note shows where the hour hand sits at the child's minute ("at half past, the short hand is halfway").
- **Harder / 10:** T1 digits | T2 words | T3 "half an hour after 2 o'clock".
- **Build:** clockSet grain 30; G1-TIM-2. Hour 1-12, minute 0/30 (mostly 30). Answer `3:30` only if both hands agree; otherwise `h=<hour position>;m=<minute>`. id = time + clue form.

### 21. O'clock or Half Past? · `hour-or-half-sort`
- **Scene:** a conveyor of four clock faces, two bins shaped as a full disc (o'clock) and a half disc (half past).
- **Friend:** Tictac stamps each clock.
- **Play:** tap a clock, tap a bin; then for one starred clock choose its hour.
- **Right / Wrong:** right, clocks ride into their houses. Wrong, the minute hand of each misplaced clock flashes.
- **Harder / 10:** T1 4 clocks, one of each at least | T2 hour hands near 12 | T3 6 clocks, digital mixed in.
- **Build:** clockRead grain 30; G1-TIM-2. Answer = sorter string + `;h` of the star. id = times.

### 22. Clock Snap · `clock-match-snap`
- **Scene:** four pairs of cards: an analogue face over a digital display.
- **Friend:** Tictac deals.
- **Play:** tap "Snap" on every pair that agrees (toggle), then Check. Some rounds none agree.
- **Right / Wrong:** right, snapped pairs click shut. Wrong, the disagreeing display is read aloud against its face.
- **Harder / 10:** T1 o'clock | T2 half past | T3 near misses (3:30 against hour hand at 4).
- **Build:** clockRead grain 30; G1-TIM-3. Answer = sorted pair indices or `none` (16 possibilities). id = the four pairs.

### 23. Digital Twin · `digital-twin-writer`
- **Scene:** an analogue clock beside a dark departure board with empty digits.
- **Friend:** Tictac wants the board filled.
- **Play:** number pad writes hour and minutes.
- **Right / Wrong:** right, the flaps clatter into place. Wrong, a second small face shows what was typed.
- **Harder / 10:** T1 o'clock | T2 half past | T3 half past with the hour hand halfway, plus "what will it say in one hour".
- **Build:** clockRead grain 30; G1-TIM-3. Answer `3:30`. id = time + question.

### 24. Shortest to Longest · `syllabus-g1-compares-and-orders-durations`
- **Scene:** a stone staircase up the tower.
- **Friend:** Tictac perches on the top step.
- **Play:** tap a card, tap a step (quickest at the bottom).
- **Right / Wrong:** right, the bells ring up the stairs. Wrong, ribbons grow beside each step.
- **Harder / 10:** T1 3 cards, far apart | T2 4, one per unit (blink, teeth, film, night) | T3 4 with two in minutes far apart (teeth 3 min, lunch 20 min).
- **Build:** longer/duel pool `DURATIONS`; G1-TIM-4. Compared times differ by a factor of 3 or more. Answer = ids shortest first. id = set.

### 25. Quicker or Slower Than the Song? · `race-the-sand-timer`
- **Scene:** a music box playing a one-minute song (animation and a note trail, no real timing), two shelves "quicker" (hare shape) and "slower" (snail shape).
- **Friend:** Tictac winds the box.
- **Play:** tap an activity card, tap a shelf.
- **Right / Wrong:** right, the box dancer spins. Wrong, the card shows its rough length in words.
- **Harder / 10:** T1 3 cards, very clear | T2 4 | T3 5, plus a second round type with a one-hour show instead of the song.
- **Build:** longer; G1-TIM-4. Avoid items between 30 s and 3 min against the song. Answer = sorter string. id = cards + benchmark.

### 26. Pick the Time Tool · `how-long-does-it-take`
- **Scene:** a workbench with a stopwatch, a clock and a calendar, each with its own shape.
- **Friend:** Tictac lends the tools.
- **Play:** tap one of three event cards, tap a tool; all three events per round.
- **Right / Wrong:** right, each tool starts working. Wrong, the tool shows its smallest mark (seconds, hours, days).
- **Harder / 10:** T1 clear cases (sneeze, school day, holiday) | T2 more events | T3 "how long" against "when" wording.
- **Build:** G1-TIM-5. Pool: sneeze, clap, hop 10 times, tie a shoe (stopwatch); school day, film, night, car trip (clock); holiday, plant growing, until birthday, season (calendar). Answer = sorter string. id = the three events.

### 27. Unit Shelves · `seconds-minutes-hours-sort`
- **Scene:** shelves labelled with unit words and a matching tool icon.
- **Friend:** Tictac tidies with you.
- **Play:** tap a card, tap a shelf.
- **Right / Wrong:** right, the shelves light in size order. Wrong, the misplaced card says "about 3 seconds? 3 hours?" for the chosen shelf.
- **Harder / 10:** T1 seconds, minutes, hours; 3 cards | T2 4 cards | T3 adds days and weeks, 5 cards.
- **Build:** longer/sort (`DURATIONS`); G1-TIM-5. Days/weeks pool: camping trip, school week (days); summer holiday, sunflower growing (weeks). Answer = sorter string. id = cards.

### 28. Spin the Week Wheel · `days-of-week-order`
- **Scene:** a wagon wheel with seven sockets, arrow showing the way round.
- **Friend:** Tictac sets the first day.
- **Play:** tap a day tile, tap a socket.
- **Right / Wrong:** right, the wheel rolls. Wrong, it sticks at the first wrong socket.
- **Harder / 10:** T1 any start, 3 given | T2 1 given | T3 1 given in the middle, arrow may run backwards.
- **Build:** weekday/order; G1-TIM-6. 7 starts x 2 given-patterns. Answer = seven days clockwise. id = start + given + direction.

### 29. Find Today Frame · `yesterday-today-tomorrow`
- **Scene:** a week strip with a sliding three-window frame (yesterday, today, tomorrow).
- **Friend:** Tictac tells the story: "Tomorrow is Friday. We swim."
- **Play:** slide the frame left/right; Check the middle window.
- **Right / Wrong:** right, the window shutters open. Wrong, the story word is placed on the window and shows it sits one off.
- **Harder / 10:** T1 tomorrow is X | T2 also yesterday was X | T3 "the day after tomorrow is X".
- **Build:** weekday/any; G1-TIM-6. 7 days x 3 clue kinds. Answer = today `0..6`. id = day + clue.

### 30. Missing Month Pads · `syllabus-g1-months-and-seasons`
- **Scene:** a winding garden path of month pads, some blank; at T3 season stones beside.
- **Friend:** Tictac hops the path.
- **Play:** tap a name tile, tap a blank pad.
- **Right / Wrong:** right, each pad grows its season plant (shape + colour). Wrong, the months are read in order up to the slip.
- **Harder / 10:** T1 one gap in 4 pads | T2 two gaps in 6, over December | T3 three gaps plus one season stone for a middle month.
- **Build:** month/order, season; G1-TIM-7. 12 starts. Season stones only for January, April, July, October (northern meteorological seasons). Answer = names in gap order `3,5`. id = start + gaps.

### 31. Year Wheel · `year-wheel-builder`
- **Scene:** a round year clock in twelve slices.
- **Friend:** Tictac paints the seasons.
- **Play:** place the missing month tiles round the wheel; then tap a season paint and a three-month arc.
- **Right / Wrong:** right, the wheel turns through the year. Wrong, slices that break the order stay blank.
- **Harder / 10:** T1 3 tiles missing, one season | T2 5 tiles, two seasons | T3 7 tiles, all four seasons.
- **Build:** month/order; G1-TIM-7. Meteorological arcs (Dec-Feb winter ...), shown on a small legend of picture months. Answer = months in gap order + `;season:arc`. id = gaps + season.

### 32. Calendar Treasure · `calendar-treasure-dates`
- **Scene:** a treasure map drawn as a month page.
- **Friend:** Tictac reads the clue.
- **Play:** tap a square to dig; Check.
- **Right / Wrong:** right, a chest opens. Wrong, the column and row of the dug square are named back.
- **Harder / 10:** T1 "the 12th" then name nothing else | T2 "the second Friday" | T3 "the Tuesday after the 9th", "the last Sunday".
- **Build:** calendar; G1-TIM-8. Month length 28-31, first weekday random. Answer = date. id = month shape + clue.

### 33. Date Detective · `syllabus-g1-finds-date-on-calendar`
- **Scene:** a month page with one stamped square; weekday headings.
- **Friend:** Tictac with a magnifier.
- **Play:** tap the weekday heading that names it. At T2-T3 the stamp is not shown: the case says the date number.
- **Right / Wrong:** right, the case file stamps shut. Wrong, a finger runs up the chosen column and shows its dates.
- **Harder / 10:** T1 date 2-8 | T2 2-15 | T3 2-28, headings hidden on the grid and offered as tiles (count from the 1st).
- **Build:** calendar/weekdayOf; G1-TIM-8. Answer = day `0..6`. id = first weekday + date.

---

## G2: Chronia Station (18)

### 34. Station Master · `chronia-station-clock-g2` (move to the frame)
- **Scene:** platform with a big clock, a dark departure board and a waiting train.
- **Friend:** Tictac is the station guard.
- **Play:** set the board's hour and minutes with ▲ / ▼, send the train.
- **Right / Wrong:** right, the train leaves. Wrong, a small face shows the board's time beside the big clock; the three old hints stay (hour hand first, fives, hands swapped).
- **Harder / 10:** T1 o'clock and half past | T2 quarters | T3 five minutes.
- **Build:** already a standalone game in world `chronia`, variant `noon`, own code, emoji opening screen. Rebuild on the frame, variant `g2`; keep title, idea and hint strings. G2-TIM-2. Answer `4:35`. id = time.

### 35. Quarter Clock Match · `quarter-clock-match`
- **Scene:** four clock faces on the ticket counter, four word tickets.
- **Friend:** Tictac mixed the tickets.
- **Play:** tap a ticket, tap a clock (all face up, no memory flipping).
- **Right / Wrong:** right, tickets are punched. Wrong, each wrong pair's minute hand lights its quarter.
- **Harder / 10:** T1 o'clock, half past | T2 adds quarter past | T3 quarter to with near hours.
- **Build:** clockRead grain 15; G2-TIM-1. Words via `F.say`. Answer = sorter `t1:c3,...`. id = four times.

### 36. Build the Quarter · `set-the-clock-quarter`
- **Scene:** an empty clock face and two trays: hour-hand tiles and minute-hand tiles.
- **Friend:** Tictac says "quarter to five".
- **Play:** pick one hour-hand picture (just before 4 / on 4 / just before 5 / on 5 ...) and one minute-hand picture.
- **Right / Wrong:** right, the clock ticks on. Wrong, the built clock is read back in words.
- **Harder / 10:** T1 o'clock, half past | T2 quarter past | T3 quarter to, hour distractors on both sides.
- **Build:** clockSet grain 15; G2-TIM-1. 4 x 4 tiles (planned "hour hand shown" version had only 4 possible answers). Answer `4:45` from the tiles (hour tile carries its quarter position; a mismatch gives `h=..;m=..`). id = time.

### 37. Who Read It Wrong? · `syllabus-g2-time-five-minutes-quarter-hour`
- **Scene:** a station clock and three travellers, each with a speech ticket.
- **Friend:** Tictac asks who will miss the train.
- **Play:** tap the wrong reader, then fix that ticket with hour and minute steppers.
- **Right / Wrong:** right, all board. Wrong, the clock highlights the hand the child's correction disagrees with.
- **Harder / 10:** T1 quarters | T2 fives, words and digits mixed | T3 traps: hands swapped, next hour.
- **Build:** clockRead grain 5; G2-TIM-1 and 2 and 3. Answer `p2;4:35`. id = time + wrong reading + position.

### 38. Snail Counts Fives · `count-fives-clock`
- **Scene:** a clock face with a snail at 12.
- **Friend:** Tictac cheers the snail.
- **Play:** tap numerals in turn (the snail moves; no numbers spoken or shown), stop at the minute hand, type the minutes.
- **Right / Wrong:** right, the fives appear round the rim. Wrong, the fives appear up to what the child typed.
- **Harder / 10:** T1 quarters | T2 any five | T3 type the whole time (hour and minutes).
- **Build:** clockSet grain 5; G2-TIM-2. Minutes 5-55. Answer `25` (T1-T2) or `3:25`. id = time.

### 39. Which Clock Is Later? · `read-the-minute-hand`
- **Scene:** three platform clocks, a sign "this morning".
- **Friend:** Tictac wants the trains in order.
- **Play:** tap the clocks from earliest to latest.
- **Right / Wrong:** right, trains leave in turn. Wrong, a morning strip places the three times.
- **Harder / 10:** T1 quarters, different hours | T2 fives | T3 four clocks, two in the same hour.
- **Build:** clockRead grain 5; G2-TIM-2. All between 1:00 and 11:55 of one morning, so order is unambiguous. Answer = clock ids in order. id = times.

### 40. a.m. or p.m.? · `am-or-pm-day-sort`
- **Scene:** a day ribbon split at noon: sunrise side (a.m.), afternoon side (p.m.); each event card shows its clock time.
- **Friend:** Tictac flies from midnight to midnight.
- **Play:** tap an event, tap a half.
- **Right / Wrong:** right, the sun crosses the ribbon. Wrong, the misplaced card shows the sky at that time.
- **Harder / 10:** T1 4 everyday events | T2 5 | T3 6, with the same clock time on both sides ("7:00 breakfast", "7:00 bedtime story").
- **Build:** partOfDay/ampm (`EVENTS`); G2-TIM-3. Give each event a time; drop vague night items (stars, moon, dream) and any noon/midnight. French bins: "avant midi" / "après midi". Answer = sorter. id = events + times.

### 41. Alarm Maker · `digital-analogue-match`
- **Scene:** a bedside alarm clock and a story card with a small analogue picture at T1.
- **Friend:** Tictac must be woken for his jobs.
- **Play:** steppers for hour and minutes, two-way a.m./p.m. switch (starts unset).
- **Right / Wrong:** right, the alarm rings. Wrong, the alarm rings in the sky of the time set.
- **Harder / 10:** T1 quarters | T2 fives | T3 "twenty-five to five in the afternoon".
- **Build:** say; G2-TIM-3. Story pool 12 events with morning/afternoon/evening. Answer `4:35 pm`. id = event + time.

### 42. Fill the Year Jar · `how-many-in-a-year`
- **Scene:** a glass jar with a unit label, a tray of smaller unit tokens (singles and bundles).
- **Friend:** Tictac holds the lid.
- **Play:** add and remove tokens; the jar shows tokens, never a count.
- **Right / Wrong:** right, the lid screws on. Wrong, the tokens line up in rows against the unit's picture.
- **Harder / 10:** T1 one unit (year, week, day, hour) | T2 two or three units ("3 weeks") | T3 larger (2 years in months, 4 hours in minutes with ten-tokens).
- **Build:** convert/basic; G2-TIM-4. Exact facts only: 12 months, 7 days, 24 h, 60 min, 60 s, 365 days in a common year; n = 1-4 gives over 20 questions. Answer = the count. id = unit pair + n.

### 43. Fix the Time Fact · `syllabus-g2-days-weeks-months-counts`
- **Scene:** a painted shop sign with one wrong number on a dial.
- **Friend:** Tictac holds the brush.
- **Play:** spin the number with -1 / +1 / -10 / +10.
- **Right / Wrong:** right, the sign swings proudly. Wrong, the sign is drawn with that many marks next to a calendar or clock.
- **Harder / 10:** T1 single facts | T2 n of a unit ("2 weeks have 12 days") | T3 month lengths and "a common year".
- **Build:** convert/basic + month/days; G2-TIM-4 and 5. Start value always wrong. February is "in a common year". Answer = number. id = fact.

### 44. Time Unit Ladder · `time-unit-ladder`
- **Scene:** a ladder: weeks, days, hours, minutes, seconds (two or three rungs per round).
- **Friend:** Tictac climbs down as the child goes.
- **Play:** on each rung pick the machine (x7, x24, x60) then type the new amount.
- **Right / Wrong:** right, he lands. Wrong, the rung shows groups ("2 groups of 7").
- **Harder / 10:** T1 one step, amount 2-4 | T2 one step, up to 9 | T3 two steps (1 week = hours; 2 h = seconds is out: keep results under 1000).
- **Build:** unitOrder/convert; G2-TIM-4, also reused in G3-TIM-7 and G5-TIM-1. Answer `14` or `7;168`. id = start unit + n + steps.

### 45. Finish the Month · `days-in-each-month`
- **Scene:** a month page with the last days torn off; the month name on top (and a year note for February).
- **Friend:** Tictac brings day tiles.
- **Play:** add or remove tiles one at a time; no total shown, numbers appear after Check.
- **Right / Wrong:** right, the page turns. Wrong, the knuckle strip names the month's length group.
- **Harder / 10:** T1 April, June, September, November and January | T2 all 31/30 months | T3 February, common or leap year stated.
- **Build:** month/days; G2-TIM-5. Page stops at day 20-26. Answer = last day number. id = month + year kind + stop.

### 46. Knuckle Months · `month-length-rhyme`
- **Scene:** two fists with knuckles (31) and dips; months under them.
- **Friend:** Tictac taps with his wing.
- **Play:** step along the knuckles with a button, naming months; then choose 31, 30 or 28/29 for the asked months.
- **Right / Wrong:** right, the knuckles light in turn. Wrong, the walk replays to the asked month.
- **Harder / 10:** T1 one month, months labelled | T2 two months, unlabelled | T3 three months, or "which month after May has 30 days".
- **Build:** month/daysSort; G2-TIM-5. Answer = sorter `3:d30,...`. id = months.

### 47. Hour Hop Line · `hour-hop-line`
- **Scene:** platform stones marked with whole hours, start and end clocks.
- **Friend:** Tictac hops beside the frog.
- **Play:** "hop" and "back" move the frog; then type how many hours (no hop counter).
- **Right / Wrong:** right, hop numbers appear. Wrong, the arcs are numbered for the child's count so the gap shows.
- **Harder / 10:** T1 1-3 h | T2 1-4 | T3 1-5, passing 12.
- **Build:** duration/hour keypad; G2-TIM-6. Start 1-8. Answer = hours. id = start + k.

### 48. Where Does It End? · `how-long-timeline`
- **Scene:** a timeline of whole hours with a start flag and a story ticket.
- **Friend:** Tictac carries the end flag.
- **Play:** - / + moves the end flag; no jump counter.
- **Right / Wrong:** right, the story plays along the line. Wrong, hop arcs count the child's span.
- **Harder / 10:** T1 1-3 h | T2 1-4 | T3 1-5, passing 12.
- **Build:** duration/hour; G2-TIM-6. Answer = end `H:00`. id = start + k + story.

### 49. When Did It Start? · `syllabus-g2-finds-durations-in-whole-and-half-hours`
- **Scene:** a clock showing the end time, a ticket with the length.
- **Friend:** Tictac missed the start and wants to know when.
- **Play:** wind the clock back with "-1 h" and "-30 min" (and forward), Check.
- **Right / Wrong:** right, the scene rewinds. Wrong, the clock runs forward from the child's start for the length and misses the end.
- **Harder / 10:** T1 whole hours | T2 half hours | T3 up to 3 h, passing 12.
- **Build:** duration/half; G2-TIM-6 and 7. Lengths 30-180 min. Answer `H:MM`. id = end + length.

### 50. Half-Hour Train Trip · `half-hour-train-trip`
- **Scene:** departure and arrival clocks, a gap of track.
- **Friend:** Tictac drives.
- **Play:** lay 1 h and half-hour pieces (pieces fit any length, the gap does not show how many); then choose the total.
- **Right / Wrong:** right, the train runs. Wrong, the train runs the child's track and stops short or past the station clock.
- **Harder / 10:** T1 30-120 min | T2 to 150 | T3 to 180.
- **Build:** duration/half; G2-TIM-7. Start 1:00-9:30. Answer = minutes. Track is drawn without scale marks. id = from + to.

### 51. Fit the Lesson Gap · `lesson-timetable-gap`
- **Scene:** a school timetable board with an empty slot between two times.
- **Friend:** Tictac rings the school bell.
- **Play:** choose one or two lesson cards (lengths 30 min, 1 h, 1 h 30) that fill the gap exactly.
- **Right / Wrong:** right, the day runs on. Wrong, the lessons are laid on a half-hour strip showing overlap or hole.
- **Harder / 10:** T1 one card of 3 | T2 one of 4 | T3 two cards of 5 (any exact pair counts).
- **Build:** duration/half; G2-TIM-7. Answer = total minutes of the chosen cards. id = gap times + cards.

---

## G3: Clockmaker's Lane (11)

### 52. Minute Hunt · `clock-minute-hunt`
- **Scene:** a workshop clock under a magnifying lens.
- **Friend:** Tictac calls "23 minutes past 6".
- **Play:** minute buttons -5, -1, +1, +5; the hour hand follows.
- **Right / Wrong:** right, the clock starts ticking. Wrong, the child's clock is read in words beside the request.
- **Harder / 10:** T1 fives | T2 any minute "past" | T3 "to" times.
- **Build:** clockSet grain 1; G3-TIM-1. Answer `6:23`. id = time + wording.

### 53. Time Sentence Builder · `syllabus-g3-tells-time-to-minute-converts-12-24`
- **Scene:** a clock above an empty wooden sentence rail.
- **Friend:** Tictac lost his words.
- **Play:** tap tiles into slots: minutes, "past"/"to", hour. French rail: hour, "heures", minutes or "moins" minutes.
- **Right / Wrong:** right, the sentence is read aloud. Wrong, a second clock shows the child's sentence.
- **Harder / 10:** T1 past, fives | T2 past, any minute | T3 to.
- **Build:** clockRead grain 1; G3-TIM-1 and 3. Tiles include 2 distractors per slot. Answer = the time the sentence means `H:MM`. id = time.

### 54. Museum Clock Repair · `roman-face-clock`
- **Scene:** an old museum clock with blank plates.
- **Friend:** Tictac holds the fallen numerals.
- **Play:** tap a numeral tile, tap its place; then read the hands with hour and minute steppers.
- **Right / Wrong:** right, the museum doors open. Wrong, the numerals count round in order and stop at the misplaced one.
- **Harder / 10:** T1 3 plates missing, o'clock | T2 5, half and quarter | T3 7, fives.
- **Build:** romanClock; G3-TIM-2 (competency reads-roman-numerals-to-100). I-XII, IV written IV. Answer `IV:4,IX:9;3:15` (tiles:places, then time). id = missing set + time.

### 55. Secret Door Keypad · `time-match-three-ways`
- **Scene:** a round door with a brass keypad.
- **Friend:** Tictac is the voice of the door.
- **Play:** words (spoken and written) → type the digital time; at T3 also set a small clock face.
- **Right / Wrong:** right, the door swings. Wrong, the door says the child's time in words.
- **Harder / 10:** T1 quarter words | T2 fives, past and to | T3 any minute, plus the clock.
- **Build:** say; G3-TIM-3. Answer `7:35` (or `7:35;7:35`). id = time.

### 56. Shade the Slice · `clock-jump-line`
- **Scene:** a clock with a start hand and an end hand in one hour.
- **Friend:** Tictac brings a pot of paint.
- **Play:** paint five-minute or one-minute slices from start to end; then type the minutes (no counter).
- **Right / Wrong:** right, the wedge becomes a pie for the baker. Wrong, the wedge the typed number would make is drawn over.
- **Harder / 10:** T1 from a multiple of 5, length 5-30 | T2 to 55 | T3 any minutes.
- **Build:** duration/min; G3-TIM-4. h 1-11, start 0-24, length 5-55, never past :59. Answer = minutes. id = from + to.

### 57. Sweep the Show · `syllabus-g3-calculates-duration-within-hour`
- **Scene:** a puppet theatre with a clock.
- **Friend:** Tictac gives the show's length.
- **Play:** move the minute hand forward with +1 / +5 (a wedge grows, no number), Check where it stops.
- **Right / Wrong:** right, the curtain falls on time. Wrong, the wedge is measured and labelled with the child's length.
- **Harder / 10:** T1 lengths in fives, 5-25 | T2 to 45 | T3 any minute, up to the next o'clock.
- **Build:** duration/min; G3-TIM-4 and 6. Within one hour. Answer = end `H:MM`. id = start + length.

### 58. Which Lasts Longer? · `timeline-across-the-hour`
- **Scene:** two bars on a timeline with an o'clock line, only end times labelled.
- **Friend:** Tictac runs two buses.
- **Play:** type each bar's minutes, then tap the longer one (or "same"). Bars are drawn equal in width until Check.
- **Right / Wrong:** right, the bars stretch to scale. Wrong, each bar splits at the hour.
- **Harder / 10:** T1 multiples of 10 | T2 of 5 | T3 any minute, sometimes equal.
- **Build:** duration/cross; G3-TIM-5. Start h:30-h:50, end (h+1):10-:40. Answer `a;b;longer` (`30;40;b`). id = four times.

### 59. Show Board Fixer · `when-does-it-end`
- **Scene:** a cinema board with three columns: start, length, end; one cell per row blank.
- **Friend:** Tictac has the chalk.
- **Play:** steppers in each blank cell.
- **Right / Wrong:** right, the marquee lights. Wrong, the row is drawn as a timeline with the child's value.
- **Harder / 10:** T1 1 row, find the end | T2 2 rows, find the start | T3 3 rows mixed, crossing the hour, 30-70 min.
- **Build:** endTime; G3-TIM-6 (competency calculates-duration-within-hour). Answer = blanks in row order `4:15;2:50`. id = rows.

### 60. Time Balance · `syllabus-g3-converts-hours-minutes-seconds`
- **Scene:** a brass balance with a sealed latch: it stays level-locked until Check.
- **Friend:** Tictac weighs time.
- **Play:** load weights of 60 (and 10, 1) of the smaller unit.
- **Right / Wrong:** right, the latch opens and the pans sit level. Wrong, the latch opens and the heavier side drops.
- **Harder / 10:** T1 1-3 min or h | T2 2-6, plus "2 min 10 s" | T3 2-9 mixed amounts.
- **Build:** convert/big (seconds-minutes-hours only here, not days); G3-TIM-7. Answer = smaller-unit total. id = amount + units.

### 61. Four-Year Trail · `leap-year-detective`
- **Scene:** stepping stones of years through a garden; a plaque: "Leap years come every 4 years; a year ending in 00 only if it divides by 400."
- **Friend:** Tictac's cousin has a birthday on 29 February.
- **Play:** among six year stones tap every leap year, Check.
- **Right / Wrong:** right, flowers on the leap stones. Wrong, the division by 4 (and 100, 400) is shown for one wrong stone.
- **Harder / 10:** T1 2008-2032, one known leap year marked, count in fours | T2 1996-2048 | T3 includes 1900, 2000, 2100.
- **Build:** leap; G3-TIM-8 (non-gating). Answer = leap years sorted `2024,2028`. id = six years.

### 62. February Night Watch · `calendar-day-count`
- **Scene:** a night tower with three lanterns, each showing a year.
- **Friend:** Tictac keeps watch on 28 February.
- **Play:** for each lantern choose "29 February" or "1 March" (8 combinations); at T3 also type that year's number of days.
- **Right / Wrong:** right, dawn comes. Wrong, the calendar page of that year opens.
- **Harder / 10:** T1 2020-2032 | T2 1996-2040 | T3 adds 1900, 2100, 2000 and the days total.
- **Build:** calendar/daysYear; G3-TIM-8. Answer `29,1,1` (+`;366`). id = three years.

---

## G4: Timetable Junction (12)

### 63. Twin Dial Setter · `clock-twins-match`
- **Scene:** two dials in the signal box: a 12-hour one with a sun/moon window, a blank 24-hour one.
- **Friend:** Tictac wires them.
- **Play:** set the 24-hour display with hour and minute steppers.
- **Right / Wrong:** right, the lamps match. Wrong, the 24-hour day strip shows where the child's time falls.
- **Harder / 10:** T1 :00/:30 | T2 quarters, afternoons | T3 fives, with 12:xx a.m. and p.m.; reverse direction.
- **Build:** twelve24; G4-TIM-1. Answer `HH:MM` or `H:MM am|pm`. id = time + direction.

### 64. Which Rule Applies? · `syllabus-g4-converts-12-hour-and-24-hour-times`
- **Scene:** mail sacks at the sorting table: "same", "+12", "-12", "midnight / noon".
- **Friend:** Tictac tips the letters.
- **Play:** tap a time card, tap a sack; then write the converted form of the starred card.
- **Right / Wrong:** right, sacks roll to the train. Wrong, the misplaced card is run through the sack's rule and the result looks odd.
- **Harder / 10:** T1 4 cards, 12→24 | T2 5, both directions | T3 6, with 00:15, 12:15.
- **Build:** twelve24; G4-TIM-1. Rule is stated by direction: +12 only 1-11 p.m.; -12 only 13:00-23:59; midnight hour (00:xx/12:xx a.m.) and noon hour go to the special sack; rest same. Answer = sorter + `;HH:MM`. id = cards.

### 65. Fill the Timetable · `syllabus-g4-reads-timetables-and-plans-journeys`
- **Scene:** a bus board with empty flaps.
- **Friend:** Tictac has the flap letters.
- **Play:** number pad fills the blank cells.
- **Right / Wrong:** right, the flaps flip. Wrong, the gaps are written between the child's neighbouring times.
- **Harder / 10:** T1 one blank, gap 10/15/30 | T2 two blanks, gap 5-25, over the hour | T3 three blanks, two stops, find gap and ride time.
- **Build:** timetable/gap; G4-TIM-2 and 3. Start 07:00-15:55. Answer = blanks in order `08:15;08:45`. id = start + gap + blanks.

### 66. Row and Column Finder · `timetable-lookup-cards`
- **Scene:** a grid: stops down the side, three or four buses across.
- **Friend:** Tictac asks "When does the 14:25 from the station reach the harbour?"
- **Play:** buttons pick the row and the column (highlighters), Check the crossing cell.
- **Right / Wrong:** right, the bus pulls in. Wrong, the chosen row and column names are read back.
- **Harder / 10:** T1 3 x 3 | T2 4 x 4 | T3 question runs backwards ("which bus gets to the museum by 15:00?").
- **Build:** timetable/lookup; G4-TIM-2. Rides 10-100 min in fives. Answer = cell time `HH:MM`. id = board + question.

### 67. Who's Late? · `plan-my-trip`
- **Scene:** the school gate with an 08:30 bell, friends with tickets (arrival and walk minutes).
- **Friend:** Tictac is the bell ringer.
- **Play:** tap a friend, tap "on time" or "late".
- **Right / Wrong:** right, the bell rings and they file in. Wrong, that friend's walk is drawn on a timeline to the bell.
- **Harder / 10:** T1 3 friends, walk in tens | T2 4, fives | T3 4, one exactly on the bell, bell time varies.
- **Build:** timetable/plan; G4-TIM-3. Exactly on the bell counts as on time (stated). Answer = sorter. id = tickets.

### 68. Latest Train Catcher · `connection-catcher`
- **Scene:** a deadline sign, a walk bar, three or four trains on the board.
- **Friend:** Tictac must be at the concert.
- **Play:** tap the latest train that still works (tickets also show ride time at T3). A walk slider is a free scratch tool with no result shown.
- **Right / Wrong:** right, he arrives. Wrong, his arrival is shown against the deadline.
- **Harder / 10:** T1 walk 10 | T2 walk 5-25 | T3 add ride time and change time.
- **Build:** timetable/connect; G4-TIM-3. Always one train exactly right, one just too late. Answer = train departure `HH:MM`. id = deadline + walk + trains.

### 69. Chain the Hops · `elapsed-time-number-line`
- **Scene:** a track timeline from start to end.
- **Friend:** Tictac hops it.
- **Play:** choose arcs (to the next hour, +1 h, +10 min, +5 min, +1 min) to reach the end; then type the total.
- **Right / Wrong:** right, the train follows the arcs. Wrong, arcs are labelled and added one under another.
- **Harder / 10:** T1 cross one hour, tens | T2 1-2 hours | T3 up to 4 hours, any fives.
- **Build:** duration/cross; G4-TIM-4. Answer = minutes (pad shows h and min fields). id = from + to.

### 70. Guess the Gap · `finish-time-finder`
- **Scene:** two clocks, an estimate ruler (not judged) and a tray of hour and minute blocks.
- **Friend:** Tictac guesses too, out loud, after you.
- **Play:** drag or step the guess (optional), then stack blocks to the exact gap; no running total.
- **Right / Wrong:** right, guess and answer are compared kindly. Wrong, the blocks are laid from the start clock and miss the end.
- **Harder / 10:** T1 whole quarters | T2 fives | T3 up to 5 h.
- **Build:** endTime/duration; G4-TIM-4. Answer = minutes. id = from + to.

### 71. Round the Midnight Ring · `night-train-duration`
- **Scene:** a 24-hour ring with departure and arrival pins, midnight at the top with a moon.
- **Friend:** Tictac rides the night train.
- **Play:** step the arc from departure to arrival, then type hours and minutes.
- **Right / Wrong:** right, the sleeper arrives. Wrong, the ring splits into "to midnight" and "after midnight".
- **Harder / 10:** T1 1-2 h 30 | T2 to 4 h | T3 to 5 h 15, odd minutes (40, 45).
- **Build:** duration/midnight; G4-TIM-5. Start 20:00-23:45. Answer = minutes. id = from + to.

### 72. Midnight Mix-Up · `syllabus-g4-calculates-durations-crossing-hours-midnight`
- **Scene:** a notebook with a friend's three working steps for a night trip.
- **Friend:** Tictac found a mistake somewhere.
- **Play:** tap the wrong step, type its correct value.
- **Right / Wrong:** right, the page gets a gold pin. Wrong, a timeline under the step checks the child's value.
- **Harder / 10:** T1 evening to midnight step wrong | T2 after-midnight step | T3 the final sum wrong (60 min carried badly).
- **Build:** duration/midnight; G4-TIM-5 (also G3-TIM-5 in the catalogue). Exactly one step is wrong; later steps follow from it. Answer `2;45`. id = times + wrong step.

### 73. Row Hopper · `calendar-jump`
- **Scene:** a month page, a frog on a date.
- **Friend:** Tictac says "in 3 weeks".
- **Play:** hop down rows with a button (next month page slides in), then pick the date number on a pad and the month.
- **Right / Wrong:** right, the frog splashes. Wrong, +7 is written beside each row hopped.
- **Harder / 10:** T1 1-2 weeks same month | T2 1-3 weeks over month end | T3 also "weeks ago".
- **Build:** calendar/jump; G4-TIM-6. Month lengths exact, February of a common year. Answer `day;month`. id = date + weeks + direction.

### 74. Weekly Club Dates · `syllabus-g4-uses-calendar-date-weeks-ahead`
- **Scene:** a row of club tickets, some blank.
- **Friend:** Tictac prints tickets.
- **Play:** type the missing dates; choose the month where it changes.
- **Right / Wrong:** right, tickets are torn off. Wrong, a mini calendar shows the typed date's weekday.
- **Harder / 10:** T1 one blank forward | T2 two blanks over a month end | T3 blank before the first shown (subtract).
- **Build:** calendar/weeksAhead; G4-TIM-6. Answer `3:6,10:6` (day:month) in order. id = first date + blanks.

---

## G5: Sky Harbour (11)

### 75. Pick the Machine · `syllabus-g5-converts-seconds-minutes-hours-days-years`
- **Scene:** a crane feeding crates through machines ×60, ×24, ×7, ×12, ×365 and ÷.
- **Friend:** Tictac is the harbour master.
- **Play:** choose a machine (two in a row at T3), then type what comes out.
- **Right / Wrong:** right, the crate ships. Wrong, the machine shows one unit going through.
- **Harder / 10:** T1 one step up, 2-4 | T2 up and down, 2-9 | T3 two steps.
- **Build:** convert/big (all units); G5-TIM-1. Common year of 365 days, divisions exact. Answer = result. id = amount + units.

### 76. Slice the Hour Pie · `decimal-hours-converter`
- **Scene:** hour pies cut in 4 or 10 slices.
- **Friend:** Tictac serves slices.
- **Play:** shade slices to match "1.25 h", then type the minutes.
- **Right / Wrong:** right, the pies are served. Wrong, each slice is labelled with its minutes.
- **Harder / 10:** T1 0.5, 1.5, 2 | T2 quarters | T3 tenths (0.1 h = 6 min).
- **Build:** convert/decimal; G5-TIM-2. French `1,25 h`. Answer = minutes. id = hours.

### 77. Pour the Minutes · `minutes-to-hours-and-minutes`
- **Scene:** a tank of minutes and empty jugs of 60.
- **Friend:** Tictac works the tap.
- **Play:** add jugs, then type the leftover (the tank has no level marks); T3 also the decimal when exact.
- **Right / Wrong:** right, jugs go to the shelf. Wrong, jugs fill from the pile and overflow or run short.
- **Harder / 10:** T1 62-110 | T2 to 180 | T3 to 300.
- **Build:** convert/mixed; G5-TIM-2. Multiples of 5. Answer `h;m` (`2;15`). id = minutes.

### 78. Stop to Stop · `journey-duration-calculator`
- **Scene:** a coastal route with five stops and arrival times.
- **Friend:** Tictac wants a ride of exactly 45 minutes.
- **Play:** tap two stops.
- **Right / Wrong:** right, the tram runs that leg lit. Wrong, the chosen leg's length is shown.
- **Harder / 10:** T1 one hour | T2 crossing hours | T3 target as `1 h 35` or `0.75 h`.
- **Build:** timetable/trip; G5-TIM-3. Any pair with the target counts. Answer = minutes of the chosen pair. id = times + target.

### 79. Case of the Wrong Time · `timetable-detective`
- **Scene:** a case board: rows of departure, arrival, stated length.
- **Friend:** Tictac with a magnifier.
- **Play:** tap the faulty row, type the correct length.
- **Right / Wrong:** right, case closed. Wrong, the tapped row is walked on a timeline.
- **Harder / 10:** T1 3 rows | T2 4 rows, over the hour | T3 5 rows, over midnight, slip of 40 (100-minute hour).
- **Build:** timetable/trip; G5-TIM-3. Exactly one wrong row. Answer `3;85`. id = rows.

### 80. Midnight Express Builder · `overnight-train-planner`
- **Scene:** a timeline that wraps past midnight, leg and wait blocks in the order given.
- **Friend:** Tictac is the conductor.
- **Play:** place the blocks, then set the arrival time.
- **Right / Wrong:** right, the express arrives under stars. Wrong, the blocks run to the typed time and do not fit.
- **Harder / 10:** T1 one leg + one wait | T2 two legs | T3 three legs.
- **Build:** endTime cross; G5-TIM-4. Start 20:00-23:45, legs 30-120 min, waits 10-30. Answer `HH:MM`. id = start + blocks.

### 81. Catch the Connection · `syllabus-g5-plans-multi-leg-journey-timetables`
- **Scene:** two platforms and a changeover bench; the wait is missing.
- **Friend:** Tictac holds the second train.
- **Play:** choose which second train to take from three, then type the wait and the final arrival.
- **Right / Wrong:** right, the doors close. Wrong, a walk across the station shows the train already gone or the wait too long.
- **Harder / 10:** T1 same hour | T2 over the hour, change needs 5 min | T3 over midnight, "soonest possible" among trains.
- **Build:** timetable/connect+trip; G5-TIM-4. The goal states "take the first train you can". Answer `wait;HH:MM`. id = legs.

### 82. Linked Clocks · `syllabus-g5-handles-time-zone-differences`
- **Scene:** two town clocks joined by a rope bridge tagged "+3 h".
- **Friend:** Tictac calls his cousin across the sea.
- **Play:** set the second clock (24-hour) with steppers, and pick "same day / next day / day before".
- **Right / Wrong:** right, both bells ring. Wrong, a 24-hour strip shows the jump made.
- **Harder / 10:** T1 1-3 h, same day | T2 to 6 h, both ways | T3 to 9 h, half hours, over midnight.
- **Build:** zone; G5-TIM-5. Invented towns with stated differences (no summer time). Answer `HH:MM;0|1|-1`. id = time + difference.

### 83. Sunrise Around the World · `world-clock-sun-map`
- **Scene:** an island map with the sun on one side; four towns with their offsets from Chronia.
- **Friend:** Tictac flies east to west.
- **Play:** given the Chronia time, tap towns from earliest local time to latest; then type one town's time.
- **Right / Wrong:** right, the windows light in order. Wrong, each town shows its offset added step by step.
- **Harder / 10:** T1 3 towns | T2 4 | T3 offsets up to 9 h, both signs.
- **Build:** zone; G5-TIM-5. All times within the same calendar day. Answer `b,c,a;HH:MM`. id = offsets + time.

### 84. Call Window Slider · `schedule-the-call`
- **Scene:** two stacked 24-hour day bars with bed icons on sleeping hours (21:00-07:00).
- **Friend:** Tictac wants to phone without waking anyone.
- **Play:** slide a marker hour by hour on the home bar (the other town's time is not shown).
- **Right / Wrong:** right, both owls pick up. Wrong, the other bar's time lights up and a sleeper stirs.
- **Harder / 10:** T1 difference 1-3 | T2 to 6 | T3 to 9, plus "not during school 09:00-15:00".
- **Build:** zone; G5-TIM-6. judge() accepts every valid hour; a window always exists. Answer = home hour `HH:00`. id = difference + limits.

### 85. Hour Gap Ruler · `time-difference-ruler`
- **Scene:** two town clocks with their weekday, a ruler of hours between.
- **Friend:** Tictac stretches the ruler.
- **Play:** step the ruler end, choose which town is ahead.
- **Right / Wrong:** right, the ruler snaps. Wrong, the ruler's length is added to the first clock and shown not to match.
- **Harder / 10:** T1 1-3 h | T2 to 6, half hours | T3 to 11, days differ.
- **Build:** zone; G5-TIM-6. Difference at most 11 h so "ahead" is unambiguous. Answer `gap in minutes;a|b`. id = two times.

---

## Check

**Maths and fairness fixes applied above (plan or engine):**
- "Stop at Half Past" (timed tap on a sweeping hand) is reflex, not maths, and unfair with reduced motion: now both hands are set.
- Yes/no or two-way questions that three tries always solve: Clock Snap (four pairs), Which Clock Is Later (order three or four), Which Takes Longer (order three or four), February Night Watch (three years), Race the Timer (multi-select).
- Too few questions for 10 rounds: week song and stepping stones (2 at tier 1), sky order (1), quarter set (4 answers), time facts (about 7). Widened.
- Engine a.m./p.m. put "night" events in p.m.: ambiguous items dropped, each event now carries a time.
- Leap years: the "every 4 years" trail breaks at 1900 and 2100: the century rule is stated and used.
- Seasons: boundary months are disputed and hemisphere-dependent: northern meteorological seasons, asked only as described.
- February is always tied to a common or leap year; "weeks in a month" never asked.
- "Later" on a 12-hour clock is ambiguous without a.m./p.m.: all times are one morning.
- Live readouts removed: year jar, month tiles, time balance, hop counter, blocks, shading, track.
- Hands must agree on real clocks; games that let them move separately say so (20, 36).

**Count:** 86 folders = 85 games (numbered 1-85 above) + `baseline-calendar-time-basics`, an old unlisted activity kept only so saved answers can be read: not converted.

**Guessable after the fixes:** sorts with 3 cards and 2 bins (K tier 1: 1 in 8 per try). Acceptable for K.

**Too alike (kept, but differ on purpose):** day-order games (14, 28), lily pads and torn page (16, 17); Sun Moon Sort, Sky Dial and Sky Clock Order (7-9); Clock Shop, Set the Clock, Half Past (18-20); Calendar Treasure and Date Detective (32, 33); Hour Hop and Where Does It End (47, 48); four time-zone games (82-85). The owner may prefer to merge some later.

**Age fit:** K day names are words, so those games lean on speech; if the browser has no voice, the child cannot play them alone. Leap years at G3 are non-gating. Time zones at G5 are "introduce" only.

**Catalogue and competency points (report only, nothing changed):**
- Wrong or coarse first `competencyIds`: many G1 games carry `hour-half-hour` (week, tool, unit games); G3 leap and calendar games carry `tells-time-to-minute-converts-12-24`; G5 timetable and zone games carry `converts-seconds-minutes-hours-days-years`; `am-or-pm-day-sort` carries `five-minutes-quarter-hour`.
- `timeline-across-the-hour` (G3) carries a G4 competency (crossing midnight).
- `syllabus-g4-calculates-durations-crossing-hours-midnight` is also listed under G3-TIM-5 (the design is G4).
- `time-unit-ladder` is reused in G3-TIM-7 and G5-TIM-1 but built with G2 ranges.
- `syllabus-g3-reads-roman-numerals-to-100` (G3-TIM-2) lives on the number-sense island, not here.
