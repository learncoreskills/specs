---
name: "ship-and-ci"
description: "Commit and push all changed repos (specs, app, blog, mathematics) to main, watch the GitHub Actions run, and on failure have a Sonnet agent diagnose and fix it, then ship again (max 3 attempts)."
user-invocable: true
disable-model-invocation: true
---

## Purpose
One command to get local work onto GitHub `main` and keep CI green. Mechanical work is done by
scripts; diagnosing and fixing a failure is done by one Sonnet subagent per attempt.

Scripts (all in `C:/Dev/learnCoreSkills/specs/scripts/`):
- `ship.ps1 -Message "<msg>" [-Repo x] [-Quick] [-DryRun]` — per changed repo: validate → stage → secret-scan → commit (with Co-Authored-By trailer) → pull --rebase → push `main`.
- `ci-status.ps1 [-Repo x] [-Wait]` — latest Actions run matching each repo's local HEAD; on failure saves failing step logs to `%TEMP%\lcs-ci\<repo>-<runid>\failed-steps.txt`. Exit: 0 green, 1 fail, 2 running/unknown, 3 API/token error.
- `validate.ps1` — lint → typecheck → test → coverage; last line `ALL PASS` or `FAIL: repo/step`.

The GitHub token lives OUTSIDE the repos at `%USERPROFILE%\.lcs\github-pat.txt` (or env `LCS_GITHUB_PAT`).
Never print it, never write it into a repo, never put it in a remote URL.

## Execution Steps

1. **Commit message.** Use the message the user gave. If none, use `chore: sync specs, app, blog, mathematics`.

1b. **Preflight.** `powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/preflight.ps1` (add `-Build` to also build the site into distrib-local). Last line `PREFLIGHT FAIL: ...` → stop and tell the user exactly what it says (expired GitHub token is the usual one: they create a fine-grained token with Contents RW + Actions read on specs/app/blog/mathematics and save it as one line in `%USERPROFILE%\.lcs\github-pat.txt`). Do not validate or commit before it passes.

2. **Ship.** Single Bash call:
   ```bash
   powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/ship.ps1 -Message "<msg>" -Trailer "<the Co-Authored-By line from the session attribution reminder>"
   ```
   - Last line `SHIPPED: ...` or `NOTHING TO SHIP` → go to step 3.
   - Last line `FAIL: <repo>/<step>` → go to step 4 with the validation log (`%TEMP%\lcs-validate\<repo>-<step>.log`). Do not retry the ship until a fix is made.
   - `FAIL: <repo>/push` / `pull` / `secret-scan` → stop and report to the user (auth, conflict, or leaked-token case). Do not force-push.
   - If it says the token is missing for push, tell the user to create `%USERPROFILE%\.lcs\github-pat.txt`.

3. **Wait for CI.** Single Bash call:
   ```bash
   powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/ci-status.ps1 -Wait
   ```
   - `CI GREEN` (exit 0) → done.
   - `CI FAIL: <repo> run <id> -> <report path>` (exit 1) → step 4 with that report path.
   - `CI UNKNOWN` / `CI RUNNING` (exit 2) → report which repos and stop; do not loop.
   - `CI UNKNOWN: GitHub API error` (exit 3) → report that the token is missing or lacks Actions read; stop.

4. **Fix (attempt n of 3).** Spawn ONE agent with the Agent tool, `subagent_type: "general-purpose"`, `model: "sonnet"`. Brief it with only:
   - the repo directory (absolute path: `C:\Dev\learnCoreSkills\<specs|app|blog|subjects\mathematics>`),
   - the log/report path (a validation log or the `failed-steps.txt`),
   - the rules below,
   - the reply format below.

   Rules to put in the brief:
   - Find the root cause from the log; fix it in the working tree of that repo only.
   - Do not weaken tests (no deleting/skipping assertions), do not disable lint rules or coverage thresholds, do not change `.github/workflows` secrets, permissions or deploy steps. If the only fix is one of those, reply `CANNOT FIX`.
   - Do not commit, push or touch git history. The script does that.
   - Verify with `powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/validate.ps1 -Repo <repo>` and keep going until the last line is `ALL PASS` (or report the failing step).
   - Reply in ≤100 words, exactly:
     `ROOT CAUSE: <one line>` / `FILES: <paths>` / `VALIDATE: ALL PASS | FAIL: <step>` — or `CANNOT FIX: <reason>` (e.g. missing secret, external outage, needs owner decision).

5. **Re-ship.** If the agent says `VALIDATE: ALL PASS`, go to step 2 with message `fix(ci): <ROOT CAUSE line, shortened>`, then step 3. Count the attempt; after 3 failed attempts, stop.

6. **Report** in a few lines: what was shipped (commit shas), final CI state, and any `CANNOT FIX` reason or unresolved failure with its report path. Do not paste logs.

## Guardrails
- Never `git push --force`, never `--no-verify`, never switch branches (work is on `main`).
- Each attempt is one ship + one CI wait + one fix agent. Max 3 attempts per invocation.
- A push to `main` triggers deploy jobs in some repos (e.g. specs publishes docs to distrib). Say so when reporting if a deploy ran.
