# Documentation Map

Start with `PROJECT_CONTEXT.md`. Keep each fact in one place.

| Doc | Purpose | Status |
|-----|---------|--------|
| `PROJECT_CONTEXT.md` | Current state, UX decisions, fragile areas, known cleanup, release history | Current. Update on every notable change. |
| `AGENTS.md` | Short pointer and hard rules for coding agents (tracked in git) | Current |
| `.impeccable.md` | Design philosophy | Current |
| `AppStore/APP_STORE_METADATA.md` | App Store listing copy and settings | Current |
| `AppStore/APP_STORE_CONNECT_ANSWERS.md` | Answers for App Store Connect forms | Current. Re-check on feature or SDK changes. |
| `AppStore/PRIVACY_POLICY_DRAFT.md`, `AppStore/SUPPORT_DRAFT.md` | Sources for the public pages in `docs/` | Keep in sync with `docs/privacy`, `docs/support` |
| `AppStore/ICLOUD_ONE_DEVICE_TEST.md` | CloudKit restore/deletion test plan | Current |
| `docs/` | Public GitHub Pages site (privacy, support) | Public. No internal notes. |
| `archive/` | Historical pre-release documents | Not current. Do not edit. |

## Maintenance rules
- When a feature, version, build or release changes, update `PROJECT_CONTEXT.md` > Current State in the same commit.
- New release: record version, build, date and notable changes under Release History.
- Do not add status-style docs to the repo root. Add them to `AppStore/` or `archive/` as fits.
