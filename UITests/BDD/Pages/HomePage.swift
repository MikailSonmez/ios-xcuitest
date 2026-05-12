import XCTest

class HomePage: BasePage {

    var title: XCUIElement { app.staticTexts["homeTitle"] }

    func isDisplayed() -> Bool {
        return exists(title)
    }
}