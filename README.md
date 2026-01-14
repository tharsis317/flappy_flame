# Flappy Flame (Flutter + Flame)

Un clon **simple y educativo** estilo *Flappy Bird* construido con **Flutter** y el motor **Flame**.
Esta es la **v1** (MVP): gameplay básico, obstáculos, colisiones, score y escalado automático.
En la **v2** se agregará **sonido**.

> 📌 **Nota:** Este proyecto fue desarrollado con asistencia de **ChatGPT Plus** (generación de estructura, lógica y snippets), y luego ajustado/compilado en el entorno local indicado abajo.

---

## ✨ Features (v1)

* ✅ Gameplay tipo Flappy: tap para saltar
* ✅ Estados: Ready → Playing → Game Over
* ✅ Pipes aleatorios con gap configurable
* ✅ Colisiones (pájaro vs pipes / suelo)
* ✅ Score en pantalla (texto)
* ✅ **Escalado automático** a cualquier tamaño de pantalla usando un mundo virtual fijo
* ✅ Pixel art (sin suavizado / blur)

---

## 🧩 Próximas mejoras (v2)

* 🔊 Sonidos (flap, score, hit, die, música)
* 🎮 Pausa / reinicio más pulido

---

## 📁 Estructura del proyecto (resumen)

* `lib/config/` → configuración global del juego (gravedad, salto, gap, etc.)
* `lib/game/` → clase principal del juego, estados, spawn de pipes, score
* `lib/components/` → bird, pipes, background, ground
* `lib/ui/` → overlays Flutter (Ready y GameOver)
* `assets/` → sprites (pixel art)

---

## 🛠️ Requisitos

* Flutter SDK (estable)
* Dart SDK (según `pubspec.yaml`)
* Android Studio / Xcode (según plataforma)

---

## ✅ Entorno de desarrollo utilizado

Salida de `flutter doctor`:

* **Flutter**: Stable **3.27.1**
* **macOS**: 26.1 (25B78) darwin-arm64 (locale es-BO)
* **Android SDK**: 36.1.0
* **Xcode**: 26.1
* **Android Studio**: 2024.1
* **VS Code**: 1.107.1
* **Chrome**: soporte web habilitado

---

## 📦 Dependencias

```yaml
environment:
  sdk: ^3.6.0

dependencies:
  flutter:
    sdk: flutter

  flame: ^1.30.1
  cupertino_icons: ^1.0.8
  flutter_launcher_icons: ^0.14.4
  # flame_audio: ^2.11.12   # (se agregará en v2)
```

---

## 🚀 Cómo ejecutar

1. Instalar dependencias:

```bash
flutter pub get
```

2. Correr en Android/iOS:

```bash
flutter run
```

---

## 🎮 Controles

* **Tap**: salto (flap)
* **Ready**: primer tap inicia la partida
* **Game Over**: botón **Reintentar** reinicia el juego

---

## 🎨 Créditos de Assets

Los sprites utilizados provienen de este repositorio:

* `github.com/samuelcust/flappy-bird-assets`

**Crédito y atribución** a sus autores según corresponda en ese repositorio.

---

## ⚠️ Disclaimer (Copyright / Trademarks)

Este proyecto es un **fan project educativo / demo técnico** sin intención comercial.

* “Flappy Bird” es una marca/nombre asociado al juego original y a sus respectivos propietarios.
* Este repositorio **no está afiliado**, **no está patrocinado** ni **aprobado** por los dueños del juego original.
* Los assets se incluyen únicamente con fines de demostración y aprendizaje.

Si eres propietario de algún material y consideras que debe retirarse, por favor abre un issue o contacta al mantenedor del repositorio.

> Recomendación: si vas a publicar en tiendas (Play/App Store), lo ideal es reemplazar assets/nombre por recursos originales propios.

---

## 📜 Licencia

El **código fuente** de este proyecto se publica bajo la licencia **MIT** (recomendado para demos y repos públicos).

Crea un archivo `LICENSE` en la raíz con el texto estándar MIT.

### Importante sobre assets

La licencia MIT cubre **el código**, pero **no necesariamente** cubre los **assets** de terceros.
Los sprites usados aquí se atribuyen al repositorio de assets mencionado y su uso está sujeto a las condiciones indicadas allí.

---

## 🤖 Sobre ChatGPT Plus

Gran parte del proyecto (estructura inicial, lógica base, componentes y guía de integración) fue generada con asistencia de **ChatGPT Plus** como herramienta de apoyo al desarrollo.

---

## 📬 Contacto / Issues

Si encuentras un bug o quieres proponer mejoras:

* Abre un **Issue** en este repositorio con captura o detalle del problema.
* Si propones PR, intenta mantener el estilo del proyecto: simple, comentado y enfocado en aprendizaje.

---

¡Listo! 🚀
