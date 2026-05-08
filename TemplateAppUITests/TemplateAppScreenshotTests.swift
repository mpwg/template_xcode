import XCTest

final class TemplateAppScreenshotTests: XCTestCase {
    func testLaunchScreenRenders() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-ui_testing", "-FASTLANE_SNAPSHOT"]
        app.launch()

        XCTAssertTrue(app.staticTexts["TemplateApp"].waitForExistence(timeout: 5))
    }
}
