@import CloudXLevelPlayMediator;
@import CloudXLevelPlayMediatorPackage;
@import XCTest;

@interface CloudXLevelPlayMediatorObjCTests : XCTestCase
@end

@implementation CloudXLevelPlayMediatorObjCTests

- (void)testMediatorIsLinkedAndRegistered {
    XCTAssertEqualObjects(CLXLevelPlayMediatorVersion, @"9.8.0.0.0");
    XCTAssertNotNil(NSClassFromString(@"CLXLevelPlayMediatorMetadataProvider"));
}

@end
