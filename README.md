# egoeraTonua

[Euskara](README.md) · [English](README-en.md) · [Castellano](README-es.md)

<img src="Sources/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="egoeraTonua app icon" width="128">

iPhonerako soinu-profilak. Profil bakoitzean tonua, alertak eta multimedia-mailak gorde daitezke. Aplikazioak profil-mailak Lasterbideetara App Intents bidez eskaintzen ditu.

## Zer egiten du aplikazioak?

- Profilak sortu eta haien soinu-mailak gordetzen ditu.
- «Obtener volumen del perfil» ekintzak profil bateko kanal-maila itzultzen du, Lasterbidean Set Volume ekintzara konektatzeko.
- «Activar perfil» ekintzak aplikazioan aktibo dagoen profila eguneratzen du. Ez du berez iOSeko bolumena edo Focus aldatzen.

## Zer egiten du Lasterbideak?

Lasterbideak aplikazioan zuk sortutako automatizazioak kokapena, Wi‑Fi edo Bluetooth erabil dezake abiarazle gisa. Lasterbidearen barruan, konektatu «Obtener volumen del perfil» emaitza Set Volume ekintzara eta gehitu Set Focus, nahi baduzu. Abiarazlea eta ekintzak Lasterbideak aplikazioan konfiguratu behar dira; egoeraTonua-k ezin ditu automatikoki sortu.

Adibidearen eskema:

```text
Automation: arrive at Home
Get Profile Volume (Home, Media) → Set Volume (Media)
Get Profile Volume (Home, Ringtone) → Set Volume (Ringtone)
Get Profile Volume (Home, Alerts) → Set Volume (Alerts & System Sounds)
Set Focus: Home → On
Activate Profile: Home
```

Kanal bakoitzerako Get Profile Volume ekintza dagokion Set Volume ekintzaren aurretik jarri behar da. Lasterbideak maila aplikaziotik irakurtzen du exekutatzen denean.

## Atalaseko `.shortcut` fitxategia

Lasterbideak aplikazioak ekintza-sekuentzia gordetzeko `.shortcut` fitxategia esporta dezake: editorean, izenaren menua ireki eta **Export File** aukeratu. Fitxategia Git-era gehitzeko, lehenik kendu kokapen pribatuak eta kontuari lotutako datuak, eta egiaztatu inportazioak beharrezko baimenak eskatzen dituela. Formatu hori ez da Swift iturburu-kodea, eta Apple-k ez du egitura dokumentu gisa argitaratzen. Goiko adibidea giza-irakurgarria den eskema da, ez inporta daitekeen Shortcut fitxategia.

## Xcode-n irekitzea

1. Instalatu [XcodeGen](https://github.com/yonaskolb/XcodeGen), beharrezkoa bada.
2. Exekutatu `xcodegen generate` proiektuaren karpetan.
3. Ireki `egoeraTonua.xcodeproj`, hautatu sinadura-taldea **Signing & Capabilities** atalean eta exekutatu iOS 17 edo berriagoa duen iPhone batean.

Ikonoa `Sources/Assets.xcassets/AppIcon.appiconset` karpetan dago.
