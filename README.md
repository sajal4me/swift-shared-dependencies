# Shared Dependencies

A Swift Package Manager package providing shared binary dependencies for iOS projects.

## Overview

This package contains pre-compiled binary frameworks that can be shared across multiple Swift packages and projects, ensuring consistent versions and avoiding duplicate dependencies.

## Included Dependencies

- **CryptoSwift** (v1.7.4) - Cryptographic functions and algorithms for Swift
- **SwiftyRSA** (v1.8.8) - RSA public/private key encryption in Swift

## Requirements

- iOS 13.0 or later
- Swift 5.0 or later
- Xcode 12.0 or later

## Installation

### Swift Package Manager

Add this package as a dependency in your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/sajal4me/swift-shared-dependencies.git", from: "1.0.0")
]
```

Then add the products to your target dependencies:

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "CryptoSwift", package: "shared-dependencies"),
        .product(name: "SwiftyRSA", package: "shared-dependencies")
    ]
)
```

### Xcode

1. File → Add Packages...
2. Enter the repository URL: `https://github.com/sajal4me/swift-shared-dependencies.git`
3. Select version: `Up to Next Major Version` starting from `1.0.0`
4. Click Add Package
5. Select the products you need and add them to your target

## Usage

After adding the package, you can import the modules in your Swift code:

```swift
import CryptoSwift
import SwiftyRSA

// Use CryptoSwift
let hash = "Hello".md5()

// Use SwiftyRSA
let publicKey = try PublicKey(pemEncoded: publicKeyString)
```

## Versioning

This package follows [Semantic Versioning](https://semver.org/):
- **MAJOR** version for incompatible API changes
- **MINOR** version for new functionality in a backwards compatible manner
- **PATCH** version for backwards compatible bug fixes

## License

This package contains binary frameworks. Please refer to the original licenses:
- CryptoSwift: [MIT License](https://github.com/krzyzanowskim/CryptoSwift)
- SwiftyRSA: [MIT License](https://github.com/TakeScoop/SwiftyRSA)

## Contributing

This package is maintained for internal use. For issues or updates to the included dependencies, please refer to the original repositories.

## Support

For issues related to this package, please open an issue on GitHub.
