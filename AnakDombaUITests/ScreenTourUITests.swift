//
//  ScreenTourUITests.swift
//  AnakDombaUITests
//
//  Walks through the main screens and attaches a screenshot of each to the
//  test result, for design reviews. It saves nothing. Skipped by default so
//  CI stays fast. Run it with:
//
//    TEST_RUNNER_SCREEN_TOUR=1 xcodebuild test -scheme AnakDomba \
//      -destination 'platform=iOS Simulator,name=iPhone 17' \
//      -only-testing:AnakDombaUITests/ScreenTourUITests
//
//  Export the screenshots with:
//    xcrun xcresulttool export attachments --path <result.xcresult> --output-path <dir>
//

import XCTest

final class ScreenTourUITests: XCTestCase {

    @MainActor
    func testScreenTour() throws {
        try XCTSkipUnless(
            ProcessInfo.processInfo.environment["SCREEN_TOUR"] == "1",
            "Set TEST_RUNNER_SCREEN_TOUR=1 to run the screen tour"
        )

        let app = launchApp()
        XCTAssertTrue(app.buttons["Mulai Refleksi"].waitForExistence(timeout: 10))
        snapshot("01-home")

        // Settings
        app.buttons["Pengaturan"].tap()
        XCTAssertTrue(app.navigationBars["Pengaturan"].waitForExistence(timeout: 5))
        snapshot("02-settings-top")
        app.swipeUp()
        snapshot("03-settings-middle")
        app.swipeUp()
        snapshot("04-settings-bottom")
        app.navigationBars.buttons.element(boundBy: 0).tap()

        // Emotion grid, card detail and the Tidak yakin sheet
        openSelectEmotion(app)
        snapshot("05-select-emotion")
        emotionCard(app, "Takut").press(forDuration: 0.8)
        _ = element(app, containing: "ancaman").waitForExistence(timeout: 3)
        snapshot("06-card-detail-takut")
        emotionCard(app, "Takut").press(forDuration: 0.8)

        emotionCard(app, "Senang").tap()
        snapshot("07-select-emotion-selected")

        emotionCard(app, "Tidak yakin").tap()
        XCTAssertTrue(app.staticTexts["Apa yang sedang terjadi?"].waitForExistence(timeout: 3))
        snapshot("08-tidak-yakin-sheet")
        app.swipeDown(velocity: .fast)
        sleep(1)

        // Reflection steps, without saving
        emotionCard(app, "Senang").tap()
        app.buttons["Mulai"].tap()
        XCTAssertTrue(app.navigationBars["Refleksi"].waitForExistence(timeout: 5))
        sleep(1)
        snapshot("09-reflection-step-1")

        let next = app.buttons["Selanjutnya"]
        var step = 2
        while next.exists && next.isHittable && step <= 8 {
            next.tap()
            sleep(1)
            snapshot(String(format: "%02d-reflection-step-%d", 8 + step, step))
            step += 1
        }

        // Leave without saving
        app.navigationBars["Refleksi"].buttons["Kembali"].tap()
        let leave = app.alerts.buttons["Keluar"]
        if leave.waitForExistence(timeout: 2) {
            leave.tap()
        }

        // History
        app.tabBars.buttons["Riwayat"].tap()
        XCTAssertTrue(app.navigationBars["Riwayat"].waitForExistence(timeout: 5))
        snapshot("20-history")
    }
}
