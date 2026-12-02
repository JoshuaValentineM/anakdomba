# AnakDomba - Project Context

> Doc map: see [DOCUMENTATION.md](/Users/joshua/Projects/AnakDomba/DOCUMENTATION.md). Last reviewed: 2026-12-02.

## Current State
- **Live on the App Store** as version `1.0`, build `5` (per App Store Connect, confirmed by the owner).
- Release date: 3 August 2026 (confirmed by the owner).
- CloudKit schema: deployed to Production (confirmed by the owner: data restores on a different iPhone).
- **Build number:** the project is set to `CURRENT_PROJECT_VERSION = 5`, matching the live build. It was committed after release (the number was set in Xcode at archive time). Git tag `v1.0-build5` marks that commit. Whether build 5 had any other change beyond the number is unknown.
- Minimum iOS: 17.0. iPhone-only (`TARGETED_DEVICE_FAMILY = 1`), portrait-only.
- iPad: an experimental layout exists (`ReflectionPadLayout.swift`) but is parked for v1. It may be developed later if needed.
- Tests: `AnakDombaTests` (emotion matching, draft state, export, persistence). CI: GitHub Actions builds and runs tests.
- No third-party dependencies. No developer-run backend.

## Project Summary
- Project: `AnakDomba`
- Platform: iOS app built with SwiftUI
- Persistence: SwiftData with private CloudKit sync on the main `AnakDomba` target
- App purpose: emotion-based Christian reflection flow with verse/song guidance and saved reflection history
- Current development focus: post-launch maintenance and planning the next version
- Current main flow:
  - `ContentView` -> `HomeView` -> (`Mulai Refleksi` link) -> `SelectEmotionView` -> `ReflectionView`
  - Saved reflections are shown in `HistoryView`
  - Home gear opens `SettingsView` for reminders, notification status, iCloud status, JSON export of all reflections, delete-all-data, and privacy/support links

## Important Files
- [AnakDombaApp.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/AnakDombaApp.swift)
  - App entry point
  - Provides SwiftData `ModelContainer` configured for `iCloud.com.joshuamanik.anakdomba`
- [ContentView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/ContentView.swift)
  - Main tab structure for Home and History
- [SelectEmotionView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/Home/SelectEmotionView.swift)
  - Emotion selection UI
  - Includes `Tidak yakin` helper flow
- [ReflectionView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/Reflection/ReflectionView.swift)
  - Reflection screen with verse, song, step flow, save flow
- [ReflectionPadLayout.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/Reflection/ReflectionPadLayout.swift)
  - Experimental regular-width/iPad reflection layout; parked while iPhone polish is prioritized
- [HistoryView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/History/HistoryView.swift)
  - Reflection history list and navigation back into saved reflections
- [SettingsView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/Settings/SettingsView.swift)
  - Reminder setup, notification permission status, iCloud account status, export all reflections (JSON to Files), delete all data, content attribution, privacy/support links
- [ReminderScheduler.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Services/ReminderScheduler.swift)
  - Local daily devotional reminder scheduling
- [PrimaryButton.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Components/PrimaryButton.swift)
  - Reusable button with glass effect
- [Reflection.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Models/Reflection.swift)
  - SwiftData `@Model` for saved reflections
- [EmotionKeywords.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Resources/EmotionKeywords.swift)
  - Keyword matching source for `Tidak yakin`

## Data Model
- Persisted model: `UserReflection`
- Stores:
  - emotion label + emoji
  - verse reference + verse text
  - song title + artist
  - presence / gratitude / review / verseReflection / songReflection / action text
  - created / updated timestamps

## Emotion System
- Main emotion cards:
  - `Marah` -> red
  - `Ragu` -> purple
  - `Takut` -> teal
  - `Sedih` -> blue
  - `Senang` -> yellow
  - `Jijik` -> green
  - `Terkejut` -> orange
  - `Tidak yakin` -> gray

## Current UX Decisions

### Current Product Focus
- v1 is live. Prioritize stability, then the next version's scope.
- Keep the existing iPad reflection layout available, but avoid expanding iPad-specific work unless the owner decides to.
- V1 is iPhone-only for the main `AnakDomba` target.
- Reflection notes are private user content; v1 has no social sharing, public profiles, or accounts. The only data-out feature is a private JSON export saved to the Files app (no upload to any server) plus delete-all-data.
- Bible content uses a small TB © LAI 1974 verse dataset with attribution and original devotional prompts.
- Songs stay metadata-only: title and artist, with no lyrics, audio, album art, Spotify, streaming links, or external playback.

### Select Emotion Screen
- Keep `Bagaimana wajahmu saat ini?` as the navigation title only
- Subtitle/helper text under it:
  - `Pilih yang sesuai dengan perasaanmu.`
  - `Tahan untuk melihat detail perasaan.`
- Page uses a subtle top tint based on the selected emotion
- `Mulai` button uses a softened tint derived from the selected emotion, not the raw bright emotion color
- Emotion cards:
  - Front side should stay visually simple: emoji + emotion label only
  - Long press flips card to detail side
  - Tap selects the emotion
  - Only one card should be flipped at a time
  - Selecting another emotion should reset any flipped card
- `Tidak yakin` card opens a helper sheet

### Reflection Screen
- Emotion color is used as subtle accent, not as an overwhelming full-screen fill
- Section labels were intentionally added for harmony:
  - `Ayat Alkitab`
  - `Lagu Rohani`
  - `Refleksi atas Perasaan ...ku`
- Title-to-content spacing was normalized
- Song carousel top alignment was fixed so its gap matches other sections
- Reflection step area uses a progress bar instead of a simple divider
- Reflection text editor is fixed-height and scrolls internally
- Reflection card height was reduced from the earlier larger version
- Verse cards show reference, full TB verse text, original prompt, and compact LAI attribution.

### History Screen
- History cards use emotion-based color tint by saved emotion label
- Opening a saved reflection should restore the correct emotion color
- `Ragu` must reopen purple, not blue

## `Tidak yakin` Sheet Behavior
- The sheet is a multi-step helper flow:
  1. User writes what happened
  2. App suggests possible emotions
  3. User either picks a suggestion or goes back to manual choice
- Sheet styling:
  - Uses material/glass-like background, not an opaque dark block
  - Input area is glass-style too
- Suggestion step behavior:
  - If no suggestions are found:
    - Do not show `Berdasarkan tulisanmu, mungkin kamu merasa:`
    - Show a proper empty state message
    - Show button text: `Kembali pilih perasaan`
  - If suggestions are found:
    - Show `Berdasarkan tulisanmu, mungkin kamu merasa:`
    - Center results if count is 1 or 2
    - Use grid if count is 3+
    - Show `Atau`
    - Then show `Kembali ke pilih perasaan`

## Navigation / Save Behavior
- After tapping `Simpan` in `ReflectionView`, save success modal appears
- Tapping `Tutup Refleksi` should return user to Home, not stop on `SelectEmotionView`
- This was implemented using notifications between `ReflectionView` and `SelectEmotionView`
- Saved reflections should appear in `HistoryView`

## Session Work Completed

### General cleanup
- Removed unused view-model files that were no longer connected to the active SwiftUI screens.
- Removed the default `SwiftUIView.swift` placeholder.
- Removed the old `SelectEmotion_Old.swift` implementation.
- Removed unused legacy subviews from `ReflectionView.swift` and `HistoryView.swift`.

### ReflectionView work
- Added section titles above verse card and song carousel
- Normalized spacing between titles and content
- Fixed song carousel top gap issue caused by `TabView`
- Reworked emotion color usage to be more subtle and component-based
- Made reflection screen more adaptive for light/dark surfaces
- Removed excessive borders after testing
- Replaced divider with progress bar
- Made step content area constrained and scrollable
- Made text editor fixed-height so it scrolls instead of expanding
- Tuned reflection card and spacing to feel more compact
- Back toolbar button hit area was expanded to full usable tap target

### History / navigation work
- History cards reopen reflections with the correct emotion color
- Return-to-home flow after save was implemented
- History refresh logic was reworked multiple times due debugging

### SelectEmotionView work
- Added subtle selected-emotion page tint
- Tuned `Mulai` button tint to match selected emotion more softly
- Added helper subtitle lines below the nav title
- Tried multiple card-detail interaction patterns:
  - info icon flip
  - long press flip
- Final intended direction:
  - no visible info icon clutter
  - long press anywhere on card for detail
  - tap anywhere on card to select
  - only one flipped card at a time
- `Tidak yakin` suggestion and empty-state flow was refined
- Bottom `Mulai` area was iterated between floating / glass / block styles

## Current Known Fragile Area
- The most fragile part of the code right now is `SelectEmotionView` gesture handling on emotion cards.
- There have been several iterations around:
  - tap to select
  - long press to flip
  - preventing long press release from also triggering tap
  - ensuring the whole card is tappable, not only the emoji/text area
- If future chats touch `SelectEmotionView`, this is the first thing to verify in simulator:
  1. tap anywhere on card selects
  2. long press anywhere flips
  3. long press again while flipped flips back
  4. selecting another emotion resets the previously flipped card

## Current Known Styling Intent
- The app should feel calm, soft, and emotionally guided
- Reflection screen is currently the strongest visual reference for “good color usage”
- Select emotion screen should not feel flat, but also should not feel over-designed
- The user prefers:
  - subtle tinted surfaces
  - simple card faces
  - minimal extra icons
  - no repeated titles

## Practical Notes For Future Chats
- Read [SelectEmotionView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/Home/SelectEmotionView.swift) first if the task is about:
  - card interaction
  - `Tidak yakin` flow
  - `Mulai` button layout
- Read [ReflectionView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/Reflection/ReflectionView.swift) first if the task is about:
  - color harmony
  - spacing
  - progress flow
  - save behavior
- Read [HistoryView.swift](/Users/joshua/Projects/AnakDomba/AnakDomba/Views/History/HistoryView.swift) first if the task is about:
  - saved items not appearing
  - wrong emotion color when reopening

## Open Follow-up Areas
- After merging `feature/code-cleanup`: build, run tests and re-verify the `Tidak yakin` sheet (it moved to its own file)
- Re-verify `SelectEmotionView` card gestures in simulator after any future edits
- Re-verify `Tidak yakin` helper sheet spacing and centering on smaller devices
- Re-verify history persistence after bigger SwiftData/model changes
- Test CloudKit sync on two physical devices (Production environment) before any release that changes the data model. Changing the SwiftData model requires deploying the CloudKit schema to Production again.
- Re-check any new or changed TB verse text and song metadata before each release (currently 21 verses; songs are title and artist only)
- Not yet done (from the pre-release checklist): Indonesian string catalog, reminder and content-integrity tests, a UI smoke test, and a visual check of the material fallback on iOS 17-25

## Known Cleanup
- Done on `feature/code-cleanup`: removed unused `PlusButton`; split `ReflectionView.swift` (cards, save summary, wizard step into their own files) and moved the `Tidak yakin` sheet out of `SelectEmotionView.swift` into `SelectEmotionView+ConfusedSheet.swift`; added GitHub Actions CI (`.github/workflows/ci.yml`, build + tests on pull requests and pushes).
- Remaining: `SelectEmotionView.swift` (~370 lines) and `ReflectionView.swift` (~430 lines) are still the biggest views; split further only with Xcode build verification.

## Branching Rules
| Branch | Purpose |
|--------|---------|
| `main` | Exactly what is live on the App Store. Every release is tagged `v<version>-build<N>`. |
| `staging` | What is on TestFlight (release candidate). Bump the build number here before archiving. |
| `development` | Integration branch for ongoing work. |
| `feature/<name>` | One feature. Branch from `development`, merge back by pull request (squash). |
| `fix/<name>` | Non-urgent bug fix. Same flow as `feature/`. |
| `hotfix/<name>` | Urgent fix for the live app. Branch from `main`, merge into `main`, then merge `main` back into `staging` and `development`. |

Flow: `feature/*` -> `development` -> `staging` (TestFlight) -> `main` (App Store, tag).
- Promote `development` -> `staging` -> `main` with plain merges (not squash), so the same commits move up unchanged.
- Never commit app code directly to `main` or `staging`. Docs-only fixes may go straight to `main`, then merge `main` down.
- Archive builds only from `staging` (TestFlight) or `main` (release). Commit the build-number bump before archiving; each build number is used once.
- Recommended on GitHub: protect `main` and `staging` (pull request required, no force-push).

## Release History
- 2026-08-02: builds 3 and 4 uploaded to App Store Connect.
- 2026-08-03: version 1.0 released; live build is 5.
- 2026-12-02: project build number set to 5 to match the live build (tag `v1.0-build5`).
- Full pre-release audit and checklist: [archive/APP_STORE_DEPLOYMENT_PROGRESS_2026-08-02.md](/Users/joshua/Projects/AnakDomba/archive/APP_STORE_DEPLOYMENT_PROGRESS_2026-08-02.md) (historical).
