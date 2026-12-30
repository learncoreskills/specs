# Tasks: Blueprint completion (099)

Input: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md), [data-model.md](data-model.md),
[contracts/community-api.md](contracts/community-api.md), [quickstart.md](quickstart.md).

Paths are relative to the folder that holds `app`, `specs`, `blog`, `subjects`. Each phase ends with
`specs/scripts/validate.ps1 -Repo <changed> -Quick` = `ALL PASS`. Work on `main`. All UI text ships en + fr.
`OWNER` tasks need the owner and block only their own phase.

No setup phase: the repositories exist. No shared foundation: each story stands alone.

## Phase 1: US1 No advertisements (P1, MVP)

**Test**: no ad, ad domain or consent message on any page.

- [X] T001 [US1] Amend principle VIII (no ads, no paid features; donations allowed) in `specs/.specify/memory/constitution.md`
- [X] T002 [US1] Delete `AdSlot`, `HouseBanner`, `adPolicy`, `adScript`, `readableWords` and their tests in `app/apps/web/src/ads/`; remove their uses in `App.tsx`, `components/ListIntro.tsx`, `components/HomeMarketing.tsx` under `app/apps/web/src/`
- [X] T003 [US1] Remove `adsEnabled`, `adClient`, `adSlot` from `app/apps/web/src/config/siteConfig.ts` and their checks in `app/apps/web/scripts/checkProductionConfig.ts`; delete `app/apps/web/public/ads.txt` and the AdSense meta and comments in `app/apps/web/index.html`
- [X] T004 [US1] Show a "support the project" link from `donationUrl` in `app/apps/web/src/components/parent/ParentArea.tsx` (hidden when empty), strings in `app/apps/web/src/i18n/strings.ts`
- [X] T005 [P] [US1] Remove ad wording in `app/apps/web/src/content/legal/{en,fr}/{about,privacy,terms}.md`
- [X] T006 [P] [US1] Remove ad wording in `app/apps/web/src/content/guides/{en,fr}/privacy-at-home.md`, `app/apps/web/src/content/intro/{en,fr}/home.md`, `app/README.md`
- [X] T007 [US1] Remove ad-only checks (thin pages, smoke checks) from `app/apps/web/src/seo/thinPages.ts`, `app/apps/web/scripts/smokeLive.mjs` where they only serve ads
- [X] T008 [US1] Close AdSense tasks T045, T070, T027, T028, T029 as obsolete in `specs/specs/feature/077-remaining-tasks/tasks.md`
- [X] T009 [US1] Rewrite `specs/specs/domain/ads-and-consent/spec.md` as "no ads; analytics" (consent part updated after T020)
- [X] T010 [P] [US1] Blog post en + fr in `blog/`
- [X] T011 [US1] OWNER: close or pause the AdSense account and remove the Google consent message (2026-12-29: AdSense never approved the account, nothing to close)

## Phase 2: US2 Offline (P2)

**Test**: open a sea, go offline, reload, play and earn a star.

- [X] T012 [US2] Write `sea-files.json` (`{version, files[]}`) per subject in `app/scripts/assembleSite.mjs`
- [X] T013 [US2] Service worker: precache the app as `shell-<build>`, cache a sea as `sea-<subject>-<version>` when first opened, drop old versions, never touch progress storage; `app/apps/web/src/offline/sw.ts` + build entry in `app/apps/web/vite.config.ts`
- [X] T014 [US2] Register it and request the sea cache on sea open in `app/apps/web/src/offline/register.ts`, `app/apps/web/src/main.tsx`; storage-full is ignored
- [X] T015 [US2] "Needs internet once" message (en + fr) in `app/apps/web/src/components/sea/SeaLoading.tsx`
- [X] T016 [P] [US2] Data-loss explanation and export link (en + fr) in `app/apps/web/src/components/parent/BackupPage.tsx`, `app/apps/web/src/i18n/strings.ts`
- [X] T017 [US2] Unit tests for cache choice and version cleanup in `app/apps/web/src/offline/sw.test.ts`
- [X] T018 [P] [US2] Blog post en + fr in `blog/`

## Phase 3: US3 Security and privacy (P2)

**Test**: no tracking cookie; CSP header present; scan reports.

- [X] T019 [US3] OWNER: confirm analytics choice (research.md: cookieless Cloudflare Web Analytics plus counters) (accepted 2026-12-30)
- [X] T020 [US3] Replace GTM and consent (`app/apps/web/src/ads/{analytics,consent}.ts`, footer button in `components/SiteFooter.tsx`, `gtmId` in `config/siteConfig.ts`) with cookieless loader in `app/apps/web/src/analytics/`; delete `app/apps/web/src/ads/`; drop stored consent values
- [X] T021 [US3] `/api/count` accepting only `game_start|game_end|error` + subject + activity, no identifiers, in `app/apps/community-api/src/count.ts`; `main`, `run_worker_first` in `app/wrangler.jsonc`
- [X] T022 [US3] Send those three events from `app/apps/web/src/activity-engine/GameFrame.tsx` via `app/apps/web/src/analytics/count.ts`; tests
- [X] T023 [US3] CSP (report-only first), `frame-ancestors`, `nosniff`, `Referrer-Policy` in `app/apps/web/public/_headers`; then enforce in a later release
- [X] T024 [P] [US3] `.github/dependabot.yml` and `npm audit` step in `.github/workflows/daily.yml` of `app`, `specs`, `blog`, `subjects/mathematics` (audit in its new `daily.yml`)
- [X] T025 [P] [US3] Update privacy texts `app/apps/web/src/content/legal/{en,fr}/privacy.md` to match T020-T022
- [X] T026 [US3] OWNER: two-factor authentication on GitHub and Cloudflare; protect `main` (pull request and approval required for everyone but the owner)
- [X] T027 [P] [US3] Blog post en + fr in `blog/`

## Phase 4: US4 Contributors (P3)

**Test**: a newcomer follows the guide and gets a new game passing.

- [X] T028 [US4] Verify outside pull requests run without secrets in `.github/workflows/ci-cd.yml` of the four repos
- [X] T029 [P] [US4] `specs/docs/contributing/getting-started.md`: clone layout, preview, add a game, validate, open a pull request, contribution terms (licence per content type, right to publish assets)
- [X] T030 [P] [US4] `specs/docs/contributing/schemas-and-contracts.md`: catalogue and manifest schemas, activity contract, collection and star rules, design system (link existing docs)
- [X] T031 [P] [US4] Refresh `specs/docs/architecture/ARCHITECTURE.md`; add `specs/docs/privacy-and-security.md`
- [X] T032 [P] [US4] `specs/docs/contributing/content-pipeline.md`: curriculum goals -> outline -> generation -> independent checks (correctness, age, translation) -> character visual sheet -> human approval; no child data to any tool
- [X] T033 [US4] `CONTRIBUTING.md`, `AGENTS.md`, `SECURITY.md` (short, linking to the above) in `app`, `specs`, `blog`, `subjects/mathematics`
- [X] T034 [US4] Check third-party licences (fonts, libraries, images, sounds) and list them in `app/THIRD-PARTY.md`
- [ ] T035 [US4] OWNER: have one person follow the guide; fix what blocks them
- [X] T036 [P] [US4] Blog post en + fr in `blog/`

## Phase 5: US5 French and English seas (P3)

**Needs**: 078, 096 T024, 097 deployed. **Test**: finish a topic in each new sea, in both interface languages.

- [X] T037 [US5] Amend the mathematics-only product constraint in `specs/.specify/memory/constitution.md` and `specs/docs/product/vision.md`
- [X] T038 [P] [US5] French competency list and syllabus, maternelle to grade 2, in `specs/docs/product/FRENCH-COMPETENCY-REFERENCE.md`
- [X] T039 [P] [US5] Same for English in `specs/docs/product/ENGLISH-COMPETENCY-REFERENCE.md`
- [X] T040 [US5] OWNER: approve both lists, 3+ island names, one friend per island and its visual sheet (approved 2026-12-30: school-language scope; Sound/Letter/Story Isle with Rimo, Bibi, Lulu; Echo Bay, Letter Cove, Story Peak with Ding, Inky, Mimo)
- [X] T041 [US5] Remove maths-only assumptions found by a second-subject check: friends and drawings read from the subject (`app/packages/core/subject-contract/src/sea.ts`, `app/apps/web/src/domain/sea/creatures.ts`, `components/sea/drawings`); subject list in `app/scripts/assembleSite.mjs`; extend `app/apps/web/src/App.secondSubject.test.tsx`
- [X] T042 [US5] Subject template (096 T024): `subjects/_template/` with island, game, friend and tests
- [X] T043 [US5] Listening scene using device speech in the sea's language, playable without a voice, in `app/packages/core/activity-ui/src/scenes/`; tests
- [X] T044 [US5] Create `subjects/french` (repo, CI deploy trigger, `sea.json`, `catalogue/`, 3 islands, 3 topics each) (repo `learncoreskills/french`)
- [X] T045 [US5] 18 French games in `subjects/french/islands/*/activities/` (one folder each; split per island when delegating)
- [X] T046 [US5] French friends and drawings in `subjects/french/`
- [X] T047 [US5] Create `subjects/english` as T044 (repo `learncoreskills/english`)
- [X] T048 [US5] 18 English games in `subjects/english/islands/*/activities/`
- [X] T049 [US5] English friends and drawings in `subjects/english/`
- [X] T050 [US5] Parent area shows progress per subject in `app/apps/web/src/components/parent/ProgressReport.tsx`; tests (already per sea in `SeaReport.tsx`; test added there, `ProgressReport.tsx` stays the maths competency summary)
- [ ] T051 [US5] OWNER: test with children; native-speaker read-through
- [X] T052 [P] [US5] Blog post en + fr in `blog/`

## Phase 6: US6 Community (P4)

**Needs**: US3, 097 deployed. **Test**: join, earn, see counts, leave; block `/api` and play.

- [X] T053 [US6] ADR `specs/docs/architecture/decisions/0010-community-service.md` and amend principle IV in `specs/.specify/memory/constitution.md`
- [X] T054 [US6] D1 schema (`player(id, nickname, country NULL, created_day)`, `player_card(player_id, card_id)` primary key on both, cascade delete) in `app/apps/community-api/migrations/`; binding in `app/wrangler.jsonc` (written but commented out until T063: the database is created at switch-on)
- [X] T055 [US6] Endpoints of contracts/community-api.md in `app/apps/community-api/src/`: unknown fields refused, card ids from the published list only, max 500 per call, rate limit without storing IP; publish the card list from `app/scripts/assembleSite.mjs`
- [X] T056 [US6] API tests (once-per-player count, delete, 400/401/413/429) in `app/apps/community-api/tests/`
- [X] T057 [US6] Nickname word lists (safe in en and fr) in `app/apps/community-api/src/nickname.ts`
- [X] T058 [US6] Client: off by default, `lcs.community.<childId>`, send earned card ids, fail silently; `app/apps/web/src/community/`; tests
- [X] T059 [US6] Adult-gated join, country list, leave and delete (reuse `components/parent/AdultCheck.tsx`), explanation for parents, en + fr, in `app/apps/web/src/components/parent/CommunityPage.tsx`
- [X] T060 [US6] Card popularity in `app/apps/web/src/components/sea/SeaCollection.tsx` (joined only) and world/country ranking on the community page
- [X] T061 [US6] Delete the local join when a child is deleted and delete the server profile; D1 backup export in `.github/workflows/daily.yml` of `app`, stored privately
- [X] T062 [US6] Privacy text: what is sent, retention, deletion, in `app/apps/web/src/content/legal/{en,fr}/privacy.md`
- [ ] T063 [US6] OWNER: legal review (GDPR, French child-data rules), record it in ADR-0010, then switch the feature on
- [X] T064 [P] [US6] Blog post en + fr in `blog/`

## Phase 7: US7 Two-device sync (P4)

**Test**: two devices, sync in either order, same result, nothing lost.

- [X] T065 [US7] Merge function (best stars, union of friends and reviews, highest looks, newest settings) with order-independence tests in `app/apps/web/src/backup/merge.ts`, `merge.test.ts`. No `deletedAt`: a child removed here and still in the saved copy is offered back for confirmation instead (see spec edge case)
- [X] T066 [US7] `savedAt` added to `app/apps/web/src/backup/payload.ts` (payload version kept at 1); an older payload without it reads as 0
- [X] T067 [US7] "Sync now" action in `components/parent/BackupPage.tsx` (pull, decrypt, merge, push; wrong passphrase changes nothing; saved-copy-only children need confirmation), en + fr; tests in `merge.test.ts`. "Delete remote copy" already existed (090)
- [X] T068 [P] [US7] Blog post en + fr in `blog/` (`2026-12-30-two-devices-in-step`)

## Phase 8: Close

- [X] T070 [P] Percentage of friends found per sea (FR-022), en + fr, in `app/apps/web/src/components/sea/SeaCollection.tsx`; `friendsFoundPercent` in `domain/sea/creatures.ts`, tests in `creatures.test.ts`. Independent: may be done at any time

- [ ] T069 Merge each shipped story into its domain spec in `specs/specs/domain/`; delete this folder when all are done. **Blocked**: stories still have open owner tasks (T035, T051, T063), so the folder stays for now

## Dependencies and parallel work

- Order: US1 -> US2 -> US3 -> US4 -> US5 -> US6 -> US7. US1, US2, US4, US7 are independent.
- T020 follows T002 (same folder). T023 follows T020. T058-T060 follow T055.
- Parallel: T005+T006; T029-T032; T038+T039; the French block (T044-T046) with the English block (T047-T049) after T043.

## Strategy

MVP = US1. Ship and check each story before the next. One fresh chat per phase (`implement-feature-group`).
