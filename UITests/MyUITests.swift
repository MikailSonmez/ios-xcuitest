import XCTest

class MyUITests: XCTestCase {

    override func setUp() {
        continueAfterFailure = false
    }

    func testBDD() {
        BDDRunner.setup()
    }
}