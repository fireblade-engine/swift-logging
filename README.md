# swift-logging

[swift-log](https://github.com/apple/swift-log) as a Swift package for the [Fireblade](https://github.com/fireblade-engine) engine. The unmodified upstream source is the submodule `Vendor/swift-log`; this repo adds the manifest and a dynamic product.

```swift
.package(url: "https://github.com/fireblade-engine/swift-logging.git", exact: "<version>")
```

| Product | Use |
| :--- | :--- |
| `Logging` | Static link. Every build except the Windows development build, including shipped games. |
| `LoggingDynamic` | The same module as a dynamic library. Only the Windows development build uses it, so that the engine, the editor and game plugins share one copy (a DLL exports a module's symbols only through a dynamic product of the module's own package). |

The module is still `Logging`. Versions follow upstream: `1.18.x` packages swift-log 1.18.0 (`PATCH` is the upstream patch times 100 plus a revision). Build settings are those of upstream's manifest, except `-require-explicit-sendable`: SwiftPM rejects `unsafeFlags` in dependencies, and the flag only adds a diagnostic. Upstream's traits (`MaxLogLevel*`) and its `InMemoryLogging` product are not offered.

## License

This repo is MIT licensed ([LICENSE](LICENSE)). swift-log is Apache 2.0 licensed ([Vendor/swift-log/LICENSE.txt](Vendor/swift-log/LICENSE.txt)); ship both license texts with a product that uses it, for example as "This product uses Fireblade and swift-log, available under the following licenses: ...".
