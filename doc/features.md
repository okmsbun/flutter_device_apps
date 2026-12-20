# Feature comparison

What each platform supports in `flutter_device_apps`. On iOS, there is no
general public API for listing or inspecting installed apps, so iOS appears only
in the last table.

## Find apps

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

## Inspect apps

| | Android | macOS | Linux |
| --- | :---: | :---: | :---: |
| Name and version | ✅ | ✅ | ✅ |
| PNG icon | ✅ | ✅ | ✅ |
| Unmasked adaptive icon | ✅ | — | — |
| Install source | ✅ | ✅ | ✅ |
| Frameworks, UI toolkits, and libraries | ✅ | ✅ | ✅ |
| Languages, game engines, and runtimes | ✅ | ✅ | — |
| App size | ✅ | ✅ | — |
| Declared permissions or entitlements | ✅ | ✅ | — |
| Developer, license, and homepage | — | — | ✅ |

Technology detection recognizes Flutter, React Native, Electron, Jetpack
Compose, SwiftUI, Qt, GTK, Unity, and more. Coverage varies by platform, and
some details are unavailable for some apps.

## Open and manage apps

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
