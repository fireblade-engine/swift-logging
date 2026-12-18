// swift-tools-version: 6.2.3
import PackageDescription

// Build settings of upstream swift-log's manifest, minus `-require-explicit-sendable`: SwiftPM rejects `unsafeFlags` in
// dependencies, and the flag only adds a diagnostic.
let swiftLogSettings: [SwiftSetting] = [
    .treatAllWarnings(as: .warning),
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault")
]

let package = Package(
    name: "swift-logging",
    products: [
        .library(name: "Logging", targets: ["Logging"]),
        // Only for the Windows development build, where a DLL exports a module's symbols only through a dynamic product
        // of the module's own package. Every other build uses `Logging`.
        .library(name: "LoggingDynamic", type: .dynamic, targets: ["Logging"])
    ],
    targets: [
        .target(
            name: "Logging",
            path: "Vendor/swift-log/Sources/Logging",
            exclude: ["CMakeLists.txt"],
            swiftSettings: swiftLogSettings
        ),
        .testTarget(name: "LoggingSmokeTests", dependencies: ["Logging"])
    ]
)
