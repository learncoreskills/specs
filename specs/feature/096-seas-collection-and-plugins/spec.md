# 096 — All subjects, one collection page, and real plugins

Status: **W1 to W5 built (2026-12-29). W6 on hold (owner: mathematics only for now).** The first part (W1 to W3) is live since 2026-12-28; the rest is not deployed yet, see *Deployment* below. Tasks: [tasks.md](tasks.md).

Sections 2 to 4 describe the situation before this work.

Builds on 095 (one sea), 094 (standalone games), 078 (framework modularisation) and ADR-0008. All numbers were measured on 2026-12-28.

## 1. What the owner asked for
1. A page that shows every creature collected.
2. Other subjects visible again; today the home page goes straight to mathematics.
3. Each subject in its own repo, plugged in the way an Nx plugin is.
4. Each activity a plugin too, so that adding one is easy.
5. One interface for all of them, so that scores are computed the same way everywhere.

## 2. Where we are

| Request | Exists today | Missing |
|---|---|---|
| Collection page | `/mathematics/crew` lists 4 creatures and lets the child choose who is on board | It is hard to find, belongs to mathematics, has no detail per creature, and most creatures cannot be won |
| Other subjects | `SubjectsList` and the 19 other subject pages still exist | Nothing shows the list any more; no other subject has content |
| Subject = repo + plugin | Mathematics has its own repo, contract, manifest and deployment; the app loads it at runtime | The app only works with mathematics; there is no template for a second subject |
| Activity = plugin | One folder per activity, found automatically, with a generator (`new:activity`) and tests per activity | 1,635 of 1,681 activities get their logic from shared code; some of their data lives in other places; no Nx |
| Same scoring | One answer record (`MasterySignal`) for every activity | The rules around it differ between questions, games and creature powers |

## 3. Gaps in the child's screens

### 3.1 Collection
- **C1 Hard to find.** The only door is the captain's face in the top bar. It has no visible label, and is hidden during a game.
- **C2 Only two creatures can ever be won:** the chosen starter, and Zwip. The two other starters are listed, but no code gives them. Tamtoo, Grumbo and Lulune are in the 095 design but not in the app.
- **C3 No creature page:** nothing shows its story, its power, where it was met, or how to win a missing one.
- **C4 No growth:** the six looks per creature (QUEST-5) are not built.
- **C5 Wrong place:** the crew is meant to be shared by all subjects (095 document, 3.7), but its address is under `/mathematics`.

### 3.2 Subjects
- **S1** With a child selected, home redirects to `/mathematics` (`App.tsx`, `HomePage`).
- **S2** `SubjectsList` is no longer used by any page. The Parent Area is the only place that links to other subjects.
- **S3** The "Map" step of the trail stops at the maths map; there is no level above it.
- **S4** The other 19 subjects have syllabus text only. The constitution (Product Constraints) allows exercises and progress data for mathematics only, so a second playable subject needs an amendment.

## 4. Gaps in the plugin structure

### 4.1 Subject plugins
- **P1 The app knows mathematics by name.** 47 non-test files in `apps/web/src` contain its id or address. Spec 078 set out to remove this; its phase P0 is partly done. The app has grown from 29,493 to 38,241 lines since; the 078 target is about 17,700.
- **P2 The contract is too small.** `SubjectModule` declares competencies and plugins. The app also needs exercises, syllabus, titles and the alias map, and reads them through type casts. `ExerciseDefinition` is written twice, once in each repo.
- **P3 The sea is in the app.** The 16 islands, groups, creatures, landmarks and names are app code, so a new subject would mean changing the app.
- **P4 The published index is incomplete.** `/subjects/index.json` has no folder or address, so the loader keeps a hard-coded `math → mathematics` table. Subject names are in English only.
- **P5 Saved stars have no subject.** Keys are `"<grade>/<activity>"`; two subjects with the same activity id would share stars. Island ids have the same problem.
- **P6 Framework packages are copied, not published.** Six `.tgz` files sit in the maths repo, always at version 0.1.0, so a mismatch cannot be detected. Each new subject would copy them again (backlog item 7).
- **P7 No subject template:** no starter repo, no shared build and deploy workflow, no conformance test for a subject.

### 4.2 Activity plugins
- **A1 Logic is shared, not owned.** 1,501 activities go through one file, `shared/world-games/defineGame.ts`, which imports the rules of 15 worlds. A change to one world can therefore affect all 1,501. A typical activity `index.ts` is 14 lines of settings.
- **A2 An activity is spread over several places:** its folder, the catalogue, `activityIds.ts` (older activities) and, for its description, the app (`activityDescriptions.ts`). 972 activities have no description, and an activity cannot supply its own.
- **A3 Two kinds of activity.** TypeScript activities and standalone games (`activities-v2`, one game so far) have different manifests, folders and generators.
- **A4 The boundary check has a hole.** It treats `activities/number-sense/` as one activity, so the 22 activities in grade folders may import each other unnoticed. Confirmed with a test case; no activity does it today.
- **A5 The move to `<topic>/<grade>/<id>/` has stopped** at 22 of 1,681.
- **A6 One bundle for everything:** 7.0 MB (1.4 MB compressed) is loaded before the first game, and one changed activity republishes all of it. The loader gives up after 10 seconds, which is a risk on a slow connection.
- **A7 29 activities are in no catalogue list.** Each should be listed or removed.
- **A8 No Nx** in any repo. Selecting only changed activities is done by our own scripts.

### 4.3 Scoring
- **N1 Stars and progress can disagree for games.** Progress uses each answer the game reports; stars use the total the game declares. Nothing compares the two.
- **N2 Help is counted differently.**

| Help used | Stars | Progress |
|---|---|---|
| Hint in a standalone game | Up to the game | Answer counts as wrong |
| Hint in a question activity | Not recorded | Counts as fully correct |
| Creature power, such as "remove a wrong answer" | Two at most | Counts as fully correct |

- **N3 The common scoring function is not used.** `scoreAnswer` in `plugin-engine` is described as the one scoring entry point, but only tests call it.
- **N4 The star rule is in the app** (`domain/sea/stars.ts`), separate from the mastery rules in `mastery-engine`.
- **N5 The answer record is missing information:** number of tries, hints, creature help, and the type of mistake.

## 5. What to build
Size: S = small, M = medium, L = large. Each package can ship alone.

### W1 Collection page — S, built
- `/collection`, shared by all subjects; `/mathematics/crew` and `/mathematics/captain` redirect to it. A labelled door on the main page, and the captain's face in the top bar as before.
- **The crew belongs to the child, not to a subject** (owner, 2026-12-28). Each sea declares the creatures that live in it; the page gathers them all, one shelf per sea, after the "first friends" (the starters, who belong to no sea). A new subject's creatures appear on the page once its sea declares them.
- Met creatures are in colour, the others are shadows. A tap opens a page: element, where it was met, whether it is on board, and "come aboard" or "have a rest"; for a creature still to meet, where it lives and a button to sail there.
- A saved friend that the app does not know (newer version, subject removed) is kept in the quest field `away` and comes back when its subject does. The quest stays at version 1.
- Another starter joins each time the child finishes a grade (D7).
- **Growing** (owner, 2026-12-29; 095 QUEST-5). Every creature has six looks. The child's page of a creature shows all six in a row, marks the one it has now, and lets the child tap any of them to see it large, with one sentence about how to get there. Each grade the child finishes gives the whole crew the next look: looks 3 and 5 are a new shape, 2, 4 and 6 add details. The best look is saved in the quest (`look`), so a creature never shrinks. The end of a round shows the crew when it has just grown.
- Not built: Tamtoo, Grumbo and Lulune *(C4, with 095 step 5)*.

A creature is declared in the maths repo, in the `island.json` of the island where it lives, and gathered by the app in `domain/sea/creatures.ts`. Its drawing and its name are still in the app; a test fails when one is missing.

### W2 Main page with all subjects — S, built
- With a child selected, home shows the seas instead of redirecting: the Math Sea as a large door, the collection next to it, and the 19 other subjects in the mist. A tap on a misty sea makes the owl say it comes later.
- The trail is now Home › Map › Island › Game.
- Visitors without a child still see the public home page, and only they can see an ad there.
- The open seas come from `/subjects/index.json` (W4). Mathematics is also known from the build, so the first screen does not wait for the list.

### W3 One result for every activity — M, built
**Built:** `ActivityResult` in `subject-contract`, and `scoreRound` in `mastery-engine` as the only place that turns answers into stars and progress. `scoreAnswer` is gone. Questions, games and creature powers report the same items; a game's declared total no longer counts. An answer right with help does not count towards progress (D4), for new answers only. The conformance test of the maths repo plays every standalone game and checks that what it reports can be saved and scored, and agrees with the app's own count.

- One type in `subject-contract`, produced by both questions and games:

```ts
interface ActivityResult {
  activityId: string;
  subjectId: string;
  tier: number | "P";
  items: {
    competencyId: string;
    questionId: string;
    correct: boolean;        // right on the first try
    attempts: number;
    help: "none" | "hint" | "power";
    misconception?: string;
    timeMs: number;
  }[];
}
```

- Activities report what happened. Only `mastery-engine` turns that into stars and progress, with one rule for help. A game's own totals are for display only.
- Replace `scoreAnswer` with this path, so that there is only one.
- One conformance test, run on every activity of both kinds.

**Done when:** the same ten answers give the same stars and progress from a question activity and from a game. Existing stars and progress do not change.

### W4 The app works with any subject — L, built
**Built:**
- The maths repo describes its own sea. `npm run sea` gathers `subject.json` and every `island.json` in `sea.json`, and the app reads names, addresses, colours, order, creatures and stories from it.
- `SubjectModule` and `ExerciseDefinition` are the only description of a subject and of an activity; the app's copy and its casts are gone.
- The published list gives each subject's folder and sea. The loader has no table of folders any more.
- The game's screens (main page, map, island, game, challenge, collection, menu, parent table) work for any open sea. The syllabus pages, the maths tips, the maths sheets and the parent's radar are about mathematics and still name it.
- Activity, island and story ids of a new subject carry its id inside the app (`science:addition`), so stars, answers and islands of two subjects never mix. Mathematics keeps its short ids: nothing is migrated.
- Activity names and descriptions, in both languages, come from the activity's folder. This fixed a real fault: 995 activities showed their English name in French, because the app's own list was never completed.

**Limits:** the landmark of an island, the drawing and words of a creature and the islanders are app code. An island without a landmark shows its small picture; a creature the app cannot draw yet is left out, with its story, and its islands stay open.

The test: `apps/web/src/App.secondSubject.test.tsx` opens a made-up science subject in the whole app, plays a round and reads the saved stars.

Finishes 078 P0 and P1, and extends them to the sea.
- Extend `SubjectModule` with exercises, syllabus, titles, alias map and `sea` (islands, groups, creatures, landmarks); remove the casts and the duplicate type.
- Move islands, quests, activity descriptions and maths pages from the app to the maths repo.
- Add folder, address and both names to the index; remove the hard-coded table.
- Keep today's star keys for mathematics and add a subject prefix for new subjects only, so nothing has to be migrated. Do not raise the quest version without a migration: today an unknown version is read as an empty quest, which would lose the child's creatures.

**Done when:** a small fake subject in the tests gets its own sea, plays a round and saves stars, with no change to the app.

### W5 Real activity plugins in mathematics — L, built
**Built:**
- All 1,681 activities are in `islands/<island>/activities/<id>/`, with one `island.json` per island. There is no grade folder (D8). `new:activity` and `new:island` create them.
- **Everything in the folder:** grade in `activity.json`; name and description in both languages in `strings.en.json` and `strings.fr.json`. The topic is the folder. 972 activities still have no description; that is content to write, not code.
- **One manifest and one generator** for both kinds: a standalone game is an activity with `"format": "game"` and a `game.html`. `activities-v2` is gone. `new:activity --format choice|numeric|scene|game --grade --competency --world` creates either.
- **One bundle per world:** the app loads the subject without the activities' code, then an island's bundle when the child opens the island. Compressed: 1,375 KB before the first game became 329 KB for the subject, then 428 KB shared and 7 to 151 KB for the island. The build checks that every activity can be played from its bundle.
- Each activity is checked on its own for imports from another one, even on the same island (A4).
- The 29 older activities are listed with the reason in `catalogue/unlisted.json`. Any other activity that is in no level is now an error (A7).
- Each world has its own `defineWorldGame`, in its own rules file. A test checks that an activity reaches the rules of one world at most (A1).
- Nx finds islands and activities by their manifests (`scripts/nx/islands.mjs`). Measured: `npm run test:islands` takes 91 s for all islands and 5 s when nothing changed. A change to the rules of one world ran 2 islands of 16.

**Left:** the words of all worlds are still in one shared table, which is most of the shared 428 KB.

Target layout (owner, 2026-12-28): one hierarchy, with discovery at each level. A folder with a manifest is a plugin; no list has to be edited.

```
<subject>/subject.json                       name, colours, contract version
  islands/<island>/island.json               name, colour, landmark, creature, order
    activities/<activity>/activity.json      skills, grades, titles, description
```

- A child level is found from its parent's folder, and its place gives its island and subject, so neither is repeated in the manifest.
- A check fails when a manifest is missing or invalid, or when an id is used twice.
- No grade folder (D8): many activities cover several grades. This replaces the decision of 2026-10-20.

In this order; Nx brings little before step 2.
1. **Close the holes (S):** fix the boundary check for grade folders; list or remove the 29 activities.
2. **One library per world:** split `defineGame.ts` so that each world only loads its own rules. Rules used by a single activity move into its folder.
3. **Everything in the folder:** description, topic and grade in the manifest. The catalogue keeps only skills and order.
4. **One manifest and one generator** for both kinds of activity.
5. **Nx:** see decision D2. Gives "test only what changed", a build cache and `nx g activity`.
6. **Move the folders** to the layout above with a script, one island at a time.
7. **One bundle per world,** loaded when the child opens the island.

**Done when:** adding an activity means one command, one folder and one catalogue line; changing one world only re-tests that world; the first game loads less than the full 7 MB.

### W6 Subject template and second subject — M, plus content
- Template repo with manifest, sea data, one example activity, tests and deployment.
- Publish the framework packages with real versions instead of copying `.tgz` files.
- Build one small real subject from it: one group of islands and one creature.

**Done when:** a new repo created from the template appears as an open sea after its own deployment.

### Deployment
1. **Mathematics first, then the app.** The new app takes names and descriptions from the maths bundle, and its pages are prepared from the published one. The new maths still publishes the whole bundle at the old address, so the app that is live now keeps working in between.
2. Keep the maths finish job stopped until this work is committed there.
3. A game page left open during a publication may ask for a bundle that is gone. It then says that the game did not arrive and offers to try again, which reloads the page.

### Order
W6 waits for a second subject.

## 6. Decisions

"As recommended": the owner asked to implement this spec on 2026-12-28 without changing the recommendation. Easy to change before deployment.

| # | Question | Decision |
|---|---|---|
| D1 | How do children see subjects that are not ready? | **Decided:** seas in the mist, "coming later" |
| D2 | Nx: a package for every activity, or folders that Nx detects? | **Decided and built:** detected folders, in a subject / island / activity hierarchy |
| D3 | TypeScript activities or standalone games for new work? | **As recommended:** both, behind the W3 interface, no mass rewrite |
| D4 | Does a right answer with help count towards progress? | **As recommended:** no, for new answers only |
| D5 | Which subject comes second? | **Decided:** none for now, mathematics only. The others stay in the mist |
| D6 | Where are the framework packages published? | Open. Recommended: GitHub Packages, private |
| D7 | How does a child win the two other starters? | **As recommended:** one after finishing a first grade, the other after a second |
| D8 | Keep a grade folder in the hierarchy? | **As recommended:** no |

## 7. Risks
- **Saved progress.** W3 and W4 touch stars and answers. Tests with real saved files are required before release.
- **The maths finish job** commits and deploys whatever is in `subjects/mathematics`. It must be stopped while W5 is in progress there.
- **095 step 4** (test with 3 to 5 children) is still open. W1 and W2 change what those children will see, so deploy them before the test.
- **Nx works inside one repo.** It will not see that a change in `app` affects a subject; versions (W6) cover that.
