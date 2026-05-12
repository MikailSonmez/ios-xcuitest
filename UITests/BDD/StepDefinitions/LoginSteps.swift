import XCTest

class LoginSteps: NSObject {

    let loginPage = LoginPage()
    let homePage = HomePage()

    func setupSteps() {

        When("I login with valid credentials") { _, _ in
            self.loginPage.login(user: TestData.validUser, pass: TestData.validPass)
        }

        When("I login with invalid credentials") { _, _ in
            self.loginPage.login(user: TestData.invalidUser, pass: TestData.invalidPass)
        }

        Then("I should see home screen") { _, _ in
            XCTAssertTrue(self.homePage.isDisplayed())
        }

        Then("I should see error message") { _, _ in
            XCTAssertTrue(self.loginPage.errorMessage.exists)
        }
    }
}