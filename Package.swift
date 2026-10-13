// swift-tools-version:5.7
import PackageDescription
let package = Package(name: "WindMillGDTAdapter", platforms: [.iOS(.v13)],
    products: [.library(name: "WindMillGDTAdapter", targets: ["WindMillGDTAdapterPackage"])],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/GDTMobSDK-spm.git", exact: "4.16.10-rc.1"),
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-spm.git", exact: "5.10.0-rc.1")
    ], targets: [
        .binaryTarget(name: "WindMillGDTAdapter", url: "https://sdkres.sigmob.cn/specs/WindMillGDTAdapter/5.10.0-rc.1/SDK.zip", checksum: "c612c976aa88f63947f0e45889a3df0c40399deb55e3f3d4fc4967501de43856"),
        .target(name: "WindMillGDTAdapterPackage", dependencies: [
            .target(name: "WindMillGDTAdapter"),
            .product(name: "WindMillSDK", package: "windmillsdk-spm"),
            .product(name: "GDTMobSDK", package: "gdtmobsdk-spm")
        ], path: "Sources/Wrapper")
    ])
