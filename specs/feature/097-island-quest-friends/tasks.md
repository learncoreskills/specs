# 097 — Tasks

## Phase 1 — Island path with mist (ISL)
- [x] T001 `domain/sea/topicPath.ts`: group stops by topic, find the current one, list open stops; tests
- [x] T002 `SeaIsland`: later topics as mist (no title, icon, name or link); fresh topic fades in
- [x] T003 `stepAfterRound` and the boat offer open stops only
- [x] T004 Component tests (new save, next topic opens, saved stars stay visible, direct link plays); update old ones
- [x] T005 Validate the app (lint, types, tests pass; coverage gate fails in untouched `progress-store`)

## Phase 2 — Keepsakes, friends, star hunt (KEEP, PROG, FR)
- [x] T010 `domain/sea/friendQuest.ts`: keepsakes, stars won / needed, friend step (lower grades count), card state, hunt order; tests
- [x] T011 Names and first drawings (three shapes + details) for the 12 new friends
- [ ] T012 `sea.json`: one creature per island, empty `groups` (mathematics repo) — on hold: the finish job deploys that repo; the app carries the table in `domain/sea/friends.ts`
- [x] T013 Saved data: per-friend step; migrate `look`, keep old friends; export/restore tests
- [x] T014 Island: friend shadow with fill and count, keepsake row, reactions at 1/4, 1/2, 3/4 (blink, wiggle, peek; no sound yet)
- [x] T015 Star hunt: empty stars, gold ring, "Next star", closest topic first, move on after three rounds
- [x] T016 Friend-found scene at the end of a round
- [x] T017 Remove the horn: pieces, review, groups, starter choice (first game no longer needs a friend)
- [x] T018 Parent Area: replace shell pieces and reviews with stars per island
- [x] T019 EN + FR strings; validate

## Phase 3 — Collection (COL)
- [x] T020 16 places; states empty / grey / pale dotted / full; stars left or step on the card
- [x] T021 Friend page: all steps with their grade, later ones grey; only a full-colour card opens it
- [x] T022 Moments when a card turns grey or pale
- [ ] T023 Tests; validate

## After
- [ ] T030 Blog write-up (`../blog`), trademark check of names, test with children
