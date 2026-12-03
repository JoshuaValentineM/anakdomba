//
//  UITestSupport.swift
//  AnakDombaUITests
//
//  Shared helpers for the UI tests. Elements are found by their visible
//  Indonesian labels, so update these helpers when on-screen text changes.
//

import XCTest

extension XCTestCase {
    @MainActor
    func launchApp() -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()
        return app
    }

    /// Opens the emotion grid from Home.
    @MainActor
    func openSelectEmotion(_ app: XCUIApplication) {
        let start = app.buttons["Mulai Refleksi"]
        XCTAssertTrue(start.waitForExistence(timeout: 10), "Home did not show Mulai Refleksi")
        start.tap()
        XCTAssertTrue(
            emotionCard(app, "Senang").waitForExistence(timeout: 5),
            "Emotion grid did not appear"
        )
    }

    /// An emotion card. Each card is one combined accessibility element
    /// whose label holds the emoji and the emotion name (case-sensitive).
    @MainActor
    func emotionCard(_ app: XCUIApplication, _ label: String) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "label CONTAINS %@", label)).firstMatch
    }

    @MainActor
    func element(_ app: XCUIApplication, containing text: String) -> XCUIElement {
        app.descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@", text))
            .firstMatch
    }

    /// Attaches a screenshot to the test result, kept even when the test passes.
    @MainActor
    func snapshot(_ name: String) {
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
