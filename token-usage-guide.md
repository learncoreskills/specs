# Token usage: do / don't

Based on an audit of this project's session transcripts (permissions, CLAUDE.md files, memory,
skill sizes).

## Do
- Use absolute paths instead of `cd`-ing into a repo first — every `cd` is an extra round trip
  and, pre-allowlist, an extra prompt. (222+ `cd` calls into `app` alone were observed.)
- Run slow commands (`vitest`, builds) with `run_in_background: true`, output redirected to the
  scratchpad dir, and poll with `Monitor`/`ScheduleWakeup`. Foreground runs got killed by timeout
  repeatedly (exit 143/144) and had to be rerun from scratch.
- Use the project's scripts (`validate-before-commit` skill / `app/scripts/validate.sh`) instead
  of chaining lint+typecheck+test+coverage manually — one call vs. four, and it's already wired
  to the memory rule.
- Trust a successful Edit/Write — don't Read the file back afterward "to check." The tool already
  errors if the edit failed.
- Keep one canonical copy of any cross-repo rule (e.g. the blog write-up rule now lives only in
  `blog/CLAUDE.md`; `specs/CLAUDE.md` and `app/CLAUDE.md` just point to it) instead of restating
  it per repo, so it's loaded once and can't drift.
- Let `.claude/settings.json` allowlist routine read-only/build commands per repo (now set up for
  `app`, `specs`, `blog`) so they run without a prompt-and-retry cycle.
- Split feature work across chats by stage: `plan-feature` (spec+clarify+plan+tasks together, one
  chat), `implement-feature-group` (one chat per task-group, stops and hands off between groups),
  `docs-blog` (manual, once implementation is done). Each chat only loads the context its stage
  needs instead of one chat accumulating the whole feature's history.

## Don't
- Don't probe for files/paths with speculative `ls`/`cat` before checking — several sessions had
  `ls: cannot access '../subject-math'` / `app/packages/exercises` type misses. Use `Glob`/`Grep`
  or ask once instead of guessing paths.
- Don't use foreground `sleep` to wait on anything — it's blocked, and every blocked attempt is a
  wasted turn. Use `Monitor` or `ScheduleWakeup`.
- Don't write scratch/log output to `/tmp` directly — use the session scratchpad path (avoids
  "No such file" follow-ups from other tools not finding it).
- Don't let the same fact live in three CLAUDE.md files — pick one owner and link to it.
