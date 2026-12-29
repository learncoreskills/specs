# Research: decisions

| Topic | Decision | Why | Rejected |
|---|---|---|---|
| Ads | Delete `ads/` slot, script, policy, consent code and `ads.txt` | Spec FR-001; dead code costs tests | `adsEnabled: false` kill switch (keeps code and texts) |
| Analytics | Cloudflare Web Analytics (cookieless) for visits and pages; a `/api/count` counter (Workers Analytics Engine) for game started/finished and errors. Owner confirms | Already on Cloudflare; no identifier; no consent banner needed (confirm in legal review) | GTM/GA (cookies, profiling); no measurement |
| Offline | Small hand-written service worker: app shell precached; a sea's files cached when first opened, from a file list written by `assembleSite.mjs` | Subject content is fetched at runtime from other publishes, so a build-time precache of the app alone misses it | `vite-plugin-pwa` (precache covers only the app build) |
| Security headers | `_headers` file served by Workers static assets; CSP `default-src 'self'` plus the analytics and GitHub API origins; report-only for one release first | No server code | Meta tag (no `frame-ancestors`, weaker) |
| Dependency scan | GitHub Dependabot per repo plus `npm audit` in `daily.yml` | Free, off the deploy path (IX) | Blocking audit on deploy |
| Docs home | `specs/docs/` for the documents; each repo's `CONTRIBUTING.md`, `AGENTS.md`, `SECURITY.md` are short and link there | One source | Copies per repo |
| New subjects | One repository each, built with the existing subject contract (`SubjectSea`); friend drawings live in the subject | 096/078 direction; blueprint "world owns collection" | Folders inside mathematics |
| Listening | Device speech synthesis (`activity-ui/speech.ts`); silent devices show the word | No assets, no microphone | Recorded audio (later, if quality is too low) |
| Community | Same Worker, `/api/*`, D1; code in `apps/community-api` | One host, one deploy | Separate service; third-party leaderboard |
| Totals | Server counts distinct known card ids it received; rate limit per IP without storing the IP | Cannot prove play in a client-only game; limits abuse | Trusting a submitted total |
| Sync | Extend the encrypted gist backup: pull, decrypt, merge (best stars, union of friends), encrypt, push | Existing, parent-owned, no accounts | Project-hosted accounts |
