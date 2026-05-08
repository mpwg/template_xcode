import XCTest

final class TemplateAppUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testStartAndSettingsAreReachable() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui_testing"]
        app.launch()

        XCTAssertTrue(app.tabBars.buttons["Start"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["TemplateApp"].exists)

        app.tabBars.buttons["Settings"].tap()

        XCTAssertTrue(app.staticTexts["Usage Data"].waitForExistence(timeout: 5))
    }
}
