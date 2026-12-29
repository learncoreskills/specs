# Quickstart: how to check each story

Automated gate for every story: `scripts/validate.ps1 -Repo app -Quick` (add `-Repo <subject>` when a subject
changed); read the last line. The manual checks below are the owner's (constitution: no browser automation).

Build and view: `../app/scripts/build.ps1`, then `../app/scripts/serve.ps1`.

| Story | Manual check | Expected |
|---|---|---|
| US1 | Browse home, syllabus, article, game with the network panel open | No ad, no ad domain, no consent banner |
| US2 | Open a sea, go offline, reload, play | Plays, stars saved; unopened sea shows the message |
| US3 | Check response headers and cookies | CSP present, no cookie |
| US4 | Follow CONTRIBUTING from a fresh clone | New game passes and shows in the preview |
| US5 | Seas home, French then English sea, en and fr | Games play, keepsake earned, parent area per subject |
| US6 | Join, earn a friend, leave; then block `/api` | Counted once; removed; games unaffected |
| US7 | Play on two browsers, sync both twice | Same progress, nothing lost |
