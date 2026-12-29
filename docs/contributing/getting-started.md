# Getting started as a contributor

This guide takes you from an empty folder to a new game that passes all checks, and then to a pull request.
No account, server or secret is needed.

## What you need

- [Git](https://git-scm.com/) with [Git LFS](https://git-lfs.com/) (`git lfs install` once)
- [Node.js](https://nodejs.org/) 24
- A GitHub account, to send your work

## 1. Get the code

The repositories must sit side by side with these names, because they read each other's files.

```text
learnCoreSkills/
  app/                    the site: screens, progress, shared game building blocks
  specs/                  rules, decisions, documentation
  blog/                   news and parent articles
  subjects/
    mathematics/          islands, games, catalogue
```

```bash
mkdir learnCoreSkills && cd learnCoreSkills
git clone https://github.com/learncoreskills/app.git
git clone https://github.com/learncoreskills/specs.git
git clone https://github.com/learncoreskills/blog.git
git clone https://github.com/learncoreskills/mathematics.git subjects/mathematics
(cd app && npm install)
(cd subjects/mathematics && npm install)
```

To send changes, fork the repository you want to change and add your fork as a remote.

If the maths repository complains about a type or function missing from `@learncoreskills/...`, its copy of the
shared packages is older than `app`. Run `node scripts/refresh-vendor.mjs ../../app` then `npm install` in
`subjects/mathematics`, and do not commit the changed files under `vendor/`.

## 2. Preview

All commands from here run in `subjects/mathematics`.

```bash
npm run preview
```

This opens a playground that plays any game in English and French, at every level.

## 3. Add a game

A game is one folder. It never imports another game.

```bash
npm run new:activity -- number-sense count-the-shells --format numeric --grade G2 --competency math.number-sense.counts-reads-writes-to-1000
```

- The first argument is the island folder (`ls islands`), the second the new game's id (lower case, hyphens).
- `--format` is `numeric` (type a number), `choice` (pick an answer), `scene` (act on a picture) or `game`
  (a page of its own). Prefer the first three: they need no new code outside your folder.
- Competency ids are listed in `src/curriculum.ts`.

Then edit `islands/number-sense/activities/count-the-shells/`:

| File | What goes in it |
|---|---|
| `activity.json` | grade, competencies, levels of difficulty (`tiers`), icon |
| `strings.en.json`, `strings.fr.json` | `label`, the name shown to the child, and optionally `description` |
| `index.ts` | how a question is made from a seed, and how it is shown |
| `generate.test.ts` | what you expect from it |

The same seed must always give the same question: use the `rng` passed to you, never `Math.random()`.

## 4. Place it in the catalogue

Open `catalogue/G2.json`, find the skill your game practises, and add an entry to its `activities`, with the next
free `order`:

```json
{ "activity": "count-the-shells", "role": "primary", "order": 4 }
```

## 5. Check

```bash
npm run test:activity -- count-the-shells   # your game's own tests
npm run catalogue:check                     # the catalogue entry
npm run lint && npm run typecheck
npm test                                    # everything, a few minutes
```

All of them must pass. Also play it in the preview, in both languages, on a narrow (360 px) window.
Read [design principles](../product/design-principles.md), [learning principles](../product/learning-principles.md)
and [style and glossary](../product/style-and-glossary.md) before you write text a child will read.

## 6. Send a pull request

1. Create a branch in your fork, commit, push.
2. Open a pull request on the repository you changed. Say what a child does in the game and which grade it is for.
3. Automated checks run without access to any secret. The owner reviews and approves before anything is merged.

Small fixes (a typo, a translation) follow the same steps. For anything large (a new island, a new answer format, a
change to `app`), open an issue first.

## Contribution terms

By opening a pull request you agree that your contribution is published under the licence of what you change:

| Content | Licence |
|---|---|
| Source code and scripts | [GNU AGPL-3.0](https://www.gnu.org/licenses/agpl-3.0.html) |
| Educational content and documentation (questions, texts, lessons, articles) | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) |
| Artwork and branding (characters, illustrations, icons, name, logo) | All rights reserved by the project |

And you confirm that:

- you made it, or you have the right to publish it under that licence;
- it copies no one else's game, characters, text, pictures or sounds without a licence that allows it;
- any third-party library, font, image or sound is named in your pull request, with its licence;
- it contains no personal data, about a child or anyone else.

Because artwork is not openly licensed, ask in an issue before drawing characters or illustrations, so that the
terms are agreed first.
