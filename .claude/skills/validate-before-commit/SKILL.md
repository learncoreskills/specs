---
name: "validate-before-commit"
description: "Run the app repo's pre-commit validation suite (lint, typecheck, test, coverage) via a single script instead of running each command separately."
user-invocable: true
disable-model-invocation: false
---

## Purpose

Before committing changes in the `app` repo, the full validation suite must pass: lint, typecheck,
test, coverage, in that order (see project feedback memory `testing_before_commit`). Running each
command separately and reading the full output of each burns a lot of tokens. This skill runs them
all in one script invocation instead.

## Execution Steps

1. Run the validation script with a single Bash call:
   ```bash
   /home/vboxdev/Dev/learn-core-skills/app/scripts/validate.sh
   ```
2. Do not re-run the individual `npm run lint` / `npm run typecheck` / `npm run test` /
   `npm run coverage` commands yourself — the script already runs them in order and stops at the
   first failure.
3. Read only the tail of the output to determine the result:
   - If the output ends with `ALL PASS`, validation succeeded — proceed to `git add` / `git commit`.
   - If the output ends with `FAIL: <step>`, validation failed at that step. Do not commit. Fix the
     underlying issue, then re-run this skill from the top (all four steps again) before committing.
4. Report the result to the user concisely (pass, or which step failed) instead of pasting the full
   script output.
