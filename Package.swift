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
            exact: "9.8.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXLevelPlayMediator",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay/releases/download/binary/9080000.0.0/CloudXLevelPlayMediator.xcframework.zip",
            checksum: "b39c646a89a9c0968b03dfacd102a8aa1a5c07103fe25ec6f8122de5d9f03a4f"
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
