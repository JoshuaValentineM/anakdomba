# Documentation Map

Start with `PROJECT_CONTEXT.md`. Keep each fact in one place.

| Doc | Purpose | Status |
|-----|---------|--------|
| `PROJECT_CONTEXT.md` | Current state, UX decisions, fragile areas, known cleanup, release history | Current. Update on every notable change. |
| `AGENTS.md` | Short pointer and hard rules for coding agents (tracked in git) | Current |
| `.impeccable.md` | Design philosophy | Current |
| `AppStore/APP_STORE_METADATA.md` | App Store listing copy and settings | Current |
| `AppStore/APP_STORE_CONNECT_ANSWERS.md` | Answers for App Store Connect forms | Current. Re-check on feature or SDK changes. |
| `AppStore/PRIVACY_POLICY_DRAFT.md`, `AppStore/SUPPORT_DRAFT.md` | Sources for the public privacy and support pages | Publish changes to the public repo `AnakDombaApp/anakdombaapp.github.io` |
| `AppStore/ICLOUD_ONE_DEVICE_TEST.md` | CloudKit restore/deletion test plan | Current |
| `plans/release-1.1/` | Plan for version 1.1: `PLAN.md` (entry point, tasks, stop points, checklist, status), `DESIGN.md`, `COMPANION.md` | Current. The executing agent updates the status table. Move to `archive/` after release. |
| `docs/` | Old public GitHub Pages site (privacy, support), kept only for the live 1.0 app's links | Public. No internal notes. Do not edit; the current pages live in `AnakDombaApp/anakdombaapp.github.io`. |
| `archive/` | Historical pre-release documents | Not current. Do not edit. |

## Maintenance rules
- When a feature, version, build or release changes, update `PROJECT_CONTEXT.md` > Current State in the same commit.
- New release: record version, build, date and notable changes under Release History.
- Do not add status-style docs to the repo root. Add them to `AppStore/` or `archive/` as fits.
- Plans for a release go in `plans/release-<version>/`, starting with a `PLAN.md`. Planning happens with one agent; another agent executes from the files.
