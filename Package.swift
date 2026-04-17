// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "CodexSwitcher",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "CodexSwitcher", targets: ["CodexSwitcher"])
    ],
    targets: [
        .executableTarget(
            name: "CodexSwitcher",
            resources: [
                .copy("default-configs.json")
            ]
        )
    ]
)
