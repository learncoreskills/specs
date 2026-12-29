# 096 — Tasks

Packages and decisions: [spec.md](spec.md).

## W1 Collection page
- [x] T001 `/collection` with the crew boat, one shelf per sea, and a page per creature
- [x] T002 Crew independent of the subject: each sea declares its creatures, `creatures.ts` gathers them; tested with a fake second sea
- [x] T003 Unknown friends are kept in the saved quest, the export and the restore
- [x] T004 Old crew and captain addresses redirect
- [x] T005 Another starter joins when the child finishes a grade (D7)
- [x] T025 Creatures grow: six looks, one more per finished grade; a creature's page shows them all and the one it has now

## W2 Main page
- [x] T006 Home with a child shows the seas: maths open, 19 in the mist, collection door
- [x] T007 Home step in the trail; back goes where the child came from
- [x] T008 No ads on the main page and the collection when a child is playing
- [x] T009 Browser check extended to the main page, collection, a friend and a creature still to meet
- [x] T010 Blog post updated (en + fr)
- [x] T011 Deploy W1 to W3 (owner, 2026-12-28)

## W3 One result for every activity
- [x] T012 One result type and one scoring rule for questions, games and creature powers (D3, D4)
- [x] T013 Conformance test on the items a standalone game reports

## W4 The app works with any subject
- [x] T014 Islands, creatures and stories described in the maths repo, read by the app from `sea.json`
- [x] T015 The game's screens, loader, contract and saved keys no longer name mathematics; a made-up second subject plays a round in the tests
- [x] T016 Open seas read from `/subjects/index.json`

## W5 Activity plugins in mathematics
- [x] T017 Boundary check per activity; the 29 unlisted activities recorded, any other is an error
- [x] T018 Layout `islands/<island>/activities/<id>` with discovery, checks and generators; finish loop, scripts and docs updated
- [x] T019 One definition per world, with a test that an activity reaches one world at most
- [x] T020 Nx finds islands and activities by their manifests, with a test cache
- [x] T021 Name, description and grade in the activity's folder; the app's own lists are gone
- [x] T022 One manifest and one generator for both kinds of activity
- [x] T023 One bundle per world, loaded when its island opens

## Deployment
- [ ] T026 Deploy mathematics, then the app (spec, *Deployment*). Committed 2026-12-29

## W6 Second subject
- [ ] T024 Subject template (on hold: maths only for now)
