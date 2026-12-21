# BA Touch FX

An Android take on Blue Archive's `FX_Touch`-style touch effect. It keeps the familiar tap-and-drag feel, but uses its own color palette and visual effects. Drop in one Java class, hook up the Activity lifecycle, and you're good. Java 8 compatible, with no lambdas, method references, or Stream API. Java and Smali integration are both covered.

## What's inside

- A custom 25-color RGB palette with smooth color transitions.
- Finger trails that follow the active touch point, with a short fade after release.
- Multi-touch tracking for up to 32 Android pointer IDs. Each finger gets its own trail and tap pattern.
- Five tap-impact variations: classic pulse, twin ripple, prism sweep, orbit halo, and triple echo. The same variation won't play twice in a row.
- Bubble, soft-smoke, glow, and spectral-dust particles.
- OpenGL ES 3.0 preferred, OpenGL ES 2.0 fallback, and a Canvas renderer if the GL path can't start.
- Per-`Activity` lifecycle guards, so duplicate install/pause/resume/destroy calls don't stack overlays or queue unnecessary work.

The touch overlay observes the event stream and then lets normal Android view dispatch continue. It isn't meant to replace your buttons, click listeners, or app UI.

## Preview

### Touch effect

https://github.com/user-attachments/assets/ec8e3bba-1160-419e-b6a1-2b42f23acf9c

### Finger movement animation

https://github.com/user-attachments/assets/0a2b01da-f884-4df1-a82e-9f56d98e03d4

## Repository layout

```text
BA-Touch-FX/
├── README.md
├── LICENSE
├── app/
│   └── src/main/java/com/ridhoae303/touchfx/
│       └── TouchEvent.java
└── integration/
    └── TouchEvent_lifecycle.smali.example
```

This repo is a source drop-in, not a complete Android Studio/Gradle project. Add the Java file to an existing Android app, or compile it into DEX before wiring the Smali calls.

## Java integration

### 1. Add the class

Copy `TouchEvent.java` into your app at:

```text
app/src/main/java/com/ridhoae303/touchfx/TouchEvent.java
```

The package is already declared in the source:

```java
package com.ridhoae303.touchfx;
```

### 2. Wire the Activity lifecycle

Import the class in your Activity:

```java
import com.ridhoae303.touchfx.TouchEvent;
```

Then add the four calls at the matching lifecycle points:

```java
@Override
protected void onCreate(Bundle savedInstanceState) {
    super.onCreate(savedInstanceState);
    setContentView(R.layout.activity_main);

    // Install only after setContentView() has finished.
    TouchEvent.installTouchEffectsAfterSetContentView(this);
}

@Override
protected void onPause() {
    // Pause the renderer before the Activity pauses.
    TouchEvent.pauseTouchEffectsInOnPause(this);
    super.onPause();
}

@Override
protected void onResume() {
    super.onResume();
    // Resume after the Activity resumes.
    TouchEvent.resumeTouchEffectsInOnResume(this);
}

@Override
protected void onDestroy() {
    // Final cleanup only. Don't use this for a temporary pause.
    TouchEvent.removeTouchEffectsInOnDestroy(this);
    super.onDestroy();
}
```

Using a custom root view? Same deal: call `installTouchEffectsAfterSetContentView(this)` immediately after `setContentView(rootLayout)`.

### 3. Keep one renderer active

Don't run another touch renderer on top of this one. Two overlays will draw over each other and waste rendering work.

## Smali integration

The calls below are snippets for your existing Activity class. They are **not** a standalone Smali class. The `TouchEvent` implementation must already exist in the APK's DEX under `Lcom/ridhoae303/touchfx/TouchEvent;`.

If you're patching a decompiled APK, compile `TouchEvent.java` into DEX and add that class to the APK first (or convert the compiled class to Smali and include it). Then insert the matching call into each lifecycle method.

```smali
# MainActivity.onCreate()
# Place this immediately AFTER the existing setContentView(...) call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->installTouchEffectsAfterSetContentView(Landroid/app/Activity;)V

# MainActivity.onPause()
# Place this BEFORE the existing invoke-super ...->onPause()V call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->pauseTouchEffectsInOnPause(Landroid/app/Activity;)V

# MainActivity.onResume()
# Place this AFTER the existing invoke-super ...->onResume()V call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->resumeTouchEffectsInOnResume(Landroid/app/Activity;)V

# MainActivity.onDestroy()
# Place this BEFORE the existing invoke-super ...->onDestroy()V call.
invoke-static {p0}, Lcom/ridhoae303/touchfx/TouchEvent;->removeTouchEffectsInOnDestroy(Landroid/app/Activity;)V
```

`p0` is the current Activity instance in these instance methods. Keep the descriptors exactly as shown. The standalone snippets are also saved in [`integration/TouchEvent_lifecycle.smali.example`](integration/TouchEvent_lifecycle.smali.example).

## Lifecycle notes

- `installTouchEffectsAfterSetContentView(Activity)` installs at most one overlay per Activity instance. Repeated calls for the same instance are ignored once an install is pending or complete.
- `pauseTouchEffectsInOnPause(Activity)` pauses the effect layer. Use this when the Activity temporarily goes to the background.
- `resumeTouchEffectsInOnResume(Activity)` resumes it.
- `removeTouchEffectsInOnDestroy(Activity)` is terminal for that Activity instance. It removes the overlay and restores the original content view where possible.
- The guard is per Activity, not global. Different Activity instances can each have their own overlay.

The public methods can safely receive duplicate calls, but the clean setup is still one matching call at each lifecycle point. Don't call `removeTouchEffectsInOnDestroy()` just to pause and resume the screen; after destroy has been requested, that Activity instance can't install the overlay again.

## Rendering and resource notes

- The GL path tries GLES 3.0 first when available, then GLES 2.0. If EGL setup or rendering fails, the view switches to Canvas.
- The GL renderer allocates one direct vertex buffer of `102,400 × 6 × 4` bytes (about **2.34 MiB**). That's the vertex buffer alone; it doesn't include EGL, surface, compositor, or driver allocations.
- The effect state uses fixed pools: 32 touch tracks, 96 trail points per track, 32 tap-ring slots, and 160 particle slots, with at most 24 active bubbles.
- The source requests frames while effects are active and does not keep a recurring animation request running once everything is idle.
- OpenGL is skipped below Android API 8; the source falls back to Canvas and contains a legacy single-touch input path.

These are implementation details, not a promise of a specific FPS or battery result. Actual performance depends on the device, Android build, and graphics driver.

## Compatibility

- Written to be Java 8 compatible.
- No lambda expressions, method references, Stream API, or `invokedynamic`-based callbacks.
- Uses Android framework classes only; no third-party Java library is bundled here.
- No Gradle wrapper, manifest, or build configuration is included. Use your app's existing Android build setup.

## License

This project uses the **BA Touch FX License**, a custom license written for this repository. It is not MIT or another standard license. Check [`LICENSE`](LICENSE) before using or redistributing the code.

## Disclaimer

This is an unofficial, fan-made implementation inspired by Blue Archive's on-screen touch effect (`FX_Touch`-style). It uses its own code, palette, and visual variations. Blue Archive and its related names and trademarks belong to their respective owners. This project is not affiliated with, endorsed by, or connected to the official game or its publisher.

## Credits

Created by **ridhoae303** — <https://github.com/ridhoae303>
