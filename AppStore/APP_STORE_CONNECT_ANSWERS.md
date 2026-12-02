# Anak Domba — App Store Connect Answer Sheet

Last updated: 2026-12-02

Status: version `1.0` is live (build `5`). These answers were prepared with build `4` (the committed project version) and were used for the release. Use this sheet when completing the App Store Connect forms. Re-check every answer if the app's features or SDKs change.

## App Privacy

- Tracking: **No**
- Data used to track users: **None**
- Data linked to the user by the developer: **None**
- Data not linked to the user but collected by the developer: **None**
- Recommended App Privacy selection: **Data Not Collected**

Reasoning:

- There are no ads, analytics SDKs, third-party SDKs, developer servers, accounts, or login flows.
- Reflections are stored locally and may synchronize only through the user's private CloudKit database.
- Apple documents that private CloudKit data is owned and accessible only by the user by default and is not visible in the developer portal.
- Local reminder preferences are stored in UserDefaults and are not transmitted to the developer.
- The JSON export is written only to a destination explicitly selected by the user.

Public privacy policy:

`https://joshuavalentinem.github.io/anakdomba/privacy/`

## Export Compliance

- Does the app use encryption? **Yes, only encryption supplied by Apple's operating system and services.**
- Does the app use non-exempt or proprietary encryption? **No**
- Recommended final classification: **The app does not use non-exempt encryption.**

The app does not implement its own cryptographic algorithms. System networking, iCloud, and CloudKit use Apple-provided encryption. The earlier validated TestFlight build was also classified as `App Uses Non-Exempt Encryption: No`.

## Content Rights

- Does the app contain, show, or access third-party content? **Yes**
- Does the developer have the necessary rights? **Yes, based on the uses described below.**

Bible content:

- The app includes 21 short TB quotations.
- Attribution is visible in Settings: `Dikutip dari ALKITAB (TB) © LAI 1974`.
- LAI's published policy permits quotation below its stated limits without separate written permission when the attribution is present.
- Policy: `https://alkitab.or.id/tentang-kami/penggunaan-teks`

Song content:

- The app lists song titles and credited artists only.
- It does not include lyrics, audio, album artwork, playback, downloads, or links implying endorsement.

## Advertising Identifier

- Does the app use the Advertising Identifier (IDFA)? **No**
- Does the app request App Tracking Transparency permission? **No**

## Login and Review Access

- Login required: **No**
- Demo account required: **No**
- Special hardware required: **No**
- Reviewer path: open the app, choose **Mulai Refleksi**, select an emotion, and complete or save the guided reflection.

## Notifications

- Notifications are optional local daily reminders.
- Permission is requested only after the user chooses to enable reminders.
- The `remote-notification` background mode and production APNs entitlement support private CloudKit synchronization; the app does not send remote marketing notifications.

## Availability and Release

- Price: **Free**
- Distribution: **Public**
- Countries or Regions: **All available territories**
- Release option: **Manually release this version**

## Suggested Age Rating Answers

Based on the current app content:

- In-app controls: **None**
- User-generated content: **No** — reflections remain private and are not published to other users
- Messaging or chat: **No**
- Social media capabilities: **No**
- Web access: **No**
- Advertising: **No**
- Profanity, crude humor, horror/fear, mature themes, violence, sexual content, nudity, substance references, gambling, contests, and loot boxes: **None**
- Medical or treatment information: **None** — the app provides devotional reflection, not diagnosis or treatment
- Made for Kids: **No**
- Age-category override: **Not Applicable**
- Age suitability URL: leave blank unless a dedicated page is created

Expected calculated global rating: **4+**. Accept Apple's calculated regional ratings rather than overriding them unless the account holder has a separate legal or audience requirement.

## Remaining Answers Requiring the Owner's Legal/Business Confirmation

- Digital Services Act trader status for EU distribution.
- Tax and banking agreements, even though the app is free, if App Store Connect marks any agreement as pending.
- Confirmation that the suggested age-rating answers accurately describe the intended audience and content.
