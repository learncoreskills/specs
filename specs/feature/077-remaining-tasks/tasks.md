# Tasks 077

## Phase 1: Preschool (owner)
- [ ] T144 Manual check per `quickstart.md` step 4: build + serve (`app/scripts/build.ps1`, `serve.ps1`), Touch Once at 360px with 10 objects, in French, with reduced motion on. (from 051; owner)

## Phase 2: AdSense (owner, human-gated)
- [ ] T045 [US2] Owner review gate: for each article, owner reads, fact-checks against the competency reference, edits, then sets `reviewed: true`, `reviewedBy`, `reviewedOn` in front-matter (R2). Confirm >= 12 reviewed pairs, then run `scripts/validate.ps1 -Repo blog` (expect `ALL PASS`). Human-gated; do not set `reviewed: true` on the owner's behalf. (from 058; owner)
- [ ] T070 Run the spec 058 quickstart validation (steps 1-3; see the `ads-and-consent` domain spec) and tick the manual owner items 4-5. (steps 1-2 verified 2026-10-20; step 3 live smoke fails C2,C3 until redeploy; manual items 4-5 left to owner) (from 058; Claude steps 1-3, owner items 4-5)
- [ ] T027 Owner follow-ups (report, do not automate): deploy via `../app/scripts/build.ps1`, check the home page from an EEA location, and consider re-submitting the site to AdSense; keep the `adsEnabled` kill-switch in mind for Quebec. (from 061; owner)
- [ ] T028 Deploy and run `smokeLive` on the live site (owner; not done, blocked on the owner's push) (from 075; owner)
- [ ] T029 Owner: AdSense settings, consent message, Search Console resubmit (owner; manual) (from 075; owner)

## Phase 3: carried over from the company reviews of 2026-10-09 (reviews deleted)
- [ ] O1 Owner: confirm `region` and `donationUrl` in `app/apps/web/src/config/siteConfig.ts` (contact email is set; donation URL is empty, which hides the banner).
- [ ] O2 Owner: AdSense account settings (Auto ads off, child-directed setting, consent message published).
- [ ] O3 Owner: check that the tags fired by the GTM container match the privacy policy.
- [ ] O4 Owner: the 13 parent article pairs carry `reviewed: true` in `../blog`; confirm that review is yours, then close T045.
- [ ] O5 Owner: decide on privacy-respecting audience measurement (baseline for organic sessions and returning learners).
- [ ] O6 Owner: review the Fractopia world games in the browser (look, difficulty ladder, French wording; from 081 T006).
