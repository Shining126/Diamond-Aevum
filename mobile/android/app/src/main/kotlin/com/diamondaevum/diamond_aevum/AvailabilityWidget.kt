package com.diamondaevum.diamond_aevum

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import org.json.JSONObject

/** What is left until payday; it shows more when it is made wider. */
class SmallWidget : AvailabilityWidget()

/** The same widget, offered wide from the start. */
class WideWidget : AvailabilityWidget()

/** What is left, with a button that opens the form for a new transaction. */
class AddWidget : AvailabilityWidget()

/**
 * The app writes texts and colours of the next days in advance (`HomeWidgetService`); here only
 * today's are picked, again at every midnight.
 */
abstract class AvailabilityWidget : AppWidgetProvider() {
    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        when (intent.action) {
            ACTION_NEW_DAY, Intent.ACTION_TIME_CHANGED, Intent.ACTION_TIMEZONE_CHANGED ->
                refresh(context)
        }
    }

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        refresh(context)

    override fun onAppWidgetOptionsChanged(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        options: Bundle
    ) = manager.updateAppWidget(id, views(context, this is AddWidget, options))

    companion object {
        /** Extra of the intent that opens the app from the button. */
        const val EXTRA_ACTION = "widget_action"
        private const val ACTION_NEW_DAY = "com.diamondaevum.diamond_aevum.WIDGET_NEW_DAY"
        private const val PREFS = "diamond_aevum_widget"
        private const val REQUEST_OPEN = 7021
        private const val REQUEST_ADD = 7022

        private const val WIDE_DP = 250

        /** Below these heights only the title and the amount fit, or also one line. */
        private const val SHORT_DP = 95
        private const val MEDIUM_DP = 130

        private val providers =
            listOf(SmallWidget::class.java, WideWidget::class.java, AddWidget::class.java)

        /** Saves what the app has prepared and shows it. */
        fun update(context: Context, data: String) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString("data", data).apply()
            refresh(context)
        }

        private fun refresh(context: Context) {
            val manager = AppWidgetManager.getInstance(context) ?: return
            var any = false
            for (provider in providers) {
                for (id in manager.getAppWidgetIds(ComponentName(context, provider))) {
                    any = true
                    val options = manager.getAppWidgetOptions(id)
                    val add = provider == AddWidget::class.java
                    manager.updateAppWidget(id, views(context, add, options))
                }
            }
            if (!any) return
            val midnight = Calendar.getInstance().apply {
                add(Calendar.DAY_OF_MONTH, 1)
                set(Calendar.HOUR_OF_DAY, 0)
                set(Calendar.MINUTE, 0)
                set(Calendar.SECOND, 5)
            }
            val newDay = PendingIntent.getBroadcast(
                context, REQUEST_OPEN,
                Intent(context, SmallWidget::class.java).setAction(ACTION_NEW_DAY),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            // Without waking the phone: it is enough when the screen turns on.
            (context.getSystemService(Context.ALARM_SERVICE) as AlarmManager)
                .set(AlarmManager.RTC, midnight.timeInMillis, newDay)
        }

        private fun views(context: Context, add: Boolean, options: Bundle): RemoteViews {
            val data = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString("data", null)?.let { runCatching { JSONObject(it) }.getOrNull() }
            val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
            val days = data?.optJSONArray("days")
            val day = (0 until (days?.length() ?: 0))
                .map { days!!.getJSONObject(it) }
                .firstOrNull { it.optString("d") == today }
            fun text(source: JSONObject?, key: String, fallback: String = "") =
                source?.optString(key)?.ifEmpty { null } ?: fallback

            // The smallest width goes with the greatest height when the phone is upright, and the
            // other way round when it is on its side.
            val upright =
                context.resources.configuration.orientation != Configuration.ORIENTATION_LANDSCAPE
            val height = options.getInt(
                if (upright) AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT
                else AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT
            ).let { if (it > 0) it else MEDIUM_DP }
            val wide = options.getInt(
                if (upright) AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH
                else AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH
            ) >= WIDE_DP
            val layout = when {
                add -> R.layout.widget_add
                wide -> R.layout.widget_wide
                else -> R.layout.widget_small
            }
            return RemoteViews(context.packageName, layout).apply {
                val colors = Colors(context, data?.optJSONObject("colors"), this)
                fun line(id: Int, value: String, color: String, fits: Boolean = true) {
                    setTextViewText(id, value)
                    colors.text(id, color)
                    setViewVisibility(
                        id, if (fits && value.isNotEmpty()) View.VISIBLE else View.GONE
                    )
                }
                colors.image(R.id.widget_surface, "surface")
                line(
                    R.id.widget_title,
                    text(data, "title", context.getString(R.string.widget_name)), "soft"
                )
                line(
                    R.id.widget_amount, text(day, "amount", "–"),
                    if (day?.optBoolean("negative") == true) "expense" else "text"
                )
                line(
                    R.id.widget_payday,
                    if (day != null) text(day, "payday")
                    else text(data, "stale", context.getString(R.string.widget_stale)),
                    "soft", add || height >= SHORT_DP
                )
                if (add) {
                    colors.image(R.id.widget_button_surface, "accent")
                    line(
                        R.id.widget_button_text,
                        "+  " + text(data, "add", context.getString(R.string.widget_add)),
                        "onAccent"
                    )
                    setOnClickPendingIntent(R.id.widget_button, open(context, REQUEST_ADD, "add"))
                } else {
                    line(
                        R.id.widget_upcoming, text(day, "upcoming"), "soft",
                        height >= if (wide) SHORT_DP else MEDIUM_DP
                    )
                    val bar = day != null && height >= SHORT_DP
                    setViewVisibility(R.id.widget_bar, if (bar) View.VISIBLE else View.GONE)
                    colors.image(R.id.widget_track, "track")
                    colors.image(R.id.widget_progress, "accent")
                    setInt(R.id.widget_progress, "setImageLevel", (day?.optInt("progress") ?: 0) * 100)
                }
                if (wide && !add) {
                    line(R.id.widget_period, text(day, "period"), "soft")
                    line(R.id.widget_income, text(day, "income"), "income", height >= MEDIUM_DP)
                    line(R.id.widget_expense, text(day, "expense"), "expense", height >= MEDIUM_DP)
                }
                setOnClickPendingIntent(android.R.id.background, open(context, REQUEST_OPEN, null))
            }
        }

        private fun open(context: Context, request: Int, action: String?): PendingIntent? =
            context.packageManager.getLaunchIntentForPackage(context.packageName)?.let {
                if (action != null) it.putExtra(EXTRA_ACTION, action)
                PendingIntent.getActivity(
                    context, request, it,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
            }
    }

    /** The colours of the theme chosen in the app, for the phone in light and in dark mode. */
    private class Colors(context: Context, json: JSONObject?, private val views: RemoteViews) {
        private val light = json?.optJSONObject("light")
        private val dark = json?.optJSONObject("dark")
        private val night = context.resources.configuration.uiMode and
            Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES

        private fun color(from: JSONObject?, name: String): Int =
            runCatching { Color.parseColor(from!!.getString(name)) }.getOrDefault(
                when (name) {
                    "surface", "onAccent" -> 0xFF131316.toInt()
                    "soft" -> 0xFF8E8E93.toInt()
                    "track" -> 0xFF27272C.toInt()
                    else -> 0xFFF5F5F7.toInt()
                }
            )

        fun text(id: Int, name: String) = set(id, "setTextColor", name)
        fun image(id: Int, name: String) = set(id, "setColorFilter", name)

        private fun set(id: Int, method: String, name: String) {
            // From Android 12 the phone switches by itself between light and dark.
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                views.setColorInt(id, method, color(light, name), color(dark, name))
            } else {
                views.setInt(id, method, color(if (night) dark else light, name))
            }
        }
    }
}
