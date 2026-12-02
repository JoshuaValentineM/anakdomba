# Anak Domba — One-iPhone iCloud Test

Use this procedure with a TestFlight build or the live App Store build. TestFlight uses the Production CloudKit environment; an ordinary Xcode Debug build normally uses Development and should not be compared with TestFlight data.

## Before Testing

1. Confirm the iPhone is signed into the Apple Account you intend to use for testing.
2. In iPhone Settings, confirm iCloud Drive is enabled.
3. Install the latest Anak Domba TestFlight build.
4. Open Anak Domba Settings and confirm `Status iCloud` shows `Aktif`.
5. Use test-only reflection text that contains no sensitive information.

## Test A — Save and Local Persistence

1. Create a reflection with a unique marker such as `ICLOUD-TEST-2026-08-02`.
2. Save it and confirm it appears in History.
3. Force-quit and reopen Anak Domba.
4. Confirm the reflection is still present and editable.

This proves local SwiftData persistence, but not iCloud restore.

## Test B — Production iCloud Restore on One iPhone

1. Leave the iPhone connected to Wi-Fi with Anak Domba open for several minutes after saving the test reflection.
2. Open Anak Domba Settings and use `Ekspor Semua Refleksi` to create a safety backup in Files.
3. Do **not** choose `Hapus Semua Data`.
4. Delete the Anak Domba app from the iPhone. This removes the local app store and creates the condition needed to test restoration.
5. Reinstall the same release candidate from TestFlight while signed into the same Apple Account.
6. Launch Anak Domba and leave it open on Wi-Fi. CloudKit synchronization is asynchronous, so allow several minutes and relaunch once if necessary.
7. Open History and confirm the reflection containing the unique marker returns.

If it returns, the test proves that the Production CloudKit environment can restore private reflection data after loss of the local installation.

## Test C — Cloud Deletion

Run this only with the disposable test reflection:

1. Delete the test reflection from History.
2. Leave the app open on Wi-Fi for several minutes.
3. Delete and reinstall the app again using the same steps from Test B.
4. Confirm the deleted test reflection does not return.

This checks that deletion is propagated rather than only removing the local copy.

## If Restore Fails

1. Do not create or delete additional important reflections.
2. Confirm `Status iCloud` still shows `Aktif`.
3. Confirm the same Apple Account is used before and after reinstalling.
4. Confirm the release candidate is installed from TestFlight rather than Xcode.
5. Verify the `iCloud.com.joshuamanik.anakdomba` schema is deployed to Production in CloudKit Console.
6. Record the build number, iOS version, approximate test time, and whether the exported JSON contains the test reflection.

## Limitation

This one-iPhone procedure verifies local persistence, Production CloudKit restoration, and cloud deletion. It does not fully test simultaneous edits or conflict resolution between two devices. Before a later high-risk data-model update, also test with a borrowed second iPhone or iPad signed into the same test Apple Account.
