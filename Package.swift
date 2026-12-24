// swift-tools-version: 5.9

import PackageDescription

// React Native builds plugins through symlinks in <app>/ios/build/generated/autolinking/libs.
let isReactNative = Context.packageDirectory.contains("/autolinking/libs/")

let package = Package(
    name: "face-sdk",
    platforms: [.iOS(.v15)],
    products: [.library(name: "face-sdk", targets: ["face-sdk"])],
    dependencies: [
        .package(url: "https://github.com/regulaforensics/FaceSDK-Swift-Package", exact: "8.6.5553-nightly"),
        // Cordova and Capacitor rewrite the cordova-ios dependency, keep it on one line.
        isReactNative
            ? .package(name: "ReactNative", path: "../../../../xcframeworks")
            : .package(url: "https://github.com/apache/cordova-ios.git", branch: "master")
    ],
    targets: [
        .target(
            name: "face-sdk",
            dependencies: [
                .product(name: "FaceSDK", package: "FaceSDK-Swift-Package"),
                isReactNative ? "face-sdk-objc" : .product(name: "Cordova", package: "cordova-ios")
            ],
            path: "ios",
            exclude: ["RNFaceSDK.mm", isReactNative ? "CDVFaceSDK.swift" : "RNFaceSDK.swift"]
        )
    ]
)

// Swift and Objective-C can't be in one target.
if isReactNative {
    package.dependencies.append(.package(name: "React-GeneratedCode", path: "../../../ios"))
    package.cxxLanguageStandard = .cxx20
    package.targets.append(.target(
        name: "face-sdk-objc",
        dependencies: [
            .product(name: "ReactHeaders", package: "ReactNative"),
            .product(name: "ReactNativeHeaders", package: "ReactNative"),
            .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
            .product(name: "ReactAppHeaders", package: "React-GeneratedCode")
        ],
        path: "ios",
        sources: ["RNFaceSDK.mm"],
        publicHeadersPath: ".",
        cxxSettings: [.define("RCT_NEW_ARCH_ENABLED")]
    ))
}
