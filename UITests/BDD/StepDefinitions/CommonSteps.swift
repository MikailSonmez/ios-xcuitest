import XCTest

class CommonSteps: NSObject {

    let app = XCUIApplication()

    func setupSteps() {

        Given("the app is launched") { _, _ in
            self.app.launchArguments.append("--uitesting")
            self.app.launch()
        }

        When("I add product to cart") { _, _ in
            self.app.buttons["addToCartButton"].tap()
        }

        When("I proceed to checkout") { _, _ in
            self.app.buttons["checkoutButton"].tap()
        }

        Then("I should see order confirmation screen") { _, _ in
            XCTAssertTrue(self.app.staticTexts["orderSuccess"].exists)
        }

        Then("I should see login required message") { _, _ in
            XCTAssertTrue(self.app.staticTexts["loginRequired"].exists)
        }
    }
}