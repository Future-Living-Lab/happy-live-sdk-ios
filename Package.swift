// swift-tools-version: 5.5
import PackageDescription

let package = Package(
    name: "HappyLiveSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "HappyLiveSDK", targets: [
            "HappyLiveSDK", "HappyLiveCore", "HappyLiveStream", "HappyLiveStreamMoQ",
        ]),
        .library(name: "HappyLiveCore", targets: ["HappyLiveCore"]),
        .library(name: "HappyLiveStream", targets: ["HappyLiveStream"]),
        .library(name: "HappyLiveStreamMoQ", targets: ["HappyLiveStreamMoQ", "HappyLiveStream"]),
    ],
    targets: [
        .binaryTarget(name: "HappyLiveSDK", path: "HappyLiveSDK.xcframework"),
        .binaryTarget(name: "HappyLiveCore", path: "HappyLiveCore.xcframework"),
        .binaryTarget(name: "HappyLiveStream", path: "HappyLiveStream.xcframework"),
        .binaryTarget(name: "HappyLiveStreamMoQ", path: "HappyLiveStreamMoQ.xcframework"),
    ]
)
