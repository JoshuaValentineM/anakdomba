> **Historical document. Not current.** Written before the App Store release (live as version 1.0, build 5). Kept for history only. For the current state, see `PROJECT_CONTEXT.md` and `DOCUMENTATION.md`.

# AnakDomba App Store Deployment Progress

Last updated: 2026-08-02

This file preserves release decisions, audit findings, completed work, verification results, and remaining external steps. Update it whenever App Store readiness work changes.

## Confirmed Release Decisions

- Release target: `AnakDomba`
- Bundle identifier: `com.joshuamanik.anakdomba`
- `AnakDombav2` was obsolete and has been removed.
- Minimum deployment target: iOS 17.0.
- iOS 26 and later should retain native Liquid Glass.
- iOS 17 through iOS 25 should use a visually compatible SwiftUI material fallback.
- The developer has an active Apple Developer and App Store Connect account.
- The App Store Connect record already exists and an earlier build has passed TestFlight external Beta App Review.
- The public privacy-policy and support pages are published through GitHub Pages.
- Version 1 is portrait-only.
- App Store price: Free.
- Distribution: Public and available in All Countries or Regions.
- App Store name: `Anak Domba`.
- Subtitle: `Refleksi Perasaan Umat Kristen`.
- Primary category: Lifestyle.
- Support email: `joshuamanik14@gmail.com`.
- Latest approved external TestFlight beta: version `1.0`, build `2`, uploaded July 4, 2026.
- Build 2 is validated and carries the Production CloudKit container entitlement, but its minimum iOS version is 26.4.
- Build `3` was uploaded successfully, but build `4` is now the release candidate after production Settings polish.
- Build `4` targets iOS 17.0 or later.
- External TestFlight currently has one installed tester and no reported sessions, crashes, or feedback in the supplied metrics view.

## Baseline Audit Results

- The primary `AnakDomba` Release configuration compiled without compiler warnings.
- Xcode static analysis succeeded.
- A device archive succeeded.
- A signed simulator build launched successfully.
- The 1024-by-1024 App Store icon is valid and has no alpha channel.
- Home-screen accessibility text-size testing remained usable.
- The obsolete `AnakDombav2` target did not compile because essential source files were excluded.
- An iOS 17 compatibility build identified only four unavailable calls, all `.glassEffect()` uses requiring iOS 26.
- The working tree already contained user-owned visual-design changes before release work began. Do not overwrite them.

## Work Completed

- [x] Full project and App Store readiness audit.
- [x] Confirm the release bundle identifier and obsolete target decision.
- [x] Confirm iOS 17 as the intended minimum version.
- [x] Remove the obsolete `AnakDombav2` target and product references from the project.
- [x] Set the project deployment target to iOS 17.0.
- [x] Add an adaptive glass modifier: native Liquid Glass on iOS 26+, material fallback on iOS 17-25.
- [x] Enable Push Notifications and Background Modes / Remote notifications in the Xcode project.
- [x] Add the APNs environment entitlement for development signing; Xcode selects the final environment from the provisioning profile.
- [x] Add `PrivacyInfo.xcprivacy` with no tracking, no collected data, and UserDefaults reason `CA92.1`.
- [x] Add an explicit release Info.plist so the remote-notification mode and Indonesian development language can be verified in the built app.
- [x] Replace launch-time persistence `fatalError` with a recoverable retry screen and privacy-safe logging.
- [x] Show user-facing reflection save/update and history deletion errors.
- [x] Preserve the freeform helper text by seeding it into the reflection review field.
- [x] Replace substring emotion matching with token-aware phrase matching.
- [x] Make history cards accessible buttons and use live SwiftData queries for CloudKit-driven updates.
- [x] Produce a signed post-hardening archive at `/tmp/AnakDomba-ReleaseCandidate.xcarchive`.
- [x] Restrict version 1 to portrait orientation.
- [x] Set the installed app display name to `Anak Domba`.
- [x] Record the confirmed App Store identity, free pricing, and global availability.
- [x] Draft bilingual privacy-policy and support documents using the confirmed support email.
- [x] Publish the bilingual privacy-policy and support pages through GitHub Pages.
- [x] Fast-forward the verified publication commit into `main` and publish GitHub Pages from `main/docs`.
- [x] Add the public privacy-policy and support links to Settings.
- [x] Add JSON export and delete-all-data controls to Settings.
- [x] Make unsaved-change protection compare the current reflection draft with its saved baseline.
- [x] Replace emotion-selection tap gestures, UIKit haptics, and delayed GCD transitions with accessible buttons, sensory feedback, and Swift concurrency.
- [x] Reconcile the existing TestFlight baseline and assign version `1.0` build `3` to the new candidate.
- [x] Add an `AnakDombaTests` unit-test target with emotion matching, draft-state, export mapping, and in-memory SwiftData smoke coverage.
- [x] Create and inspect the signed `1.0 (3)` device archive at `/tmp/AnakDomba-1.0.3.xcarchive`.
- [x] Export an App Store distribution IPA at `/tmp/AnakDomba-1.0.3-export/AnakDomba.ipa` using Xcode cloud-managed signing.
- [x] Upload `Anak Domba 1.0 (3)` to App Store Connect successfully on 2026-08-02; Apple processing began immediately afterward.
- [x] Commit the exact build `1.0 (3)` release source as `a37a808` and push it to `update/new-ui` and `main`.
- [x] Publish the updated privacy and support pages successfully from commit `a37a808` on `main/docs`.
- [x] Remove the raw CloudKit container identifier and internal `v1/backend` wording from the production Settings screen.
- [x] Bump the next release candidate to version `1.0`, build `4`.
- [x] Document a safe one-iPhone Production CloudKit restore/deletion test in `AppStore/ICLOUD_ONE_DEVICE_TEST.md`.
- [x] Run all 7 automated tests for build `1.0 (4)` successfully on an iPhone 17 simulator with iOS 26.5.
- [x] Compile the build `1.0 (4)` Release configuration successfully against the iOS 26.5 SDK.
- [x] Declare `ITSAppUsesNonExemptEncryption = false` so App Store Connect can classify export compliance consistently.
- [x] Create and inspect the signed `1.0 (4)` device archive at `/tmp/AnakDomba-1.0.4.xcarchive`; confirmed bundle ID, iOS 17.0 minimum, build number, and encryption declaration.
- [x] Upload `Anak Domba 1.0 (4)` to App Store Connect successfully on 2026-08-02; Apple processing began immediately afterward.

## Public Web URLs

- Website: `https://joshuavalentinem.github.io/anakdomba/`
- Privacy policy: `https://joshuavalentinem.github.io/anakdomba/privacy/`
- Support: `https://joshuavalentinem.github.io/anakdomba/support/`
- GitHub Pages source: `main` branch, `/docs` folder.

## Verification Still Required for Current Changes

- [x] Validate `project.pbxproj` structure with Xcode tooling: app and unit-test targets with the `AnakDomba` scheme.
- [x] Build Release with minimum OS 17.0 against the iOS 26.5 SDK.
- [x] Run static analysis again.
- [x] Visually inspect native Liquid Glass on iOS 26.5 at standard and accessibility text sizes.
- [x] Launch the signed hardened build successfully on iOS 26.5.
- [x] Confirm the previous CloudKit remote-notification configuration warning is gone.
- [x] Confirm the current development provisioning profile includes `aps-environment = development`.
- [x] Verify the built Release app displays `Anak Domba` and declares portrait as its only supported orientation.
- [x] Run all 7 automated tests on an iPhone 17 simulator with iOS 26.5: 7 passed, 0 failed, 0 skipped.
- [ ] Visually inspect the material fallback on an iOS 17-25 device or simulator. No such runtime is currently installed.

## High-Priority App Store Readiness Work

- [x] Enable Push Notifications and Background Modes / Remote notifications in project configuration for CloudKit reliability.
- [x] Confirm the signed development provisioning profile includes `aps-environment = development`.
- [x] Confirm the App Store distribution profile includes `aps-environment = production` during export/upload.
- [x] Confirm the App Store export uses CloudKit `Production`, `get-task-allow = false`, and beta reporting.
- [ ] Deploy the CloudKit development schema to Production before submission.
- [x] Replace launch-time `fatalError` storage handling with a recoverable user-facing state.
- [x] Show user-facing save, update, and deletion errors.
- [x] Preserve the freeform pre-reflection text in the reflection review field.
- [x] Add `PrivacyInfo.xcprivacy`, including the approved UserDefaults required-reason declaration.
- [x] Add public privacy-policy and support URLs to Settings.
- [ ] Add the public privacy-policy and support URLs to App Store Connect.
- [x] Add export and delete-all-data controls.
- [x] Set Indonesian as the built app's development language.
- [ ] Set Indonesian as the App Store primary language and add a string catalog.
- [x] Restrict the iPhone app to portrait for version 1.
- [x] Add unit tests for emotion matching, draft state, export integrity, and persistence behavior.
- [ ] Add reminder scheduling and devotional-content integrity tests.
- [ ] Add a UI smoke test for the main reflection flow.
- [ ] Test CloudKit synchronization on two physical devices using the Production environment.
- [x] Draft the primary App Store metadata and review notes.
- [ ] Prepare screenshots and complete age rating, content rights, export compliance, and final metadata review.
- [x] Upload build `1.0 (3)` to App Store Connect for TestFlight processing.
- [x] Upload build `1.0 (4)` to App Store Connect for TestFlight processing.
- [ ] Attach build `1.0 (4)` to the internal/external tester groups and complete release-candidate testing.

## Remaining Known Code Risks

- `ReflectionView.swift` and `SelectEmotionView.swift` remain unusually large and should be split into feature-focused view files after release-critical behavior is stabilized.
- The project now has focused unit and persistence smoke tests, but no CI.
- A formal Indonesian string catalog is not present yet.

## External Information Needed

- Confirmation that the metadata description and keywords draft are acceptable.
- An authenticated App Store Connect session is still required to inspect build `1.0 (4)`, attach it to testing groups, and edit or submit the store record.
- A CloudKit management token or authenticated CloudKit Console session is required to independently verify that the current SwiftData schema is deployed to Production.

## App Store Connect / Apple Portal Steps

These require the developer's authenticated Apple account and cannot be completed solely through repository changes:

1. Register or verify the App ID `com.joshuamanik.anakdomba`.
2. Verify the iCloud container and CloudKit permissions.
3. Enable Push Notifications and regenerate signing assets if necessary.
4. Deploy the CloudKit schema to Production.
5. Create the App Store Connect app record.
6. Add privacy, support, metadata, screenshots, age rating, and compliance answers.
7. Upload and test through TestFlight.
8. Submit the selected build for App Review.

## Working-Tree Safety Note

Pre-existing user changes observed before this release pass:

- Modified: `AnakDomba/Theme/AppTheme.swift`
- Untracked: `.impeccable.md`
- Untracked: `AnakDomba/Components/EmotionAtmosphereBackground.swift`
- Untracked: `AnakDomba/Components/EmotionColorRibbon.swift`
- Untracked: `AnakDomba/Components/EmotionStoneShape.swift`

Treat these as user-owned work and preserve them.
