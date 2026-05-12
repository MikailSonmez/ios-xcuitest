import Foundation
import Cucumberish

class BDDRunner {

    @objc class func setup() {

        let loginSteps = LoginSteps()
        let commonSteps = CommonSteps()

        loginSteps.setupSteps()
        commonSteps.setupSteps()

        Hooks.setupHooks()

        Cucumberish.executeFeatures(inDirectory: "Features")
    }
}