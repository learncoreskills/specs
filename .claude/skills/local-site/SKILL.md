---
name: "local-site"
description: "Build the whole site (apps, mathematics subject, blog, docs) into distrib-local, serve it on localhost:3000, and run the SEO/AdSense readiness check. Scripts only, no judgment."
user-invocable: true
disable-model-invocation: true
---

## Purpose
Preview the full site locally and check it is SEO/AdSense ready. Every step is a script; nothing needs reasoning.
Scripts live in `C:/Dev/learnCoreSkills/specs/scripts/local/`. Output goes to `%TEMP%\lcs-local\`.

## Modes

| Mode | Script | Last line |
|---|---|---|
| `build` | `local-build.ps1` | `BUILD OK` / `BUILD FAIL: <step>` |
| `serve` | `local-serve.ps1` | `SERVING: http://localhost:3000` / `SERVE FAIL: <reason>` |
| `check` | `seo-adsense-check.ps1` | `SEO-ADSENSE READY` / `NOT READY: <n> failures` |
| `all` | build, then check, then serve | one last line per script |
| `stop` | `local-stop.ps1` | `STOPPED` |

## Execution Steps
One Bash call per script:
```bash
powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/local/local-build.ps1
powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/local/local-serve.ps1
powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/local/seo-adsense-check.ps1
powershell -NoProfile -File C:/Dev/learnCoreSkills/specs/scripts/local/local-stop.ps1
```
`all` = build, then check, then serve. Stop at the first build failure.

## Rules
- Read only the last line of each output.
- On `FAIL`, read only the last 40 lines of the named log file and report that. Do not reason through the whole build log.
- Never edit code, never commit.

## Files
- Build log: `%TEMP%\lcs-local\build.log`
- Serve PID: `%TEMP%\lcs-local\serve.pid`
- SEO/AdSense report: `%TEMP%\lcs-local\seo-adsense-report.txt`
