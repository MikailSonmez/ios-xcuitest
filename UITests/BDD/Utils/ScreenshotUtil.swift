import XCTest

class ScreenshotUtil {

    static func takeScreenshot(name: String) {
        let screenshot = XCUIScreen.main.screenshot()
        let attachment = XCTAttachment(screenshot: screenshot)
        attachment.name = name
        attachment.lifetime = .keepAlways
        XCTContext.runActivity(named: "Screenshot") { _ in
            XCTAttachment(screenshot: screenshot)
        }
    }
}