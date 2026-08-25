// swift-tools-version:5.9
//
// BluefinPayconex SDK - SwiftPM manifest. The runtime itself is dependency-free
// (Foundation + the vendored Voxgig Struct port under
// Sources/ProjectNameSDK/Struct); declared feature/target deps (if any)
// appear below.
import PackageDescription

let package = Package(
    name: "BluefinPayconexSdk",
    products: [
        .library(name: "BluefinPayconexSdk", targets: ["BluefinPayconexSdk"]),
    ],
    targets: [
        .target(
            name: "BluefinPayconexSdk",
            path: "Sources/BluefinPayconexSdk"),
        .testTarget(
            name: "BluefinPayconexSdkTests",
            dependencies: ["BluefinPayconexSdk"],
            path: "Tests/BluefinPayconexSdkTests"),
    ]
)
