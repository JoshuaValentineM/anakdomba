# Partner Refleksi (1.1)

> Part of [PLAN.md](PLAN.md). Scope decided by the owner on 2026-12-03. Items marked **proposed** are the planning agent's defaults; the owner may change them at stop point S2. The technical approach is **unverified** until the spike (P0).

## Promise
"Walk together without giving up your private space."
- Pair with **one** deeply trusted person: partner, close friend or family. One-to-one only.
- It is a support system: whether you reflected, a shared streak, nudges and support requests.
- **Partners never see each other's reflections**: no emotion, no journal text, no verse, no song.
- No developer server. Shared data travels through Apple's iCloud only.

## Decisions (owner, 2026-12-03)
- Ships in 1.1, after the spike passes (S2).
- Name in the app: **"Partner Refleksi"**.
- It lives in a section on Home that opens a full screen. No third tab.
- "Reflected today" is **shared by default**, and each person can turn it off.
- If either person turns it off, the shared streak **pauses for both**. Both screens show a neutral line, "Ritme bersama tidak aktif". It never says who turned it off, and nobody is notified.
- Streak: a day counts only when **both** people reflected. **2 grace days per week.**
- Nudges: at most **1 per day** from each person, plus a pause switch.
- The partner's name is the name from their iCloud account, shown in the invite.
- The crisis line appears **only** to the person who sends "Aku ingin bicara".

## Streak rules
A pure function, fully unit tested. Inputs: my reflection dates, the partner's reflection dates, pause intervals, the pairing date, today, the calendar. Outputs: the count, grace days used this week, the state (active, paused).
1. A **shared day** is a date on which both people saved at least one new reflection. Each person's date is the local calendar date of `createdAt` on their own device.
2. Weeks run Monday to Sunday. Each week has 2 grace days. Unused grace days do not carry over.
3. A finished day that is not a shared day uses one grace day. A third such day in the same week breaks the streak.
4. The count is the number of shared days in the current streak. Grace days keep the streak alive but do not add to the count.
5. Today is never judged until it ends.
6. A reflection counts for the date it was written, not the date it syncs to the partner. A slow sync cannot break the streak.
7. After a break the count is 0, and the next shared day starts it at 1.
8. The streak starts on the day the pairing is accepted. Earlier reflections do not count.
9. Editing an old reflection does not count again.
10. The app never says who missed a day. It may say "1 hari jeda terpakai minggu ini".
11. **Proposed:** paused days neither count nor use grace days. When both people share again, the count continues from where it paused.
12. **Proposed:** deleting a reflection does not remove a shared day already recorded.

## Scope of P1
- **Invite and accept.** The inviter creates the pairing and sends a link (share sheet, for example WhatsApp or Messages). The other person opens the link in Anak Domba and accepts. Both must act, so nobody is paired without agreeing. Only one partner at a time.
- **Presence.** When a reflection is saved, record that this person reflected on that date (no other data). Stop recording while the person has turned sharing off.
- **Shared streak** on Home and on the Partner Refleksi screen, using the rules above.
- **Nudges.** Preset messages only (copy table). Limit 1 per day per sender; after sending, the button shows that today's nudge was sent.
- **Support requests.** Preset requests and preset responses only (copy table). **Proposed:** no free text in 1.1.
- **Crisis line.** See "Crisis line" below.
- **Pause notifications.** A switch that stops notifications from the partner. The partner is not told. Signals still appear in the app.
- **Unpair.** Either person can end the pairing at any time, privately. The other person sees a neutral state ("Belum ada partner refleksi") the next time they open the app, with no notification.
- **Delete all data** (Settings): **proposed** to also end the pairing and delete the records this person created.
- **Notifications** contain no sensitive content. A nudge may show its preset text. Support requests and responses show only a generic line (copy table).

## Home section and screen
- Not paired: a short invitation (copy table) and a button to invite.
- Paired: the partner's name, today's status if both share it ("Sudah refleksi hari ini"), the streak count and grace days used, the nudge button, and the latest signal.
- Paused: "Ritme bersama tidak aktif" instead of the streak.
- The full screen holds: the two switches (share reflected today, pause notifications), sending a support request, recent signals from the last 7 days, and unpair.

## Crisis line
- Shown only on the sender's screen after choosing "Aku ingin bicara". Never in notifications, never to the partner.
- One calm line, with a way to call.
- **Unverified:** Indonesia's Ministry of Health service Healing119.id, reached at 119 extension 8, free and 24 hours. Sources so far are not official: [findahelpline.com](https://findahelpline.com/countries/id) and [Observer ID](https://observerid.com/govt-reactivates-hotline-to-tackle-depression-prevent-suicide). Verify on an official Kemenkes source before S3.
- The owner approves the final wording at S3.

## Technical approach (proposed, verify in P0)
- **Do not touch the private reflections.** SwiftData keeps syncing `UserReflection` to the private database in its own zone. Never write partner data into that store or zone.
- A new service (for example `PartnerService` in `AnakDomba/Services/`) uses CloudKit directly with the existing container `iCloud.com.joshuamanik.anakdomba`.
- The inviter creates a custom record zone (for example `PartnerRefleksi`) in their private database and shares the whole zone with a `CKShare` (zone-wide sharing): participant permission read-write, public permission none.
- The partner accepts the share (`CKSharingSupported` in `Configuration/AnakDomba-Info.plist`, then `CKAcceptSharesOperation` when the system hands the app the share metadata) and reads and writes the same zone through their shared database.
- Proposed record types:
  - `PartnerDay`: one per person per date (date as `yyyy-MM-dd`, reflected flag).
  - `PartnerSignal`: nudges, support requests and responses (kind, preset code, created date).
  - `PartnerState`: whether the shared streak is active (pause flag), pairing date.
  - Tell "me" from "partner" with the record creator, not with a typed name.
- Notifications: a CloudKit subscription per side (the inviter on their private database zone, the partner on their shared database) that sends a visible alert with generic text, or a silent push followed by a local notification. P0 decides which one is reliable.
- Already present: `aps-environment` in `AnakDomba/AnakDomba.entitlements` and the `remote-notification` background mode in Info.plist. Check them again in P0.
- Every new record type needs the owner's Production schema deploy before TestFlight (PLAN.md > Release checklist).

## Spike (P0, for S2)
Branch `feature/partner-spike`. Prototype code only; it may be thrown away.
Answer these questions with evidence:
1. Can two different iCloud accounts pair with a zone-wide share created next to the SwiftData store, without affecting SwiftData sync?
2. Does a nudge written on one device reach the other device as a visible notification with no developer server? How long does it take? Does it arrive when the app is closed?
3. Do both people's `PartnerDay` records sync reliably enough for the streak?
4. Does unpairing clean up on both sides?
5. Which privacy policy and App Privacy changes does this imply? (Draft only.)

Test setup: the owner provides a second Apple ID (free; it needs an unused email and a phone number) and signs it into a simulator or second device. Notifications should also be checked on a real iPhone, because simulator push delivery may differ (unverified). Debug builds use CloudKit's Development environment, so the owner's live data is not touched.

**Pass:** pairing works between two accounts, a nudge arrives on a closed app within about a minute in most tries, and SwiftData sync still works. Otherwise report what failed and stop. The owner may move Partner Refleksi to a later release.

## Copy table (drafts, owner approves at S1 or S3)
| Where | Proposed |
|-------|----------|
| Feature name | Partner Refleksi |
| Home, not paired | "Ajak satu orang yang kamu percaya untuk saling mendukung." Button: "Ajak Partner" |
| Status, reflected | Sudah refleksi hari ini |
| Streak | "<n> hari bersama" and "<n> hari jeda terpakai minggu ini" |
| Streak paused | Ritme bersama tidak aktif |
| Switch: presence | Bagikan saat aku sudah refleksi |
| Switch: pause | Jeda notifikasi partner |
| Nudge presets | "Mau meluangkan waktu sejenak untuk refleksi?" / "Aku sedang memikirkanmu hari ini." / "Doa atau obrolan, mana yang bisa membantu?" |
| Nudge sent today | Dukungan hari ini sudah terkirim |
| Support requests | "Doakan aku" / "Aku ingin bicara" / "Hubungi aku nanti" / "Tidak perlu dibalas" |
| Support responses | "Aku di sini" / "Aku mendoakanmu" / "Mau aku telepon?" |
| Notification, support | Partner refleksimu mengirim pesan untukmu. |
| Unpaired state | Belum ada partner refleksi |
| Unpair button | Akhiri Partner Refleksi |
| Crisis line | Wording decided at S3 |

Never use guilt or pressure wording such as "Kamu belum refleksi hari ini" or anything suggesting someone disappointed God or their partner.

## Privacy and App Review
- New data shared with the partner: the iCloud display name, which days the person reflected (when sharing is on), nudges, support requests and responses, the streak.
- It is stored in the inviter's iCloud and shared through Apple's iCloud sharing. The developer cannot read it.
- **Unverified:** whether the App Privacy answer "Data Not Collected" still holds. Check Apple's definitions in R1.
- App Review notes must explain how to test pairing (two accounts).

## Tests
- Unit tests for every streak rule, including week boundaries, grace day limits, pause intervals, pairing date, today pending, late sync, and two reflections on one day.
- Unit tests for the nudge limit (1 per local day per sender).
- UI tests for the Home section states that do not need a second account (not paired, paused).
- Two-device test by the owner in the Development environment during P1, then on TestFlight (Production) in R1.

## Out of scope for 1.1
More than one partner, groups, sharing reflection excerpts or emotions, the weekly recap, a reflect-together session, free-text messages.
