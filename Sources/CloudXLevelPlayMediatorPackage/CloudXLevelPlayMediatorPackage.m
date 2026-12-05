#import <CloudXLevelPlayMediator/CloudXLevelPlayMediator.h>

@interface CloudXLevelPlayMediatorPackageLoader : NSObject
@end

@implementation CloudXLevelPlayMediatorPackageLoader

+ (void)load {
    CloudXLevelPlayMediatorRegister();
}

@end
