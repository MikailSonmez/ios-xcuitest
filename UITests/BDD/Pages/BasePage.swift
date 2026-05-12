import XCTest

class BasePage {

    let app = XCUIApplication()

    func tap(_ element: XCUIElement) {
        XCTAssertTrue(element.waitForExistence(timeout: 5))
        Logger.log("Tapping element")
        element.tap()
    }

    func type(_ element: XCUIElement, text: String) {
        XCTAssertTrue(element.waitForExistence(timeout: 5))
        Logger.log("Typing text: \(text)")
        element.tap()
        element.typeText(text)
    }

    func exists(_ element: XCUIElement) -> Bool {
        return element.waitForExistence(timeout: 5)
    }
}