import XCTest

class LoginPage: BasePage {

    var usernameField: XCUIElement { app.textFields["username"] }
    var passwordField: XCUIElement { app.secureTextFields["password"] }
    var loginButton: XCUIElement { app.buttons["loginButton"] }
    var errorMessage: XCUIElement { app.staticTexts["errorLabel"] }

    func login(user: String, pass: String) {
        type(usernameField, text: user)
        type(passwordField, text: pass)
        tap(loginButton)
    }
}