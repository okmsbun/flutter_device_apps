# flutter_device_apps

<p align="center">
<a href="https://pub.dev/packages/flutter_device_apps"><img src="https://img.shields.io/pub/v/flutter_device_apps.svg?color=0175C2" alt="Pub"></a>
<a href="https://pub.dev/packages/flutter_device_apps/score"><img src="https://img.shields.io/pub/points/flutter_device_apps" alt="flutter_device_apps Pub points"></a>
<a href="https://github.com/okmsbun/flutter_device_apps"><img src="https://img.shields.io/github/stars/okmsbun/flutter_device_apps.svg?style=flat&logo=github&colorB=deeppink&label=stars" alt="Star on Github"></a>
<a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/license-MIT-purple.svg" alt="License: MIT"></a>
</p>

Use one Flutter import for installed-app discovery on Android, macOS, and
Linux, and for opening app links, App Store pages, and Settings on iOS.

## Requirements

Requires Flutter 3.44+ and Dart 3.12+.

## Platforms

| Platform | Requirements | Features and platform guide |
| --- | --- | --- |
| Android | API 24+ | List visible packages, inspect APK technologies, and watch app install or removal events. [Android package](https://pub.dev/packages/flutter_device_apps_android) |
| iOS | Xcode 16.3+ and the host Flutter SDK’s minimum iOS version | Open Universal Links, non-HTTP URLs, App Store pages, and Settings. [iOS package](https://pub.dev/packages/flutter_device_apps_ios/versions/1.0.0) |
| macOS | macOS 12+ | Discover app bundles, inspect Mach-O dependencies, and find apps that handle a file. [macOS package](https://pub.dev/packages/flutter_device_apps_macos) |
| Linux | GTK 3 and GIO | Discover apps across GIO, Flatpak, Snap, DPKG, RPM, Pacman, Nix, and AppStream, check MIME handlers, and inspect ELF dependencies. [Linux package](https://pub.dev/packages/flutter_device_apps_linux) |

## Usage

```sh
flutter pub add flutter_device_apps
```

```dart
import 'package:flutter_device_apps/flutter_device_apps.dart';
```

Use `FlutterDeviceAppsAndroid.listApps()`, `FlutterDeviceAppsMacos.listApps()`,
or `FlutterDeviceAppsLinux.listApps()` on the matching platform. On Linux, you
can also call `FlutterDeviceAppsLinux.discoverApps()` for normalized,
multi-source discovery with strongly typed models and optional package
inventory. Version 2.3.0 adds the iOS export and preserves the Android, macOS,
and Linux APIs, models, and import paths from 2.2.0. The deprecated `FlutterDeviceApps`
alias still resolves to `FlutterDeviceAppsAndroid` on every platform.

See the [installed apps guide](doc/list-installed-android-apps.md) for a shared
listing example. Each platform package has its own setup and API documentation.

## iOS

Use `FlutterDeviceAppsIos` through the same package import. The native plugin
targets iOS 13.0 and supports Swift Package Manager and CocoaPods. Use Xcode
16.3 or later for the required UIKit SDK declarations. Your host app also
needs to meet its Flutter SDK’s minimum iOS version. Flutter 3.50, for example,
requires iOS 15. [Flutter deployment support](https://docs.flutter.dev/reference/supported-platforms)

| API | Minimum iOS | Behavior |
| --- | --- | --- |
| `openApp(Uri url)` | 13.0 | Opens an HTTP(S) Universal Link or a non-HTTP URL. |
| `openAppStore({required String appStoreId})` | 13.0 | Opens the App Store page for a numeric ID. |
| `openAppSettings()` | 13.0 | Opens the host app’s Settings page. |
| `openNotificationSettings()` | 16.0 | Opens the host app’s notification Settings. |
| `openDefaultApplicationsSettings()` | 18.3 | Opens the global Default Apps panel, where available. |

For HTTP(S), the URL must be a Universal Link associated with the target app.
The request returns `false` if iOS cannot open it as a Universal Link, with no
browser fallback. Non-HTTP URLs such as `mailto:` and app-defined schemes use
standard iOS routing. Settings APIs return `false` below their supported iOS
versions. The Default Apps panel lets the user choose defaults.

iOS offers no general public API to list installed apps or retrieve arbitrary
app metadata or icons. Opening a URL does not verify installation of a
particular app. See the [standalone iOS documentation](https://pub.dev/packages/flutter_device_apps_ios/versions/1.0.0)
for examples and URL scheme limitations.

## Community Standards

[Issues](https://github.com/okmsbun/flutter_device_apps/issues) · [Contributing](CONTRIBUTING.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Security Policy](SECURITY.md)

## License

[MIT](LICENSE) © 2026 okmsbun
