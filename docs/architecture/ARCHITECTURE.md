# Technical Architecture

> Concrete decisions and their reasons are in `decisions/`; they are the source of truth. ADR-0006 (client-only),
> 0007 (React), 0008 (activity folders and catalogue) and 0009 (minimal framework shell) are current. ADR-0001 to
> 0003 and 0005 are superseded and kept for history.

## Shape

A static, responsive web app for phone, tablet and desktop. All learning runs in the child's browser.

```text
app                          specs             blog              subjects/<subject>
screens, progress,           documentation     news, articles    islands, games,
shared packages                                                  catalogue, friends
        \________________________\______________/_________________/
                                  | app/scripts/assembleSite.mjs
                                  v
                    one folder of static files + /api/count
                                  | Cloudflare Workers static assets
                                  v
                             child's browser
```

A push to `specs`, `blog` or a subject starts `app`'s workflow, which builds the whole site from the four repositories
and deploys it.

## Parts

| Part | Role |
|---|---|
| `app/apps/web` | React app: seas, islands, games, collection, parent area, i18n (en, fr) |
| `app/packages/core/*` | plain TypeScript packages: competency model, plugin and mastery engines, activity kit, subject contract, profiles, progress store |
| `app/packages/core/activity-ui` | shared scenes and art used by the games |
| `app/apps/community-api` | the only server code: anonymous game counts on `/api/count`, and the optional community on `/api/community` (switched off, ADR-0010) |
| `subjects/<subject>` | one repository per subject, loaded at runtime through the subject contract |

The app ships with no subject content compiled in. It reads `/subjects/index.json`, checks each subject's contract
version, then loads its code; an island's code is loaded when one of its games opens.

## Rules

- **Plugins**: a game is a folder. Adding one changes no framework code and no other game.
- **Determinism**: question generation, answer checking and mastery are deterministic and tested.
- **Local-first**: progress is kept in the browser and can be exported, restored and backed up, encrypted. There are no
  accounts.
- **Offline**: a service worker keeps the app, and each sea once opened
  (listed in its `sea-files.json`), for use without a network.
- **Fast delivery**: lint and type check run before a push; a deploy tests core behaviour and what changed; everything
  else runs daily.

## Privacy

See [privacy and security](../privacy-and-security.md). Any future comparison between players must use generated
nicknames, never names, and needs its own decision record.
