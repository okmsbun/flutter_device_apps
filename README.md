# flutter_device_apps

<p align="center">
<a href="https://pub.dev/packages/flutter_device_apps"><img src="https://img.shields.io/pub/v/flutter_device_apps.svg?color=0175C2" alt="Pub"></a>
<a href="https://pub.dev/packages/flutter_device_apps/score"><img src="https://img.shields.io/pub/points/flutter_device_apps" alt="flutter_device_apps Pub points"></a>
<a href="https://github.com/okmsbun/flutter_device_apps"><img src="https://img.shields.io/github/stars/okmsbun/flutter_device_apps.svg?style=flat&logo=github&colorB=deeppink&label=stars" alt="Star on Github"></a>
<a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/license-MIT-purple.svg" alt="License: MIT"></a>
</p>

List installed apps on Android, macOS, and Linux, and open apps, App Store
pages, and Settings on iOS. One import for every platform.

## Features

### Find apps

| | Android | macOS | Linux |
| --- | :---: | :---: | :---: |
| List installed apps | ✅ | ✅ | ✅ |
| Look up an app by ID | ✅ | ✅ | ✅ |
| Look up several apps in one call | ✅ | ✅ | — |
| Filter by package name or bundle ID | ✅ | ✅ | — |
| Search by text | — | — | ✅ |
| List running apps | — | ✅ | — |
| Find apps that can open a file | — | ✅ | ✅ |
| Watch installs, updates, and removals | ✅ | — | — |

On Linux, `discoverApps()` combines results from GIO, Flatpak, Snap, DPKG, RPM,
Pacman, and Nix, with AppStream metadata.

### Inspect apps

| | Android | macOS | Linux |
| --- | :---: | :---: | :---: |
| Name and version | ✅ | ✅ | ✅ |
| PNG icon | ✅ | ✅ | ✅ |
| Install source | ✅ | ✅ | ✅ |
| Frameworks, UI toolkits, and libraries | ✅ | ✅ | ✅ |
| Languages, game engines, and runtimes | ✅ | ✅ | — |
| App size | ✅ | ✅ | — |
| Declared permissions or entitlements | ✅ | ✅ | — |
| Developer, license, and homepage | — | — | ✅ |

Technology detection recognizes Flutter, React Native, Electron, Jetpack
Compose, SwiftUI, Qt, GTK, Unity, and more. Coverage varies by platform, and some
details are unavailable for some apps.

### Open and manage apps

| | Android | iOS | macOS | Linux |
| --- | :---: | :---: | :---: | :---: |
| Open an app | ✅ | By URL | ✅ | ✅ |
| Open a file in a chosen app | — | — | ✅ | — |
| Show an app in Finder | — | — | ✅ | — |
| Uninstall an app | With user confirmation | — | Move to Trash | — |
| Open app settings | Any app | Your app | — | — |
| Open notification and default app settings | — | ✅ | — | — |
| Open an app's App Store page | — | ✅ | — | — |
| Open the App Store page for writing a review | — | ✅ | — | — |

iOS has no general public API for listing or inspecting installed apps.

## Platforms

| Platform | Requirements | Class | Documentation |
| --- | --- | --- | --- |
| Android | API 24+ | `FlutterDeviceAppsAndroid` | [Android guide](https://pub.dev/packages/flutter_device_apps_android) |
| iOS | iOS 13+, Xcode 16.3+ | `FlutterDeviceAppsIos` | [iOS guide](https://pub.dev/packages/flutter_device_apps_ios) |
| macOS | macOS 12+ | `FlutterDeviceAppsMacos` | [macOS guide](https://pub.dev/packages/flutter_device_apps_macos) |
| Linux | GTK 3 and GIO | `FlutterDeviceAppsLinux` | [Linux guide](https://pub.dev/packages/flutter_device_apps_linux) |

Requires Flutter 3.44+ and Dart 3.12+. Your Flutter SDK can require a newer
minimum OS version. Call each class only on its own platform.
[See the example code](doc/list-installed-android-apps.md).

## Contributing

[Issues](https://github.com/okmsbun/flutter_device_apps/issues) · [Contributing](CONTRIBUTING.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Security Policy](SECURITY.md)

## License

[MIT](LICENSE) © 2026 okmsbun
