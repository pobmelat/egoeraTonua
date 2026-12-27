# egoeraTonua

[Euskara](README.md) · [English](README-en.md) · [Castellano](README-es.md)

iPhonerako soinu-profilak, lekuaren arabera konfiguratzeko. Etxea, Lana eta Kalea bezalako profiletan tonua, alertak eta multimedia-mailak gordetzen ditu, eta Lasterbideetara eramaten ditu App Intents bidez.

## Zer egiten du?

- Profilak sortu eta tonua, alertak/sistemako soinuak eta multimedia-mailak doitzeko aukera ematen du.
- Profil aktiboa gordetzen du, eta Lasterbideetan hura aktibatzeko edo kanal bakoitzerako gordetako maila eskuratzeko ekintzak eskaintzen ditu.
- Profilak kokapen, Wi‑Fi edo Bluetooth bidezko automatizazioekin eta Kontzentrazio modu batekin lotzen laguntzen du.

Lasterbideak aplikazioak aplikatzen ditu bolumen-aldaketak eta Kontzentrazio modua. iOSek ez die aplikazioei automatizazio horiek zuzenean sortzen uzten; Lasterbideak aplikazioan konfiguratu eta baimendu behar dira.

## Xcode-n irekitzea

1. Instalatu [XcodeGen](https://github.com/yonaskolb/XcodeGen), oraindik ez baduzu.
2. Karpeta honetatik, exekutatu `xcodegen generate`.
3. Ireki `egoeraTonua.xcodeproj`, hautatu sinadura-taldea **Signing & Capabilities** atalean eta exekutatu aplikazioa iOS 17 edo berriagoa duen iPhone batean.

Aplikazioaren ikonoa `Sources/Assets.xcassets/AppIcon.appiconset` karpetan dago.
