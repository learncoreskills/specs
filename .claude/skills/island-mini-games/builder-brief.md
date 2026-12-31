# Builder brief (give to each grade agent)

Fill in `<island>` and `<world>`; examples below come from Chancery (island `chance`, world `chancery`).

Repo: `../subjects/mathematics`. Design (the spec): `docs/activity-sweep/scenes/<island>.md` in the specs repo — read the shared rules, your grade's section and the Check section (apply its maths fixes).

Reference implementation, copy its shape: islands/chance/activities/sure-maybe-never-sort/ (game.html, activity.json, strings.en/fr.json). Shared frame: worlds/<world>/shell.js (read it) and theme.css.

## Per game, in islands/<island>/activities/<id>/
- game.html: same skeleton. Keep the empty `<script id="world-shell"></script>`, `<style id="world-theme" data-world="<world>" data-variant="<V>"></style>`, `<script type="application/json" id="strings">{}</script>` (assemble fills all three), and a code comment containing the word reducedMotion. Call `Fair.play({competency, make(tier, roundIndex)})`; competency is the FIRST id in the existing activity.json competencyIds.
- make() returns {id, goal, example, solution?, praise?, show(board, say), answer(), judge(string), explain?(string), celebrate?(ok)}.
  - id: unique per question content. 10 rounds per session must be different questions: make sure each rule or level has enough variety.
  - answer(): the child's current answer as a string, or null if not finished. example: a correct answer as a string; when judge(v) is false, v must differ from example.
  - explain: called on a wrong try (after the 3rd too). SHOW the maths (redraw/animate on the board) and may return a sentence.
  - Use F.int / F.pick / F.shuffle only (never Math.random or Date). A random draw inside a game may be animated but never decides right/wrong.
- Helpers: F.el, F.add, F.btn, F.svg, F.wheel(colors, onTap, weights), F.sorter(cards{id,pic,text,label}, bins{id,label}), F.stepper, F.choice, F.bar, F.t, F.lang(). Draw your own SVG where the scene needs it (coins, dice, trees, rulers, grids). Every game must look and feel like its own scene from the design, not a quiz with buttons: the child manipulates objects and the action is the maths.
- Rounds get harder with roundIndex and tier (1..3).
- All interaction must work through real `<button>` elements (an automated test only clicks enabled buttons; SVG taps alone are not enough). A random clicker must be able to finish a round within ~100 clicks, so avoid answers needing a very long exact sequence before Check can be pressed (make answer() non-null as soon as something is chosen).
- No colour literals (no #hex, rgb(), hsl()) — use var(--ink,--paper,--accent,--hot,--night,--glow,--soft,--wood,--frog,--red,--blue,--green,--yellow,--purple,--bg-top,--bg-mid,--ground). Every colour also gets a shape (F.MARK). No network, storage, external URLs, imports, `top.`, `new Date`.
- strings.en.json + strings.fr.json: same keys, "label" (game name from the design), "intro", "goal"... Child wording, correct French with accents, say "guess" never "bet". F.t(key,{n}) replaces {n}. Shell already has red/blue/green/yellow/purple, check, next etc.
- Both strings files need "description" (one child sentence, can equal "intro").
- activity.json: keep id, grade, competencyIds, icon; set "version" to the next MAJOR (e.g. 2.0.0 -> 3.0.0), "format":"game", "tiers":[1,2,3], "defaults":{"questionCount":10}, "estimatedMinutes":7, "game":{"protocol":1,"world":"<world>","variant":"<V>","languages":["en","fr"]}.
- Delete index.ts and generate.test.ts. Read index.ts first: its maths intent/range may help.
- Keep code compact (aim 80-180 lines per game.html).

## Verify each game
    npm run game:assemble -- islands/<island>/activities/<id>
    npm run game:validate -- islands/<island>/activities/<id>
    npm run test:game -- "game <id>"      (run in PowerShell; slow, you may batch: -t accepts a regex like "game (a|b|c) ")
All must pass. Also reason once per game that judge() accepts EVERY correct answer, not only `example`, and rejects wrong ones.

## Boundaries
Only touch your own activity folders. Do NOT edit shell.js, theme.css, engine/, catalogue/, shared/ or anything else (other agents run in parallel; report a missing shell feature instead). No git commit, no builds, no dev servers left running. Reply with at most 10 lines: games done, test result, anything you simplified from the design.

## Learned on Chancery
- Long words ("Impossible") must fit a box on a 390px screen.
- A wheel or SVG-only control cannot be finished by random play: always give buttons too.
