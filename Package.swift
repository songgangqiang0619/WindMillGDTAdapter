// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillGDTAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "GDTAdapter", targets: ["GDTAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/GDT-Mobile-SDK/GDTMobSDK-Swift-Package.git", exact: "4.16.20")
    ],
    targets: [
        .binaryTarget(name: "WindMillGDTAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/a9b680cdcef8442f980e2e54c8665343a5eb9deef4b7f134b134c76cfab2d25a/WindMillGDTAdapter.xcframework.zip", checksum: "a9b680cdcef8442f980e2e54c8665343a5eb9deef4b7f134b134c76cfab2d25a"),
        .target(name: "GDTAdapterSupport", dependencies: [
            .target(name: "WindMillGDTAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "GDTMobSDK", package: "gdtmobsdk-swift-package")
        ])
    ]
)
