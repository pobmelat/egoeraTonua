# egoeraTonua

[Euskara](README.md) · [English](README-en.md) · [Castellano](README-es.md)

Perfiles de sonido para iPhone configurables según el lugar. Guarda niveles de timbre, alertas y multimedia para perfiles como Casa, Trabajo y Calle, y los expone a Atajos mediante App Intents.

## Qué hace

- Permite crear perfiles y ajustar los niveles de timbre, alertas/sonidos del sistema y multimedia.
- Guarda el perfil activo y ofrece acciones de Atajos para activarlo y obtener el nivel guardado de cada canal.
- Ayuda a asociar perfiles con automatizaciones por ubicación, Wi‑Fi o Bluetooth, y con un modo Concentración.

Atajos aplica los cambios de volumen y activa Concentración. iOS no permite que la app cree esas automatizaciones directamente: hay que configurarlas y autorizarlas en Atajos.

## Abrir en Xcode

1. Instala [XcodeGen](https://github.com/yonaskolb/XcodeGen) si aún no lo tienes.
2. Desde esta carpeta, ejecuta `xcodegen generate`.
3. Abre `egoeraTonua.xcodeproj`, selecciona el equipo de firma en **Signing & Capabilities** y ejecuta la app en un iPhone con iOS 17 o posterior.

El icono de la app está en `Sources/Assets.xcassets/AppIcon.appiconset`.
