import XCTest
import Cucumberish

class Hooks {

    static func setupHooks() {

        Before { _ in
            Logger.log("Starting test scenario")
            XCUIApplication().launch()
        }

        After { scenario in
            if scenario?.hasFailed == true {
                ScreenshotUtil.takeScreenshot(name: scenario!.name)
            }
            Logger.log("Scenario finished")
        }
    }
}