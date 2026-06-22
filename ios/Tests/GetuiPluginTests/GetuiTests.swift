import XCTest
@testable import GetuiPlugin

class GetuiTests: XCTestCase {
    func testNilErrorPayload() {
        let implementation = Getui()
        XCTAssertNil(implementation.errorPayload(nil))
    }
}
