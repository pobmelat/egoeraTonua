# egoeraTonua

[Euskara](README.md) · [English](README-en.md) · [Castellano](README-es.md)

<img src="Sources/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="egoeraTonua app icon" width="128">

Sound profiles for iPhone. Save ringtone, alert, and media levels per profile. The app exposes those levels to Shortcuts through App Intents.

## What the app does

- Creates profiles and stores their sound levels.
- The “Get Profile Volume” action returns a channel level so a Shortcut can pass it to Set Volume.
- The “Activate Profile” action updates which profile is marked active in the app. It does not by itself change iOS volume or Focus.

## What the Shortcut does

A personal automation you create in Shortcuts can use location, Wi‑Fi, or Bluetooth as its trigger. Inside the Shortcut, connect each “Get Profile Volume” result to the matching Set Volume action and optionally add Set Focus. You must configure the trigger and actions in Shortcuts; egoeraTonua cannot create them automatically.

Example outline:

```text
Automation: arrive at Home
Get Profile Volume (Home, Media) → Set Volume (Media)
Get Profile Volume (Home, Ringtone) → Set Volume (Ringtone)
Get Profile Volume (Home, Alerts) → Set Volume (Alerts & System Sounds)
Set Focus: Home → On
Activate Profile: Home
```

Place each Get Profile Volume action before the Set Volume action that uses its result. The Shortcut reads the current level from the app each time it runs.

## Sharing a `.shortcut` file

Shortcuts can export a `.shortcut` file from the shortcut editor using the name menu and **Export File**. Before adding one to Git, remove private locations and account-specific data and check which permissions it requests when imported. This is not Swift source code, and Apple does not publish the file structure as a supported source format. The outline above is human-readable documentation, not an importable shortcut file.

## Open in Xcode

1. Install [XcodeGen](https://github.com/yonaskolb/XcodeGen) if needed.
2. Run `xcodegen generate` from the project folder.
3. Open `egoeraTonua.xcodeproj`, select a signing team in **Signing & Capabilities**, and run on an iPhone with iOS 17 or later.

The app icon is in `Sources/Assets.xcassets/AppIcon.appiconset`.
