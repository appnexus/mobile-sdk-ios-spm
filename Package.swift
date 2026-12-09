// swift-tools-version:5.5

import PackageDescription

let sdkVersion = "10.0.0"
let baseUrl = "https://adsdk.bing.net/mobile/ios/releases"

let sdkChecksum = """
02e28f4955cfe5a36d1f43dfcfbd62c25f1f5f813e16bfa15088178141c07499
"""

let package = Package(
    name: "AppNexusSDK",

    defaultLocalization: "en",

    platforms: [
        .iOS(.v15)
    ],

    products: [
        .library(
            name: "AppNexusSDK",
            targets: [
                "AppNexusSDKTarget"
            ]
        )
    ],

    targets: [
        .binaryTarget(
            name: "AppNexusSDKTarget",
            url: "\(baseUrl)/\(sdkVersion)/static/AppNexusSDK.zip",
            checksum: sdkChecksum
        )
    ]
)
