# Anak Domba — App Store Metadata

Last updated: 2026-12-02

## Confirmed App Information

- App Store name: `Anak Domba`
- Bundle identifier: `com.joshuamanik.anakdomba`
- SKU recommendation: `ANAKDOMBA-IOS-001`
- Version: `1.0`
- Build `3`: uploaded to App Store Connect on August 2, 2026
- Build `4`: release candidate with production Settings polish, uploaded August 2, 2026
- Build `5`: the build live on the App Store (per App Store Connect). Release date approximately August 3, 2026.
- Status: **Live**
- Primary language: Indonesian
- Subtitle: `Refleksi Perasaan Umat Kristen`
- Primary category: Lifestyle
- Price: Free
- Distribution method: Public
- Availability: All Countries or Regions, including future App Store territories
- Platforms: iPhone
- Minimum OS: iOS 17.0
- Orientation: Portrait only for version 1
- Suggested release option: Manually release after approval

The subtitle is exactly 30 characters, which is the App Store maximum.

## Description Draft — Indonesian

Anak Domba adalah ruang refleksi pribadi bagi umat Kristen untuk datang apa adanya, mengenali perasaan, dan menanggapinya bersama firman Tuhan.

Pilih emosi yang paling dekat dengan keadaanmu. Anak Domba akan memandumu melalui ayat Alkitab, lagu rohani, pertanyaan refleksi, rasa syukur, dan langkah sederhana yang dapat kamu lakukan setelahnya.

Fitur utama:

- Pilihan emosi untuk membantu mengenali isi hati
- Ayat Alkitab dan pertanyaan refleksi yang relevan
- Rekomendasi lagu rohani
- Jurnal refleksi pribadi yang terpandu
- Riwayat refleksi yang dapat dibuka dan diperbarui kembali
- Pengingat refleksi harian opsional
- Sinkronisasi pribadi melalui akun iCloud pengguna
- Ekspor arsip refleksi dalam format JSON
- Kontrol untuk menghapus seluruh data refleksi dan preferensi pengingat

Anak Domba tidak menggunakan iklan, pelacak, atau analitik pihak ketiga. Isi refleksimu tetap berada di perangkatmu dan, jika iCloud tersedia, di basis data CloudKit pribadimu.

Datang apa adanya. Ambil waktu sejenak untuk mengenali perasaanmu, merenungkan firman, dan melangkah dengan lebih jujur di hadapan Tuhan.

## Promotional Text Draft

Kenali perasaanmu, renungkan firman Tuhan, dan simpan refleksi pribadimu dalam satu ruang yang tenang.

## Keywords Draft

`refleksi,iman,kristen,emosi,renungan,alkitab,doa,jurnal,rohani,perasaan`

## URLs

- Privacy policy URL: `https://joshuavalentinem.github.io/anakdomba/privacy/`
- Support URL: `https://joshuavalentinem.github.io/anakdomba/support/`
- Marketing URL: `https://joshuavalentinem.github.io/anakdomba/`
- Support email: `joshuamanik14@gmail.com`

## App Review Notes Draft

Anak Domba does not require an account or login. The main flow is available from **Mulai Refleksi** on the Home screen.

Reflections are stored locally with SwiftData. If the reviewer device is signed into iCloud, the app uses the user’s private CloudKit database for synchronization. The app remains usable locally when iCloud is unavailable.

Notification permission is requested only if the user chooses to enable the optional daily reflection reminder. No remote marketing notifications are sent. The remote-notification background mode is used by CloudKit synchronization.

The app contains 21 short quotations from ALKITAB Terjemahan Baru (TB). The required attribution, `Dikutip dari ALKITAB (TB) © LAI 1974`, is visible in Settings. This is within LAI's published quotation threshold and does not require separate written permission under its current text-use policy: `https://alkitab.or.id/tentang-kami/penggunaan-teks`.

The app lists worship-song titles and artists as reflection recommendations. It does not reproduce lyrics, album artwork, or audio recordings, and it does not imply endorsement by those artists.

## App Store Connect Items (completed for 1.0; re-check each release)

- Add the public privacy-policy and support URLs.
- Complete the age-rating questionnaire based on the actual content.
- Complete App Privacy answers consistently with `PrivacyInfo.xcprivacy`.
- Complete export-compliance questions.
- Answer the content-rights question consistently with the documented LAI quotation policy and song-title-only usage.
- Confirm Digital Services Act trader status for EU distribution.
- Add required iPhone screenshots.
- Confirm the CloudKit production schema is deployed.
- Done: version `1.0` is live on the App Store with build `5` (released approximately 2026-08-03).
- For the next version: update this file with the new version, build and release notes, and re-check the CloudKit schema if the data model changes.
