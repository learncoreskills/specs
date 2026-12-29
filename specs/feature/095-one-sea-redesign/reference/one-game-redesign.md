# LearnCoreSkills: one game redesign

**Goal:** the site feels like one game with many worlds. A child always knows where they are and what to do next. A parent can find what they need without passing through the game.

**Based on:** a walkthrough of learncoreskills.com on 28 December 2026 (build 20261218), in a window about 600 px wide, as a new visitor, a made-up child (born 2019, Grade 2) and a parent. One full round was played, in Numeria, Grade 2, "Counting to 1,000". Other activities were not played through.

**Visual reference:** the prototype "One sea, sixteen worlds" (`one-sea-prototype.html`). Where this file and the prototype differ, follow this file.

**How to use this file:** work through the phases in order. Each item has an ID and a "Done when" list that can be checked. Keep existing activities, saved progress and URLs working throughout.

---

## 1. The concept

All math worlds are islands in one sea. The child is the captain of a boat, sails with a crew of up to five creatures, and helps the islanders. An owl guides them. The story is described in section 3.

| Today | New |
|---|---|
| Galaxy | The Math Sea (the map) |
| World | Island |
| Land / continent (a grade) | No longer a separate place; a grade setting on the island |
| Country (an activity) | Stop on the island's path |

The child sees three levels only: **Map › Island › Game**.

---

## 2. Rules for the whole game

### 2.1 One frame on every child screen

| Zone | Question it answers | Content |
|---|---|---|
| Top bar | Where am I? | Trail (Map › Island › Game) and star counter |
| Middle | The place | Map, island or game. The only zone that changes |
| Bottom bar | What next? | The owl, one short sentence, at most one yellow button |

- Top and bottom bars never move, disappear or change layout between screens.
- Each step of the trail is a button that goes back to that place. It replaces every other back link.
- The current step shows icon and name. Earlier steps can show the icon only, with an accessible label.

### 2.2 What stays the same everywhere

- Sea, sand, paper and ink colours
- Yellow, reserved for stars, progress and the main button
- Fonts, button shapes and corner sizes
- The owl, the captain's boat, the shell horn and the star
- Drawing style: flat rounded shapes, light from the left, a darker right side, a simple shadow
- Movements and sounds for right, wrong and finished

### 2.3 What a world may change

1. **One colour:** land, bar edges, question card edge and answer buttons
2. **One landmark:** on the map, in the trail, on the island and behind the game
3. **Its story:** game names, objects and characters inside the activity

A world must not have its own layout, fonts, navigation, button style or reward system.

### 2.4 Shared design tokens

```css
:root {
  --sea:   #1187a0;  /* background of every child screen */
  --deep:  #0b5f78;  /* island shadow, deep water */
  --sand:  #ffefc9;  /* island edge */
  --paper: #fffaf0;  /* bars, cards */
  --ink:   #12304a;  /* text */
  --sun:   #ffc83a;  /* stars, progress, main button ONLY */
  --sun-edge: #d99a0b;

  /* set by the current world */
  --w: #4c8df0;
  --w-dark:   color-mix(in srgb, var(--w) 72%, var(--ink)); /* shaded side */
  --w-land:   color-mix(in srgb, var(--w) 45%, #fff6da);    /* ground */
  --w-button: color-mix(in srgb, var(--w) 78%, black);      /* answers, white text */
}
```

- Headings and buttons: **Baloo 2**, 700–800. Text: **Nunito**, 500–800.
- Body text at least 16 px. Touch targets at least 44 px; answer buttons at least 72 px high.
- Corners: 22–28 px on buttons and cards. Buttons have a solid lower edge and move down when pressed.
- Check that text contrast is at least 4.5:1 for every world colour, or 3:1 for large text.

### 2.5 The sixteen worlds

| World | Topic | Colour | Landmark |
|---|---|---|---|
| Numeria | Number sense | `#4c8df0` | Bridge |
| Blockopolis | Place value | `#e8912d` | Stacked blocks |
| Operon Isles | Operations | `#ec5d57` | Plus sign |
| Zoomia | Mental fluency | `#1fb5d6` | Lightning bolt |
| Primoria | Number theory | `#9a6bf0` | Crystal |
| Fractopia | Fractions | `#c9693f` | Pizza slice |
| Proportia | Decimals, percent and ratio | `#17a58b` | Mixing bowl |
| Patternia | Patterns and algebra | `#45ad52` | Row of alternating shapes |
| Metrovia | Measurement | `#3a9ad9` | Ruler tower |
| Chronia | Time | `#7480ec` | Clock tower |
| Mintopia | Money | `#b8a03a` | Stack of coins |
| Geomeria | Shapes and angles | `#ef7a3c` | Pyramid and ball |
| Wayfinder Reach | Position and movement | `#2fa673` | Signpost |
| Chartlands | Data | `#5b7fe0` | Bar chart towers |
| Chancery | Chance | `#cf5bc4` | Die |
| Puzzleton | Problem solving | `#6f8296` | Magnifying glass |

Some colours are close to each other, so the landmark and the name must always help identify a world. Colour alone is never enough. Mintopia's mustard must stay clearly duller than the reserved yellow.

Store each world as data, for example `{ id, name, topic, colour, landmark }`. Adding a world must not need a new page layout.

### 2.6 Movement

| Moment | What moves | Time |
|---|---|---|
| Map → island | Camera zooms into the tapped island | about 0.6 s |
| Island → next island | View slides sideways, like sailing | about 0.8 s in total |
| Island → game | Game opens as a circle from the tapped stop | about 0.5 s |
| Game won | Star flies from the answer to the counter | about 1.3 s |
| After winning | Boat moves to the next stop | about 0.6 s |
| Going back | The same movement in reverse | same time |

- No blank screen or full page reload between child screens.
- With `prefers-reduced-motion`, change screens instantly and update the stars directly.
- The browser's Back button must match the trail.

---

## 3. The quest

### 3.1 The story in four sentences

Puff, a clumsy little cloud, sneezed and blew everything around the islands. The captain sails from island to island to help people. Shy creatures live on some islands and only come out when they hear a shell horn. When every creature of the sea is a friend, Puff says sorry and there is a party on the boat.

There is no villain. Nobody is hurt, and no friend is ever lost again.

### 3.2 The loop: groups of four islands

| Island in the group | Who lives there | What the child wins |
|---|---|---|
| 1st, 2nd, 3rd | An islander who needs help | One piece of the shell horn each |
| 4th (key island) | A shy creature | The creature, after a mixed review of the four islands |

Math groups:

| Group | Help an islander | Key island | Creature |
|---|---|---|---|
| 1 | Numeria, Blockopolis, Operon Isles | Zoomia | Zwip |
| 2 | Primoria, Fractopia, Proportia | Patternia | Tamtoo |
| 3 | Metrovia, Chronia, Mintopia | Geomeria | Grumbo |
| 4 | Wayfinder Reach, Chartlands, Chancery | Puzzleton | Lulune |

- **To win a shell piece:** 2 stars or more on 3 stops of the island, at the child's grade. If the grade has fewer than 3 stops, all of them. The prototype asks for one game only, to keep the demo short.
- **The review:** 8 questions, 2 from each island of the group. 6 right answers win. The prototype uses 4 questions and 3 right answers.
- **If the review is not passed:** the child keeps the horn. The owl names the island to practise, and the child can try again whenever they like.
- The suggested order is only a suggestion. All islands stay open.
- If an island has no activity at a grade, leave it out of the group for that grade.
- After the last group, a full review of the sea opens, followed by the party with Puff.

### 3.3 The captain

The child makes their own character: size, skin, hair, hair colour, clothes, glasses. More clothes can be won later.

- Built from layers, so a few drawings give many looks.
- Never ask "boy or girl?". The child simply picks a look.
- In French, use sentences that work for everyone: "On y va ?" in place of "Prêt à explorer ?".
- The look can be changed at any time, for free.

### 3.4 The creatures

The child picks one of three starters, and meets the others on key islands.

| Creature | Element | What it is | Found | Power |
|---|---|---|---|---|
| Tizon | Fire | Small ram with coal wool and a flame tail | Starter | **Burn:** removes one wrong answer |
| Plouf | Water | Narwhal | Starter | **Rinse:** replaces the question with a new one |
| Mossu | Leaf | Snail with a garden on its shell | Starter | **Sprout:** shows a tip |
| Zwip | Lightning | Beetle with lightning antennae | Zoomia | **Boost:** 10 more seconds, speed games only |
| Tamtoo | Sound | Frog with a drum belly | Patternia | **Echo:** gives a solved example |
| Grumbo | Stone | Crab made of rock and crystal | Geomeria | **Shield:** the next mistake does not count |
| Lulune | Moon | Bat with a moon on its belly | Puzzleton | **Wish:** finds an outfit after the round |

- **Five at most on board.** The others rest and can be swapped at any time. Nobody is ever removed for good.
- The two other starters can be met later, for example as the reward for finishing the first grade.
- Names must be checked for existing trademarks before launch.
- All creatures must stay original. Do not copy characters from existing games or series.

### 3.5 Growing

Each creature has **six looks, one per grade**. All of the child's creatures change when the child **finishes the quest of a grade**. Small changes and real evolutions take turns:

| Look | When | Kind of change |
|---|---|---|
| 1 | At the start | First form |
| 2 | 1 grade finished | Small change: new details on the first form |
| 3 | 2 grades finished | **Real evolution:** second form |
| 4 | 3 grades finished | Small change |
| 5 | 4 grades finished | **Real evolution:** third form |
| 6 | 5 grades finished | Small change: the complete form |

When the 6th grade level is finished, the creature keeps its complete form and the whole crew gets a big final party.

The details added by the small changes:

| Creature | Small change |
|---|---|
| Tizon | Little flames in its wool |
| Plouf | Pale spots and bubbles |
| Mossu | Red mushrooms |
| Zwip | Glowing stripes and sparks |
| Tamtoo | Dark spots and music notes |
| Grumbo | Pink crystals and cracks |
| Lulune | Stars on its wings |

- A small change uses the same drawing with details on top and a slightly bigger size. So 3 main drawings and 1 set of details give 6 looks.
- A real evolution changes the outline, so a child can see it even in shadow.
- The power stays the same. Growing never makes the game easier.
- Growth follows what the child has finished, not age or school grade. A child who starts at Grade 4 also sees the small forms first.
- Creatures never shrink, even if the child plays an easier grade.
- New grade, new chapter: same islands, harder games, new requests from the islanders.

### 3.6 Powers without cheating

- One power per round, whichever creature is used.
- A power never gives the answer.
- No powers during a review, so the review shows what the child really knows.
- A round played with a power can earn 2 stars at most. The 3rd star, "mastered", needs a round without help.
- Essential help is never a power. Reading aloud, a timer that is off and a second try are free for everyone.

### 3.7 Adding a subject

A new subject is a new sea. It needs data and a few drawings, not new rules:

| Needed | How many |
|---|---|
| Islands | One per topic, each with a colour, a landmark, an islander and a request |
| Groups | One for every 3 to 5 islands |
| New creatures | One per group, so 1 for a small subject |
| Drawings per creature | 3 forms and 1 set of details, for 6 looks |

The captain, crew, boat, shell horn, powers and reviews are shared by all seas.

A creature can be stored like this:

```json
{
  "id": "zwip",
  "element": "lightning",
  "power": "extra-time",
  "home": "mental-fluency",
  "forms": ["zwip-1.svg", "zwip-2.svg", "zwip-3.svg"],
  "details": ["zwip-details-1.svg", "zwip-details-2.svg", "zwip-details-3.svg"]
}
```

### 3.8 Rules for the story

- One sentence at a time, read aloud, always possible to skip.
- Story scenes last 10 seconds at most.
- A child gets a crew member before the first game.
- No daily punishment, no random paid rewards, nothing to buy.

### 3.9 Items to build

**QUEST-1 Captain.** Done when:
- [ ] A 4-year-old can make a captain with pictures only
- [ ] The captain appears on the boat, the map, the island and in the game

**QUEST-2 Islanders and shell pieces.** Done when:
- [ ] Each island shows its islander, their request and a thank you
- [ ] The map shows which islands have given their piece

**QUEST-3 Key islands and reviews.** Done when:
- [ ] The creature is a shadow until it is won
- [ ] The review mixes the islands of the group, without powers
- [ ] The Parent Area shows review results by topic

**QUEST-4 Crew.** Done when:
- [ ] The child can choose up to five creatures and see who is still missing
- [ ] Each power works in English and French, and follows the rules in 3.6

**QUEST-5 Growing.** Done when:
- [ ] Finishing a grade changes every creature in a short scene: a quick one for a small change, a bigger one for a real evolution
- [ ] Children who already have progress keep it, and receive the creatures it has earned

---

## 4. Phase 1: fix the bugs

### BUG-1 A finished round is not recorded
**Seen:** a finished round with 1 right out of 10 left no trace. The home page still showed 0/5262, the activity 0/3, and the Parent Area "No practice yet". The Parent Area says 1 star = tried.
**To check:** the cause is unknown. Either low scores are ignored or saving fails.

Done when:
- [ ] Any finished round gives at least 1 star, whatever the score
- [ ] The activity, map, home page and Parent Area agree straight away and after a reload
- [ ] A lower score never removes stars already earned
- [ ] Automated tests cover scores of 0, 1, 5, 8 and 10 out of 10

### BUG-2 White text on white
**Seen:** on the end-of-round screen, "1 out of 10 stars" cannot be read. On the home page, the three "How it works" labels have the same problem.

Done when:
- [ ] Both texts are readable at 4.5:1 or better
- [ ] An automated contrast check runs on home, map, island, game, end-of-round and Parent Area

### BUG-3 Sound buttons cover the question
**Seen:** with "Type the number: three hundred and ten", the two round buttons hide part of the first line.

Done when:
- [ ] The longest question in English and French is fully visible at 360, 390, 600 and 1024 px

### BUG-4 The correction is easy to miss
**Seen:** the correct answer appears below the visible screen, and the next question comes about 3 seconds later.

Done when:
- [ ] The correction appears in the owl's bar, always visible
- [ ] After a mistake, the child moves on with a "Next" button, not a timer

### BUG-5 Enter adds a digit on a computer
**Seen:** click 4, type 6 and 3, press Enter: the answer becomes 4634, because Enter presses the focused 4 key again.

Done when:
- [ ] Enter always submits when an answer has been entered
- [ ] Mixing mouse and keyboard gives the right number
- [ ] Every key can still be used with the keyboard alone

---

## 5. Phase 2: one frame for the whole game

### FRAME-1 Shared game frame
Build the top bar, middle zone and bottom bar once, and use them on all child screens.

Done when:
- [ ] Map, island, game and end of round all use the same component
- [ ] The four existing back styles are gone: "← Galaxies", "← Back to the land", the "Home | Mathematics" box and "Back to all lessons"
- [ ] The site footer, build number and ads never appear on child screens

### FRAME-2 The map
Replace the galaxy page and the grid of 16 cards with one scrolling sea.

Done when:
- [ ] All 16 islands use the same island shape and size, with their own colour and landmark
- [ ] The map opens where the boat is
- [ ] Each island shows its name and stars earned
- [ ] The owl offers the next game, one tap away

### FRAME-3 The island
Replace the world page and the grade page with one island and one path.

- The island opens on the child's grade. A small selector changes it.
- One stop per activity, in teaching order.
- Some grades have many activities: Numeria has 25 in Grade 2 and 47 in Kindergarten. Let the path scroll, and group the stops under the existing skill headings.
- The boat sits on the next recommended stop.

Done when:
- [ ] A child reaches a game in at most two taps from the map
- [ ] Finished, current and future stops look different without relying on colour
- [ ] The island opens scrolled to the current stop
- [ ] Neighbouring islands can be reached directly

### FRAME-4 The game screen
Place existing activities inside the frame. Do not rewrite them.

Done when:
- [ ] The background shows the island's ground, sea and landmark
- [ ] One progress indicator shows the question number, and moves for right and wrong answers
- [ ] Question, picture and answers fit on a 390 × 780 screen without scrolling

### FRAME-5 End of a round
Done when:
- [ ] The score is in words a child understands: "7 right out of 10"
- [ ] New stars fly to the counter, and the boat moves on
- [ ] The main button is "Next adventure"; "Play again" is secondary
- [ ] A low score gets a kind message and an easy way to try again

---

## 6. Phase 3: bring in the pages outside the game

### ONE-1 Math tips
Today it is a plain list of about 100 lines, mostly "Locked", with its own progress rules.
**Proposal:** make it part of Zoomia (mental fluency), as "tricks" along the path.

Done when:
- [ ] Lessons use the game frame and count towards the same stars
- [ ] No child sees a long list of locked lines
- [ ] Existing lesson progress is kept

### ONE-2 Math sheet
Move the printable sheet to the parent side, since adults print it.

### ONE-3 Subjects "coming soon"
The home page shows 19 of them, and each opens a syllabus page written for adults.

Done when:
- [ ] Children see no unavailable subjects, or one single teaser
- [ ] Syllabus pages can be reached from the parent side only
- [ ] The Science syllabus page no longer shows "module: Mathematics" at the bottom

### ONE-4 One star system
Today there are 3 stars per activity, "out of 10 stars" per round and "stickers", and Math tips practice that saves nothing.

**Rule to keep:** 1 star = tried, 2 stars = 50% or more, 3 stars = 80% or more.

Done when:
- [ ] The word "star" always means this
- [ ] Round scores say "right answers", not "stars"
- [ ] Stickers are removed, or become something the child can really collect and see

---

## 7. Phase 4: easier for children

### KID-1 Names that mean something
"Flash Dots" explains itself. "Counta Union" or "Tally Margravate" does not.
- [ ] The game's name is the main title on stops, buttons and the trail
- [ ] Invented country names are removed from child screens
- [ ] Each stop has a small picture of its game

### KID-2 Small goals
- [ ] "0/5262 stars" is gone from child screens
- [ ] A small daily goal, such as "3 stars today", replaces it
- [ ] Missing a day has no penalty

### KID-3 No pressure
- [ ] The 30-second timer is off by default
- [ ] Parents can turn it on, except in games where speed is the point

### KID-4 Works for children who can't read yet
- [ ] Instructions and the owl's sentences can be heard with one tap
- [ ] Kindergarten instructions play automatically, once sound is allowed
- [ ] A child can go from map to game using pictures only

### KID-5 Changing player
- [ ] A "Who's playing?" screen shows each child's captain as a large picture, reached from the crew screen
- [ ] Adding or deleting a child is on the parent side
- [ ] The birth year no longer appears next to the child's name

---

## 8. Phase 5: easier for parents

### PAR-1 Two clear sides
- **Child side:** map, islands, games, crew, captain
- **Parent side:** progress, children, settings, printables, syllabus, guides, blog, privacy

Done when:
- [ ] One "For grown-ups" button links the two sides
- [ ] A simple check stops young children from entering by accident. It is not a security feature
- [ ] The child side has no long text, ads or external links

### PAR-2 First visit
Today the form comes before any explanation, and the text says "Add a child below" although the form is above.

Done when:
- [ ] A new visitor first sees what the site is, with a picture of the game and one button
- [ ] A visitor can try one game before adding a child
- [ ] After adding a child, the game opens directly on the map
- [ ] A returning child never sees the parent articles on the home page. Keep that text on public pages, for search engines

### PAR-3 Parent Area
Order:
1. This week: time or rounds practised
2. Going well: up to three skills
3. Needs help: up to three skills, each with a "Practise this" button
4. Detailed charts
5. Data: export, import, backup, delete

Done when:
- [ ] The first screen answers "how is my child doing?" without a chart
- [ ] Empty charts are hidden until there is data
- [ ] GitHub backup is under Data
- [ ] "Delete this child" is separate from Export and asks for confirmation

### PAR-4 Text that matches the product
- [ ] The home page says the next skill stays locked, but every activity on the map opens. Describe recommended stops instead of locks
- [ ] "Documentation" is called "Help" in the menu
- [ ] Internal notes such as "(enrichment, non-gating)" and "(local, non-gating)" are removed from titles

### PAR-5 French
- [ ] World names are translated, or deliberately kept as names in both languages
- [ ] Game and place names are no longer left in English by accident
- [ ] Vocabulary for France: CP, CE1, CE2, CM1, CM2 in place of "2e année", "dîner" in place of "souper"
- [ ] If Québec is also a target, use separate `fr-FR` and `fr-CA` texts

---

## 9. Technical constraints

- Keep saved progress readable. Do not rename storage keys or activity IDs without a migration and a test.
- Keep existing URLs, or redirect them. `/mathematics/number-sense/g2` becomes Numeria with Grade 2 selected. `/mathematics/number-sense` opens the child's grade.
- Pages can stay blank for a moment before the content appears. Show the frame at once, and load the middle zone inside it.
- Children's data stays on the device, as promised today.
- Test at 360, 390, 768 and 1280 px, in English and French.
- Animate only position, scale and opacity, so that older tablets stay smooth.

---

## 10. Order of work

| Step | Items | Why |
|---|---|---|
| 1 | BUG-1 to BUG-5 | A child must be able to trust the game |
| 2 | Design tokens, world data, FRAME-1 | Everything else depends on them |
| 3 | FRAME-2 to FRAME-5 and QUEST-1 to QUEST-4 with **the first group only**: Numeria, Blockopolis, Operon Isles, Zoomia. Three starters and Zwip | One complete quest, small enough to correct |
| 4 | Test with 3 to 5 children | Correct before copying to 16 |
| 5 | The other 12 worlds and 3 creatures, QUEST-5, ONE-1 to ONE-4 | Mostly data if step 2 is right |
| 6 | KID and PAR items | KID-1 and KID-3 can be done earlier |

### Test with children

Say nothing, watch, then ask:
1. "Where are you?" The child points to or names the island.
2. "Go back to the map." Done without help.
3. "What do you do now?" The child finds the yellow button.
4. "Is this the same game?" after changing island. The child says yes.
5. "Who is hiding there?" on Zoomia. The child wants to find out.

The design works if at least 4 children out of 5 manage each one without help.

---

## 11. Decisions to make

| Question | Suggestion |
|---|---|
| What happens when a second subject is ready? | A second sea with the same frame. Until then, open directly on the Math Sea |
| Are any games locked? | No. Only the creature reviews wait for the shell horn |
| When does a child meet the other two starters? | After finishing the first grade |
| Where do Math tips go? | Inside Zoomia |
| France, Québec or both? | France first |
