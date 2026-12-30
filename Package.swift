// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBaiduAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BaiduAdapter", targets: ["BaiduAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/songgangqiang0619/BaiduMobAdSDK.git", exact: "10.70.0")
    ],
    targets: [
        .binaryTarget(name: "WindMillBaiduAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/27b6f34bc4c6dcfad9102c35d5c340ce983149aa858fff178605de00f69ff089/WindMillBaiduAdapter.xcframework.zip", checksum: "27b6f34bc4c6dcfad9102c35d5c340ce983149aa858fff178605de00f69ff089"),
        .target(name: "BaiduAdapterSupport", dependencies: [
            .target(name: "WindMillBaiduAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "BaiduMobAdSDK", package: "baidumobadsdk")
        ])
    ]
)
