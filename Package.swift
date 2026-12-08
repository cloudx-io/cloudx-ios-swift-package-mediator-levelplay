// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXLevelPlayMediator",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXLevelPlayMediator",
            targets: ["CloudXLevelPlayMediatorPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.14.0"
        ),
        .package(
            url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package.git",
            exact: "9.6.1"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXLevelPlayMediator",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay/releases/download/binary/9060100.0.0/CloudXLevelPlayMediator.xcframework.zip",
            checksum: "a98b9ac009088cab56b7d793d1308a59d627f2f9dc958f134709393b29952375"
        ),
        .target(
            name: "CloudXLevelPlayMediatorPackage",
            dependencies: [
                "CloudXLevelPlayMediator",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "UnityMediationSDK", package: "levelplay-swift-package"),
            ]
        ),
        .testTarget(
            name: "CloudXLevelPlayMediatorSwiftTests",
            dependencies: ["CloudXLevelPlayMediatorPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXLevelPlayMediatorObjCTests",
            dependencies: ["CloudXLevelPlayMediatorPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
