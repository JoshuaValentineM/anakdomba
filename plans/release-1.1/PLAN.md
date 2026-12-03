# Release 1.1 Plan

> Entry point for the agent that executes version 1.1. Read it fully before starting.
> Planned 2026-12-03 by the owner (Joshua) with Kiro. Status: **ready for execution**.
> Companion files: [DESIGN.md](DESIGN.md) (design refinement) and [COMPANION.md](COMPANION.md) (Partner Refleksi).

## Read first
1. `AGENTS.md`, then `PROJECT_CONTEXT.md`, especially "Building and Testing", "Branching Rules" and "Current Known Fragile Area".
2. This file, then `DESIGN.md` and `COMPANION.md`.

## Goal
Ship **version 1.1, build 1** to the App Store with:
1. The fixes already on `development`: emotion card long-press, full feeling detail, view cleanup, UI tests, working CI.
2. **Design refinement**: calm and soft, but no longer plain. See `DESIGN.md`.
3. **Partner Refleksi**: pair with one trusted person to share whether you reflected today, a shared streak, gentle nudges and support requests. Partners never see each other's reflections. See `COMPANION.md`.

## Hard rules
- Everything in `AGENTS.md` > Rules still applies: songs are metadata only, Bible text is TB © LAI 1974 with attribution, no new verses unless verified, no ads, analytics, tracking or developer server, and `docs/` is public.
- **Ask the owner before every commit, push and merge.** Show the diff, test results and screenshots first. (Owner decision, 2026-12-03.)
- One branch per task (see Tasks), branched from `development`, merged back by pull request with a merge commit. Never commit to `main` or `staging` directly.
- Commit files by name. Run `git add`, `git commit` and `git push` as separate commands. Leave out `project.pbxproj` changes that Xcode made by itself, unless the task needs a project change; say so in the PR.
- **No SwiftData model changes in 1.1.** Leave `UserReflection.songReflectionText` and the hidden "Pengakuan Diri" step as they are.
- Partner Refleksi adds CloudKit record types. The owner must deploy the CloudKit schema to Production before the first TestFlight build. A deployed schema cannot be undone, so list every record type and field for the owner first.
- All new or changed Indonesian text goes through the copy tables in `DESIGN.md` and `COMPANION.md`. The owner approves them at a stop point. Do not ship copy that is not in a table.
- Label every claim in a report as **verified** (you ran or saw it) or **unverified**.
- Update the Status table below and `PROJECT_CONTEXT.md` in the same commit as each change.

## Stop points (wait for the owner)
| # | When | What you give the owner | Owner decides |
|---|------|-------------------------|---------------|
| S1 | After the design prototype (D0) | Before and after screenshots (light and dark), 2 or 3 accent colour options, both `Tidak yakin` layouts, the filled copy table | Design details, accent colour, copy |
| S2 | After the Partner Refleksi spike (P0) | A written result: does a nudge reach the other iPhone without a server, how fast, what failed | Continue with P1, or move Partner Refleksi to a later release |
| S3 | Before the crisis line ships (inside P1) | The hotline verified on an official Indonesian government source, final wording | Approve the wording |
| S4 | Before promoting `development` to `staging` | Full test results, screenshots, release checklist status | Promote |

Also stop and ask before anything that changes the data model, the privacy promise, the minimum iOS version or the scope.

## Tasks
D0 and P0 touch different files and can run in parallel. D1 to D6 start after S1. P1 starts after S2 and after D2, because the Partner Refleksi section lives on the new Home.

| ID | Branch | Task | Needs | Done when |
|----|--------|------|-------|-----------|
| T0 | `feature/design-capture` | Extend the screen tour: seed sample reflections and capture light, dark, large text and iPhone SE (`DESIGN.md` > Capture) | none | The tour produces screenshots in all 4 setups and stays skipped in CI |
| D0 | `feature/design-prototype` (never merged) | Quick prototype of the direction (`DESIGN.md` > Prototype) | T0 | Owner decides at S1 |
| D1 | `feature/design-foundation` | Warm background, accent colour, serif headings, fewer outlines (`DESIGN.md` > Foundation) | S1 | All screens use the new theme in light and dark |
| D2 | `feature/home-daily-page` | Home as a daily page: verse of the day with text, week strip (`DESIGN.md` > Home) | D1 | Unit tests for verse of the day and week strip pass |
| D3 | `feature/emotion-grid-polish` | Grid colour, new title, `Tidak yakin` entry, real disabled state, no fake loader, sheet fixes (`DESIGN.md` > Emotion grid) | D1 | All `EmotionSelectionUITests` pass; card gesture checklist done |
| D4 | `feature/reflection-layout` | Compact verse and song header, save button on the last step, fuller save summary (`DESIGN.md` > Reflection) | D1 | Writing box visible without scrolling on iPhone 17 and SE |
| D5 | `feature/history-polish` | One-line preview, empty filter message, read-only view (`DESIGN.md` > History) | D1 | New UI tests for preview and read view pass |
| D6 | `fix/settings-copy` | Settings and storage-error text (`DESIGN.md` > Settings) | S1 | Copy matches the approved table |
| P0 | `feature/partner-spike` | Feasibility spike (`COMPANION.md` > Spike) | Owner's second Apple ID | Owner decides at S2 |
| P1 | `feature/partner-refleksi` | The feature (`COMPANION.md` > Scope) | S2, D2 | Streak unit tests pass; two-device test passes; S3 done |
| R1 | `staging`, then `main` | Release (checklist below) | All above, S4 | 1.1 live, tagged |

## Testing (every task)
- Build and test with the command in `PROJECT_CONTEXT.md` > Building and Testing (agents in a sandbox need the compiler flag noted there). Use iOS 27.2 simulators.
- Run the full suite before each pull request. CI on GitHub takes about 19 minutes per run.
- When visible text changes, update `AnakDombaUITests/UITestSupport.swift` and the affected tests in the same change.
- Every visual change: before and after screenshots from the screen tour, in light and dark. Also check the largest standard text size (`extra-extra-extra-large`) and the iPhone SE.
- Any change to `SelectEmotionView`: run the card gesture checklist in `PROJECT_CONTEXT.md`.
- The owner runs checks only a real device can do: haptics, real iCloud sync, and whether partner notifications arrive.

## Owner inputs needed
| When | What |
|------|------|
| P0 start | A second Apple ID (free; needs an unused email address and a phone number), signed into a simulator or a second device. The agent never types passwords. |
| S1 to S4 | The decisions in the stop point table |
| R1 | CloudKit schema deploy, archive and upload, App Store Connect changes (checklist) |

## Release checklist (R1)
O = owner, A = agent.
- [ ] A: after S4, open a pull request `development` -> `staging` and merge it with a merge commit (with the owner's approval).
- [ ] A: on `staging`, set `MARKETING_VERSION = 1.1` and `CURRENT_PROJECT_VERSION = 1` for the `AnakDomba` target, Debug and Release. Test targets stay unchanged.
- [ ] A: list every new CloudKit record type and field. O: deploy the schema to Production in CloudKit Console.
- [ ] A: confirm the push and sharing setup from P1 (`aps-environment`, `remote-notification` background mode, `CKSharingSupported`).
- [ ] A: draft the privacy policy and support changes for Partner Refleksi in `AppStore/PRIVACY_POLICY_DRAFT.md` and `AppStore/SUPPORT_DRAFT.md`. After the owner approves, publish them in the public repo `AnakDombaApp/anakdombaapp.github.io`. Do not edit `docs/` in this repo; it only serves the old URLs.
- [ ] A and O: re-check the App Privacy answers in `AppStore/APP_STORE_CONNECT_ANSWERS.md`.
- [ ] O: archive from `staging`, upload, and test on TestFlight with two Apple IDs on two real iPhones: pair, nudge, support request, streak, pause, unpair.
- [ ] A: draft the What's New text (Indonesian), new App Store screenshots, and App Review notes that explain Partner Refleksi and how to test it.
- [ ] O: in App Store Connect, set the Privacy Policy URL to [anakdombaapp.github.io/privacy](https://anakdombaapp.github.io/privacy/), the Support URL to [anakdombaapp.github.io/support](https://anakdombaapp.github.io/support/) and the Marketing URL to [anakdombaapp.github.io](https://anakdombaapp.github.io/), then submit.
- [ ] A: after release, merge `staging` -> `main`, tag `v1.1-build1`, update `PROJECT_CONTEXT.md` (Current State, Release History) and move this folder to `archive/`.
- [ ] O: only after 1.1 is live, make `JoshuaValentineM/anakdomba` private (see `PROJECT_CONTEXT.md` > Risks; check the Actions quota first).

## Status
Update this table in the same commit as each change.

| ID | Status | Pull request | Notes |
|----|--------|--------------|-------|
| T0 | not started | | |
| D0 | not started | | |
| D1 | not started | | |
| D2 | not started | | |
| D3 | not started | | |
| D4 | not started | | |
| D5 | not started | | |
| D6 | not started | | |
| P0 | not started | | |
| P1 | not started | | |
| R1 | not started | | |
