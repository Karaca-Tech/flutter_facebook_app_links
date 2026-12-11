// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "flutter_facebook_app_links",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        // Plugin adı "_" içerdiği için library adı "-" kullanmak zorunda.
        .library(
            name: "flutter-facebook-app-links",
            targets: ["flutter_facebook_app_links"]
        )
    ],
    dependencies: [
        // facebook_app_events ile aynı major aralık; ikisi aynı projede kullanıldığında
        // SPM tek bir facebook-ios-sdk sürümünde birleşebilsin diye bilerek eşitlendi.
        .package(
            url: "https://github.com/facebook/facebook-ios-sdk.git",
            "19.0.0" ..< "20.0.0"
        )
    ],
    targets: [
        .target(
            name: "flutter_facebook_app_links",
            dependencies: [
                .product(name: "FacebookCore", package: "facebook-ios-sdk")
            ],
            path: "Sources/flutter_facebook_app_links"
        )
    ]
)
