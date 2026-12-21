<div align="center">

# BA Touch FX

**Blue Archive-inspired touch feedback for Android.**

A drop-in touch overlay with its own color palette and visual effects. It keeps the familiar tap-and-drag feel of Blue Archive's `FX_Touch` style, without reusing the game's effect assets.

<p>
  <img src="https://img.shields.io/badge/Android-Framework-3DDC84?logo=android&logoColor=white" alt="Android Framework" />
  <img src="https://img.shields.io/badge/Java-8-orange?logo=openjdk&logoColor=white" alt="Java 8" />
  <img src="https://img.shields.io/badge/Integration-Java%20%7C%20Smali-blue" alt="Java and Smali integration" />
  <img src="https://img.shields.io/badge/License-BA%20Touch%20FX%20License-lightgrey" alt="BA Touch FX License" />
</p>

</div>

## Contents

- [Overview](#overview)
- [Preview](#preview)
- [Features](#features)
- [Compatibility](#compatibility)
- [Repository layout](#repository-layout)
- [Integration](#integration)
  - [Java](#java-integration)
  - [Smali](#smali-integration)
- [Activity lifecycle](#activity-lifecycle)
- [Rendering notes](#rendering-notes)
- [License](#license)
- [Disclaimer](#disclaimer)
- [Credits](#credits)

## Overview

BA Touch FX is a small Android touch-effect overlay inspired by the on-screen touch feedback in Blue Archive (`FX_Touch`-style). The interaction is familiar: tap for an impact effect, drag for a moving trail, and use multiple fingers at once. The palette, particles, and effect variations are custom.

The overlay observes touch input while allowing the normal Android view dispatch to continue. Your buttons, click listeners, and existing UI should keep working as usual.

This repository contains the Java source and a Smali lifecycle example. It is a **source drop-in**, not a complete Android Studio or Gradle project.

## Preview

The two previews are placed side by side so they are easy to compare.

<table>
  <tr>
    <td width="50%" align="center">
      <strong>Touch effect</strong><br />
      <video src="https://github.com/user-attachments/assets/ec8e3bba-1160-419e-b6a1-2b42f23acf9c" controls muted playsinline preload="metadata" width="100%">
        <a href="https://github.com/user-attachments/assets/ec8e3bba-1160-419e-b6a1-2b42f23acf9c">Open touch effect preview</a>
      </video>
    </td>
    <td width="50%" align="center">
      <strong>Finger movement</strong><br />
      <video src="https://github.com/user-attachments/assets/0a2b01da-f884-4df1-a82e-9f56d98e03d4" controls muted playsinline preload="metadata" width="100%">
        <a href="https://github.com/user-attachments/assets/0a2b01da-f884-4df1-a82e-9f56d98e03d4">Open finger movement preview</a>
      </video>
    </td>
  </tr>
</table>

## Features

| Feature | Details |
| --- | --- |
| **Color palette** | 25 custom RGB colors with smooth transitions. |
| **Touch trails** | A trail follows each active finger and fades shortly after release. |
| **Multi-touch** | Tracks up to 32 Android pointer IDs, with an independent trail and tap pattern for each finger. |
| **Tap variations** | Five impact styles: classic pulse, twin ripple, prism sweep, orbit halo, and triple echo. A variation won't repeat twice in a row. |
| **Particles** | Bubble, soft-smoke, glow, and spectral-dust effects. |
| **Rendering** | OpenGL ES 3.0 preferred, OpenGL ES 2.0 fallback, then Canvas if the GL renderer can't start. |
| **Lifecycle handling** | Per-`Activity` guards prevent duplicate overlays and unnecessary renderer work. |

## Compatibility

- Java 8 compatible.
- No lambda expressions, method references, or Stream API.
- Uses Android framework classes; no third-party Java libraries are bundled.
- No Gradle wrapper, manifest, or build configuration is included. Use the Android build setup already in your project.
- OpenGL rendering is skipped below Android API 8. The Canvas fallback and legacy single-touch input path are used instead.

## Repository layout

```text
BA-Touch-FX/
├── README.md
├── LICENSE
├── app/
│   └── src/
│       └── main/
│           └── java/
│               └── com/
│                   └── ridhoae303/
│                       └── touchfx/
│                           └── TouchEvent.java
└── integration/
    └── TouchEvent_lifecycle.smali.example
```

## Integration

Choose the integration path that matches your project. For a regular Android source project, use Java. For an APK patch, compile the class into DEX first, then add the lifecycle calls in Smali.

### Java integration

#### 1. Add the source file

Copy `TouchEvent.java` into your app:

```text
app/src/main/java/com/ridhoae303/touchfx/TouchEvent.java
```

The package is already declared in the source:

```java
package com.ridhoae303.touchfx;
```

#### 2. Import the class

Add this import to the `Activity`:

```java
import com.ridhoae303.touchfx.TouchEvent;
```

#### 3. Hook the Activity lifecycle

Call `installTouchEffectsAfterSetContentView()` after `setContentView()`. Keep the other calls in their matching lifecycle methods:

```java
@Override
protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    setContentView(R.layout.activity_main);

    TouchEvent.installTouchEffectsAfterSetContentView(this);
}

@Override
protected void onPause() {
    TouchEvent.pauseTouchEffectsInOnPause(this);
    super.onPause();
}

@Override
protected void onResume() {
    super.onResume();
    TouchEvent.resumeTouchEffectsInOnResume(this);
}

@Override
protected void onDestroy() {
    TouchEvent.removeTouchEffectsInOnDestroy(this);
    super.onDestroy();
}
```

Using a custom root view? That's fine. Call `installTouchEffectsAfterSetContentView(this)` immediately after `setContentView(rootLayout)`.

#### 4. Keep a single touch renderer

Don't stack another touch renderer over this one. Multiple overlays can draw on top of each other and waste rendering work.

### Smali integration

The snippets below belong in your existing `Activity` Smali file. They are **not** a standalone Smali implementation. The `TouchEvent` class must already be present in the APK's DEX with this descriptor:

```smali
Lcom/ridhoae303/touchfx/TouchEvent;
```

If you're patching a decompiled APK, compile `TouchEvent.java` into DEX and add it to the APK first (or convert the compiled class to Smali and include it). Then add the matching call to each lifecycle method.

```smali
# MainActivity.onCreate()
# Place immediately AFTER the existing setContentView(...) call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->installTouchEffectsAfterSetContentView(Landroid/app/Activity;)V

# MainActivity.onPause()
# Place BEFORE the existing invoke-super ...->onPause()V call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->pauseTouchEffectsInOnPause(Landroid/app/Activity;)V

# MainActivity.onResume()
# Place AFTER the existing invoke-super ...->onResume()V call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->resumeTouchEffectsInOnResume(Landroid/app/Activity;)V

# MainActivity.onDestroy()
# Place BEFORE the existing invoke-super ...->onDestroy()V call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->removeTouchEffectsInOnDestroy(Landroid/app/Activity;)V
```

`p0` is the current `Activity` instance in these instance methods. Keep the method names and descriptors exactly as shown. A copy of the snippets is included at [`integration/TouchEvent_lifecycle.smali.example`](integration/TouchEvent_lifecycle.smali.example).

## Activity lifecycle

| Method | Where to call it | What it does |
| --- | --- | --- |
| `installTouchEffectsAfterSetContentView(Activity)` | After `setContentView()` in `onCreate()` | Installs one overlay for that `Activity` instance. Repeated calls are ignored while installation is pending or complete. |
| `pauseTouchEffectsInOnPause(Activity)` | Before `super.onPause()` | Pauses the effect layer while the `Activity` is in the background. |
| `resumeTouchEffectsInOnResume(Activity)` | After `super.onResume()` | Resumes the effect layer. |
| `removeTouchEffectsInOnDestroy(Activity)` | Before `super.onDestroy()` | Removes the overlay and restores the original content view where possible. This is final cleanup. |

The guard is per `Activity`, not global, so separate `Activity` instances can each have their own overlay. Duplicate calls are handled safely, but the clean setup is still one call at each matching lifecycle point.

**Heads-up:** `removeTouchEffectsInOnDestroy()` is terminal for that `Activity` instance. Don't use it as a substitute for pausing; after removal, that instance isn't meant to install the overlay again.

## Rendering notes

- The renderer tries OpenGL ES 3.0 first when available, then OpenGL ES 2.0. If EGL setup or rendering fails, it falls back to Canvas.
- The GL renderer allocates a direct vertex buffer of `102,400 × 6 × 4` bytes (about **2.34 MiB**). That's the vertex buffer alone, not the total graphics memory used by the app.
- Effect state uses fixed pools: 32 touch tracks, 96 trail points per track, 32 tap-ring slots, and 160 particle slots. Up to 24 bubbles can be active at once.
- Frames are requested while effects are active. The renderer doesn't keep requesting animation frames once everything is idle.

These are implementation details, not an FPS or battery-life guarantee. Actual performance depends on the device, Android version, and graphics driver.

## License

This project is distributed under the **BA Touch FX License**, a custom license for this repository. Read [`LICENSE`](LICENSE) before using, modifying, or redistributing the code.

## Disclaimer

BA Touch FX is an unofficial, fan-made project inspired by Blue Archive's on-screen touch effect (`FX_Touch`-style). The implementation, color palette, and visual variations are custom; this repository does not include official game assets. Blue Archive and its related names and trademarks belong to their respective owners. This project is not affiliated with, endorsed by, or connected to the official game or its publisher.

## Credits

Created by **ridhoae303** — <https://github.com/ridhoae303>
