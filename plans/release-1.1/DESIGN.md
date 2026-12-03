# 1.1 Design Refinement

> Part of [PLAN.md](PLAN.md). Direction decided by the owner on 2026-12-03. Details marked **proposed** are decided at stop point S1.

## Problem
The owner finds the app plain and boring. The goal is to refine it, keeping it calm and soft but making it no longer plain. Redesign only if refining cannot get there. `.impeccable.md` still holds: calm, pastoral, native iOS, emotion colour as atmosphere, readable Scripture, Dynamic Type, motion only for state changes.

## Evidence (baseline, 2026-12-03)
63 screenshots were taken on iPhone 17 (iOS 27.2) in light mode, dark mode and the largest standard text size, plus iPhone SE (3rd generation, iOS 27.2), with 3 sample reflections saved. Recreate them with T0 (see Capture).

Why it feels plain:
1. The background is pure white or pure black (`AppTheme.baseBackground` returns `systemBackground`).
2. The app has no colour of its own. Home uses the default iOS blue; the disabled `Mulai` is a white pill. Colour only appears after an emotion is picked.
3. Home has a heading, a button and one card; the bottom half is empty. Nothing reflects the user's own history.
4. Every surface is the same card: rounded corner, thin grey border, soft shadow.
5. Typography is iOS default except the serif for Scripture.
6. Light mode is weaker than dark: the pastel cards fade on white, while on black the same colours look rich.

Keep: the emotion colour wash on the reflection screen (the best visual moment), dark mode, the serif for Scripture and prompts, one colour per emotion.

## Direction (decided)
- **A. Warm paper** as the base for the whole app (Foundation).
- **C. Daily page** for Home.
- **B. Emotion colour, fuller**, but only on the emotion grid and the reflection screen.
- Plus the reflection layout fix and the problems listed per screen below.

## Foundation (D1)
- Warm off-white background in light mode, warm near-black in dark mode, instead of pure white and black. **Proposed** values at S1.
- One accent colour for actions that are not tied to an emotion (Home `Mulai Refleksi`, links, the week strip "today" marker). Show 2 or 3 options at S1. Ideas, not decisions: soft meadow green, warm clay, deep indigo.
- Headings use the system serif (`.fontDesign(.serif)`, New York). Controls and body text stay in the default font. Scripture stays serif.
- Fewer outlines: drop the 1 pt grey stroke on most cards in light mode and separate surfaces by background tone instead. Use shadows sparingly.
- No fixed heights that clip text. Check every changed screen at `extra-extra-extra-large`.
- No font files, no third-party code. Respect Reduce Motion.
- Theme values live in `AnakDomba/Theme/AppTheme.swift`.

## Home (D2)
File: `AnakDomba/Views/ContentView.swift` (`HomeView`).
- **Verse of the day**: chosen from the 21 verified verses in `AnakDomba/Models/EmotionContent.swift` (all emotions' `verifiedVerses`; there are no duplicate references). Sort them by reference and pick `index = (days since 2026-01-01 in the user's calendar) mod 21`, so the verse stays the same all day and changes at midnight. Show the reference, the full TB text and the attribution line `Dikutip dari ALKITAB (TB) © LAI 1974`. Remove the current 8 Home references and prompts (`dailyDevotionalFocuses`); only one of them is a verified verse, and they change on every launch. Do not add verses.
- **Week strip**, Monday to Sunday: one dot per day, filled with the emotion colour of the latest reflection saved that day, empty otherwise, today marked with the accent. No count, no streak number, no "missed" wording. A new user sees seven empty dots and no guilt copy.
- `Mulai Refleksi` uses the accent colour.
- Leave a place for the Partner Refleksi section, which P1 fills (`COMPANION.md` > Home section).
- The heading "Datang apa adanya." may stay (copy table).
- Unit tests: the verse of the day is stable within a date and changes the next day; the week strip maps reflections to days and colours correctly, including two reflections on one day.

## Emotion grid and `Tidak yakin` sheet (D3)
Files: `AnakDomba/Views/Home/SelectEmotionView.swift`, `SelectEmotionView+ConfusedSheet.swift`, `AnakDomba/Components/PrimaryButton.swift`.
- Title: **"Bagaimana hatimu hari ini?"** (approved by the owner).
- Fuller emotion colour on the cards in light mode, still readable. Dark mode stays close to today's.
- **`Tidak yakin` entry**: move it out of the grid to a text button above the cards (proposed copy in the table) that opens the same sheet. Put this change in **its own commit** so it can be reverted, and show both layouts at S1. The owner wants an easy way back to the current 8-card grid.
- With 7 cards, all cards and `Mulai` fit without scrolling on iPhone 17 at default text size. On the SE scrolling is acceptable, but `Mulai` stays visible. Size the cards to the screen width instead of the fixed 150 x 150.
- Baseline problem: on iPhone 17 the last row (Terkejut, Tidak yakin) is hidden behind `Mulai`; on the SE only 4 of 8 cards show.
- `Mulai` must really be disabled when nothing is selected (`.disabled`), so VoiceOver reads it as dimmed. Today it only looks disabled.
- Flipped card: readable text size. At `extra-extra-extra-large` the Takut detail overflows the card; let the card grow, or show the detail in a small sheet at accessibility sizes.
- Remove the fake loading delays: 0.8 s "Menyiapkan refleksimu..." in `startReflection()` and 0.5 s in `selectSuggestedEmotion(_:)`. Navigate immediately.
- **Keep the gesture structure**: the card is a plain view with tap and long-press gestures, never a `Button` (`PROJECT_CONTEXT.md` > Current Known Fragile Area). All `EmotionSelectionUITests` must pass. If `Tidak yakin` moves, update `testTidakYakinOpensSheet` and `emotionCard` in `UITestSupport.swift`.
- Sheet: add a placeholder to the input; suggestion cards use the same card style as the grid (today it is a bright teal block); one back label everywhere; give the subtitle side padding (it touches the screen edges at large text).

## Reflection and save summary (D4)
Files: `AnakDomba/Views/Reflection/ReflectionView.swift`, `ReflectionContentCards.swift`, `WizardStepView.swift`, `SaveSummaryView.swift`.
- Baseline problem: the verse and song cards fill the top 60% of the iPhone 17 screen and the whole SE screen, so the writing box is below the fold on every step.
- **Compact header**: the verse card is collapsed by default to the reference and its first line, and tapping expands the full text. The attribution line stays visible in both states. The song card becomes one compact row (title and artist) that still lets the user move between the emotion's songs.
- Goal: the current step's writing box is visible without scrolling on iPhone 17 and iPhone SE at default text size.
- Keep the emotion colour wash.
- Last step (Resolusi): add a primary `Simpan Refleksi` button next to `Sebelumnya`. Today the only save is the small `Simpan` in the top bar.
- Writing box: it is fixed-height and scrolls inside on purpose (`PROJECT_CONTEXT.md` > Reflection Screen). **Proposed** at S1: let it grow with the text. Do not change it without approval.
- Save summary: fill the empty space with the user's own Resolusi text and the verse reference. Keep `Tutup Refleksi` and the reminder offer. (When Resolusi is empty, the existing fallback "Kamu bisa kembali menuliskan langkah kecilmu saat sudah siap." is correct.)

## History (D5)
File: `AnakDomba/Views/History/HistoryView.swift`.
- **Preview** (owner wants it simple): one line taken from the first non-empty field in this order: `gratitudeText`, `reviewText`, `verseReflectionText`, `actionText`. Skip `presenceText`, which starts as a template prayer. Trim whitespace, keep a single line, truncate with "...". If all are empty, keep "Refleksi pribadi tersimpan.". No formatting.
- **Empty filter**: when the selected emotion has no reflections, show the copy-table message instead of "Belum ada refleksi". Keep "Belum ada refleksi" for a truly empty history.
- **Read view**: tapping a card opens a read-only view of the whole reflection (verse, song, every answered step). An `Ubah` button opens the current editor. Today "Baca" opens the editor at step 1. Swipe actions stay.
- Optional: a soft fade at the right edge of the filter chips, so it is clear the row scrolls.

## Settings (D6)
Files: `AnakDomba/Views/Settings/SettingsView.swift`, `AnakDomba/Views/PersistenceUnavailableView.swift`.
- Remove the developer term "SwiftData" from the Sinkronisasi footer.
- Write the app name as "Anak Domba" everywhere users can see it (the song note in Tentang Konten and the storage error screen use "AnakDomba").
- Tentang Konten: remove the last paragraph, which repeats the sync and reminder information from the sections above.

## Copy table (owner approves at S1)
| Where | Current | Proposed |
|-------|---------|----------|
| Emotion screen title | Bagaimana wajahmu saat ini? | Bagaimana hatimu hari ini? (approved) |
| `Tidak yakin` entry | 8th card "Tidak yakin" | Text button: "Sulit menamai perasaanmu? Ceritakan saja" |
| Sheet back labels | "Kembali ke pilihan", "Kembali pilih perasaan", "Kembali ke pilih perasaan" | "Kembali pilih perasaan" (all three) |
| Sheet input placeholder | (none) | "Contoh: Aku bertengkar dengan teman dan masih kepikiran." |
| Last reflection step | (no button) | Simpan Refleksi |
| History, empty filter | Belum ada refleksi | Belum ada refleksi dengan perasaan ini. |
| History read view | (none) | Ubah |
| Settings, Sinkronisasi footer | Refleksi pribadi disimpan dengan SwiftData dan disinkronkan melalui iCloud pengguna saat tersedia. | Refleksi pribadimu disimpan di perangkat ini dan disinkronkan melalui iCloud-mu saat tersedia. |
| Settings, song note | ...AnakDomba tidak menyediakan lirik... | ...Anak Domba tidak menyediakan lirik... |
| Storage error screen | AnakDomba tidak dapat membuka refleksimu saat ini... | Anak Domba tidak dapat membuka refleksimu saat ini... |
| Home heading | Datang apa adanya. | Keep, unless the owner changes it |
| Home week strip, accessibility | (none) | Per day: "<hari>, sudah refleksi: <emosi>" or "<hari>, belum ada refleksi" |

## Prototype (D0, for S1)
- Branch `feature/design-prototype`. Never merged. Hard-coded values are fine.
- Screens: Home (daily page with verse of the day and week strip), the emotion grid with fuller colour in **both** `Tidak yakin` layouts, the reflection screen with the compact header, History with previews, and the save summary.
- 2 or 3 accent colours and the proposed warm background values.
- Screenshots in light and dark on iPhone 17, plus iPhone SE for the grid and the reflection screen, shown next to the baseline.
- The copy table, filled in.
- After S1, implement D1 to D6 properly on their own branches. Reuse prototype code only if it is clean.

## Capture (T0)
- Create dedicated simulators; do not use the owner's:
  - `xcrun simctl create "AnakDomba Review 17" com.apple.CoreSimulator.SimDeviceType.iPhone-17 com.apple.CoreSimulator.SimRuntime.iOS-27-2`
  - `xcrun simctl create "AnakDomba Review SE" com.apple.CoreSimulator.SimDeviceType.iPhone-SE-3rd-generation com.apple.CoreSimulator.SimRuntime.iOS-27-2`
- Set the setup before each run: `xcrun simctl ui <udid> appearance dark|light` and `xcrun simctl ui <udid> content_size large|extra-extra-extra-large`.
- Extend `AnakDombaUITests/ScreenTourUITests.swift`, gated behind `TEST_RUNNER_SCREEN_TOUR=1` like the existing tour:
  - A seed test that saves 3 sample reflections (Senang, Sedih, Ragu): choose the emotion, tap `Mulai`, type into `app.textViews.firstMatch` on each step, tap `Selanjutnya`, then `Simpan`, then `Tutup Refleksi`. Use one long Sedih answer (3 or more sentences) to show how long text looks.
  - A capture test: Home, grid top and scrolled, flipped card, selected card, sheet input and suggestions (type "Aku cemas dan khawatir soal pekerjaan besok"), reflection top and scrolled, save summary, History (all, one filter, an empty filter), a reopened reflection.
- Run with `-parallel-testing-enabled NO` and `-only-testing:AnakDombaUITests/ScreenTourUITests`. Export with `xcrun xcresulttool export attachments --path <result.xcresult> --output-path <dir>`; `manifest.json` maps files to screenshot names.
- Known traps (verified 2026-12-03):
  - History filter chips past the screen edge are not hittable; tap visible chips or swipe the row first.
  - The iOS 26.3 simulator draws every emoji as a "?" box. Use iOS 27.2.
  - Seeded data stays in the simulator between runs; seed once per simulator.
