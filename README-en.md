# egoeraTonua

[Euskara](README.md) · [English](README-en.md) · [Castellano](README-es.md)

Location-based sound profiles for iPhone. Save ringtone, alert, and media volume levels for profiles such as Home, Work, and Out, and expose them to Shortcuts through App Intents.

## What it does

- Create profiles and adjust ringtone, alerts/system sounds, and media levels.
- Save the active profile and provide Shortcuts actions to activate a profile or retrieve a saved level for each channel.
- Help associate profiles with automations triggered by location, Wi-Fi, or Bluetooth, and with a Focus mode.

Shortcuts applies the volume changes and activates Focus. iOS does not let the app create these automations directly; they must be configured and authorized in Shortcuts.

## Open in Xcode

1. Install [XcodeGen](https://github.com/yonaskolb/XcodeGen) if needed.
2. From this folder, run `xcodegen generate`.
3. Open `egoeraTonua.xcodeproj`, select a signing team in **Signing & Capabilities**, and run the app on an iPhone with iOS 17 or later.

The app icon is in `Sources/Assets.xcassets/AppIcon.appiconset`.
