> **Historical document. Not current.** Written before the App Store release (live as version 1.0, build 5). Kept for history only. For the current state, see `PROJECT_CONTEXT.md` and `DOCUMENTATION.md`.

# AnakDomba App Store V1 Readiness

Reviewed: 2026-06-18

## Product Scope

- V1 is an iPhone-only Indonesian Christian devotional app.
- Reflections are private personal notes.
- No sharing, export, public profiles, app accounts, social features, ads, analytics, or server backend are included.
- Notifications are optional local reminders only.
- Reflection sync uses the user's private iCloud account through CloudKit.
- Songs are metadata-only recommendations; there is no Spotify, streaming, audio, lyrics, album art, or external playback behavior.

## App Review Notes Draft

AnakDomba helps users complete a private guided Christian reflection. Reflection notes stay private in the app and are synced with the user's iCloud account when iCloud is available. Daily reminders are optional local notifications; the app first offers reminders only after the user's first saved reflection and provides settings to change the time or disable them.

## Privacy Labels Draft

- Data collected: User Content, for private reflections.
- Linked to user: Yes, when synced through the user's iCloud account.
- Used for tracking: No.
- Third-party advertising/analytics: None.
- Notifications: Local notification permission is requested only for optional devotional reminders.

## Content Rights Audit

- Bible content: The app stores and displays a small verified set of TB verse text with original devotional prompts.
- Bible attribution: `Dikutip dari ALKITAB (TB) © LAI 1974`.
- Songs: The app stores song title and artist metadata only. No lyrics, audio, album art, or streaming content are included.
- Before final submission, re-check each shipped verse text against TB © LAI 1974 and verify song metadata spelling against a license-safe source list.

## Apple Guidance Checked

- CloudKit: private iCloud data storage and syncing, CloudKit container management, schema promotion/testing.
- Notifications: reminder notifications should be user-controlled and related to app functionality.
- App Review Guidelines: privacy policy/metadata accuracy, notification opt-in, intellectual property rights, and iCloud/push-notification monetization restrictions.

## Remaining Manual Test Plan

- Home -> Select Emotion -> Reflection -> Save Summary -> History -> reopen/edit -> save again.
- Confirm verse cards show full TB text, original prompt, and attribution.
- SelectEmotionView gestures: tap selects, long press flips, long-press release does not accidentally select, and `Tidak yakin` works.
- Reminders: first-save prompt timing, permission denied/allowed states, custom time scheduling, disabling reminders, and app relaunch persistence.
- CloudKit on two signed-in devices/simulators: create, edit, delete, reinstall, offline save, and later sync.
- App Store basics: clean archive, icon and asset catalog, launch screen, no placeholder UI, no debug-only content.
- App Store content checks: no Spotify/external music action, songs remain metadata-only, and Bible attribution is visible.
- Accessibility: Dynamic Type, VoiceOver labels, Reduce Motion, light/dark mode, and small iPhone layout.
