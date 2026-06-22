// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorGetui",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "CapacitorGetui",
            targets: ["GetuiPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0")
    ],
    targets: [
        .target(
            name: "GetuiPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm"),
                "GTCommonSDK",
                "GTSDK"
            ],
            path: "ios/Sources/GetuiPlugin"),
        .binaryTarget(
            name: "GTCommonSDK",
            path: "ios/Frameworks/GTCommonSDK.xcframework"),
        .binaryTarget(
            name: "GTSDK",
            path: "ios/Frameworks/GTSDK.xcframework"),
        .testTarget(
            name: "GetuiPluginTests",
            dependencies: ["GetuiPlugin"],
            path: "ios/Tests/GetuiPluginTests")
    ]
)
