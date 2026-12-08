@import CloudXLevelPlayMediator;
@import CloudXLevelPlayMediatorPackage;
@import XCTest;

@interface CloudXLevelPlayMediatorObjCTests : XCTestCase
@end

@implementation CloudXLevelPlayMediatorObjCTests

- (void)testMediatorIsLinkedAndRegistered {
    XCTAssertEqualObjects(CLXLevelPlayMediatorVersion, @"9.7.0.0.0");
    XCTAssertNotNil(NSClassFromString(@"CLXLevelPlayMediatorMetadataProvider"));
}

@end
