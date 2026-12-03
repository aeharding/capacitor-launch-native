// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorLaunchNative",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorLaunchNative",
            targets: ["LaunchNativePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "LaunchNativePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/LaunchNativePlugin"),
        .testTarget(
            name: "LaunchNativePluginTests",
            dependencies: ["LaunchNativePlugin"],
            path: "ios/Tests/LaunchNativePluginTests")
    ]
)