# CloudX LevelPlay mediator Swift package

This repository distributes the LevelPlay mediator for CloudX Orchestrator on iOS.
Orchestrator is available on request: contact your CloudX account manager.

## Requirements

- iOS 13 or later
- Xcode 26 or later (LevelPlay SDK 9.8.0 is built with Xcode 26)
- CloudX Core 3.14.0 or later

## Installation

Add this package in Xcode:

```text
https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay.git
```

Select an exact package version from the compatibility table. Add the
`CloudXLevelPlayMediator` product to the app target.

Add `-ObjC` to the app target's **Other Linker Flags**. The package uses this
flag to retain the CloudX registration code.

| Package version | CloudX LevelPlay mediator | LevelPlay SDK |
| --- | --- | --- |
| `9080000.0.0` | `9.8.0.0.0` | `9.8.0.0` |
| `9070000.0.0` | `9.7.0.0.0` | `9.7.0.0` |
| `9060100.0.0` | `9.6.1.0.0` | `9.6.1.0` |

The package installs CloudX Core and the LevelPlay SDK version in the table. Use `9080000.0.0` unless your app is pinned to an older LevelPlay SDK. Initialize CloudX as the CloudX iOS documentation describes. The mediator registers when the application loads.

## Versioning

CloudX LevelPlay mediator versions have 5 components. Swift package versions use three. The package tag joins the mediator components into the major number. For example, mediator `9.8.0.0.0` uses package version `9080000.0.0`.

## License

The CloudX LevelPlay mediator uses the Business Source License 1.1. See [LICENSE](LICENSE).
