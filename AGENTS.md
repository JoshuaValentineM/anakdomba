# AGENTS.md - AnakDomba

## Project Overview

- **Type**: SwiftUI iOS app, iPhone-only, portrait-only (iOS 17.0+)
- **Status**: Live on the App Store (version 1.0, build 5). Next planned release: 1.1 build 1. See `PROJECT_CONTEXT.md` > Next Release and Current State.
- **Executing 1.1?** Start at `plans/release-1.1/PLAN.md`.
- **Read `PROJECT_CONTEXT.md` first.** It is the single source of truth. Update it in the same commit as any change (see its "How To Update This File").
- **Language**: Swift, no third-party dependencies
- **UI language**: Indonesian
- **Architecture**: SwiftUI with Home, Reflection, History, and Settings flows
- **Entry point**: `AnakDomba/AnakDombaApp.swift` → `ContentView`
- **Docs map**: `DOCUMENTATION.md`

## Build & Run

- Open `AnakDomba.xcodeproj` in Xcode
- Select an iOS Simulator (e.g., iPhone 17)
- Press `Cmd + R` to run; `Cmd + U` runs `AnakDombaTests` and `AnakDombaUITests`
- Agents building from a sandboxed shell: see `PROJECT_CONTEXT.md` > Building and Testing for the required compiler flag and the screen tour

## Key Files

| File | Purpose |
|------|---------|
| `AnakDombaApp.swift` | App entry point, SwiftData `ModelContainer` (private CloudKit sync) |
| `Views/ContentView.swift` | Main TabView (Beranda + Riwayat), Home screen, `Mulai Refleksi` link, Settings entry |
| `Views/Home/SelectEmotionView.swift` | Emotion grid (gesture handling is fragile; re-test after edits). `Tidak yakin` sheet is in `SelectEmotionView+ConfusedSheet.swift` |
| `Views/Reflection/ReflectionView.swift` | Guided reflection screen; helpers in `ReflectionContentCards.swift`, `SaveSummaryView.swift`, `WizardStepView.swift` |
| `Views/Reflection/ReflectionPadLayout.swift` | Experimental iPad layout, parked |
| `Views/History/HistoryView.swift` | Saved reflection list, filters, delete, reopen |
| `Views/Settings/SettingsView.swift` | Reminders, iCloud status, JSON export, delete-all-data, attribution, privacy/support links |
| `Views/PersistenceUnavailableView.swift` | Fallback screen with retry if storage fails to start |
| `Models/Reflection.swift` | SwiftData model `UserReflection` |
| `Models/EmotionContent.swift` | Verse (21, TB © LAI 1974) and song (title + artist only) content per emotion |
| `Services/` | `PersistenceController`, `ReminderScheduler`, `EmotionMatcher`, `ReflectionExporter` |
| `Components/`, `Theme/` | Reusable UI (glass effect, emotion backgrounds) and theme |
| `AnakDombaTests/` | Unit tests: emotion matcher, draft state, export, persistence |
| `AnakDombaUITests/` | XCUITest: emotion card gestures, `Tidak yakin` sheet, on-demand screen tour |
| `AppStore/` | App Store Connect answers, metadata, privacy/support drafts, iCloud test plan |
| `docs/` | Public GitHub Pages site (privacy, support). Do not put internal or private docs here. |

## Navigation Flow

```
ContentView (TabView)
├── Beranda (Home)
│   ├── "Mulai Refleksi" link → SelectEmotion → ReflectionView
│   └── Gear → SettingsView
└── Riwayat (History)
```

## Rules

- Songs are metadata only: title and artist. No lyrics, audio, album art, streaming links or playback.
- Bible text is TB © LAI 1974 with attribution. Keep quotations short and re-verify any new verse.
- No ads, analytics, tracking, or developer server. Reflections stay on-device and in the user's private iCloud.
- Changing the SwiftData model requires deploying the CloudKit schema to Production before release.
- `docs/` is public. Never commit private notes there.

## Notes

- `AGENTS.md` is tracked in git. Keep it a short pointer plus the hard rules; put details in `PROJECT_CONTEXT.md`.
- Ask the owner before commits, pushes, merges and any change to scope, version, privacy or the data model.
- CI: GitHub Actions (`.github/workflows/ci.yml`) builds and tests on PRs.
- Branching: see `PROJECT_CONTEXT.md` > Branching Rules (feature/* -> development -> staging -> main).
