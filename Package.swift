// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "RiviumPushVoip",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "RiviumPushVoip",
            targets: ["RiviumPushVoip"]
        ),
    ],
    targets: [
        .target(
            name: "RiviumPushVoip",
            path: "Sources"
        ),
    ]
)
