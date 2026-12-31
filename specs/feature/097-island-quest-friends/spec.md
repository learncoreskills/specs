# 097 — One friend per island

Status: **approved 2026-12-29. Phases 1 to 3 built (not committed or deployed), except T012.** [Plan](plan.md), [tasks](tasks.md).

Builds on 095 (one sea, growing) and 096 (collection, creature pages).

## 1. Goal

An island shows one topic at a time, and each island has its own friend to find and grow. The child's goal changes from "bring shell pieces" to "find my friend".

Words used here: a **topic** is one skill heading on the island path (for example "Count within 1000 across hundreds"). Its **games** are the activities under it. The grade is the one shown on the island.

## 2. The island path

- **ISL-1** Topics come in catalogue order. The **current topic** is the first one with a game that has no star.
- **ISL-2** Topics up to and including the current one are shown as today: title, games, stars.
- **ISL-3** Later topics are in the mist: grey shapes only, with no title, icon or game name, and they cannot be tapped.
- **ISL-4** The next topic opens when every game of the current one has at least 1 star. The mist clears with a short animation (none with reduced motion).
- **ISL-5** A game that already has a star is always shown and playable, wherever its topic is, so saved progress never disappears.
- **ISL-6** The owl, the boat and the "next game" after a round only offer open games.
- **ISL-7** Locks apply to the island path only. A direct link to a game still plays it (skill pages, parent area, search visitors).

## 3. Topic keepsakes

- **KEEP-1** A topic gives a small picture (a keepsake) when **all its games have 3 stars**. It has no power and no score: it is only to look at.
- **KEEP-2** The island shows the keepsakes of the grade as a row: won ones in colour, the others as empty places. This is how the child sees how far the friend is.
- **KEEP-3** A topic that is open but below 3 stars keeps its place on the path, so the child can come back to it.

## 4. Getting closer to the friend

Each island has two moments: **explore** (open every topic with 1 star per game) and **star hunt** (go back for the missing stars). The friend is in view during both.

- **PROG-1** The friend's shadow sits at the top of its island from the first visit, with a count of the grade's stars (for example "34 / 81").
- **PROG-2** The shadow fills with colour from the bottom as stars are won, so every new star is visible, starting with the first. The fill moves after each round where a star is gained.
- **PROG-3** The friend reacts on the way: it blinks at one quarter, makes a sound at half, peeks out at three quarters. These are moments only, nothing to manage.
- **PROG-4** When the last topic is open, the owl announces the star hunt. The mist is gone and each game shows its missing stars as empty outlines. Games with 3 stars get a gold ring.
- **PROG-5** The hunt goes one topic at a time, starting with the one **closest to complete**, so the child wins a keepsake quickly. The owl says how little is left ("2 stars and this keepsake is yours").
- **PROG-6** One button, "Next star", starts the best game to replay: in that topic, a game at 2 stars before a game at 1 star.
- **PROG-7** A child may replay for stars at any time; the hunt does not wait for the last topic.
- **PROG-8** After three rounds on a game without a new star, the owl offers another game and comes back to this one later.
- **PROG-9** When the last star is won, the shadow is full and the friend comes out in a short scene, then turns to full colour in the collection.

## 5. Finding and growing the friend

- **FR-1** Each island has exactly one friend, different from all the others.
- **FR-2** The friend is found when **every game of one grade on that island has 3 stars**, which is the same as holding all its keepsakes.
- **FR-2b** On an island with no maternelle games, finishing one game already gives the friend, at the step of its first grade (never the grown one). An island with maternelle games gives no such gift.
- **FR-3** The grade that counts first is the child's own. Finishing a grade counts every lower grade of that island as done. A grade 2 child who finishes grade 2 gets the friend already at its grade 2 step.
- **FR-4** The friend's step is the highest grade finished on its island. It never goes down. Each island grows on its own; the single look shared by all creatures is removed.
- **FR-5** Steps follow the grades the island has: seven from maternelle to grade 6, fewer for islands that start later or stop earlier (Proportia has four). The last grade of an island always gives the fully grown friend.
- **FR-6** First version of the drawings: three shapes per friend (young, middle, fully grown), with more details added at the steps between. Each step can later get its own drawing without changing saved data.

## 6. Collection

- **COL-1** `/collection` has one place for each of the 16 islands. A friend's card has three states, from the lowest star on the games of one grade on its island:

| Every game of the grade has | Card | Tap |
|---|---|---|
| not yet 1 star | empty place with the island's name | nothing |
| 1 star | the friend appears, all grey | does not open |
| 2 stars | the friend in pale colours with a dotted outline | does not open |
| 3 stars | the friend in full colour, with its name | opens its page |

- **COL-2** A card that is grey or pale shows how many stars are left. A card in full colour shows the current step (for example "Grade 2").
- **COL-3** A friend's page (`/collection/<friend>`) shows the current picture and all its steps in order, each labelled with its grade. Steps not reached are grey, so the goal is visible.
- **COL-4** A card never goes back: a friend found at one grade stays in full colour while the child works on the next one.
- **COL-5** Moving to grey and to pale each gets a short moment ("Someone is appearing in your collection").

## 7. The 16 friends

The four creatures that exist move onto islands. There is no starter to choose any more. The other names and ideas are working proposals; all names still need a trademark check.

| Island | Friend | Idea |
|---|---|---|
| Numeria | Tizon | exists (fire) |
| Blockopolis | Plouf | exists (water) |
| Operon Isles | Mossu | exists (plants) |
| Zoomia | Zwip | exists (spark) |
| Primoria | Krista | crystal hedgehog |
| Fractopia | Miettou | round bread mouse |
| Proportia | Loupiot | little soup-pot turtle |
| Patternia | Trilli | striped songbird |
| Metrovia | Mètro | long measuring caterpillar |
| Chronia | Tictac | owl chick with a clock face |
| Mintopia | Piécette | coin crab |
| Geomeria | Kubo | folding paper fox |
| Wayfinder Reach | Bousso | compass seahorse |
| Chartlands | Barbu | octopus with arms of different lengths |
| Chancery | Dédé | rolling dice frog |
| Puzzleton | Nouk | puzzle-piece cat |

## 8. What goes away and what stays

- **Removed:** the shell-horn pieces, the group review, the three-island groups and the starter choice.
- **Stays:** captain, stars, boat, and the crew (up to five friends found). Islanders may stay as guides who explain the goal of their island.
- **Saved progress:** stars are kept. Creatures already won stay friends, at no lower a step than the look they had.

## 9. Choices made here that the owner should confirm

1. Confirmed by the owner: 1 star on every game opens the next topic. 3 stars on every game wins the keepsake and, for the whole grade, the friend.
2. The horn quest is removed, replaced by keepsakes.
3. A child who has no friend yet keeps a crew of none; the first game never needs one.

## 10. Risk

Finding a friend is long: Numeria has 27 games at grade 2 and 47 in maternelle, all needing 3 stars. A child may play for weeks before seeing a first friend. The filling shadow, the keepsakes and the star hunt soften this. A child who never reaches 3 stars on one game still cannot finish the island. Test it with children before drawing every step.

## 11. Build order

1. Island path with mist (ISL). Useful on its own.
2. Keepsakes, the filling shadow, star hunt and one friend per island with three shapes (KEEP, PROG, FR); remove the horn quest.
3. Collection and friend pages (COL).

## 12. Done when

- On a new save, Numeria at grade 2 shows only the first topic's three games; the rest has no readable text.
- One star on each opens the second topic.
- Each new star raises the colour in the friend's shadow; "Next star" opens a game with a missing star.
- 3 stars on every grade 2 game of an island adds its friend, at its grade 2 step, in full colour to the collection; its page opens, with the later steps grey.
- With 1 star on every game the card is grey, with 2 stars it is pale with a dotted outline, and neither opens a page.
- An old save keeps every star and every creature.
- All new text exists in English and French.

## 13. Look

Owner, 2026-12-29: less childish, higher quality, close to [the design target](reference/design-target.png): underwater
background with depth, glossy cream cards, pill buttons. Built in CSS and SVG on all child screens; the rendered 3D
artwork (characters, islands, icons) needs image files.
