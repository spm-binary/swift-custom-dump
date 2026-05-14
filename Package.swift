// swift-tools-version:5.9
import PackageDescription

let version = "1.5.0"
let artifactBaseURL = "https://github.com/spm-binary/swift-custom-dump-artifacts/releases/download/\(version)"

let package = Package(
  name: "swift-custom-dump",
  platforms: [
    .iOS(.v13),
    .macOS(.v10_15),
    .tvOS(.v13),
    .watchOS(.v6),
  ],
  products: [
    .library(
      name: "CustomDump",
      targets: [
        "CustomDump",
        "CustomDumpDependencyShim",
      ]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/pointfreeco/xctest-dynamic-overlay", from: "1.2.2"),
  ],
  targets: [
    .binaryTarget(
      name: "CustomDump",
      url: "\(artifactBaseURL)/CustomDump.xcframework.zip",
      checksum: "79a58f8d4cc12d7f206be4caa979acc611fbd1a3f9037c6c2fac36374757be85"
    ),
    .target(
      name: "CustomDumpDependencyShim",
      dependencies: [
        .product(name: "IssueReporting", package: "xctest-dynamic-overlay"),
        .product(name: "XCTestDynamicOverlay", package: "xctest-dynamic-overlay"),
      ]
    ),
  ]
)
