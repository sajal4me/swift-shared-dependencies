// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "SharedDependencies",
  platforms: [
    .iOS(.v12),
  ],
  products: [
    // Expose binary targets as products so they can be imported
    .library(name: "CryptoSwift", targets: ["CryptoSwift"]),
    .library(name: "SwiftyRSA", targets: ["SwiftyRSA"]),
  ],
  dependencies: [],
  targets: [
    // Define binary targets once - shared by all consumers
    .binaryTarget(
      name: "CryptoSwift",
      url: "https://github.com/bangnguyengrab/CryptoSwift/releases/download/1.7.4/CryptoSwift.xcframework.zip",
      checksum: "a5da3d870288ff97200020a61d4eafd798bf03c72ee823bbc186c2e5390a4b24"
    ),
    .binaryTarget(
      name: "SwiftyRSA",
      url: "https://github.com/bangnguyengrab/SwiftyRSA/releases/download/1.8.8/SwiftyRSA.xcframework.zip",
      checksum: "9122380b2b0832a6d9d9ed890c910964d85bf87e0d0bda63cd9f2579eafcc5cc"
    ),
  ]
)
