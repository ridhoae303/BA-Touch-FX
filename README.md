<div align="center">
  <h1>BA Touch FX</h1>
  <p><strong>Blue Archive-inspired touch effects for Android.</strong></p>
  <p>A custom touch overlay with its own palette, tap patterns, trails, and particle effects.</p>
  <p>
    <img src="https://img.shields.io/badge/Android-Framework-3DDC84?logo=android&logoColor=white" alt="Android Framework" />
    <img src="https://img.shields.io/badge/Java-8-orange?logo=openjdk&logoColor=white" alt="Java 8" />
    <img src="https://img.shields.io/badge/Integration-Java%20%7C%20Smali-blue" alt="Java and Smali" />
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-BA%20Touch%20FX%20License-lightgrey" alt="BA Touch FX License" /></a>
  </p>
</div>

## Contents

- [Overview](#overview)
- [Preview](#preview)
- [Features](#features)
- [Compatibility](#compatibility)
- [Repository layout](#repository-layout)
- [Integration](#integration)
  - [Java integration](#java-integration)
  - [Smali integration](#smali-integration)
- [Activity lifecycle](#activity-lifecycle)
- [Rendering notes](#rendering-notes)
- [License](#license)
- [Disclaimer](#disclaimer)
- [Credits](#credits)

## Overview

BA Touch FX is an Android touch overlay inspired by Blue Archive's on-screen touch effect (`FX_Touch`-style). It follows the same general interaction idea: taps trigger an impact effect, finger movement leaves a trail, and multiple fingers can be tracked at once. The colors and visual effects in this project are custom.

The overlay observes touch input while allowing normal Android view dispatch to continue. Existing buttons, click listeners, and app UI are not meant to be replaced by this effect layer.

This repository includes the Java source, a full Smali implementation, and matching Java/Smali lifecycle examples. It is a **source drop-in**, not a complete Android Studio or Gradle project.

## Preview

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
| **Touch trails** | Each active finger gets its own trail, which fades shortly after release. |
| **Multi-touch** | Tracks up to 32 Android pointer IDs. |
| **Tap patterns** | Five impact styles: classic pulse, twin ripple, prism sweep, orbit halo, and triple echo. The same style is not played twice in a row. |
| **Particles** | Bubble, soft-smoke, glow, and spectral-dust effects. |
| **Rendering** | OpenGL ES 3.0 first, OpenGL ES 2.0 fallback, then Canvas if the GL renderer cannot start. |
| **Lifecycle handling** | Per-`Activity` guards prevent duplicate overlays and unnecessary renderer work. |

## Compatibility

- Java 8 compatible.
- No lambda expressions, method references, or Stream API.
- Uses Android framework classes; no third-party Java libraries are bundled.
- No Gradle wrapper, manifest, or build configuration is included. Use the build setup already present in your Android project.
- OpenGL rendering is skipped below Android API 8. The Canvas fallback and legacy single-touch input path are used instead.

## Repository layout

The Java source lives in the top-level `java/` directory. The `integration/` directory contains the lifecycle examples and the complete Smali class set.

```text
BA-Touch-FX-main/
├── README.md
├── LICENSE
├── java/
│   └── com/ridhoae303/touchfx/
│       └── TouchEvent.java
└── integration/
    ├── TouchEvent_lifecycle.java.example
    ├── TouchEvent_lifecycle.smali.example
    └── smali/
        └── com/ridhoae303/touchfx/
            ├── TouchEvent.smali
            └── TouchEvent$*.smali
```

`TouchEvent$*.smali` represents the companion and inner-class files included alongside `TouchEvent.smali`. Keep the complete set together when using the Smali implementation.

## Integration

Pick **one** implementation path for your app: Java source or the provided Smali class set. Both paths use the same four lifecycle calls. Do not add both implementations to the same APK.

### Java integration

#### 1. Add `TouchEvent.java` to your project

The source file in this repository is:

```text
java/com/ridhoae303/touchfx/TouchEvent.java
```

Copy it into the matching package directory in your Android project's source set. For a typical Gradle app, that destination would be:

```text
app/src/main/java/com/ridhoae303/touchfx/TouchEvent.java
```

The source already declares this package:

```java
package com.ridhoae303.touchfx;
```

#### 2. Add the import

In your `Activity`:

```java
import com.ridhoae303.touchfx.TouchEvent;
```

#### 3. Add the four lifecycle calls

Use the Java example at [`integration/TouchEvent_lifecycle.java.example`](integration/TouchEvent_lifecycle.java.example), or merge the following overrides into your existing `Activity`:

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

`this` is the current `Activity` instance. Keep your existing layout and `setContentView(...)` call; install the effect immediately after that call. If you use a custom root view, the same rule applies.

### Smali integration

The complete Smali implementation is included under:

```text
integration/smali/com/ridhoae303/touchfx/
```

Copy **all 25 `.smali` files** from that package directory into the matching package directory in your decompiled APK's Smali tree. Do not copy only `TouchEvent.smali`; its companion and inner-class files are part of the implementation.

Then add the four calls from [`integration/TouchEvent_lifecycle.smali.example`](integration/TouchEvent_lifecycle.smali.example) to your existing `Activity` Smali file:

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

`p0` is the current `Activity` instance in an instance method. It serves the same purpose as `this` in the Java example. Keep the method names and descriptors exactly as shown, and place each call at the matching lifecycle point.

If you are working with a multidex APK, put the complete Smali class set in a valid Smali DEX directory used by your patching setup. Keep the main class and its companion classes together.

## Activity lifecycle

| `Activity` method | Call placement | Purpose |
| --- | --- | --- |
| `onCreate()` | Immediately after `setContentView(...)` | Installs the touch overlay. |
| `onPause()` | Before `super.onPause()` | Pauses the effect layer while the Activity is in the background. |
| `onResume()` | After `super.onResume()` | Resumes the effect layer. |
| `onDestroy()` | Before `super.onDestroy()` | Removes the overlay and restores the original content view where possible. This is final cleanup. |

The guard is per `Activity`, not global. Separate `Activity` instances can each have their own overlay, and repeated calls for the same instance are handled safely.

**Important:** `removeTouchEffectsInOnDestroy()` is terminal for that `Activity` instance. Do not use it as a temporary pause; after removal, that instance is not meant to install the overlay again.

## Rendering notes

- The renderer tries OpenGL ES 3.0 first, then OpenGL ES 2.0. If EGL setup or rendering fails, it falls back to Canvas.
- The GL renderer allocates a direct vertex buffer of `102,400 × 6 × 4` bytes (about **2.34 MiB**). That is the vertex buffer alone, not the app's total graphics memory use.
- Effect state uses fixed pools: 32 touch tracks, 96 trail points per track, 32 tap-ring slots, and 160 particle slots. Up to 24 bubbles can be active at once.
- Frames are requested while effects are active. The renderer stops requesting animation frames once everything is idle.

These are implementation details, not an FPS or battery-life guarantee. Actual performance depends on the device, Android version, and graphics driver.

## License

This project uses the **BA Touch FX License**, a custom license written for this repository. Read [`LICENSE`](LICENSE) before using, modifying, or redistributing the code.

## Disclaimer

BA Touch FX is an unofficial, fan-made project inspired by Blue Archive's on-screen touch effect (`FX_Touch`-style). The implementation, color palette, and visual variations are custom, and this repository does not include official game assets. Blue Archive and its related names and trademarks belong to their respective owners. This project is not affiliated with, endorsed by, or connected to the official game or its publisher.

## Credits

Created by **ridhoae303** — <https://github.com/ridhoae303>
