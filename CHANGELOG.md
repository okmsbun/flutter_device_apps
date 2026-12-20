## 2.5.0

- **Android 2.4.0:** Added unmasked adaptive icons. Pass `unmaskedIcons: true` to `listApps()` or `getApps()`, `unmaskedIcon: true` to `getApp()`, or `unmasked: true` to `getAppIcon()` to get full square icons without the device's icon shape. Icons are unchanged by default.
- Added the package icon and the website, [flutterdeviceapps.okmsbun.com](https://flutterdeviceapps.okmsbun.com).
- Shortened the README and added a banner. The feature comparison moved to [doc/features.md](doc/features.md).

## 2.4.0

- **iOS 1.1.0:** Added `FlutterDeviceAppsIos.openAppStoreReview()` to open the App Store page for writing a review.
- **Android 2.3.0:** Fixed `appChanges` reporting one change as several events, and improved `listApps()` performance when system apps are excluded.
- **Android behavior change:** App updates now send only `updated`, without extra `removed` and `installed` events with `isReplacing: true`.
- **macOS 1.1.1:** Fixed requests with `includeSize: true` delaying other calls.
- **Linux 1.1.2:** Fixed `listApps()` waiting for a running `discoverApps()` call to finish.
- Added the review action to the example and rewrote the README with feature comparison tables.

## 2.3.0

- Added the standalone iOS 1.0.0 dependency and re-exported `FlutterDeviceAppsIos` for opening app links, App Store pages, and Settings.
- Added an iOS actions screen to the example. Existing Android, macOS, and Linux APIs, models, and the legacy Android alias retain their 2.2.0 behavior.

## 2.2.0

- Updated `flutter_device_apps_linux` to `^1.1.1`, exposing `FlutterDeviceAppsLinux.discoverApps()` and its strongly typed multi-source Linux discovery models through the main package export.
- Preserved `FlutterDeviceAppsLinux.listApps()` and all existing Android and macOS dependencies and APIs.
- Updated documentation and export tests for Linux multi-source discovery.

## 2.1.0

- Added Linux desktop app discovery and management through `FlutterDeviceAppsLinux`.
- Updated Android to `2.2.0` and macOS to `1.1.0` with categorized app technology detection.
- Updated the example and platform overview to cover Android, macOS, and Linux.

## 2.0.0

- Added macOS app discovery and management through `FlutterDeviceAppsMacos`, re-exported from the main package.
- Re-exported the standalone Android plugin as `FlutterDeviceAppsAndroid` and removed the `flutter_device_apps_platform_interface` dependency.
- Deprecated `FlutterDeviceApps` and the legacy Android type names. Existing names remain available as aliases for `FlutterDeviceAppsAndroid` and the `AndroidApp*` types.
- Updated the example and installed apps guide to use one import for Android and macOS.

## 1.1.0

- **BREAKING**: Removed `getInstallerStore`; use `getInstallSourceInfo`.
- Added `getApps` for batch lookups.
- Added `detectAppFrameworks` and `AppFramework`.
- Added `packageNameContains`, combined with `packageNamePrefix` using AND.
- Updated the example app.

## 1.0.0

- **BREAKING**: Raised the minimum requirements to Dart 3.12.0 and Flutter 3.44.0.
- Updated `flutter_device_apps_android` and `flutter_device_apps_platform_interface` dependencies to `^1.0.0`.
- Added `isAppInstalled`, `isSystemApp`, `isAppEnabled`, and `isAppLaunchable` to query app state without loading full app metadata.
- Added `getAppIcon` to retrieve an app icon separately as PNG bytes.
- Added `getInstallSourceInfo` and exported `AppInstallSourceInfo` for installer, initiating package, originating package, package source, and update owner information.
- Deprecated `getInstallerStore`. Use `getInstallSourceInfo` and its `installingPackageName` field instead.
- Added optional, case-sensitive `packageNamePrefix` filtering to `listApps`, applied before loading app metadata and icons. Null or empty disables the filter.
- Includes the Android implementation's `appChanges` subscription cleanup and restart fix.
- Expanded the example app with package queries, separate icon and install source loading, prefix filtering, and app change monitoring controls.
- Updated the example's Android build to Gradle 9.3.1, AGP 9.1.0, Kotlin 2.4.0, and built-in Kotlin support.
- Added API delegation and example widget tests.
- Updated package topics.

## 0.8.1

- Updated README.md.

## 0.8.0

- Updates the endorsed Android implementation to `flutter_device_apps_android` 0.8.0.
- Includes Android Gradle Plugin 9 / built-in Kotlin compatibility through the Android implementation package.
- Keeps compatibility with existing AGP 8.x projects by continuing to support the Kotlin Gradle Plugin path where required.

## 0.7.0

- Updated federated dependencies to `flutter_device_apps_android ^0.7.0` and `flutter_device_apps_platform_interface ^0.7.0`.
- Expanded available `AppInfo` metadata via platform packages: `uid`, `apkPath`, `apkSizeBytes`, `dataPath`, and `isOnExternalStorage`.
- Updated README.md to document the new raw metadata fields and clarify install location semantics.

## 0.6.0

- **BREAKING**: Removed `requestedPermissions` field from `AppInfo` class to improve performance
- Added new API: `getRequestedPermissions(String packageName)` for on-demand permission retrieval
- This change allows fetching permissions only when needed, reducing memory usage and improving app list performance
- Added GitHub Actions workflows for automated PR validation and code quality checks:
  - `quality.yml`: Validates code formatting, static analysis, and pub.dev publish readiness
  - `only-develop-to-main.yml`: Enforces branch protection (only develop → main PRs allowed)
- Updated dependencies: flutter_device_apps_android ^0.6.0 and flutter_device_apps_platform_interface ^0.6.0
- Enhanced README.md with consolidated and clarified AppInfo field descriptions
- Improved documentation for on-demand permission retrieval with code examples

## 0.5.1

- Added new `AppInfo` fields: `category`, `targetSdkVersion`, `minSdkVersion`, `enabled`, `processName`, `installLocation`, `requestedPermissions`.

## 0.4.0

- App change events now forward the raw Android action string to Dart, which maps it to AppChangeType without breaking existing API.
- Modernized event listening: no manual start/stop, just listen to the stream.

## 0.3.1

- Fixed screenshot URLs in README for proper display on pub.dev

## 0.3.0

- Added comprehensive example app with improved UI, real-time monitoring, and pre-configured AndroidManifest
- Added 6 professional screenshots in 2x3 grid layout to README

## 0.2.0

- Enhanced README.md with professional badge layout for improved package visibility
- Added centered HTML badges for pub.dev version, GitHub stars, Flutter documentation, MIT license, and source repository
- Improved documentation presentation following modern Flutter package standards
- Updated dependencies: flutter_device_apps_android ^0.2.0 and flutter_device_apps_platform_interface ^0.2.0
- Enhanced package branding and visual consistency across the federated plugin ecosystem
- Added GitHub repository badge with direct link to source code for better developer engagement

## 0.1.2

- **BREAKING**: Simplified `AppChangeEvent` types - removed `enabled`/`disabled` (were not implemented)
- Added `openAppSettings(String packageName)` API to open system app settings screen
- Added `uninstallApp(String packageName)` API to trigger system uninstall UI
- Added `getInstallerStore(String packageName)` API to get app's installer store info
- Added explicit `startAppChangeStream()` and `stopAppChangeStream()` methods for better control
- Improved documentation with detailed parameter explanations and performance notes
- Added Android permission requirements documentation
- Added error handling section with all platform exception codes
- Added troubleshooting section for common issues

## 0.1.0

- First public release of `flutter_device_apps` (umbrella package)
- Provides app-facing API: listApps, getApp, openApp, appChanges
- Android supported via flutter_device_apps_android
