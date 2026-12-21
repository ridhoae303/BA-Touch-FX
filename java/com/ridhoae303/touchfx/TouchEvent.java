package com.ridhoae303.touchfx;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import android.os.Build;
import android.os.Looper;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.WeakHashMap;

import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLContext;
import javax.microedition.khronos.egl.EGLDisplay;
import javax.microedition.khronos.opengles.GL10;

/**
 * Runtime Blue Archive-inspired touch FX.
 * Smali entry point: TouchEvent.installTouchEffectsAfterSetContentView(Activity).
 * This source intentionally uses Java anonymous classes, not lambdas or method references.
 * v14 adds per-Activity idempotent guards for install, pause, resume, and destroy calls.
 * Five non-repeating tap-impact patterns and the v13 visual/resource profile are preserved.
 * Tap patterns are geometry-only accents;
 * no fireworks, shards, confetti, or star-burst particles are created.
 */
public final class TouchEvent {
    // SDK_INT was introduced in API 4. On API 1-3, safely assume legacy Canvas/single-touch.
    private static final int ANDROID_API = readAndroidApiLevel();
    private static final WeakHashMap<Activity, WeakReference<View>> INSTALLED =
            new WeakHashMap<Activity, WeakReference<View>>();
    // Weak keys prevent Activity leaks; guard values never retain their Activity key.
    private static final WeakHashMap<Activity, ActivityGuard> ACTIVITY_GUARDS =
            new WeakHashMap<Activity, ActivityGuard>();
    private static final int LIFECYCLE_UNKNOWN = 0;
    private static final int LIFECYCLE_PAUSED = 1;
    private static final int LIFECYCLE_RESUMED = 2;

    private TouchEvent() {
    }

    /**
     * Install the touch overlay after Activity.setContentView() has finished.
     * Idempotent per Activity: repeated calls from any number of classes create at most
     * one install request and one overlay. A failed install may be retried explicitly.
     */
    public static void installTouchEffectsAfterSetContentView(final Activity activity) {
        if (activity == null || activity.isFinishing()) {
            return;
        }
        final ActivityGuard guard = getActivityGuard(activity, true);
        if (!tryBeginInstall(guard)) {
            return;
        }
        boolean dispatched = dispatchOnUi(activity, new Runnable() {
            @Override
            public void run() {
                boolean success = false;
                try {
                    if (isGuardAlive(guard)) {
                        success = installTouchEffectsInternal(activity, guard);
                    }
                } catch (Throwable ignored) {
                    // Touch FX is optional; an install failure must not crash the host Activity.
                } finally {
                    finishInstall(guard, success);
                    if (success) {
                        try {
                            applyLifecycleToInstalledLayer(activity, guard);
                        } catch (Throwable ignored) {
                            // Rendering recovery remains isolated from the host Activity.
                        }
                    }
                }
            }
        });
        if (!dispatched) {
            finishInstall(guard, false);
        }
    }

    /**
     * Remove the overlay and restore the original content view from Activity.onDestroy().
     * Terminal and idempotent: once destroy is requested, later install/lifecycle calls
     * for this Activity instance are ignored, including already queued callbacks.
     */
    public static void removeTouchEffectsInOnDestroy(final Activity activity) {
        if (activity == null) {
            return;
        }
        final ActivityGuard guard = getActivityGuard(activity, true);
        if (!tryBeginDestroy(guard)) {
            return;
        }
        boolean dispatched = dispatchOnUi(activity, new Runnable() {
            @Override
            public void run() {
                try {
                    removeTouchEffectsInternal(activity);
                } finally {
                    finishDestroy(guard);
                }
            }
        });
        if (!dispatched) {
            // Mark state final; Activity teardown will release its whole view hierarchy.
            finishDestroy(guard);
        }
    }

    /** Call from Activity.onPause(), before super.onPause(). Repeated calls are ignored. */
    public static void pauseTouchEffectsInOnPause(final Activity activity) {
        requestLifecycle(activity, LIFECYCLE_PAUSED);
    }

    /** Call from Activity.onResume(), after super.onResume(). Repeated calls are ignored. */
    public static void resumeTouchEffectsInOnResume(final Activity activity) {
        requestLifecycle(activity, LIFECYCLE_RESUMED);
    }

    private static void requestLifecycle(final Activity activity, final int targetState) {
        if (activity == null) {
            return;
        }
        final ActivityGuard guard = getActivityGuard(activity, true);
        if (!transitionLifecycle(guard, targetState)) {
            return;
        }
        scheduleLifecycleApply(activity, guard);
    }

    private static boolean dispatchOnUi(Activity activity, Runnable action) {
        if (activity == null || action == null) {
            return false;
        }
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) {
                action.run();
            } else {
                activity.runOnUiThread(action);
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static ActivityGuard getActivityGuard(Activity activity, boolean create) {
        synchronized (ACTIVITY_GUARDS) {
            ActivityGuard guard = ACTIVITY_GUARDS.get(activity);
            if (guard == null && create) {
                guard = new ActivityGuard();
                ACTIVITY_GUARDS.put(activity, guard);
            }
            return guard;
        }
    }

    private static boolean tryBeginInstall(ActivityGuard guard) {
        synchronized (guard) {
            if (guard.destroyed || guard.installPending || guard.installed) {
                return false;
            }
            guard.installPending = true;
            return true;
        }
    }

    private static void finishInstall(ActivityGuard guard, boolean success) {
        synchronized (guard) {
            guard.installPending = false;
            if (success && !guard.destroyed) {
                guard.installed = true;
                guard.appliedLifecycle = LIFECYCLE_UNKNOWN;
            }
        }
    }

    private static boolean tryBeginDestroy(ActivityGuard guard) {
        synchronized (guard) {
            if (guard.destroyed) {
                return false;
            }
            guard.destroyed = true;
            // Queued install/lifecycle tasks retain this guard and will observe destroyed.
            return true;
        }
    }

    private static void finishDestroy(ActivityGuard guard) {
        synchronized (guard) {
            guard.installPending = false;
            guard.installed = false;
            guard.lifecycleDispatchPending = false;
            guard.desiredLifecycle = LIFECYCLE_UNKNOWN;
            guard.appliedLifecycle = LIFECYCLE_UNKNOWN;
        }
    }

    private static boolean transitionLifecycle(ActivityGuard guard, int targetState) {
        synchronized (guard) {
            if (guard.destroyed || guard.desiredLifecycle == targetState) {
                return false;
            }
            guard.desiredLifecycle = targetState;
            return true;
        }
    }

    private static boolean isGuardAlive(ActivityGuard guard) {
        synchronized (guard) {
            return !guard.destroyed;
        }
    }

    private static boolean tryBeginLifecycleDispatch(ActivityGuard guard) {
        synchronized (guard) {
            if (guard.destroyed || guard.lifecycleDispatchPending ||
                    guard.desiredLifecycle == LIFECYCLE_UNKNOWN ||
                    guard.desiredLifecycle == guard.appliedLifecycle) {
                return false;
            }
            guard.lifecycleDispatchPending = true;
            return true;
        }
    }

    private static void finishLifecycleDispatch(ActivityGuard guard) {
        synchronized (guard) {
            guard.lifecycleDispatchPending = false;
        }
    }

    private static void markLifecycleApplied(ActivityGuard guard, int targetState) {
        synchronized (guard) {
            if (!guard.destroyed && guard.desiredLifecycle == targetState) {
                guard.appliedLifecycle = targetState;
            }
        }
    }

    private static void scheduleLifecycleApply(final Activity activity, final ActivityGuard guard) {
        if (activity == null || !tryBeginLifecycleDispatch(guard)) {
            return;
        }
        boolean dispatched = dispatchOnUi(activity, new Runnable() {
            @Override
            public void run() {
                try {
                    int targetState;
                    synchronized (guard) {
                        if (guard.destroyed) {
                            return;
                        }
                        targetState = guard.desiredLifecycle;
                        if (targetState == LIFECYCLE_UNKNOWN ||
                                targetState == guard.appliedLifecycle) {
                            return;
                        }
                    }
                    View view = getInstalled(activity);
                    if (!(view instanceof FxLayer)) {
                        // Installation may still be queued. The successful installer will retry.
                        return;
                    }
                    try {
                        applyLifecycleToLayer((FxLayer) view, targetState);
                        markLifecycleApplied(guard, targetState);
                    } catch (Throwable ignored) {
                        // Optional effect lifecycle failures must not crash the host Activity.
                    }
                } finally {
                    finishLifecycleDispatch(guard);
                }
                // If another thread changed the desired lifecycle during the callback,
                // schedule only the latest state rather than replaying every intermediate one.
                scheduleLifecycleApply(activity, guard);
            }
        });
        if (!dispatched) {
            finishLifecycleDispatch(guard);
        }
    }

    private static void applyLifecycleToInstalledLayer(Activity activity, ActivityGuard guard) {
        View view = getInstalled(activity);
        if (!(view instanceof FxLayer)) {
            return;
        }
        int targetState;
        synchronized (guard) {
            if (guard.destroyed) {
                return;
            }
            targetState = guard.desiredLifecycle;
            guard.appliedLifecycle = LIFECYCLE_UNKNOWN;
        }
        if (targetState == LIFECYCLE_UNKNOWN) {
            ((FxLayer) view).wake();
        } else {
            applyLifecycleToLayer((FxLayer) view, targetState);
            markLifecycleApplied(guard, targetState);
            scheduleLifecycleApply(activity, guard);
        }
    }

    private static void applyLifecycleToLayer(FxLayer layer, int targetState) {
        if (layer == null) {
            return;
        }
        if (targetState == LIFECYCLE_PAUSED) {
            layer.pauseLayer();
        } else if (targetState == LIFECYCLE_RESUMED) {
            layer.resumeLayer();
        }
    }

    private static final class ActivityGuard {
        boolean installPending;
        boolean installed;
        boolean destroyed;
        boolean lifecycleDispatchPending;
        int desiredLifecycle = LIFECYCLE_UNKNOWN;
        int appliedLifecycle = LIFECYCLE_UNKNOWN;
    }

    // Internal only: used when the GL view has to swap itself for the Canvas fallback.
    private static Activity findActivity(Context context) {
        Context current = context;
        int depth = 0;
        while (current != null && depth++ < 16) {
            if (current instanceof Activity) {
                return (Activity) current;
            }
            if (current instanceof ContextWrapper) {
                Context next = ((ContextWrapper) current).getBaseContext();
                if (next == current) {
                    break;
                }
                current = next;
            } else {
                break;
            }
        }
        return null;
    }

    private static View getInstalled(Activity activity) {
        if (activity == null) {
            return null;
        }
        synchronized (INSTALLED) {
            WeakReference<View> reference = INSTALLED.get(activity);
            return reference == null ? null : reference.get();
        }
    }

    private static void putInstalled(Activity activity, View view) {
        if (activity == null) {
            return;
        }
        synchronized (INSTALLED) {
            INSTALLED.put(activity, new WeakReference<View>(view));
        }
    }

    private static boolean installTouchEffectsInternal(Activity activity, ActivityGuard guard) {
        if (activity == null || activity.isFinishing() || !isGuardAlive(guard)) {
            return false;
        }
        View installed = getInstalled(activity);
        if (installed != null && installed.getParent() != null) {
            return true;
        }
        if (installed instanceof FxLayer) {
            ((FxLayer) installed).dispose();
        }

        View content = activity.findViewById(android.R.id.content);
        if (!(content instanceof ViewGroup)) {
            return false;
        }
        ViewParent rawParent = content.getParent();
        if (!(rawParent instanceof ViewGroup)) {
            return false;
        }

        final ViewGroup parent = (ViewGroup) rawParent;
        final int index = parent.indexOfChild(content);
        if (index < 0) {
            return false;
        }
        final ViewGroup.LayoutParams oldParams = content.getLayoutParams();
        final EffectState state = new EffectState(activity.getResources().getDisplayMetrics().density);

        View layer;
        FxLayer fxLayer;
        int preferredGlVersion = detectPreferredGlVersion();
        if (preferredGlVersion >= 2) {
            View candidate = null;
            try {
                candidate = createGlView(activity, state, preferredGlVersion);
            } catch (Throwable ignored) {
                // A driver/EGL setup failure must not prevent the application UI from opening.
            }
            if (candidate instanceof FxLayer) {
                layer = candidate;
                fxLayer = (FxLayer) candidate;
            } else {
                CanvasFxView canvas = new CanvasFxView(activity, state);
                layer = canvas;
                fxLayer = canvas;
            }
        } else {
            CanvasFxView canvas = new CanvasFxView(activity, state);
            layer = canvas;
            fxLayer = canvas;
        }

        TouchDispatchLayout host = new TouchDispatchLayout(activity, state, fxLayer);
        if (!isGuardAlive(guard)) {
            fxLayer.dispose();
            return false;
        }
        try {
            parent.removeView(content);
            parent.addView(host, index, oldParams);
            host.addView(content, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
            host.addView(layer, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT));
        } catch (Throwable failure) {
            if (content.getParent() == host) {
                host.removeView(content);
            }
            if (layer.getParent() == host) {
                host.removeView(layer);
            }
            if (host.getParent() == parent) {
                parent.removeView(host);
            }
            if (content.getParent() == null) {
                try {
                    parent.addView(content, Math.min(index, parent.getChildCount()), oldParams);
                } catch (Throwable ignored) {
                    // Best-effort rollback; never mask the original application exception.
                }
            }
            fxLayer.dispose();
            return false;
        }

        layer.setFocusable(false);
        layer.setFocusableInTouchMode(false);
        layer.setClickable(false);
        disableOverlayAccessibility(layer);
        putInstalled(activity, layer);
        return true;
    }

    private static void removeTouchEffectsInternal(Activity activity) {
        View layer = getInstalled(activity);
        if (layer == null) {
            synchronized (INSTALLED) {
                INSTALLED.remove(activity);
            }
            return;
        }
        try {
            ViewParent rawHost = layer.getParent();
            if (!(rawHost instanceof TouchDispatchLayout)) {
                return;
            }
            TouchDispatchLayout host = (TouchDispatchLayout) rawHost;
            View content = null;
            for (int i = 0; i < host.getChildCount(); i++) {
                View child = host.getChildAt(i);
                if (child != layer) {
                    content = child;
                    break;
                }
            }
            ViewParent rawParent = host.getParent();
            if (rawParent instanceof ViewGroup) {
                ViewGroup parent = (ViewGroup) rawParent;
                int index = parent.indexOfChild(host);
                ViewGroup.LayoutParams params = host.getLayoutParams();
                if (content != null && content.getParent() == host) {
                    host.removeView(content);
                }
                if (layer.getParent() == host) {
                    host.removeView(layer);
                }
                if (host.getParent() == parent) {
                    parent.removeView(host);
                }
                if (content != null && content.getParent() == null && index >= 0) {
                    try {
                        parent.addView(content, Math.min(index, parent.getChildCount()), params);
                    } catch (Throwable ignored) {
                        // Activity teardown must continue even if a host refuses restoration.
                    }
                }
            } else if (layer.getParent() == host) {
                host.removeView(layer);
            }
        } catch (Throwable ignored) {
            // Teardown is best-effort; always dispose renderer and clear registry below.
        } finally {
            if (layer instanceof FxLayer) {
                ((FxLayer) layer).dispose();
            }
            synchronized (INSTALLED) {
                INSTALLED.remove(activity);
            }
        }
    }

    private static int detectPreferredGlVersion() {
        // Do not use ConfigurationInfo.reqGlEsVersion here: it describes the GLES
        // version required/declared by the application, NOT the device's maximum
        // supported GLES version. The actual capability is tested by EGLConfigChooser
        // and context creation below.
        if (ANDROID_API < 8) {
            return 0;
        }
        return ANDROID_API >= 18 ? 3 : 2;
    }

    private static int readAndroidApiLevel() {
        try {
            Field field = Build.VERSION.class.getField("SDK_INT");
            return field.getInt(null);
        } catch (Throwable ignored) {
            // SDK_INT does not exist on API 1-3. All version gates used here are false there.
            return 1;
        }
    }

    private static View createGlView(Context context, EffectState state, int preferredVersion) {
        try {
            Class<?> type = Class.forName("com.ridhoae303.touchfx.TouchEvent$GLFxView");
            java.lang.reflect.Constructor<?> constructor = type.getDeclaredConstructor(
                    Context.class, EffectState.class, Integer.TYPE);
            constructor.setAccessible(true);
            Object created = constructor.newInstance(context, state, Integer.valueOf(preferredVersion));
            return created instanceof View ? (View) created : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void disableOverlayAccessibility(View view) {
        if (view == null || ANDROID_API < 16) {
            return;
        }
        try {
            Method method = View.class.getMethod("setImportantForAccessibility", Integer.TYPE);
            // View.IMPORTANT_FOR_ACCESSIBILITY_NO is the value 2.
            method.invoke(view, Integer.valueOf(2));
        } catch (Throwable ignored) {
            // Accessibility hint is optional; it must not block effect installation.
        }
    }

    private interface FxLayer {
        void wake();
        void pauseLayer();
        void resumeLayer();
        void dispose();
    }

    private static final class TouchDispatchLayout extends FrameLayout {
        private final EffectState state;
        private FxLayer layer;

        TouchDispatchLayout(Context context, EffectState state, FxLayer layer) {
            super(context);
            this.state = state;
            this.layer = layer;
            setClipChildren(false);
            setClipToPadding(false);
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent event) {
            if (event != null && state.accept(event)) {
                FxLayer current = layer;
                if (current != null) {
                    current.wake();
                }
            }
            return super.dispatchTouchEvent(event);
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            // Keep a touch sequence observable even when the original content is blank
            // and none of its child views consumes ACTION_DOWN. Child controls still get
            // first refusal through normal ViewGroup dispatch.
            return event != null;
        }

        boolean replaceLayer(View oldView, View newView, FxLayer newLayer) {
            int index = indexOfChild(oldView);
            if (index < 0 || newView == null || newLayer == null) {
                return false;
            }
            ViewGroup.LayoutParams params = oldView.getLayoutParams();
            try {
                removeView(oldView);
                this.layer = newLayer;
                addView(newView, Math.min(index, getChildCount()), params);
                return true;
            } catch (Throwable failure) {
                if (newView.getParent() == this) {
                    removeView(newView);
                }
                this.layer = oldView instanceof FxLayer ? (FxLayer) oldView : null;
                if (oldView.getParent() == null) {
                    try {
                        addView(oldView, Math.min(index, getChildCount()), params);
                    } catch (Throwable ignored) {
                        // The application remains usable even if an optional overlay cannot be restored.
                    }
                }
                return false;
            }
        }
    }

    private static final class TrailTrack {
        final float[] x = new float[EffectState.MAX_TRAIL_POINTS];
        final float[] y = new float[EffectState.MAX_TRAIL_POINTS];
        final float[] distanceAt = new float[EffectState.MAX_TRAIL_POINTS];
        final float[] miterX = new float[EffectState.MAX_TRAIL_POINTS];
        final float[] miterY = new float[EffectState.MAX_TRAIL_POINTS];
        final long[] time = new long[EffectState.MAX_TRAIL_POINTS];
        int start;
        int count;
        int pointerId = -1;
        boolean pointerDown;
        float sampleX;
        float sampleY;
        float previousX;
        float previousY;
        float pathDistance;
        float bubbleDistance;
        float smokeDistance;
        float glowDistance;
        float strokeWidth;
        long sampleTime;
        long releaseTime;
        long lastColorChange;
        long transitionStart;
        long lastSpectralSpawn;
        int colorIndex;
        int previousColorIndex;
        int currentColor;
        int fromColor;
        int targetColor;
        boolean colorTransitioning;

        void reset() {
            start = 0;
            count = 0;
            pointerId = -1;
            pointerDown = false;
            sampleX = 0.0f;
            sampleY = 0.0f;
            previousX = 0.0f;
            previousY = 0.0f;
            pathDistance = 0.0f;
            bubbleDistance = 0.0f;
            smokeDistance = 0.0f;
            glowDistance = 0.0f;
            strokeWidth = 0.0f;
            sampleTime = 0L;
            releaseTime = 0L;
            lastColorChange = 0L;
            transitionStart = 0L;
            lastSpectralSpawn = 0L;
            colorIndex = 0;
            previousColorIndex = 0;
            currentColor = Color.WHITE;
            fromColor = Color.WHITE;
            targetColor = Color.WHITE;
            colorTransitioning = false;
        }
    }

    private static final class FxParticle {
        static final int BUBBLE = 1;
        static final int SMOKE = 2;
        static final int GLOW = 3;
        static final int SPECTRAL = 4;
        boolean active;
        int type;
        int color;
        int secondaryColor;
        int alpha;
        float x;
        float y;
        float vx;
        float vy;
        float size;
        float wobbleAmplitude;
        float wobbleFrequency;
        float phase;
        long startTime;
        long lifeTime;

        void clear() {
            active = false;
            type = 0;
            startTime = 0L;
            lifeTime = 0L;
        }
    }

    private static final class EffectState {
        // This is the hand-tuned RGB palette from MainActivity.RainbowDrawingView.
        private static final int[] RAINBOW_COLORS = new int[] {
                Color.rgb(255, 80, 80), Color.rgb(255, 120, 90),
                Color.rgb(255, 160, 80), Color.rgb(255, 200, 80),
                Color.rgb(255, 230, 120), Color.rgb(180, 255, 120),
                Color.rgb(120, 255, 140), Color.rgb(80, 255, 180),
                Color.rgb(80, 255, 220), Color.rgb(80, 220, 255),
                Color.rgb(80, 180, 255), Color.rgb(100, 140, 255),
                Color.rgb(120, 120, 255), Color.rgb(150, 100, 255),
                Color.rgb(180, 90, 255), Color.rgb(210, 90, 255),
                Color.rgb(255, 90, 255), Color.rgb(255, 100, 220),
                Color.rgb(255, 120, 180), Color.rgb(255, 140, 160),
                Color.rgb(255, 180, 200), Color.rgb(255, 220, 240),
                Color.rgb(180, 240, 255), Color.rgb(220, 180, 255),
                Color.rgb(255, 255, 255)
        };
        static final int MAX_TRAIL_TRACKS = 32; // Android pointer IDs are 0..31.
        static final int MAX_TRAIL_POINTS = 96;
        static final int MAX_RINGS = 32;
        static final int MAX_PARTICLES = 160;
        static final int TAP_VARIANT_COUNT = 5;
        // Uniformly reduce every tap pattern without changing trail or bubble sizing.
        static final float TAP_SIZE_SCALE = 0.80f;
        static final int TAP_CLASSIC_PULSE = 0;
        static final int TAP_TWIN_RIPPLE = 1;
        static final int TAP_PRISM_SWEEP = 2;
        static final int TAP_ORBIT_HALO = 3;
        static final int TAP_TRIPLE_ECHO = 4;
        static final int MAX_ACTIVE_BUBBLES = 24;
        static final long RELEASE_FADE_MS = 470L;
        static final float MAX_TRAIL_LENGTH_DP = 76.0f;
        static final long RING_LIFE_MS = 800L;
        private static final float COLOR_CHECK_INTERVAL_MS = 220.0f;
        private static final float COLOR_TRANSITION_MS = 455.0f;
        private static final float TRAIL_SAMPLE_STEP_DP = 3.2f;
        private static final float MIN_INPUT_DISTANCE_DP = 0.80f;
        private static final float BUBBLE_SPACING_DP = 22.0f;
        private static final float SMOKE_SPACING_DP = 48.0f;
        private static final float GLOW_SPACING_DP = 66.0f;

        private static final int ACTION_DOWN_VALUE = 0;
        private static final int ACTION_UP_VALUE = 1;
        private static final int ACTION_MOVE_VALUE = 2;
        private static final int ACTION_CANCEL_VALUE = 3;
        private static final int ACTION_POINTER_DOWN_VALUE = 5;
        private static final int ACTION_POINTER_UP_VALUE = 6;

        final float density;
        final float trailWidth;
        final TrailTrack[] tracks = new TrailTrack[MAX_TRAIL_TRACKS];
        final float[] normalX = new float[MAX_TRAIL_POINTS];
        final float[] normalY = new float[MAX_TRAIL_POINTS];

        final float[] ringX = new float[MAX_RINGS];
        final float[] ringY = new float[MAX_RINGS];
        final int[] ringColor = new int[MAX_RINGS];
        final int[] ringVariant = new int[MAX_RINGS];
        final float[] ringPhase = new float[MAX_RINGS];
        final long[] ringStart = new long[MAX_RINGS];
        int ringWrite;
        private int lastTapVariant = -1;

        final FxParticle[] particles = new FxParticle[MAX_PARTICLES];
        int particleWrite;
        int seed = 0x51f15e;
        private long lastInputEventTime;

        EffectState(float density) {
            this.density = isFinite(density) && density > 0.0f
                    ? Math.max(0.75f, density) : 1.0f;
            this.trailWidth = this.density * 5.0f;
            int i;
            for (i = 0; i < tracks.length; i++) {
                tracks[i] = new TrailTrack();
            }
            for (i = 0; i < particles.length; i++) {
                particles[i] = new FxParticle();
            }
        }

        synchronized boolean accept(MotionEvent event) {
            if (event == null) {
                return false;
            }
            int action = event.getAction() & 0xff;
            int actionIndex = (event.getAction() & 0xff00) >> 8;
            long eventTime = MultiTouchCompat.getEventTime(event);
            if (eventTime <= 0L) {
                eventTime = SystemClock.uptimeMillis();
            }
            // MotionEvent timestamps should be monotonic. Clamp malformed/out-of-order
            // deliveries so particle ages and trail interpolation never run backwards.
            if (eventTime < lastInputEventTime) {
                eventTime = lastInputEventTime;
            }
            lastInputEventTime = eventTime;

            if (action == ACTION_DOWN_VALUE || action == ACTION_POINTER_DOWN_VALUE) {
                int count = ANDROID_API >= 5 ? MultiTouchCompat.getPointerCount(event) : 1;
                if (actionIndex < 0 || actionIndex >= count) {
                    return active(eventTime);
                }
                int pointerId = ANDROID_API >= 5
                        ? MultiTouchCompat.getPointerId(event, actionIndex) : 0;
                float x = ANDROID_API >= 5
                        ? MultiTouchCompat.getX(event, actionIndex) : event.getX();
                float y = ANDROID_API >= 5
                        ? MultiTouchCompat.getY(event, actionIndex) : event.getY();
                begin(pointerId, x, y, eventTime);
            } else if (action == ACTION_MOVE_VALUE) {
                if (ANDROID_API >= 5) {
                    int pointerCount = MultiTouchCompat.getPointerCount(event);
                    int historySize = MultiTouchCompat.getHistorySize(event);
                    int h;
                    int i;
                    // MotionEvent can batch several historical samples into one delivery.
                    // Consume those samples in order so the rendered head does not jump,
                    // trail, or overtake the physical finger when the UI thread is busy.
                    for (h = 0; h < historySize; h++) {
                        long historyTime = MultiTouchCompat.getHistoricalEventTime(event, h);
                        for (i = 0; i < pointerCount; i++) {
                            int pointerId = MultiTouchCompat.getPointerId(event, i);
                            int slot = findTrackForPointer(pointerId);
                            if (slot >= 0) {
                                move(tracks[slot], MultiTouchCompat.getHistoricalX(event, i, h),
                                        MultiTouchCompat.getHistoricalY(event, i, h), historyTime);
                            }
                        }
                    }
                    for (i = 0; i < pointerCount; i++) {
                        int pointerId = MultiTouchCompat.getPointerId(event, i);
                        int slot = findTrackForPointer(pointerId);
                        if (slot >= 0) {
                            move(tracks[slot], MultiTouchCompat.getX(event, i),
                                    MultiTouchCompat.getY(event, i), eventTime);
                        }
                    }
                } else {
                    int slot = findTrackForPointer(0);
                    if (slot >= 0) {
                        move(tracks[slot], event.getX(), event.getY(), eventTime);
                    }
                }
            } else if (action == ACTION_UP_VALUE || action == ACTION_POINTER_UP_VALUE) {
                int count = ANDROID_API >= 5 ? MultiTouchCompat.getPointerCount(event) : 1;
                if (actionIndex < 0 || actionIndex >= count) {
                    return active(eventTime);
                }
                int pointerId = ANDROID_API >= 5
                        ? MultiTouchCompat.getPointerId(event, actionIndex) : 0;
                float x = ANDROID_API >= 5
                        ? MultiTouchCompat.getX(event, actionIndex) : event.getX();
                float y = ANDROID_API >= 5
                        ? MultiTouchCompat.getY(event, actionIndex) : event.getY();
                finishPointer(pointerId, x, y, eventTime);
            } else if (action == ACTION_CANCEL_VALUE) {
                cancelPointers(eventTime);
            }
            return active(eventTime);
        }

        synchronized void cancelActivePointers(long now) {
            cancelPointers(now);
        }

        private int findTrackForPointer(int pointerId) {
            int i;
            for (i = 0; i < tracks.length; i++) {
                if (tracks[i].pointerDown && tracks[i].pointerId == pointerId) {
                    return i;
                }
            }
            return -1;
        }

        private void begin(int pointerId, float x, float y, long now) {
            if (!isFinite(x) || !isFinite(y)) {
                return;
            }
            int previous = findTrackForPointer(pointerId);
            if (previous >= 0) {
                TrailTrack old = tracks[previous];
                old.pointerDown = false;
                old.pointerId = -1;
                old.releaseTime = now;
            }
            int slot = allocateTrack();
            if (slot < 0) {
                return;
            }
            TrailTrack track = tracks[slot];
            track.reset();
            track.pointerId = pointerId;
            track.pointerDown = true;
            track.sampleX = x;
            track.sampleY = y;
            track.previousX = x;
            track.previousY = y;
            track.sampleTime = now;
            track.strokeWidth = trailWidth;
            track.colorIndex = randomInt(RAINBOW_COLORS.length);
            track.previousColorIndex = track.colorIndex;
            track.currentColor = RAINBOW_COLORS[track.colorIndex];
            track.fromColor = track.currentColor;
            track.targetColor = track.currentColor;
            track.lastColorChange = now;
            track.lastSpectralSpawn = now;
            addTrailPoint(track, x, y, now);

            // One restrained contact accent; travel particles are emitted only while moving.
            // No radial shards, fireworks, or star-shaped sparkles are spawned on touch-down.
            int ring = ringWrite++ % MAX_RINGS;
            ringX[ring] = x;
            ringY[ring] = y;
            ringColor[ring] = track.currentColor;
            ringVariant[ring] = chooseTapVariant();
            ringPhase[ring] = random01() * (float) (Math.PI * 2.0);
            ringStart[ring] = now;
            spawnTouchImpact(x, y, track.currentColor, ringVariant[ring], now);
        }

        private int allocateTrack() {
            int i;
            for (i = 0; i < tracks.length; i++) {
                if (!tracks[i].pointerDown && tracks[i].count == 0) {
                    return i;
                }
            }
            int oldestIndex = -1;
            long oldestTime = Long.MAX_VALUE;
            for (i = 0; i < tracks.length; i++) {
                TrailTrack track = tracks[i];
                if (!track.pointerDown && track.releaseTime > 0L && track.releaseTime < oldestTime) {
                    oldestTime = track.releaseTime;
                    oldestIndex = i;
                }
            }
            return oldestIndex;
        }

        private void finishPointer(int pointerId, float x, float y, long now) {
            int slot = findTrackForPointer(pointerId);
            if (slot < 0) {
                return;
            }
            TrailTrack track = tracks[slot];
            long releaseTime = Math.max(now, track.sampleTime);
            move(track, x, y, releaseTime, true);
            track.pointerDown = false;
            track.pointerId = -1;
            track.releaseTime = releaseTime;
            spawnParticle(FxParticle.GLOW, track.sampleX, track.sampleY,
                    0.0f, -density * 1.2f, density * 5.0f,
                    track.currentColor, 92, 300L, 0.0f, 0.0f, 0.0f, now);
        }

        private void cancelPointers(long now) {
            int i;
            for (i = 0; i < tracks.length; i++) {
                TrailTrack track = tracks[i];
                if (track.pointerDown) {
                    track.pointerDown = false;
                    track.pointerId = -1;
                    track.releaseTime = now;
                        }
            }
        }

        private void move(TrailTrack track, float x, float y, long eventTime) {
            move(track, x, y, eventTime, false);
        }

        private void move(TrailTrack track, float x, float y, long eventTime, boolean forceEndpoint) {
            if (track == null || !track.pointerDown || !isFinite(x) || !isFinite(y)) {
                return;
            }
            if (eventTime < track.sampleTime) {
                eventTime = track.sampleTime;
            }

            // Snapshot the segment endpoints once. Never mutate these inside the subdivision loop.
            final float segmentStartX = track.sampleX;
            final float segmentStartY = track.sampleY;
            final long segmentStartTime = track.sampleTime;
            float dx = x - segmentStartX;
            float dy = y - segmentStartY;
            float distance = (float) Math.sqrt(dx * dx + dy * dy);
            if (!isFinite(distance)) {
                return;
            }

            if (distance < density * MIN_INPUT_DISTANCE_DP && !forceEndpoint) {
                // Keep the last committed sample unchanged so micro-movement accumulates
                // instead of producing many nearly-overlapping vertices.
                    return;
            }
            if (distance < 0.001f) {
                    return;
            }

            long elapsedMs = Math.max(1L, eventTime - segmentStartTime);
            float speedPxPerSecond = distance * 1000.0f / elapsedMs;
            float speedFactor = clamp(speedPxPerSecond / (density * 1500.0f), 0.0f, 1.0f);
            float targetWidth = density * (4.6f + 1.7f * speedFactor);
            track.strokeWidth += (targetWidth - track.strokeWidth) * 0.28f;

            float maxTail = density * MAX_TRAIL_LENGTH_DP;
            float startX = segmentStartX;
            float startY = segmentStartY;
            long startTime = segmentStartTime;
            if (distance > maxTail) {
                // Keep only the newest part of a large input jump; don't draw a screen-wide catch-up line.
                float skipped = distance - maxTail;
                float ratio = skipped / distance;
                startX = segmentStartX + dx * ratio;
                startY = segmentStartY + dy * ratio;
                startTime = segmentStartTime + (long) ((eventTime - segmentStartTime) * ratio);
                track.start = 0;
                track.count = 0;
                track.sampleX = startX;
                track.sampleY = startY;
                track.sampleTime = startTime;
                track.previousX = startX;
                track.previousY = startY;
                track.bubbleDistance = 0.0f;
                track.smokeDistance = 0.0f;
                track.glowDistance = 0.0f;
                addTrailPoint(track, startX, startY, startTime);
                dx = x - startX;
                dy = y - startY;
                distance = maxTail;
            }

            final float endX = x;
            final float endY = y;
            final long endTime = eventTime;
            final float step = density * TRAIL_SAMPLE_STEP_DP;

            // Use a small one-point update for short input deltas. For longer moves,
            // sample a bounded quadratic curve twice per subdivision for a smooth stroke.
            if (distance < step * 0.75f) {
                addTrailPoint(track, endX, endY, endTime);
            } else {
                int steps = Math.max(1, (int) Math.ceil(distance / Math.max(1.0f, step)));
                steps = Math.min(64, steps);

                float tangentX = startX - track.previousX;
                float tangentY = startY - track.previousY;
                float tangentLength = (float) Math.sqrt(tangentX * tangentX + tangentY * tangentY);
                // Do not let an abrupt reversal pull the curve backwards across the finger.
                if (tangentX * dx + tangentY * dy <= 0.0f) {
                    tangentX = 0.0f;
                    tangentY = 0.0f;
                    tangentLength = 0.0f;
                }
                float maxControl = Math.min(step * 0.16f, distance * 0.08f);
                if (tangentLength > 0.001f) {
                    float scale = Math.min(maxControl / tangentLength, 0.22f);
                    tangentX *= scale;
                    tangentY *= scale;
                } else {
                    tangentX = 0.0f;
                    tangentY = 0.0f;
                }

                // A midpoint control plus a tightly bounded prior tangent gives a gentle
                // quadratic easing without letting the head overshoot the MotionEvent.
                final float controlX = startX + dx * 0.5f + tangentX;
                final float controlY = startY + dy * 0.5f + tangentY;
                final long duration = Math.max(0L, endTime - startTime);
                int i;
                for (i = 1; i <= steps; i++) {
                    float tMid = (i - 0.5f) / (float) steps;
                    float tEnd = i / (float) steps;
                    float oneMid = 1.0f - tMid;
                    float oneEnd = 1.0f - tEnd;

                    float midX = oneMid * oneMid * startX
                            + 2.0f * oneMid * tMid * controlX + tMid * tMid * endX;
                    float midY = oneMid * oneMid * startY
                            + 2.0f * oneMid * tMid * controlY + tMid * tMid * endY;
                    long midTime = startTime + (long) (duration * tMid);
                    addTrailPoint(track, midX, midY, midTime);

                    float nextX;
                    float nextY;
                    if (i == steps) {
                        // Avoid float-rounding duplicates: the head is exactly the finger position.
                        nextX = endX;
                        nextY = endY;
                    } else {
                        nextX = oneEnd * oneEnd * startX
                                + 2.0f * oneEnd * tEnd * controlX + tEnd * tEnd * endX;
                        nextY = oneEnd * oneEnd * startY
                                + 2.0f * oneEnd * tEnd * controlY + tEnd * tEnd * endY;
                    }
                    long nextTime = startTime + (long) (duration * tEnd);
                    addTrailPoint(track, nextX, nextY, nextTime);
                }
            }

            // Preserve the incoming segment direction for the next historical/current sample.
            track.previousX = startX;
            track.previousY = startY;
            // The final sample is explicitly the real finger coordinate (no filtered head lag).
            if (track.sampleX != endX || track.sampleY != endY) {
                addTrailPoint(track, endX, endY, endTime);
            }
            pruneTrail(track, endTime);
        }

        private void addTrailPoint(TrailTrack track, float x, float y, long time) {
            if (track == null || !isFinite(x) || !isFinite(y)) {
                return;
            }
            float dx = 0.0f;
            float dy = 0.0f;
            float segmentLength = 0.0f;
            if (track.count > 0) {
                dx = x - track.sampleX;
                dy = y - track.sampleY;
                segmentLength = (float) Math.sqrt(dx * dx + dy * dy);
                track.pathDistance += segmentLength;
                track.bubbleDistance += segmentLength;
                track.smokeDistance += segmentLength;
                track.glowDistance += segmentLength;

                if (track.bubbleDistance >= density * BUBBLE_SPACING_DP) {
                    track.bubbleDistance %= density * BUBBLE_SPACING_DP;
                    spawnTouchBubble(x, y, track.currentColor, time);
                }
                if (track.smokeDistance >= density * SMOKE_SPACING_DP) {
                    track.smokeDistance %= density * SMOKE_SPACING_DP;
                    spawnMovingSmoke(x, y, track.currentColor, time);
                }
                if (track.glowDistance >= density * GLOW_SPACING_DP) {
                    track.glowDistance %= density * GLOW_SPACING_DP;
                    spawnParticle(FxParticle.GLOW, x, y, 0.0f, -density * 2.0f,
                            density * 3.0f, track.currentColor, 75, 430L,
                            0.0f, 0.0f, 0.0f, time);
                }
            }

            if (track.count == MAX_TRAIL_POINTS) {
                track.start = (track.start + 1) % MAX_TRAIL_POINTS;
                track.count--;
            }
            int index = (track.start + track.count) % MAX_TRAIL_POINTS;
            track.x[index] = x;
            track.y[index] = y;
            track.time[index] = time;
            track.distanceAt[index] = track.pathDistance;
            track.sampleX = x;
            track.sampleY = y;
            track.sampleTime = time;
            track.count++;
        }

        private void pruneTrail(TrailTrack track, long now) {
            float maxTail = density * MAX_TRAIL_LENGTH_DP;
            while (track.count > 2) {
                int first = track.start;
                int newest = (track.start + track.count - 1) % MAX_TRAIL_POINTS;
                if (track.distanceAt[newest] - track.distanceAt[first] <= maxTail) {
                    break;
                }
                track.start = (track.start + 1) % MAX_TRAIL_POINTS;
                track.count--;
            }
            if (!track.pointerDown && track.releaseTime > 0L &&
                    now - track.releaseTime >= RELEASE_FADE_MS) {
                track.count = 0;
                track.start = 0;
                track.releaseTime = 0L;
                }
        }

        private void pruneAllTrails(long now) {
            int i;
            for (i = 0; i < tracks.length; i++) {
                pruneTrail(tracks[i], now);
            }
        }

        private void updateTrackColor(TrailTrack track, long now) {
            if (!track.pointerDown) {
                return;
            }
            // Same cadence and channel-wise RGB interpolation as MainActivity:
            // check every ~220 ms, then blend for ~455 ms without a hue-wheel shortcut.
            if (now - track.lastColorChange > (long) COLOR_CHECK_INTERVAL_MS) {
                if (!track.colorTransitioning) {
                    track.previousColorIndex = track.colorIndex;
                    track.colorIndex = (track.colorIndex + 1) % RAINBOW_COLORS.length;
                    track.fromColor = track.currentColor;
                    track.targetColor = RAINBOW_COLORS[track.colorIndex];
                    track.transitionStart = now;
                    track.colorTransitioning = true;
                }
                track.lastColorChange = now;
            }
            if (track.colorTransitioning) {
                float progress = clamp((now - track.transitionStart) / COLOR_TRANSITION_MS,
                        0.0f, 1.0f);
                track.currentColor = lerpRgb(track.fromColor, track.targetColor, progress);
                if (progress >= 1.0f) {
                    track.currentColor = track.targetColor;
                    track.colorTransitioning = false;
                } else if (progress > 0.20f && progress < 0.80f &&
                        now - track.lastSpectralSpawn >= 160L) {
                    track.lastSpectralSpawn = now;
                    int spectralColor = randomBoolean()
                            ? RAINBOW_COLORS[track.previousColorIndex]
                            : RAINBOW_COLORS[track.colorIndex];
                    spawnSpectralParticle(track.sampleX, track.sampleY, spectralColor, now);
                }
            }
        }

        synchronized boolean active(long now) {
            pruneAllTrails(now);
            int i;
            for (i = 0; i < tracks.length; i++) {
                TrailTrack track = tracks[i];
                if (track.pointerDown || track.count > 1) {
                    return true;
                }
            }
            for (i = 0; i < MAX_RINGS; i++) {
                if (ringStart[i] > 0L && now - ringStart[i] < RING_LIFE_MS) {
                    return true;
                }
            }
            for (i = 0; i < particles.length; i++) {
                FxParticle particle = particles[i];
                if (particle.active && now - particle.startTime < particle.lifeTime) {
                    return true;
                }
            }
            return false;
        }

        synchronized long recommendedFrameDelay(long now) {
            int i;
            boolean pointerHeld = false;
            for (i = 0; i < tracks.length; i++) {
                if (tracks[i].pointerDown) {
                    pointerHeld = true;
                    break;
                }
            }
            // Keep movement responsive at ~60 Hz. A stationary held finger still needs
            // color-transition updates, while released bubbles/rings only need ~30 Hz.
            if (pointerHeld && now - lastInputEventTime < 140L) {
                return 16L;
            }
            return 33L;
        }

        synchronized int buildVertices(VertexWriter writer, long now) {
            pruneAllTrails(now);
            writer.reset();
            int i;
            for (i = 0; i < tracks.length; i++) {
                updateTrackColor(tracks[i], now);
            }
            appendTrails(writer, now);
            appendRings(writer, now);
            appendParticles(writer, now);
            return writer.vertices;
        }

        private void appendTrails(VertexWriter writer, long now) {
            int trackIndex;
            for (trackIndex = 0; trackIndex < tracks.length; trackIndex++) {
                TrailTrack track = tracks[trackIndex];
                if (track.count < 2) {
                    continue;
                }
                float halfWidth = Math.max(density * 1.5f, track.strokeWidth * 0.5f);
                int first = track.start;
                int last = (track.start + track.count - 1) % MAX_TRAIL_POINTS;
                int i;
                for (i = 0; i < track.count - 1; i++) {
                    int a = (track.start + i) % MAX_TRAIL_POINTS;
                    int b = (track.start + i + 1) % MAX_TRAIL_POINTS;
                    float dx = track.x[b] - track.x[a];
                    float dy = track.y[b] - track.y[a];
                    float length = (float) Math.sqrt(dx * dx + dy * dy);
                    if (length > 0.001f) {
                        normalX[i] = -dy / length;
                        normalY[i] = dx / length;
                    } else {
                        normalX[i] = 0.0f;
                        normalY[i] = 0.0f;
                    }
                }
                float releaseAlpha = track.pointerDown ? 1.0f :
                        clamp(1.0f - (now - track.releaseTime) / (float) RELEASE_FADE_MS, 0.0f, 1.0f);
                appendTrailPass(writer, track, halfWidth + density * 4.2f,
                        track.currentColor, 0.24f * releaseAlpha);
                appendTrailPass(writer, track, halfWidth,
                        track.currentColor, 0.98f * releaseAlpha);
                appendTrailPass(writer, track, Math.max(density * 0.48f, halfWidth * 0.16f),
                        Color.WHITE, 0.36f * releaseAlpha);

                long firstAge = now - track.time[first];
                long lastAge = now - track.time[last];
                if (firstAge >= 0L) {
                    float tailWidth = tailWidthProfile(0.0f);
                    float tailAlpha = tailAlphaProfile(0.0f);
                    appendRoundCap(writer, track.x[first], track.y[first],
                            (halfWidth + density * 4.2f) * tailWidth,
                            track.currentColor, 0.24f * tailAlpha * releaseAlpha);
                    appendRoundCap(writer, track.x[first], track.y[first],
                            halfWidth * tailWidth,
                            track.currentColor, 0.98f * tailAlpha * releaseAlpha);
                }
                if (lastAge >= 0L) {
                    appendRoundCap(writer, track.x[last], track.y[last], halfWidth,
                            track.currentColor, releaseAlpha);
                    appendRoundCap(writer, track.x[last], track.y[last], halfWidth * 0.25f,
                            Color.WHITE, 0.64f * releaseAlpha);
                }
            }
        }

        private void appendTrailPass(VertexWriter writer, TrailTrack track,
                                     float halfWidth, int color, float baseAlpha) {
            int pointCount = track.count;
            if (pointCount < 2) {
                return;
            }
            int i;
            for (i = 0; i < pointCount; i++) {
                float position = i / (float) (pointCount - 1);
                float taper = tailWidthProfile(position);
                float previousNx = i > 0 ? normalX[i - 1] : 0.0f;
                float previousNy = i > 0 ? normalY[i - 1] : 0.0f;
                float nextNx = i < pointCount - 1 ? normalX[i] : 0.0f;
                float nextNy = i < pointCount - 1 ? normalY[i] : 0.0f;
                computeMiter(track, i, previousNx, previousNy,
                        nextNx, nextNy, halfWidth * taper);
            }
            int segment;
            for (segment = 0; segment < pointCount - 1; segment++) {
                int a = (track.start + segment) % MAX_TRAIL_POINTS;
                int b = (track.start + segment + 1) % MAX_TRAIL_POINTS;
                float dx = track.x[b] - track.x[a];
                float dy = track.y[b] - track.y[a];
                if (dx * dx + dy * dy < 0.000001f) {
                    continue;
                }
                float positionA = segment / (float) (pointCount - 1);
                float positionB = (segment + 1) / (float) (pointCount - 1);
                float alphaA = baseAlpha * tailAlphaProfile(positionA);
                float alphaB = baseAlpha * tailAlphaProfile(positionB);
                float ax = track.x[a] + track.miterX[segment];
                float ay = track.y[a] + track.miterY[segment];
                float arx = track.x[a] - track.miterX[segment];
                float ary = track.y[a] - track.miterY[segment];
                float bx = track.x[b] + track.miterX[segment + 1];
                float by = track.y[b] + track.miterY[segment + 1];
                float brx = track.x[b] - track.miterX[segment + 1];
                float bry = track.y[b] - track.miterY[segment + 1];
                writer.triangle(ax, ay, color, alphaA,
                        arx, ary, color, alphaA,
                        bx, by, color, alphaB);
                writer.triangle(bx, by, color, alphaB,
                        arx, ary, color, alphaA,
                        brx, bry, color, alphaB);
            }
        }

        static float tailWidthProfile(float position) {
            float p = clamp(position, 0.0f, 1.0f);
            float smooth = p * p * (3.0f - 2.0f * p);
            // Keep the tip narrow, then build width smoothly toward the finger.
            return 0.16f + 0.84f * smooth;
        }

        static float tailAlphaProfile(float position) {
            float p = clamp(position, 0.0f, 1.0f);
            float smooth = p * p * (3.0f - 2.0f * p);
            // Opacity fades less aggressively than width so the tail remains readable.
            return 0.62f + 0.38f * smooth;
        }

        private void computeMiter(TrailTrack track, int point,
                                  float previousNx, float previousNy,
                                  float nextNx, float nextNy, float halfWidth) {
            float previousLength = previousNx * previousNx + previousNy * previousNy;
            float nextLength = nextNx * nextNx + nextNy * nextNy;
            boolean hasPrevious = previousLength > 0.25f;
            boolean hasNext = nextLength > 0.25f;
            if (!hasPrevious && !hasNext) {
                track.miterX[point] = 0.0f;
                track.miterY[point] = -halfWidth;
                return;
            }
            if (!hasPrevious) {
                track.miterX[point] = nextNx * halfWidth;
                track.miterY[point] = nextNy * halfWidth;
                return;
            }
            if (!hasNext) {
                track.miterX[point] = previousNx * halfWidth;
                track.miterY[point] = previousNy * halfWidth;
                return;
            }
            float mx = previousNx + nextNx;
            float my = previousNy + nextNy;
            float miterLength = (float) Math.sqrt(mx * mx + my * my);
            if (miterLength < 0.001f) {
                track.miterX[point] = nextNx * halfWidth;
                track.miterY[point] = nextNy * halfWidth;
                return;
            }
            mx /= miterLength;
            my /= miterLength;
            float denominator = mx * nextNx + my * nextNy;
            if (denominator < 0.28f) {
                track.miterX[point] = nextNx * halfWidth;
                track.miterY[point] = nextNy * halfWidth;
                return;
            }
            float miterScale = Math.min(halfWidth * 2.4f, halfWidth / denominator);
            track.miterX[point] = mx * miterScale;
            track.miterY[point] = my * miterScale;
        }

        private void appendRoundCap(VertexWriter writer, float x, float y,
                                    float radius, int color, float alpha) {
            final int sides = 10;
            float step = (float) (Math.PI * 2.0 / sides);
            float cosStep = (float) Math.cos(step);
            float sinStep = (float) Math.sin(step);
            float cos0 = 1.0f;
            float sin0 = 0.0f;
            int i;
            for (i = 0; i < sides; i++) {
                float cos1 = cos0 * cosStep - sin0 * sinStep;
                float sin1 = sin0 * cosStep + cos0 * sinStep;
                writer.triangle(x, y, color, alpha,
                        x + cos0 * radius, y + sin0 * radius, color, alpha,
                        x + cos1 * radius, y + sin1 * radius, color, alpha);
                cos0 = cos1;
                sin0 = sin1;
            }
        }

        private void appendRings(VertexWriter writer, long now) {
            int i;
            for (i = 0; i < MAX_RINGS; i++) {
                long start = ringStart[i];
                if (start <= 0L) {
                    continue;
                }
                float t = (now - start) / (float) RING_LIFE_MS;
                if (t < 0.0f || t >= 1.0f) {
                    continue;
                }
                int variant = ringVariant[i];
                int color = ringColor[i];
                int innerColor = RAINBOW_COLORS[(findPaletteIndex(color) + 5) % RAINBOW_COLORS.length];
                float phase = ringPhase[i];
                float fade = (1.0f - t) * (1.0f - t * 0.18f);
                float eased = easeOutCubic(t);
                writer.setPositionScale(ringX[i], ringY[i], TAP_SIZE_SCALE);

                if (variant == TAP_TWIN_RIPPLE) {
                    float radius = density * (11.0f + 62.0f * eased);
                    float width = density * (2.7f - 1.0f * t);
                    appendArc(writer, ringX[i], ringY[i], radius, width,
                            phase - t * 1.4f, (float) (Math.PI * 2.0) * (1.0f - 0.12f * t),
                            color, fade * 0.92f, 32);
                    float echoT = clamp((t - 0.13f) / 0.87f, 0.0f, 1.0f);
                    if (t >= 0.13f) {
                        float echoFade = (1.0f - echoT) * (1.0f - echoT * 0.12f);
                        float echoRadius = density * (8.0f + 56.0f * easeOutCubic(echoT));
                        appendArc(writer, ringX[i], ringY[i], echoRadius, width * 0.72f,
                                phase + 1.7f + echoT * 1.1f,
                                (float) (Math.PI * 2.0) * (1.0f - 0.16f * echoT),
                                innerColor, echoFade * 0.62f, 28);
                    }
                    if (t < 0.20f) {
                        float p = t / 0.20f;
                        appendDisk(writer, ringX[i], ringY[i], density * (6.0f + 14.0f * p),
                                Color.WHITE, (1.0f - p) * (1.0f - p) * 0.72f);
                    }
                } else if (variant == TAP_PRISM_SWEEP) {
                    float radius = density * (14.0f + 59.0f * eased);
                    float width = density * (3.0f - 1.35f * t);
                    float sweepA = (float) Math.PI * 0.92f * (1.0f - 0.18f * t);
                    float sweepB = (float) Math.PI * 0.66f * (1.0f - 0.12f * t);
                    appendArc(writer, ringX[i], ringY[i], radius, width,
                            phase + t * 4.8f, sweepA, color, fade * 0.98f, 30);
                    appendArc(writer, ringX[i], ringY[i], radius * 0.76f, width * 0.78f,
                            phase + 2.35f - t * 3.7f, sweepB, innerColor, fade * 0.78f, 22);
                    appendArc(writer, ringX[i], ringY[i], radius * 1.08f, width * 0.42f,
                            phase + 4.20f + t * 2.2f, sweepB * 0.54f,
                            Color.WHITE, fade * 0.48f, 14);
                    if (t < 0.18f) {
                        float p = t / 0.18f;
                        appendDisk(writer, ringX[i], ringY[i], density * (7.0f + 10.0f * p),
                                Color.WHITE, (1.0f - p) * (1.0f - p) * 0.76f);
                    }
                } else if (variant == TAP_ORBIT_HALO) {
                    float radius = density * (17.0f + 43.0f * eased);
                    float width = density * (3.2f - 1.25f * t);
                    appendArc(writer, ringX[i], ringY[i], radius, width,
                            phase - t * 2.4f, (float) (Math.PI * 2.0),
                            color, fade * 0.76f, 34);
                    appendArc(writer, ringX[i], ringY[i], radius * 0.66f, width * 0.70f,
                            phase + t * 3.2f + 0.8f, (float) (Math.PI * 1.48f),
                            innerColor, fade * 0.72f, 24);
                    float orbitAngle = phase + t * 5.1f;
                    float orbitRadius = radius * 0.72f;
                    float orbitX = ringX[i] + (float) Math.cos(orbitAngle) * orbitRadius;
                    float orbitY = ringY[i] + (float) Math.sin(orbitAngle) * orbitRadius;
                    appendDisk(writer, orbitX, orbitY, density * (2.0f + 1.2f * (1.0f - t)),
                            Color.WHITE, fade * 0.72f);
                    appendDisk(writer, ringX[i], ringY[i], density * (5.0f + 4.0f * (1.0f - t)),
                            color, fade * 0.28f);
                } else if (variant == TAP_TRIPLE_ECHO) {
                    int echo;
                    for (echo = 0; echo < 3; echo++) {
                        float delay = echo * 0.105f;
                        if (t < delay) {
                            continue;
                        }
                        float echoT = clamp((t - delay) / (1.0f - delay), 0.0f, 1.0f);
                        float radius = density * (9.0f + 65.0f * easeOutCubic(echoT));
                        float echoFade = (1.0f - echoT) * (1.0f - echoT * 0.08f);
                        int echoColor = echo == 1 ? innerColor : color;
                        appendArc(writer, ringX[i], ringY[i], radius,
                                density * (2.5f - 1.0f * echoT), phase + echo * 0.72f,
                                (float) (Math.PI * 2.0) * (1.0f - 0.20f * echoT),
                                echoColor, echoFade * (0.76f - echo * 0.12f), 26);
                    }
                    if (t < 0.18f) {
                        float p = t / 0.18f;
                        appendDisk(writer, ringX[i], ringY[i], density * (5.0f + 12.0f * p),
                                Color.WHITE, (1.0f - p) * (1.0f - p) * 0.64f);
                    }
                } else {
                    // Classic Blue Archive-inspired pulse: broad outer ring, rotating inner arc,
                    // and a short white-blue core pop. This remains one of the five variants.
                    float radius = density * (15.0f + 66.0f * eased);
                    float width = density * (2.5f - 0.9f * t);
                    float rotation = phase + t * 1.75f;
                    float sweep = (float) (Math.PI * 2.0) * (1.0f - t * 0.68f);
                    appendArc(writer, ringX[i], ringY[i], radius, width,
                            -rotation, sweep, color, fade * 0.92f, 34);
                    appendArc(writer, ringX[i], ringY[i], radius * 0.69f, width * 0.72f,
                            rotation * 1.6f + 1.1f, sweep * 0.78f,
                            innerColor, fade * 0.76f, 30);
                    if (t < 0.24f) {
                        float p = t / 0.24f;
                        float popAlpha = (1.0f - p) * (1.0f - p);
                        appendDisk(writer, ringX[i], ringY[i], density * (7.0f + 19.0f * p),
                                Color.WHITE, popAlpha * 0.88f);
                        appendArc(writer, ringX[i], ringY[i], density * (5.0f + 34.0f * p),
                                density * (2.8f * (1.0f - p) + 0.45f),
                                rotation, (float) (Math.PI * 2.0), Color.WHITE,
                                popAlpha * 0.82f, 26);
                    }
                }
                // Clear the tap-only transform before later trail/particle geometry is emitted.
                writer.clearPositionScale();
            }
        }

        private static float easeOutCubic(float value) {
            float t = clamp(value, 0.0f, 1.0f);
            float inverse = 1.0f - t;
            return 1.0f - inverse * inverse * inverse;
        }

        private void appendArc(VertexWriter writer, float centerX, float centerY,
                               float radius, float width, float start, float sweep,
                               int color, float alpha, int segments) {
            if (sweep <= 0.001f || segments <= 0) {
                return;
            }
            float inner = Math.max(1.0f, radius - width * 0.5f);
            float outer = radius + width * 0.5f;
            float step = sweep / segments;
            float cosStep = (float) Math.cos(step);
            float sinStep = (float) Math.sin(step);
            float cos0 = (float) Math.cos(start);
            float sin0 = (float) Math.sin(start);
            int i;
            for (i = 0; i < segments; i++) {
                float cos1 = cos0 * cosStep - sin0 * sinStep;
                float sin1 = sin0 * cosStep + cos0 * sinStep;
                writer.triangle(centerX + cos0 * outer, centerY + sin0 * outer, color, alpha,
                        centerX + cos0 * inner, centerY + sin0 * inner, color, alpha,
                        centerX + cos1 * outer, centerY + sin1 * outer, color, alpha);
                writer.triangle(centerX + cos1 * outer, centerY + sin1 * outer, color, alpha,
                        centerX + cos0 * inner, centerY + sin0 * inner, color, alpha,
                        centerX + cos1 * inner, centerY + sin1 * inner, color, alpha);
                cos0 = cos1;
                sin0 = sin1;
            }
        }

        private void appendDisk(VertexWriter writer, float centerX, float centerY,
                                float radius, int color, float alpha) {
            final int sides = 20;
            float step = (float) (Math.PI * 2.0 / sides);
            float cosStep = (float) Math.cos(step);
            float sinStep = (float) Math.sin(step);
            float cos0 = 1.0f;
            float sin0 = 0.0f;
            int edgeColor = blendRgb(color, Color.WHITE, 0.18f);
            int i;
            for (i = 0; i < sides; i++) {
                float cos1 = cos0 * cosStep - sin0 * sinStep;
                float sin1 = sin0 * cosStep + cos0 * sinStep;
                writer.triangle(centerX, centerY, edgeColor, alpha,
                        centerX + cos0 * radius, centerY + sin0 * radius, color, alpha * 0.015f,
                        centerX + cos1 * radius, centerY + sin1 * radius, color, alpha * 0.015f);
                cos0 = cos1;
                sin0 = sin1;
            }
        }

        private void appendParticles(VertexWriter writer, long now) {
            int i;
            for (i = 0; i < particles.length; i++) {
                FxParticle p = particles[i];
                if (!p.active) {
                    continue;
                }
                long elapsedMs = now - p.startTime;
                if (elapsedMs < 0L) {
                    continue;
                }
                if (elapsedMs >= p.lifeTime) {
                    boolean bubbleExpired = p.type == FxParticle.BUBBLE && p.lifeTime > 600L &&
                            elapsedMs - p.lifeTime <= 120L;
                    float endSeconds = p.lifeTime / 1000.0f;
                    float endX = p.x + p.vx * endSeconds;
                    float endY = p.y + p.vy * endSeconds;
                    if (bubbleExpired) {
                        endX += (float) Math.sin(endSeconds * p.wobbleFrequency + p.phase)
                                * p.wobbleAmplitude;
                    }
                    int endColor = p.color;
                    p.clear(); // Release the slot before spawning a subtle bubble-dissolve halo.
                    if (bubbleExpired) {
                        spawnBubblePop(endX, endY, endColor, now);
                    }
                    continue;
                }
                float progress = elapsedMs / (float) p.lifeTime;
                float seconds = elapsedMs / 1000.0f;
                float fade = 1.0f - progress;
                float alphaFade = p.type == FxParticle.SMOKE ? fade : fade * fade;
                float alpha = (p.alpha / 255.0f) * alphaFade;
                float x = p.x + p.vx * seconds;
                float y = p.y + p.vy * seconds;
                if (p.type == FxParticle.SMOKE) {
                    // Match MainActivity's damped smoke drift without per-frame state mutation.
                    float dampedTravel = (1.0f - (float) Math.exp(-3.0f * seconds)) / 3.0f;
                    x = p.x + p.vx * dampedTravel;
                    y = p.y + p.vy * dampedTravel;
                }
                if (p.type == FxParticle.BUBBLE) {
                    x += (float) Math.sin(seconds * p.wobbleFrequency + p.phase) * p.wobbleAmplitude;
                    float radius = p.size * (0.92f + 0.08f * (float) Math.sin(progress * 6.0f));
                    appendArc(writer, x, y, radius, density * 0.72f,
                            0.0f, (float) (Math.PI * 2.0), p.color, alpha * 0.72f, 12);
                    appendDisk(writer, x - radius * 0.30f, y - radius * 0.30f,
                            Math.max(density * 0.38f, radius * 0.19f), Color.WHITE, alpha * 0.70f);
                } else if (p.type == FxParticle.SMOKE) {
                    float radius = p.size * (0.75f + progress * 0.95f);
                    appendDisk(writer, x, y, radius, p.color, alpha * 0.23f);
                    appendDisk(writer, x, y, radius * 0.52f, p.color, alpha * 0.16f);
                } else if (p.type == FxParticle.GLOW) {
                    float radius = p.size * (1.0f + progress * 0.70f);
                    appendDisk(writer, x, y, radius, p.color, alpha * 0.16f);
                    appendArc(writer, x, y, radius * 0.72f, density * 0.85f,
                            0.0f, (float) (Math.PI * 2.0), p.color, alpha * 0.48f, 12);
                } else if (p.type == FxParticle.SPECTRAL) {
                    float size = p.size * (1.0f - progress * 0.35f);
                    appendDisk(writer, x, y, size, p.color, alpha * 0.48f);
                    appendDisk(writer, x, y, size * 0.42f, p.secondaryColor, alpha * 0.74f);
                }
            }
        }

        private int chooseTapVariant() {
            int next;
            if (lastTapVariant < 0) {
                next = randomInt(TAP_VARIANT_COUNT);
            } else {
                // Pick from the other four variants so two consecutive taps never look identical.
                next = randomInt(TAP_VARIANT_COUNT - 1);
                if (next >= lastTapVariant) {
                    next++;
                }
            }
            lastTapVariant = next;
            return next;
        }

        private void spawnTouchImpact(float x, float y, int color, int variant, long now) {
            // The ring renderer owns the visible tap pattern. This is only a restrained
            // center glow, with a slightly different intensity/lifetime per pattern.
            float size;
            int alpha;
            long life;
            switch (variant) {
                case TAP_TWIN_RIPPLE:
                    size = density * 7.0f;
                    alpha = 112;
                    life = 360L;
                    break;
                case TAP_PRISM_SWEEP:
                    size = density * 5.5f;
                    alpha = 96;
                    life = 390L;
                    break;
                case TAP_ORBIT_HALO:
                    size = density * 10.0f;
                    alpha = 116;
                    life = 520L;
                    break;
                case TAP_TRIPLE_ECHO:
                    size = density * 6.5f;
                    alpha = 104;
                    life = 410L;
                    break;
                case TAP_CLASSIC_PULSE:
                default:
                    size = density * 8.5f;
                    alpha = 128;
                    life = 430L;
                    break;
            }
            size *= TAP_SIZE_SCALE;
            spawnParticle(FxParticle.GLOW, x, y, 0.0f, 0.0f,
                    size, color, alpha, life, 0.0f, 0.0f, 0.0f, now);
        }

        private void spawnBubblePop(float x, float y, int color, long now) {
            // Bubbles dissolve with a tiny halo instead of exploding into fragments.
            spawnParticle(FxParticle.GLOW, x, y, 0.0f, -density * 0.6f,
                    density * 2.6f, color, 72, 220L,
                    0.0f, 0.0f, 0.0f, now);
        }

        private void spawnTouchBubble(float x, float y, int color, long now) {
            int activeBubbles = 0;
            int i;
            for (i = 0; i < particles.length; i++) {
                FxParticle particle = particles[i];
                if (particle.active && particle.type == FxParticle.BUBBLE &&
                        now - particle.startTime < particle.lifeTime) {
                    activeBubbles++;
                }
            }
            if (activeBubbles >= MAX_ACTIVE_BUBBLES) {
                return;
            }
            float angle = random01() * (float) (Math.PI * 2.0);
            spawnParticle(FxParticle.BUBBLE, x, y,
                    (random01() - 0.5f) * density * 5.0f,
                    -density * (9.0f + random01() * 17.0f),
                    density * (3.5f + random01() * 4.0f), color,
                    125 + randomInt(70), 1300L + randomInt(800),
                    density * (1.2f + random01() * 3.0f),
                    1.8f + random01() * 2.8f, angle, now);
        }

        private void spawnMovingSmoke(float x, float y, int color, long now) {
            float angle = random01() * (float) (Math.PI * 2.0);
            float speed = density * (6.0f + random01() * 12.0f);
            spawnParticle(FxParticle.SMOKE, x, y,
                    (float) Math.cos(angle) * speed, (float) Math.sin(angle) * speed - density * 2.0f,
                    density * (2.4f + random01() * 3.0f), color,
                    65 + randomInt(50), 520L + randomInt(280),
                    0.0f, 0.0f, angle, now);
        }

        private void spawnSpectralParticle(float x, float y, int color, long now) {
            // Soft spectral dust drifts gently around the color transition; no burst or fragments.
            spawnParticle(FxParticle.SPECTRAL,
                    x + (random01() - 0.5f) * density * 2.0f,
                    y + (random01() - 0.5f) * density * 2.0f,
                    (random01() - 0.5f) * density * 0.8f,
                    -density * (0.45f + random01() * 0.9f),
                    density * (1.0f + random01() * 1.2f), color,
                    82 + randomInt(56), 340L + randomInt(180),
                    0.0f, 0.0f, 0.0f, now);
        }

        private void spawnParticle(int type, float x, float y, float vx, float vy,
                                   float size, int color, int alpha, long life,
                                   float wobbleAmplitude, float wobbleFrequency,
                                   float phase, long now) {
            int slot = allocateParticle(now);
            if (slot < 0) {
                return;
            }
            FxParticle p = particles[slot];
            p.active = true;
            p.type = type;
            p.x = x;
            p.y = y;
            p.vx = vx;
            p.vy = vy;
            p.size = size;
            p.color = color;
            p.secondaryColor = blendRgb(color, Color.WHITE, 0.55f);
            p.alpha = clampInt(alpha, 0, 255);
            p.startTime = now;
            p.lifeTime = Math.max(80L, life);
            p.wobbleAmplitude = wobbleAmplitude;
            p.wobbleFrequency = wobbleFrequency;
            p.phase = phase;
        }

        private int allocateParticle(long now) {
            int i;
            for (i = 0; i < particles.length; i++) {
                int index = (particleWrite + i) % particles.length;
                FxParticle p = particles[index];
                if (!p.active || now - p.startTime >= p.lifeTime) {
                    particleWrite = (index + 1) % particles.length;
                    return index;
                }
            }
            // Bounded overflow policy: recycle the oldest particle, never allocate.
            int oldestIndex = 0;
            long oldestTime = Long.MAX_VALUE;
            for (i = 0; i < particles.length; i++) {
                if (particles[i].startTime < oldestTime) {
                    oldestTime = particles[i].startTime;
                    oldestIndex = i;
                }
            }
            particleWrite = (oldestIndex + 1) % particles.length;
            return oldestIndex;
        }

        private int findPaletteIndex(int color) {
            int i;
            for (i = 0; i < RAINBOW_COLORS.length; i++) {
                if (RAINBOW_COLORS[i] == color) {
                    return i;
                }
            }
            return 0;
        }

        private float random01() {
            seed ^= seed << 13;
            seed ^= seed >>> 17;
            seed ^= seed << 5;
            return (seed & 0x00ffffff) / 16777215.0f;
        }

        private int randomInt(int bound) {
            if (bound <= 1) {
                return 0;
            }
            return (int) (random01() * bound) % bound;
        }

        private boolean randomBoolean() {
            return (random01() >= 0.5f);
        }

        private static int lerpRgb(int from, int to, float progress) {
            float p = clamp(progress, 0.0f, 1.0f);
            int r = (int) (Color.red(from) * (1.0f - p) + Color.red(to) * p);
            int g = (int) (Color.green(from) * (1.0f - p) + Color.green(to) * p);
            int b = (int) (Color.blue(from) * (1.0f - p) + Color.blue(to) * p);
            return Color.rgb(r, g, b);
        }

        private static int blendRgb(int first, int second, float amount) {
            return lerpRgb(first, second, amount);
        }

        private static float clamp(float value, float min, float max) {
            return Math.max(min, Math.min(max, value));
        }

        private static boolean isFinite(float value) {
            return !Float.isNaN(value) && !Float.isInfinite(value);
        }

        private static int clampInt(int value, int min, int max) {
            return Math.max(min, Math.min(max, value));
        }
    }

    /** MotionEvent multi-pointer and batched-history access kept in one compatibility shim. */
    private static final class MultiTouchCompat {
        static int getPointerCount(MotionEvent event) {
            return event.getPointerCount();
        }

        static int getPointerId(MotionEvent event, int index) {
            return event.getPointerId(index);
        }

        static float getX(MotionEvent event, int index) {
            return event.getX(index);
        }

        static float getY(MotionEvent event, int index) {
            return event.getY(index);
        }

        static long getEventTime(MotionEvent event) {
            return event.getEventTime();
        }

        static int getHistorySize(MotionEvent event) {
            return event.getHistorySize();
        }

        static long getHistoricalEventTime(MotionEvent event, int position) {
            return event.getHistoricalEventTime(position);
        }

        static float getHistoricalX(MotionEvent event, int pointerIndex, int position) {
            return event.getHistoricalX(pointerIndex, position);
        }

        static float getHistoricalY(MotionEvent event, int pointerIndex, int position) {
            return event.getHistoricalY(pointerIndex, position);
        }
    }

    private static final class VertexWriter {
        final FloatBuffer data;
        final int maxVertices;
        int vertices;
        boolean overflow;
        private float positionScale = 1.0f;
        private float scalePivotX;
        private float scalePivotY;

        VertexWriter(FloatBuffer data, int maxVertices) {
            this.data = data;
            this.maxVertices = maxVertices;
        }

        void reset() {
            vertices = 0;
            overflow = false;
            positionScale = 1.0f;
            data.clear();
        }

        void setPositionScale(float pivotX, float pivotY, float scale) {
            if (Float.isNaN(pivotX) || Float.isInfinite(pivotX) ||
                    Float.isNaN(pivotY) || Float.isInfinite(pivotY) ||
                    Float.isNaN(scale) || Float.isInfinite(scale) || scale <= 0.0f) {
                positionScale = 1.0f;
                return;
            }
            scalePivotX = pivotX;
            scalePivotY = pivotY;
            positionScale = scale;
        }

        void clearPositionScale() {
            positionScale = 1.0f;
        }

        void triangle(float x0, float y0, int color0, float alpha0,
                      float x1, float y1, int color1, float alpha1,
                      float x2, float y2, int color2, float alpha2) {
            if (vertices + 3 > maxVertices) {
                overflow = true;
                return;
            }
            vertex(x0, y0, color0, alpha0);
            vertex(x1, y1, color1, alpha1);
            vertex(x2, y2, color2, alpha2);
        }

        void vertex(float x, float y, int color, float alpha) {
            if (vertices >= maxVertices) {
                overflow = true;
                return;
            }
            if (positionScale != 1.0f) {
                x = scalePivotX + (x - scalePivotX) * positionScale;
                y = scalePivotY + (y - scalePivotY) * positionScale;
            }
            int position = vertices * 6;
            data.put(position, x);
            data.put(position + 1, y);
            data.put(position + 2, Color.red(color) / 255.0f);
            data.put(position + 3, Color.green(color) / 255.0f);
            data.put(position + 4, Color.blue(color) / 255.0f);
            data.put(position + 5, Math.max(0.0f, Math.min(1.0f, alpha)));
            vertices++;
        }
    }

    private static final class GLFxView extends GLSurfaceView implements GLSurfaceView.Renderer, FxLayer {
        private static final int MAX_VERTICES = 102400;
        private static final String VERTEX_SHADER =
                "attribute vec2 aPosition;\n" +
                "attribute vec3 aColor;\n" +
                "attribute float aAlpha;\n" +
                "uniform vec2 uResolution;\n" +
                "varying vec3 vColor;\n" +
                "varying float vAlpha;\n" +
                "void main(){\n" +
                " vec2 p=vec2((aPosition.x/uResolution.x)*2.0-1.0,1.0-(aPosition.y/uResolution.y)*2.0);\n" +
                " gl_Position=vec4(p,0.0,1.0); vColor=aColor; vAlpha=aAlpha;\n" +
                "}\n";
        private static final String FRAGMENT_SHADER =
                "precision mediump float;\n" +
                "varying vec3 vColor;\n" +
                "varying float vAlpha;\n" +
                "void main(){\n" +
                " gl_FragColor=vec4(vColor,vAlpha);\n" +
                "}\n";

        private final EffectState state;
        // One direct buffer is both the CPU geometry workspace and the GL client buffer.
        // This avoids keeping a second 1.5 MiB float[] copy and avoids a per-frame bulk copy.
        private final FloatBuffer vertexBuffer = ByteBuffer.allocateDirect(MAX_VERTICES * 6 * 4)
                .order(ByteOrder.nativeOrder()).asFloatBuffer();
        private final VertexWriter writer = new VertexWriter(vertexBuffer, MAX_VERTICES);
        private static final long FRAME_INTERVAL_MS = 16L;
        private final Object frameLock = new Object();
        private volatile boolean disposed;
        private volatile boolean lifecyclePaused;
        private int lifecycleAction = LIFECYCLE_UNKNOWN;
        private boolean framePending;
        private long lastFrameRequestUptime;
        private volatile boolean fallbackRequested;
        private Runnable fallbackRunnable;
        private volatile boolean firstFrameDrawn;
        private volatile boolean watchdogScheduled;
        private int program;
        private int aPosition;
        private int aColor;
        private int aAlpha;
        private int uResolution;
        private int width;
        private int height;

        private final Runnable frameRunnable = new Runnable() {
            @Override
            public void run() {
                long now = SystemClock.uptimeMillis();
                synchronized (frameLock) {
                    framePending = false;
                    lastFrameRequestUptime = now;
                }
                if (!disposed && !lifecyclePaused) {
                    requestRender();
                }
            }
        };

        private final Runnable surfaceWatchdog = new Runnable() {
            @Override
            public void run() {
                watchdogScheduled = false;
                if (!disposed && !lifecyclePaused && !firstFrameDrawn) {
                    requestCanvasFallback();
                }
            }
        };

        GLFxView(Context context, EffectState state, int preferredVersion) {
            super(context);
            this.state = state;
            getHolder().setFormat(PixelFormat.TRANSLUCENT);
            setEGLConfigChooser(new AdaptiveEGLConfigChooser(preferredVersion, this));
            setEGLContextClientVersion(2);
            setEGLContextFactory(new AdaptiveContextFactory(preferredVersion, this));
            setZOrderOnTop(true);
            setRenderer(this);
            setRenderMode(GLSurfaceView.RENDERMODE_WHEN_DIRTY);
            setFocusable(false);
            setClickable(false);
            setBackgroundColor(Color.TRANSPARENT);
        }

        @Override
        public void onSurfaceCreated(GL10 gl, EGLConfig config) {
            firstFrameDrawn = false;
            removeCallbacks(surfaceWatchdog);
            watchdogScheduled = !lifecyclePaused && postDelayed(surfaceWatchdog, 1800L);
            try {
                GLES20.glClearColor(0.0f, 0.0f, 0.0f, 0.0f);
                GLES20.glDisable(GLES20.GL_DEPTH_TEST);
                GLES20.glEnable(GLES20.GL_BLEND);
                GLES20.glBlendFuncSeparate(GLES20.GL_SRC_ALPHA, GLES20.GL_ONE_MINUS_SRC_ALPHA,
                        GLES20.GL_ONE, GLES20.GL_ONE_MINUS_SRC_ALPHA);
                program = createProgram(VERTEX_SHADER, FRAGMENT_SHADER);
                if (program == 0) {
                    requestCanvasFallback();
                    return;
                }
                aPosition = GLES20.glGetAttribLocation(program, "aPosition");
                aColor = GLES20.glGetAttribLocation(program, "aColor");
                aAlpha = GLES20.glGetAttribLocation(program, "aAlpha");
                uResolution = GLES20.glGetUniformLocation(program, "uResolution");
                if (aPosition < 0 || aColor < 0 || aAlpha < 0 || uResolution < 0) {
                    requestCanvasFallback();
                }
            } catch (Throwable failure) {
                requestCanvasFallback();
            }
        }

        @Override
        public void onSurfaceChanged(GL10 gl, int width, int height) {
            this.width = Math.max(1, width);
            this.height = Math.max(1, height);
            try {
                GLES20.glViewport(0, 0, this.width, this.height);
            } catch (Throwable failure) {
                requestCanvasFallback();
            }
        }

        @Override
        public void onDrawFrame(GL10 gl) {
            if (disposed || lifecyclePaused) {
                return;
            }
            try {
                GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT);
                if (program == 0 || width <= 0 || height <= 0) {
                    if (program == 0) {
                        requestCanvasFallback();
                    } else {
                        scheduleNextFrame();
                    }
                    return;
                }
                long now = SystemClock.uptimeMillis();
                int count = state.buildVertices(writer, now);
                if (writer.overflow) {
                    requestCanvasFallback();
                    return;
                }
                if (count > 0) {
                    GLES20.glUseProgram(program);
                    GLES20.glUniform2f(uResolution, (float) width, (float) height);
                    vertexBuffer.position(0);
                    GLES20.glEnableVertexAttribArray(aPosition);
                    GLES20.glVertexAttribPointer(aPosition, 2, GLES20.GL_FLOAT, false, 24, vertexBuffer);
                    vertexBuffer.position(2);
                    GLES20.glEnableVertexAttribArray(aColor);
                    GLES20.glVertexAttribPointer(aColor, 3, GLES20.GL_FLOAT, false, 24, vertexBuffer);
                    vertexBuffer.position(5);
                    GLES20.glEnableVertexAttribArray(aAlpha);
                    GLES20.glVertexAttribPointer(aAlpha, 1, GLES20.GL_FLOAT, false, 24, vertexBuffer);
                    vertexBuffer.position(0);
                    GLES20.glDrawArrays(GLES20.GL_TRIANGLES, 0, count);
                    GLES20.glDisableVertexAttribArray(aPosition);
                    GLES20.glDisableVertexAttribArray(aColor);
                    GLES20.glDisableVertexAttribArray(aAlpha);
                }
                int glError = GLES20.glGetError();
                if (glError != GLES20.GL_NO_ERROR) {
                    requestCanvasFallback();
                    return;
                }
                firstFrameDrawn = true;
                removeCallbacks(surfaceWatchdog);
                watchdogScheduled = false;
                if (state.active(now)) {
                    scheduleNextFrame();
                }
            } catch (Throwable failure) {
                requestCanvasFallback();
            }
        }

        private void scheduleNextFrame() {
            long now = SystemClock.uptimeMillis();
            queueFrameRequest(state.recommendedFrameDelay(now), false);
        }

        private void queueFrameRequest(long preferredDelay, boolean urgent) {
            synchronized (frameLock) {
                if (disposed || lifecyclePaused) {
                    return;
                }
                if (framePending) {
                    if (!urgent) {
                        return;
                    }
                    // A new MotionEvent must not wait behind a low-rate idle animation tick.
                    removeCallbacks(frameRunnable);
                    framePending = false;
                }
                long now = SystemClock.uptimeMillis();
                long elapsed = now - lastFrameRequestUptime;
                long throttleDelay = elapsed >= FRAME_INTERVAL_MS ? 0L : FRAME_INTERVAL_MS - elapsed;
                long delay = Math.max(Math.max(0L, preferredDelay), throttleDelay);
                framePending = true;
                boolean queued = delay == 0L ? post(frameRunnable) : postDelayed(frameRunnable, delay);
                if (!queued) {
                    framePending = false;
                }
            }
        }

        @Override
        public void wake() {
            if (disposed || lifecyclePaused) {
                return;
            }
            if (!firstFrameDrawn && !watchdogScheduled) {
                watchdogScheduled = postDelayed(surfaceWatchdog, 1800L);
            }
            // Input events pre-empt a slow idle tick, while the 16 ms throttle still caps GL at ~60 Hz.
            queueFrameRequest(0L, true);
        }

        @Override
        public void pauseLayer() {
            synchronized (this) {
                if (disposed || lifecycleAction == LIFECYCLE_PAUSED) {
                    return;
                }
                lifecycleAction = LIFECYCLE_PAUSED;
                lifecyclePaused = true;
            }
            removeCallbacks(frameRunnable);
            removeCallbacks(surfaceWatchdog);
            watchdogScheduled = false;
            synchronized (frameLock) {
                framePending = false;
            }
            state.cancelActivePointers(SystemClock.uptimeMillis());
            try {
                onPause();
            } catch (Throwable ignored) {
                // Repeated or late framework pause callbacks must not break teardown.
            }
        }

        @Override
        public void resumeLayer() {
            synchronized (this) {
                if (disposed || lifecycleAction == LIFECYCLE_RESUMED) {
                    return;
                }
                lifecycleAction = LIFECYCLE_RESUMED;
                lifecyclePaused = false;
            }
            try {
                onResume();
            } catch (Throwable ignored) {
                requestCanvasFallback();
                return;
            }
            wake();
        }

        @Override
        public void dispose() {
            synchronized (this) {
                if (disposed) {
                    return;
                }
                disposed = true;
                lifecyclePaused = true;
            }
            removeCallbacks(frameRunnable);
            removeCallbacks(surfaceWatchdog);
            watchdogScheduled = false;
            Runnable pendingFallback;
            synchronized (this) {
                pendingFallback = fallbackRunnable;
                fallbackRunnable = null;
                fallbackRequested = false;
            }
            if (pendingFallback != null) {
                removeCallbacks(pendingFallback);
            }
            synchronized (frameLock) {
                framePending = false;
            }
            // Do not clear active pointers here: GL-to-Canvas replacement shares this state.
            try {
                if (lifecycleAction != LIFECYCLE_PAUSED) {
                    onPause();
                }
            } catch (Throwable ignored) {
            }
            lifecycleAction = LIFECYCLE_PAUSED;
        }

        @Override
        protected void onDetachedFromWindow() {
            removeCallbacks(frameRunnable);
            removeCallbacks(surfaceWatchdog);
            watchdogScheduled = false;
            synchronized (frameLock) {
                framePending = false;
            }
            super.onDetachedFromWindow();
        }

        void requestCanvasFallback() {
            if (disposed) {
                return;
            }
            synchronized (this) {
                if (fallbackRequested) {
                    return;
                }
                fallbackRequested = true;
            }
            final Runnable fallbackTask = new Runnable() {
                private int attempts;

                @Override
                public void run() {
                    if (disposed) {
                        clearFallbackRequest(this);
                        return;
                    }
                    ViewParent parent = getParent();
                    if (!(parent instanceof TouchDispatchLayout)) {
                        if (attempts++ < 40) {
                            if (!postDelayed(this, 50L)) {
                                clearFallbackRequest(this);
                            }
                        } else {
                            // Do not permanently lock out a later recovery attempt.
                            clearFallbackRequest(this);
                        }
                        return;
                    }
                    TouchDispatchLayout host = (TouchDispatchLayout) parent;
                    CanvasFxView canvas = new CanvasFxView(getContext(), state);
                    Activity activity = findActivity(getContext());
                    if (!host.replaceLayer(GLFxView.this, canvas, canvas)) {
                        canvas.dispose();
                        clearFallbackRequest(this);
                        return;
                    }
                    if (activity != null) {
                        putInstalled(activity, canvas);
                        ActivityGuard guard = getActivityGuard(activity, false);
                        if (guard != null) {
                            applyLifecycleToInstalledLayer(activity, guard);
                        } else {
                            canvas.wake();
                        }
                    } else {
                        canvas.wake();
                    }
                    dispose();
                }
            };
            synchronized (this) {
                fallbackRunnable = fallbackTask;
            }
            // View.post() can reject work before attachment. Clear the latch in that case
            // so the first-frame watchdog or a later wake() can retry the Canvas fallback.
            if (!post(fallbackTask)) {
                clearFallbackRequest(fallbackTask);
            }
        }

        private void clearFallbackRequest(Runnable expected) {
            synchronized (this) {
                if (fallbackRunnable == expected) {
                    fallbackRunnable = null;
                    fallbackRequested = false;
                }
            }
        }

        private static int createProgram(String vertexSource, String fragmentSource) {
            int vertex = compileShader(GLES20.GL_VERTEX_SHADER, vertexSource);
            if (vertex == 0) {
                return 0;
            }
            int fragment = compileShader(GLES20.GL_FRAGMENT_SHADER, fragmentSource);
            if (fragment == 0) {
                GLES20.glDeleteShader(vertex);
                return 0;
            }
            int program = GLES20.glCreateProgram();
            if (program == 0) {
                GLES20.glDeleteShader(vertex);
                GLES20.glDeleteShader(fragment);
                return 0;
            }
            GLES20.glAttachShader(program, vertex);
            GLES20.glAttachShader(program, fragment);
            GLES20.glLinkProgram(program);
            int[] status = new int[1];
            GLES20.glGetProgramiv(program, GLES20.GL_LINK_STATUS, status, 0);
            GLES20.glDeleteShader(vertex);
            GLES20.glDeleteShader(fragment);
            if (status[0] == 0) {
                GLES20.glDeleteProgram(program);
                return 0;
            }
            return program;
        }

        private static int compileShader(int type, String source) {
            int shader = GLES20.glCreateShader(type);
            if (shader == 0) {
                return 0;
            }
            GLES20.glShaderSource(shader, source);
            GLES20.glCompileShader(shader);
            int[] status = new int[1];
            GLES20.glGetShaderiv(shader, GLES20.GL_COMPILE_STATUS, status, 0);
            if (status[0] == 0) {
                GLES20.glDeleteShader(shader);
                return 0;
            }
            return shader;
        }
    }

    /**
     * Selects an EGL window config with an alpha channel and an actual GLES renderable bit.
     * GLES 3.0 is tried first; GLES 2.0 is the compatibility fallback.
     */
    private static final class AdaptiveEGLConfigChooser implements GLSurfaceView.EGLConfigChooser {
        private static final int EGL_SURFACE_TYPE_VALUE = 0x3033;
        private static final int EGL_WINDOW_BIT_VALUE = 0x0004;
        private static final int EGL_RED_SIZE_VALUE = 0x3024;
        private static final int EGL_GREEN_SIZE_VALUE = 0x3023;
        private static final int EGL_BLUE_SIZE_VALUE = 0x3022;
        private static final int EGL_ALPHA_SIZE_VALUE = 0x3021;
        private static final int EGL_RENDERABLE_TYPE_VALUE = 0x3040;
        private static final int EGL_ES2_BIT_VALUE = 0x0004;
        private static final int EGL_ES3_BIT_VALUE = 0x0040;

        private final int preferredVersion;
        private final GLFxView owner;

        AdaptiveEGLConfigChooser(int preferredVersion, GLFxView owner) {
            this.preferredVersion = preferredVersion;
            this.owner = owner;
        }

        @Override
        public EGLConfig chooseConfig(EGL10 egl, EGLDisplay display) {
            EGLConfig config = null;
            if (preferredVersion >= 3) {
                // Prefer configs that can create either ES3 or ES2 contexts, making the
                // fallback possible without changing the selected EGLConfig.
                config = choose(egl, display, EGL_ES3_BIT_VALUE | EGL_ES2_BIT_VALUE);
                if (config == null) {
                    config = choose(egl, display, EGL_ES3_BIT_VALUE);
                }
            }
            if (config == null) {
                config = choose(egl, display, EGL_ES2_BIT_VALUE);
            }
            if (config == null && owner != null) {
                owner.requestCanvasFallback();
            }
            return config;
        }

        private EGLConfig choose(EGL10 egl, EGLDisplay display, int renderableType) {
            int[] attributes = new int[] {
                    EGL_SURFACE_TYPE_VALUE, EGL_WINDOW_BIT_VALUE,
                    EGL_RED_SIZE_VALUE, 8,
                    EGL_GREEN_SIZE_VALUE, 8,
                    EGL_BLUE_SIZE_VALUE, 8,
                    EGL_ALPHA_SIZE_VALUE, 8,
                    EGL_RENDERABLE_TYPE_VALUE, renderableType,
                    EGL10.EGL_NONE
            };
            int[] count = new int[1];
            try {
                if (!egl.eglChooseConfig(display, attributes, null, 0, count) || count[0] <= 0) {
                    return null;
                }
                EGLConfig[] configs = new EGLConfig[count[0]];
                if (!egl.eglChooseConfig(display, attributes, configs, configs.length, count) ||
                        count[0] <= 0) {
                    return null;
                }
                return configs[0];
            } catch (Throwable ignored) {
                return null;
            }
        }
    }

    /** GLES 3.0 is preferred; context creation retries GLES 2.0 when the config allows it. */
    private static final class AdaptiveContextFactory implements GLSurfaceView.EGLContextFactory {
        private static final int EGL_CONTEXT_CLIENT_VERSION = 0x3098;
        private static final int EGL_RENDERABLE_TYPE_VALUE = 0x3040;
        private static final int EGL_ES2_BIT_VALUE = 0x0004;
        private static final int EGL_ES3_BIT_VALUE = 0x0040;
        private final int preferred;
        private final GLFxView owner;

        AdaptiveContextFactory(int preferred, GLFxView owner) {
            this.preferred = preferred;
            this.owner = owner;
        }

        @Override
        public EGLContext createContext(EGL10 egl, EGLDisplay display, EGLConfig config) {
            int[] value = new int[1];
            int renderable = 0;
            try {
                if (egl.eglGetConfigAttrib(display, config, EGL_RENDERABLE_TYPE_VALUE, value)) {
                    renderable = value[0];
                }
            } catch (Throwable ignored) {
                renderable = 0;
            }
            if (renderable == 0) {
                // Older EGL implementations may not expose config attributes reliably.
                renderable = EGL_ES2_BIT_VALUE | (preferred >= 3 ? EGL_ES3_BIT_VALUE : 0);
            }

            if (preferred >= 3 && ANDROID_API >= 18 &&
                    (renderable & EGL_ES3_BIT_VALUE) != 0) {
                EGLContext context = tryCreate(egl, display, config, 3);
                if (context != null) {
                    return context;
                }
            }
            if ((renderable & EGL_ES2_BIT_VALUE) != 0 || preferred < 3) {
                EGLContext context = tryCreate(egl, display, config, 2);
                if (context != null) {
                    return context;
                }
            }
            if (owner != null) {
                owner.requestCanvasFallback();
            }
            return EGL10.EGL_NO_CONTEXT;
        }

        private EGLContext tryCreate(EGL10 egl, EGLDisplay display, EGLConfig config, int version) {
            int[] attributes = new int[] {
                    EGL_CONTEXT_CLIENT_VERSION, version, EGL10.EGL_NONE
            };
            try {
                EGLContext context = egl.eglCreateContext(display, config,
                        EGL10.EGL_NO_CONTEXT, attributes);
                if (context != null && context != EGL10.EGL_NO_CONTEXT) {
                    return context;
                }
            } catch (Throwable ignored) {
                // Try the next supported context version or Canvas fallback.
            }
            return null;
        }

        @Override
        public void destroyContext(EGL10 egl, EGLDisplay display, EGLContext context) {
            if (context != null && context != EGL10.EGL_NO_CONTEXT) {
                try {
                    egl.eglDestroyContext(display, context);
                } catch (Throwable ignored) {
                    // Driver teardown errors must not interrupt Activity cleanup.
                }
            }
        }
    }

    /** Canvas fallback for devices without GLES 2.0 or with a failed GL/EGL setup. */
    private static final class CanvasFxView extends View implements FxLayer {
        private final EffectState state;
        private final Paint trailPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint glowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint particlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint whitePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final Path path = new Path();
        private volatile boolean disposed;
        private volatile boolean lifecyclePaused;
        private int lifecycleAction = LIFECYCLE_UNKNOWN;
        private boolean redrawPending;

        private final Runnable redraw = new Runnable() {
            @Override
            public void run() {
                redrawPending = false;
                if (!disposed && !lifecyclePaused) {
                    invalidate();
                }
            }
        };

        CanvasFxView(Context context, EffectState state) {
            super(context);
            this.state = state;
            setWillNotDraw(false);
            setFocusable(false);
            setFocusableInTouchMode(false);
            setClickable(false);
            setBackgroundColor(Color.TRANSPARENT);
            trailPaint.setStyle(Paint.Style.STROKE);
            trailPaint.setStrokeCap(Paint.Cap.ROUND);
            trailPaint.setStrokeJoin(Paint.Join.ROUND);
            glowPaint.setStyle(Paint.Style.STROKE);
            glowPaint.setStrokeCap(Paint.Cap.ROUND);
            glowPaint.setStrokeJoin(Paint.Join.ROUND);
            particlePaint.setStyle(Paint.Style.FILL);
            whitePaint.setStyle(Paint.Style.FILL);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (disposed || lifecyclePaused) {
                return;
            }
            long now = SystemClock.uptimeMillis();
            boolean stillActive;
            synchronized (state) {
                int i;
                for (i = 0; i < state.tracks.length; i++) {
                    state.updateTrackColor(state.tracks[i], now);
                }
                drawTrails(canvas, now);
                drawRings(canvas, now);
                // Particle expiry can spawn a subtle bubble-dissolve halo. Query activity
                // AFTER drawing so that the new halo keeps the fallback animation alive.
                drawParticles(canvas, now);
                stillActive = state.active(now);
            }
            if (stillActive) {
                scheduleRedraw(state.recommendedFrameDelay(now));
            }
        }

        private void drawTrails(Canvas canvas, long now) {
            int trackIndex;
            for (trackIndex = 0; trackIndex < state.tracks.length; trackIndex++) {
                TrailTrack track = state.tracks[trackIndex];
                if (track.count < 2) {
                    continue;
                }
                int releaseAlpha = track.pointerDown ? 255 :
                        (int) (255.0f * EffectState.clamp(1.0f -
                                (now - track.releaseTime) / (float) EffectState.RELEASE_FADE_MS, 0.0f, 1.0f));
                int first = track.start;
                int last = (track.start + track.count - 1) % EffectState.MAX_TRAIL_POINTS;
                float tailWidth = EffectState.tailWidthProfile(0.0f);
                float tailAlpha = EffectState.tailAlphaProfile(0.0f);
                particlePaint.setColor(withAlpha(track.currentColor, (int) (255.0f * tailAlpha * releaseAlpha / 255.0f)));
                canvas.drawCircle(track.x[first], track.y[first],
                        track.strokeWidth * 0.5f * tailWidth, particlePaint);

                int i;
                for (i = 0; i < track.count - 1; i++) {
                    int a = (track.start + i) % EffectState.MAX_TRAIL_POINTS;
                    int b = (track.start + i + 1) % EffectState.MAX_TRAIL_POINTS;
                    float positionA = i / (float) Math.max(1, track.count - 1);
                    float positionB = (i + 1) / (float) Math.max(1, track.count - 1);
                    float widthA = EffectState.tailWidthProfile(positionA);
                    float widthB = EffectState.tailWidthProfile(positionB);
                    float alphaProfileA = EffectState.tailAlphaProfile(positionA);
                    float alphaProfileB = EffectState.tailAlphaProfile(positionB);
                    float widthProfile = (widthA + widthB) * 0.5f;
                    float alphaProfile = (alphaProfileA + alphaProfileB) * 0.5f;
                    int alpha = (int) (releaseAlpha * alphaProfile);

                    glowPaint.setStyle(Paint.Style.STROKE);
                    glowPaint.setStrokeWidth((track.strokeWidth + state.density * 8.0f) * widthProfile);
                    glowPaint.setColor(withAlpha(track.currentColor, (int) (alpha * 0.24f)));
                    canvas.drawLine(track.x[a], track.y[a], track.x[b], track.y[b], glowPaint);

                    trailPaint.setStyle(Paint.Style.STROKE);
                    trailPaint.setStrokeWidth(track.strokeWidth * widthProfile);
                    trailPaint.setColor(withAlpha(track.currentColor, alpha));
                    canvas.drawLine(track.x[a], track.y[a], track.x[b], track.y[b], trailPaint);

                    whitePaint.setStyle(Paint.Style.STROKE);
                    whitePaint.setStrokeCap(Paint.Cap.ROUND);
                    whitePaint.setStrokeJoin(Paint.Join.ROUND);
                    whitePaint.setStrokeWidth(Math.max(state.density * 0.28f,
                            track.strokeWidth * 0.16f * widthProfile));
                    whitePaint.setColor(Color.argb((int) (alpha * 0.34f), 255, 255, 255));
                    canvas.drawLine(track.x[a], track.y[a], track.x[b], track.y[b], whitePaint);
                }

                particlePaint.setStyle(Paint.Style.FILL);
                particlePaint.setColor(withAlpha(track.currentColor, releaseAlpha));
                canvas.drawCircle(track.x[last], track.y[last], track.strokeWidth * 0.48f, particlePaint);
                whitePaint.setStyle(Paint.Style.FILL);
                whitePaint.setColor(Color.argb((int) (releaseAlpha * 0.72f), 255, 255, 255));
                canvas.drawCircle(track.x[last], track.y[last], Math.max(1.0f, track.strokeWidth * 0.15f), whitePaint);
            }
        }

        private void drawRings(Canvas canvas, long now) {
            int i;
            for (i = 0; i < EffectState.MAX_RINGS; i++) {
                long start = state.ringStart[i];
                if (start <= 0L) {
                    continue;
                }
                float t = (now - start) / (float) EffectState.RING_LIFE_MS;
                if (t < 0.0f || t >= 1.0f) {
                    continue;
                }
                int variant = state.ringVariant[i];
                int color = state.ringColor[i];
                int innerColor = EffectState.RAINBOW_COLORS[
                        (state.findPaletteIndex(color) + 5) % EffectState.RAINBOW_COLORS.length];
                float phase = state.ringPhase[i];
                float fade = (1.0f - t) * (1.0f - t * 0.18f);
                float eased = EffectState.easeOutCubic(t);
                int tapCanvasSave = canvas.save();
                canvas.scale(EffectState.TAP_SIZE_SCALE, EffectState.TAP_SIZE_SCALE,
                        state.ringX[i], state.ringY[i]);

                try {
                    if (variant == EffectState.TAP_TWIN_RIPPLE) {
                        float radius = state.density * (11.0f + 62.0f * eased);
                        float width = state.density * (2.7f - 1.0f * t);
                        trailPaint.setStyle(Paint.Style.STROKE);
                        trailPaint.setStrokeWidth(width);
                        trailPaint.setColor(withAlpha(color, (int) (255.0f * fade * 0.92f)));
                        rect.set(state.ringX[i] - radius, state.ringY[i] - radius,
                                state.ringX[i] + radius, state.ringY[i] + radius);
                        canvas.drawArc(rect, (float) Math.toDegrees(phase - t * 1.4f),
                                (float) Math.toDegrees((float) (Math.PI * 2.0) * (1.0f - 0.12f * t)),
                                false, trailPaint);
                        if (t >= 0.13f) {
                            float echoT = EffectState.clamp((t - 0.13f) / 0.87f, 0.0f, 1.0f);
                            float echoFade = (1.0f - echoT) * (1.0f - echoT * 0.12f);
                            float echoRadius = state.density * (8.0f + 56.0f * EffectState.easeOutCubic(echoT));
                            trailPaint.setStrokeWidth(width * 0.72f);
                            trailPaint.setColor(withAlpha(innerColor, (int) (255.0f * echoFade * 0.62f)));
                            rect.set(state.ringX[i] - echoRadius, state.ringY[i] - echoRadius,
                                    state.ringX[i] + echoRadius, state.ringY[i] + echoRadius);
                            canvas.drawArc(rect, (float) Math.toDegrees(phase + 1.7f + echoT * 1.1f),
                                    (float) Math.toDegrees((float) (Math.PI * 2.0) * (1.0f - 0.16f * echoT)),
                                    false, trailPaint);
                        }
                        if (t < 0.20f) {
                            float p = t / 0.20f;
                            particlePaint.setStyle(Paint.Style.FILL);
                            particlePaint.setColor(Color.argb((int) (255.0f * (1.0f - p) * (1.0f - p) * 0.72f), 255, 255, 255));
                            canvas.drawCircle(state.ringX[i], state.ringY[i], state.density * (6.0f + 14.0f * p), particlePaint);
                        }
                    } else if (variant == EffectState.TAP_PRISM_SWEEP) {
                        float radius = state.density * (14.0f + 59.0f * eased);
                        float width = state.density * (3.0f - 1.35f * t);
                        float sweepA = (float) Math.PI * 0.92f * (1.0f - 0.18f * t);
                        float sweepB = (float) Math.PI * 0.66f * (1.0f - 0.12f * t);
                        trailPaint.setStyle(Paint.Style.STROKE);
                        trailPaint.setStrokeWidth(width);
                        trailPaint.setColor(withAlpha(color, (int) (255.0f * fade * 0.98f)));
                        rect.set(state.ringX[i] - radius, state.ringY[i] - radius,
                                state.ringX[i] + radius, state.ringY[i] + radius);
                        canvas.drawArc(rect, (float) Math.toDegrees(phase + t * 4.8f),
                                (float) Math.toDegrees(sweepA), false, trailPaint);
                        float radiusB = radius * 0.76f;
                        trailPaint.setStrokeWidth(width * 0.78f);
                        trailPaint.setColor(withAlpha(innerColor, (int) (255.0f * fade * 0.78f)));
                        rect.set(state.ringX[i] - radiusB, state.ringY[i] - radiusB,
                                state.ringX[i] + radiusB, state.ringY[i] + radiusB);
                        canvas.drawArc(rect, (float) Math.toDegrees(phase + 2.35f - t * 3.7f),
                                (float) Math.toDegrees(sweepB), false, trailPaint);
                        float radiusC = radius * 1.08f;
                        trailPaint.setStrokeWidth(width * 0.42f);
                        trailPaint.setColor(Color.argb((int) (255.0f * fade * 0.48f), 255, 255, 255));
                        rect.set(state.ringX[i] - radiusC, state.ringY[i] - radiusC,
                                state.ringX[i] + radiusC, state.ringY[i] + radiusC);
                        canvas.drawArc(rect, (float) Math.toDegrees(phase + 4.20f + t * 2.2f),
                                (float) Math.toDegrees(sweepB * 0.54f), false, trailPaint);
                        if (t < 0.18f) {
                            float p = t / 0.18f;
                            particlePaint.setStyle(Paint.Style.FILL);
                            particlePaint.setColor(Color.argb((int) (255.0f * (1.0f - p) * (1.0f - p) * 0.76f), 255, 255, 255));
                            canvas.drawCircle(state.ringX[i], state.ringY[i], state.density * (7.0f + 10.0f * p), particlePaint);
                        }
                    } else if (variant == EffectState.TAP_ORBIT_HALO) {
                        float radius = state.density * (17.0f + 43.0f * eased);
                        float width = state.density * (3.2f - 1.25f * t);
                        trailPaint.setStyle(Paint.Style.STROKE);
                        trailPaint.setStrokeWidth(width);
                        trailPaint.setColor(withAlpha(color, (int) (255.0f * fade * 0.76f)));
                        rect.set(state.ringX[i] - radius, state.ringY[i] - radius,
                                state.ringX[i] + radius, state.ringY[i] + radius);
                        canvas.drawArc(rect, (float) Math.toDegrees(phase - t * 2.4f), 360.0f, false, trailPaint);
                        float inner = radius * 0.66f;
                        trailPaint.setStrokeWidth(width * 0.70f);
                        trailPaint.setColor(withAlpha(innerColor, (int) (255.0f * fade * 0.72f)));
                        rect.set(state.ringX[i] - inner, state.ringY[i] - inner,
                                state.ringX[i] + inner, state.ringY[i] + inner);
                        canvas.drawArc(rect, (float) Math.toDegrees(phase + t * 3.2f + 0.8f), 266.4f, false, trailPaint);
                        float orbitAngle = phase + t * 5.1f;
                        float orbitRadius = radius * 0.72f;
                        float orbitX = state.ringX[i] + (float) Math.cos(orbitAngle) * orbitRadius;
                        float orbitY = state.ringY[i] + (float) Math.sin(orbitAngle) * orbitRadius;
                        particlePaint.setStyle(Paint.Style.FILL);
                        particlePaint.setColor(Color.argb((int) (255.0f * fade * 0.72f), 255, 255, 255));
                        canvas.drawCircle(orbitX, orbitY, state.density * (2.0f + 1.2f * (1.0f - t)), particlePaint);
                        particlePaint.setColor(withAlpha(color, (int) (255.0f * fade * 0.28f)));
                        canvas.drawCircle(state.ringX[i], state.ringY[i], state.density * (5.0f + 4.0f * (1.0f - t)), particlePaint);
                    } else if (variant == EffectState.TAP_TRIPLE_ECHO) {
                        int echo;
                        for (echo = 0; echo < 3; echo++) {
                            float delay = echo * 0.105f;
                            if (t < delay) {
                                continue;
                            }
                            float echoT = EffectState.clamp((t - delay) / (1.0f - delay), 0.0f, 1.0f);
                            float radius = state.density * (9.0f + 65.0f * EffectState.easeOutCubic(echoT));
                            float echoFade = (1.0f - echoT) * (1.0f - echoT * 0.08f);
                            int echoColor = echo == 1 ? innerColor : color;
                            trailPaint.setStyle(Paint.Style.STROKE);
                            trailPaint.setStrokeWidth(state.density * (2.5f - 1.0f * echoT));
                            trailPaint.setColor(withAlpha(echoColor, (int) (255.0f * echoFade * (0.76f - echo * 0.12f))));
                            rect.set(state.ringX[i] - radius, state.ringY[i] - radius,
                                    state.ringX[i] + radius, state.ringY[i] + radius);
                            canvas.drawArc(rect, (float) Math.toDegrees(phase + echo * 0.72f),
                                    (float) Math.toDegrees((float) (Math.PI * 2.0) * (1.0f - 0.20f * echoT)),
                                    false, trailPaint);
                        }
                        if (t < 0.18f) {
                            float p = t / 0.18f;
                            particlePaint.setStyle(Paint.Style.FILL);
                            particlePaint.setColor(Color.argb((int) (255.0f * (1.0f - p) * (1.0f - p) * 0.64f), 255, 255, 255));
                            canvas.drawCircle(state.ringX[i], state.ringY[i], state.density * (5.0f + 12.0f * p), particlePaint);
                        }
                    } else {
                        float radius = state.density * (15.0f + 66.0f * eased);
                        float width = state.density * (2.5f - 0.9f * t);
                        trailPaint.setStyle(Paint.Style.STROKE);
                        trailPaint.setStrokeWidth(width);
                        trailPaint.setColor(withAlpha(color, (int) (255.0f * fade * 0.92f)));
                        rect.set(state.ringX[i] - radius, state.ringY[i] - radius,
                                state.ringX[i] + radius, state.ringY[i] + radius);
                        canvas.drawArc(rect, (float) Math.toDegrees(-(phase + t * 1.75f)),
                                (float) Math.toDegrees((float) (Math.PI * 2.0) * (1.0f - t * 0.68f)),
                                false, trailPaint);
                        float inner = radius * 0.69f;
                        trailPaint.setStrokeWidth(width * 0.72f);
                        trailPaint.setColor(withAlpha(innerColor, (int) (255.0f * fade * 0.76f)));
                        rect.set(state.ringX[i] - inner, state.ringY[i] - inner,
                                state.ringX[i] + inner, state.ringY[i] + inner);
                        canvas.drawArc(rect, (float) Math.toDegrees((phase + t * 1.75f) * 1.6f + 1.1f),
                                (float) Math.toDegrees((float) (Math.PI * 2.0) * (1.0f - t * 0.68f) * 0.78f),
                                false, trailPaint);
                        if (t < 0.24f) {
                            float p = t / 0.24f;
                            float popAlpha = (1.0f - p) * (1.0f - p);
                            particlePaint.setStyle(Paint.Style.FILL);
                            particlePaint.setColor(Color.argb((int) (255.0f * popAlpha * 0.88f), 255, 255, 255));
                            canvas.drawCircle(state.ringX[i], state.ringY[i], state.density * (7.0f + 19.0f * p), particlePaint);
                            trailPaint.setStrokeWidth(state.density * (2.8f * (1.0f - p) + 0.45f));
                            trailPaint.setColor(Color.argb((int) (255.0f * popAlpha * 0.82f), 255, 255, 255));
                            float shock = state.density * (5.0f + 34.0f * p);
                            rect.set(state.ringX[i] - shock, state.ringY[i] - shock,
                                    state.ringX[i] + shock, state.ringY[i] + shock);
                            canvas.drawArc(rect, 0.0f, 360.0f, false, trailPaint);
                        }
                    }
                } finally {
                    canvas.restoreToCount(tapCanvasSave);
                }
            }
            trailPaint.setStyle(Paint.Style.STROKE);
            particlePaint.setStyle(Paint.Style.FILL);
        }

        private void drawParticles(Canvas canvas, long now) {
            int i;
            for (i = 0; i < state.particles.length; i++) {
                FxParticle p = state.particles[i];
                if (!p.active) {
                    continue;
                }
                long elapsedMs = now - p.startTime;
                if (elapsedMs < 0L) {
                    continue;
                }
                if (elapsedMs >= p.lifeTime) {
                    boolean bubbleExpired = p.type == FxParticle.BUBBLE && p.lifeTime > 600L &&
                            elapsedMs - p.lifeTime <= 120L;
                    float endSeconds = p.lifeTime / 1000.0f;
                    float endX = p.x + p.vx * endSeconds;
                    float endY = p.y + p.vy * endSeconds;
                    if (bubbleExpired) {
                        endX += (float) Math.sin(endSeconds * p.wobbleFrequency + p.phase)
                                * p.wobbleAmplitude;
                    }
                    int endColor = p.color;
                    p.clear();
                    if (bubbleExpired) {
                        // Keep Canvas fallback behavior identical to the GL particle path.
                        state.spawnBubblePop(endX, endY, endColor, now);
                    }
                    continue;
                }
                float progress = elapsedMs / (float) p.lifeTime;
                float seconds = elapsedMs / 1000.0f;
                float fade = 1.0f - progress;
                float alphaFade = p.type == FxParticle.SMOKE ? fade : fade * fade;
                int alpha = (int) (p.alpha * alphaFade);
                float x = p.x + p.vx * seconds;
                float y = p.y + p.vy * seconds;
                if (p.type == FxParticle.SMOKE) {
                    float dampedTravel = (1.0f - (float) Math.exp(-3.0f * seconds)) / 3.0f;
                    x = p.x + p.vx * dampedTravel;
                    y = p.y + p.vy * dampedTravel;
                }
                if (p.type == FxParticle.BUBBLE) {
                    x += (float) Math.sin(seconds * p.wobbleFrequency + p.phase) * p.wobbleAmplitude;
                    float radius = p.size * (0.92f + 0.08f * (float) Math.sin(progress * 6.0f));
                    trailPaint.setStyle(Paint.Style.STROKE);
                    trailPaint.setStrokeWidth(state.density * 0.72f);
                    trailPaint.setColor(withAlpha(p.color, (int) (alpha * 0.72f)));
                    canvas.drawCircle(x, y, radius, trailPaint);
                    particlePaint.setColor(Color.argb((int) (alpha * 0.70f), 255, 255, 255));
                    canvas.drawCircle(x - radius * 0.30f, y - radius * 0.30f,
                            Math.max(state.density * 0.38f, radius * 0.19f), particlePaint);
                } else if (p.type == FxParticle.SMOKE) {
                    float radius = p.size * (0.75f + progress * 0.95f);
                    particlePaint.setColor(withAlpha(p.color, (int) (alpha * 0.23f)));
                    canvas.drawCircle(x, y, radius, particlePaint);
                    particlePaint.setColor(withAlpha(p.color, (int) (alpha * 0.16f)));
                    canvas.drawCircle(x, y, radius * 0.52f, particlePaint);
                } else if (p.type == FxParticle.GLOW) {
                    float radius = p.size * (1.0f + progress * 0.70f);
                    particlePaint.setColor(withAlpha(p.color, (int) (alpha * 0.16f)));
                    canvas.drawCircle(x, y, radius, particlePaint);
                    trailPaint.setStyle(Paint.Style.STROKE);
                    trailPaint.setStrokeWidth(state.density * 0.85f);
                    trailPaint.setColor(withAlpha(p.color, (int) (alpha * 0.48f)));
                    canvas.drawCircle(x, y, radius * 0.72f, trailPaint);
                } else if (p.type == FxParticle.SPECTRAL) {
                    float size = p.size * (1.0f - progress * 0.35f);
                    particlePaint.setColor(withAlpha(p.color, (int) (alpha * 0.48f)));
                    canvas.drawCircle(x, y, size, particlePaint);
                    particlePaint.setColor(withAlpha(p.secondaryColor, (int) (alpha * 0.74f)));
                    canvas.drawCircle(x, y, size * 0.42f, particlePaint);
                }
            }
            trailPaint.setStyle(Paint.Style.STROKE);
            particlePaint.setStyle(Paint.Style.FILL);
        }

        private int withAlpha(int color, int alpha) {
            return Color.argb(EffectState.clampInt(alpha, 0, 255),
                    Color.red(color), Color.green(color), Color.blue(color));
        }

        private void scheduleRedraw(long delayMs) {
            if (!redrawPending && !disposed && !lifecyclePaused) {
                redrawPending = true;
                if (!postDelayed(redraw, Math.max(16L, delayMs))) {
                    redrawPending = false;
                }
            }
        }

        @Override
        public void wake() {
            if (!disposed && !lifecyclePaused) {
                if (redrawPending) {
                    removeCallbacks(redraw);
                    redrawPending = false;
                }
                invalidate();
            }
        }

        @Override
        public void pauseLayer() {
            synchronized (this) {
                if (disposed || lifecycleAction == LIFECYCLE_PAUSED) {
                    return;
                }
                lifecycleAction = LIFECYCLE_PAUSED;
                lifecyclePaused = true;
            }
            removeCallbacks(redraw);
            redrawPending = false;
            state.cancelActivePointers(SystemClock.uptimeMillis());
        }

        @Override
        public void resumeLayer() {
            synchronized (this) {
                if (disposed || lifecycleAction == LIFECYCLE_RESUMED) {
                    return;
                }
                lifecycleAction = LIFECYCLE_RESUMED;
                lifecyclePaused = false;
            }
            wake();
        }

        @Override
        public void dispose() {
            synchronized (this) {
                if (disposed) {
                    return;
                }
                disposed = true;
                lifecyclePaused = true;
                lifecycleAction = LIFECYCLE_PAUSED;
            }
            redrawPending = false;
            removeCallbacks(redraw);
        }
    }

}
