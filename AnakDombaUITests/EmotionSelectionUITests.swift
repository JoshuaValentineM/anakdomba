//
//  EmotionSelectionUITests.swift
//  AnakDombaUITests
//
//  Regression tests for the emotion grid. The long-press test guards the
//  bug that shipped in builds 3 to 5, where wrapping the card in a Button
//  stopped the long-press from firing.
//

import XCTest

final class EmotionSelectionUITests: XCTestCase {

    @MainActor
    func testLongPressShowsFeelingDetail() throws {
        let app = launchApp()
        openSelectEmotion(app)

        emotionCard(app, "Ragu").press(forDuration: 0.8)

        XCTAssertTrue(
            element(app, containing: "Pikiran penuh pertimbangan").waitForExistence(timeout: 3),
            "Long-press did not show the feeling detail"
        )
    }

    @MainActor
    func testLongPressDoesNotSelectCard() throws {
        let app = launchApp()
        openSelectEmotion(app)

        emotionCard(app, "Ragu").press(forDuration: 0.8)
        XCTAssertTrue(element(app, containing: "Pikiran penuh pertimbangan").waitForExistence(timeout: 3))

        // With no emotion selected, Mulai must not open the reflection.
        app.buttons["Mulai"].tap()
        XCTAssertFalse(
            app.navigationBars["Refleksi"].waitForExistence(timeout: 2),
            "A long-press also selected the card"
        )
    }

    @MainActor
    func testSecondLongPressClosesDetail() throws {
        let app = launchApp()
        openSelectEmotion(app)

        let detail = element(app, containing: "Pikiran penuh pertimbangan")
        emotionCard(app, "Ragu").press(forDuration: 0.8)
        XCTAssertTrue(detail.waitForExistence(timeout: 3))

        // The flipped card's label now starts with the name, so find it again.
        emotionCard(app, "Ragu").press(forDuration: 0.8)
        let closed = NSPredicate(format: "exists == false")
        expectation(for: closed, evaluatedWith: detail)
        waitForExpectations(timeout: 3)
    }

    @MainActor
    func testTapThenMulaiOpensReflection() throws {
        let app = launchApp()
        openSelectEmotion(app)

        emotionCard(app, "Senang").tap()
        app.buttons["Mulai"].tap()

        XCTAssertTrue(
            app.navigationBars["Refleksi"].waitForExistence(timeout: 5),
            "Tap and Mulai did not open the reflection"
        )
    }

    @MainActor
    func testTidakYakinOpensSheet() throws {
        let app = launchApp()
        openSelectEmotion(app)

        emotionCard(app, "Tidak yakin").tap()

        XCTAssertTrue(
            app.staticTexts["Apa yang sedang terjadi?"].waitForExistence(timeout: 3),
            "Tidak yakin did not open the sheet"
        )
    }
}
