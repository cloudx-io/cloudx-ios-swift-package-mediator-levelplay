import CloudXLevelPlayMediator
import CloudXLevelPlayMediatorPackage
import XCTest

final class CloudXLevelPlayMediatorSwiftTests: XCTestCase {
    func testMediatorIsLinkedAndRegistered() {
        XCTAssertEqual(CLXLevelPlayMediatorVersion, "9.6.1.0.0")
        XCTAssertNotNil(NSClassFromString("CLXLevelPlayMediatorMetadataProvider"))
    }
}
