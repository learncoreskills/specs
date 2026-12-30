# Privacy and security

What the site does with data, and what protects it. The public wording is the privacy policy
(`app/apps/web/src/content/legal/{en,fr}/privacy.md`); change both together.

## Data

| Data | Where it lives | Leaves the device? |
|---|---|---|
| Child alias, avatar, birth year or grade, results, stars | browser storage | only in a file or backup the parent makes |
| Optional practice notes (off by default) | browser storage | only if the parent exports and sends them |
| Optional encrypted backup | parent's own private GitHub gist | encrypted in the browser; token and passphrase are never stored |
| Visit statistics (Cloudflare Web Analytics) | Cloudflare | adult-facing pages only; no cookie, no identifier |
| Optional community (**not open yet**, ADR-0010) | Cloudflare D1 | only for a child an adult has joined: random id, generated nickname, optional country, card ids, day of joining |
| Game counts (`POST /api/count`) | Cloudflare Analytics Engine | event (`game_start`, `game_end`, `error`), subject, game id; nothing else |

No accounts with a name, email or password, no advertising, no tracking cookie. The counting service refuses any other field
(`app/apps/community-api/src/count.ts`).

## Protections

- **Content policy and headers**: `app/apps/web/public/_headers`. The content policy is report-only until a release
  shows no violation, then enforced. Framing by other sites is refused; `nosniff` and a strict referrer policy are set.
- **Games** run in sandboxed frames.
- **Offline copy** (`app/apps/web/src/offline/`) caches site and subject files only; it never touches progress.
- **Dependencies**: Dependabot on each repository, and a daily `npm audit` that reports without blocking deploys.
- **Pull requests**: checks run with a read-only token and no secret. Deploy jobs run only for pushes to `main`.
- **Secrets** (deploy tokens, notification address) live in GitHub Actions secrets, never in a repository.

## Rules for contributors

- No new third-party script, font, image host or network call without the owner's agreement and a privacy text update.
- Child screens make no network call that carries anything about the child.
- No secret, token or personal data in code, tests, fixtures or issues.

## Reporting a problem

Write privately to mail@learncoreskills.com. Do not open a public issue for a security or privacy problem.
