package services.sassysoftware.cyclocks

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.view.GestureDetector
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.ViewConfiguration
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.ImageView
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min

object CyclockFloatingOverlay {
    private const val OVERLAY_DIAMETER_DP = 64
    private const val OVERLAY_ICON_SIZE_DP = 36

    private var appContext: Context? = null
    private var windowManager: WindowManager? = null
    private var overlayView: View? = null
    private var layoutParams: WindowManager.LayoutParams? = null
    private var actionSink: ((String) -> Unit)? = null
    private var isRunning = true

    fun attach(context: Context, sink: (String) -> Unit) {
        appContext = context.applicationContext
        windowManager = context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
        actionSink = sink
    }

    fun detach() {
        hide()
        actionSink = null
        windowManager = null
        appContext = null
    }

    fun hasPermission(): Boolean {
        val context = appContext ?: return false
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.M || Settings.canDrawOverlays(context)
    }

    fun requestPermission(activity: Activity) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M || hasPermission()) return

        openPermissionSettings(activity)
    }

    fun openPermissionSettings(activity: Activity) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return

        val intent = Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            intent.data = Uri.parse("package:${activity.packageName}")
        }
        if (intent.resolveActivity(activity.packageManager) != null) {
            activity.startActivity(intent)
        }
    }

    fun show(running: Boolean): Boolean {
        if (!hasPermission()) return false
        isRunning = running
        if (overlayView != null) {
            updateAppearance()
            return true
        }

        val context = appContext ?: return false
        val manager = windowManager ?: return false
        val size = OVERLAY_DIAMETER_DP.dp(context)
        val margin = 18.dp(context)
        val view = buildOverlayView(context, size)
        val params = WindowManager.LayoutParams(
            size,
            size,
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
            } else {
                @Suppress("DEPRECATION")
                WindowManager.LayoutParams.TYPE_PHONE
            },
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = max(0, context.resources.displayMetrics.widthPixels - size - margin)
            y = 180.dp(context)
        }

        installGestures(view, params)
        return try {
            manager.addView(view, params)
            overlayView = view
            layoutParams = params
            updateAppearance()
            true
        } catch (_: RuntimeException) {
            false
        }
    }

    fun update(running: Boolean) {
        isRunning = running
        updateAppearance()
    }

    fun hide() {
        val view = overlayView ?: return
        try {
            windowManager?.removeViewImmediate(view)
        } catch (_: RuntimeException) {
            // The window may already have been removed by Android.
        } finally {
            overlayView = null
            layoutParams = null
        }
    }

    private fun buildOverlayView(context: Context, size: Int): FrameLayout {
        val iconSize = OVERLAY_ICON_SIZE_DP.dp(context)
        return FrameLayout(context).apply {
            elevation = 12.dp(context).toFloat()
            contentDescription = "Cyclock floating control"
            addView(
                ImageView(context).apply {
                    setImageResource(R.drawable.small_icon)
                    scaleType = ImageView.ScaleType.FIT_CENTER
                },
                FrameLayout.LayoutParams(iconSize, iconSize, Gravity.CENTER),
            )
        }
    }

    private fun updateAppearance() {
        val context = appContext ?: return
        val view = overlayView ?: return
        view.background = GradientDrawable().apply {
            shape = GradientDrawable.OVAL
            setColor(Color.parseColor(if (isRunning) "#1976D2" else "#F57C00"))
            setStroke(2.dp(context), Color.WHITE)
        }
        view.alpha = if (isRunning) 1f else 0.92f
    }

    private fun installGestures(
        view: View,
        params: WindowManager.LayoutParams,
    ) {
        val context = appContext ?: return
        val touchSlop = ViewConfiguration.get(context).scaledTouchSlop
        var initialX = 0
        var initialY = 0
        var initialTouchX = 0f
        var initialTouchY = 0f
        var moved = false

        val detector = GestureDetector(
            context,
            object : GestureDetector.SimpleOnGestureListener() {
                override fun onDown(event: MotionEvent): Boolean = true

                override fun onSingleTapConfirmed(event: MotionEvent): Boolean {
                    if (moved) return false
                    isRunning = !isRunning
                    updateAppearance()
                    actionSink?.invoke("togglePlayPause")
                    return true
                }

                override fun onDoubleTap(event: MotionEvent): Boolean {
                    if (moved) return false
                    actionSink?.invoke("openCyclock")
                    openCyclocksApp()
                    return true
                }
            },
        )

        view.setOnTouchListener { _, event ->
            detector.onTouchEvent(event)
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    initialX = params.x
                    initialY = params.y
                    initialTouchX = event.rawX
                    initialTouchY = event.rawY
                    moved = false
                }
                MotionEvent.ACTION_MOVE -> {
                    val deltaX = event.rawX - initialTouchX
                    val deltaY = event.rawY - initialTouchY
                    if (abs(deltaX) > touchSlop || abs(deltaY) > touchSlop) moved = true
                    if (moved) {
                        val metrics = context.resources.displayMetrics
                        params.x = min(
                            max(0, initialX + deltaX.toInt()),
                            metrics.widthPixels - view.width,
                        )
                        params.y = min(
                            max(0, initialY + deltaY.toInt()),
                            metrics.heightPixels - view.height,
                        )
                        try {
                            windowManager?.updateViewLayout(view, params)
                        } catch (_: RuntimeException) {
                            // Ignore a move racing with overlay removal.
                        }
                    }
                }
            }
            true
        }
    }

    private fun openCyclocksApp() {
        val context = appContext ?: return
        context.startActivity(
            Intent(context, MainActivity::class.java).apply {
                addFlags(
                    Intent.FLAG_ACTIVITY_NEW_TASK or
                        Intent.FLAG_ACTIVITY_REORDER_TO_FRONT or
                        Intent.FLAG_ACTIVITY_SINGLE_TOP,
                )
            },
        )
    }

    private fun Int.dp(context: Context): Int =
        (this * context.resources.displayMetrics.density).toInt()
}
