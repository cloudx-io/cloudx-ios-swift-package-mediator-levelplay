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
            exact: "9.7.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXLevelPlayMediator",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay/releases/download/binary/9070000.0.0/CloudXLevelPlayMediator.xcframework.zip",
            checksum: "a8c35512a3598a2fb7bb84d4dfd69fdf771e3d7a27aefb99e48fa132abae6880"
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
