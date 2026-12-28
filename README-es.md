# egoeraTonua

[Euskara](README.md) · [English](README-en.md) · [Castellano](README-es.md)

<img src="Sources/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="egoeraTonua app icon" width="128">

Perfiles de sonido para iPhone. Guarda niveles de timbre, alertas y multimedia en cada perfil. La app ofrece esos niveles a Atajos mediante App Intents.

## Qué hace la app

- Permite crear perfiles y guardar sus niveles de sonido.
- La acción «Obtener volumen del perfil» devuelve el nivel de un canal para que un atajo lo pase a Set Volume.
- «Activar perfil» actualiza qué perfil figura como activo en la app. Por sí sola no cambia el volumen de iOS ni Focus.

## Qué hace el atajo

Una automatización personal que crees en Atajos puede usar ubicación, Wi‑Fi o Bluetooth como disparador. Dentro del atajo, conecta cada resultado de «Obtener volumen del perfil» con la acción Set Volume correspondiente y añade Set Focus si quieres. El disparador y las acciones se configuran en Atajos; egoeraTonua no puede crearlos automáticamente.

Esquema de ejemplo:

```text
Automatización: llegar a Casa
Obtener volumen del perfil (Casa, Multimedia) → Set Volume (Media)
Obtener volumen del perfil (Casa, Timbre) → Set Volume (Ringtone)
Obtener volumen del perfil (Casa, Alertas) → Set Volume (Alerts & System Sounds)
Set Focus: Home → On
Activar perfil: Casa
```

Pon cada acción Obtener volumen del perfil antes de la acción Set Volume que utiliza su resultado. El atajo lee el nivel actual de la app cada vez que se ejecuta.

## Compartir un archivo `.shortcut`

Atajos permite exportar un archivo `.shortcut` desde el editor, en el menú del nombre mediante **Export File**. Antes de añadirlo a Git, elimina ubicaciones privadas y datos específicos de la cuenta, y revisa los permisos que pedirá al importarlo. No es código fuente Swift y Apple no publica su estructura como formato de código compatible. El esquema anterior se puede leer, pero no importar como atajo.

## Abrir en Xcode

1. Instala [XcodeGen](https://github.com/yonaskolb/XcodeGen) si hace falta.
2. Ejecuta `xcodegen generate` desde la carpeta del proyecto.
3. Abre `egoeraTonua.xcodeproj`, selecciona el equipo de firma en **Signing & Capabilities** y ejecuta en un iPhone con iOS 17 o posterior.

El icono está en `Sources/Assets.xcassets/AppIcon.appiconset`.
