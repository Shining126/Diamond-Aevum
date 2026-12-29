package com.diamondaevum.diamond_aevum

import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import androidx.core.app.NotificationCompat
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

/**
 * Shows the payday notification, which can be put off until the evening. The app hands over the
 * next paydays; only the first one has an alarm, and each notification sets the following one.
 * Android forgets alarms on restart and app update, and clock changes move them, so those
 * broadcasts set them again.
 */
class PaydayReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            ACTION_PAYDAY -> showIfDue(context)
            ACTION_EVENING -> showEvening(context)
            ACTION_SNOOZE -> snooze(context)
        }
        setNextAlarm(context)
        setEveningAlarm(context)
    }

    companion object {
        private const val TAG = "DiamondAevum"
        private const val ACTION_PAYDAY = "com.diamondaevum.diamond_aevum.PAYDAY"
        private const val ACTION_EVENING = "com.diamondaevum.diamond_aevum.PAYDAY_EVENING"
        private const val ACTION_SNOOZE = "com.diamondaevum.diamond_aevum.PAYDAY_SNOOZE"
        private const val PREFS = "diamond_aevum_payday"
        private const val CHANNEL_ID = "diamond_aevum_payday"
        private const val REQUEST_CODE = 7012

        private fun prefs(context: Context) =
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

        /** Replaces the plan. [dates] are local days as `yyyy-MM-dd`; none turns reminders off. */
        fun schedule(
            context: Context,
            dates: List<String>,
            hour: Int,
            eveningHour: Int,
            texts: Map<String, String>
        ) {
            prefs(context).edit().apply {
                putString("dates", dates.sorted().joinToString(","))
                putInt("hour", hour)
                putInt("eveningHour", eveningHour)
                for ((key, value) in texts) putString(key, value)
                if (dates.isEmpty()) remove("eveningAt")
                apply()
            }
            setNextAlarm(context)
            setEveningAlarm(context)
        }

        /** Puts today's reminder off until the evening, or by one hour if it is evening already. */
        fun snooze(context: Context) {
            val evening = Calendar.getInstance().apply {
                set(Calendar.HOUR_OF_DAY, prefs(context).getInt("eveningHour", 20))
                set(Calendar.MINUTE, 0)
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
            }.timeInMillis
            val now = System.currentTimeMillis()
            prefs(context).edit()
                .putLong("eveningAt", if (evening > now) evening else now + 60 * 60 * 1000L)
                .apply()
            manager(context)?.cancel(REQUEST_CODE)
            setEveningAlarm(context)
        }

        fun cancelSnooze(context: Context) {
            prefs(context).edit().remove("eveningAt").apply()
            manager(context)?.cancel(REQUEST_CODE)
            setEveningAlarm(context)
        }

        fun isSnoozed(context: Context): Boolean = prefs(context).getLong("eveningAt", 0L) > 0L

        private fun manager(context: Context) =
            context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager

        private fun format() = SimpleDateFormat("yyyy-MM-dd", Locale.US)

        /** The first day still to be notified: today counts even if its hour has passed. */
        private fun nextDate(context: Context): String? {
            val today = format().format(Date())
            val lastShown = prefs(context).getString("lastShown", "").orEmpty()
            return prefs(context).getString("dates", "").orEmpty()
                .split(",")
                .firstOrNull { it.isNotEmpty() && it >= today && it > lastShown }
        }

        private fun broadcast(context: Context, action: String) = PendingIntent.getBroadcast(
            context,
            REQUEST_CODE,
            Intent(context, PaydayReminderReceiver::class.java).setAction(action),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        // Inexact: a few minutes do not matter, and no special permission is needed.
        private fun setAlarm(context: Context, action: String, time: Long?) {
            val alarms = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
            val pending = broadcast(context, action)
            alarms.cancel(pending)
            if (time != null) alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, time, pending)
        }

        private fun setNextAlarm(context: Context) {
            val time = nextDate(context)?.let { format().parse(it) }?.let { day ->
                Calendar.getInstance().apply {
                    timeInMillis = day.time
                    set(Calendar.HOUR_OF_DAY, prefs(context).getInt("hour", 9))
                }.timeInMillis
            }
            setAlarm(context, ACTION_PAYDAY, time)
        }

        private fun setEveningAlarm(context: Context) {
            val at = prefs(context).getLong("eveningAt", 0L)
            // Left over from a day the phone spent switched off: too late to be useful.
            val stale = at > 0L && System.currentTimeMillis() - at > 12 * 60 * 60 * 1000L
            if (stale) prefs(context).edit().remove("eveningAt").apply()
            setAlarm(context, ACTION_EVENING, if (at > 0L && !stale) at else null)
        }

        private fun showIfDue(context: Context) {
            val today = format().format(Date())
            if (nextDate(context) != today) return
            prefs(context).edit().putString("lastShown", today).apply()
            show(context, "title", "body", canSnooze = true)
        }

        private fun showEvening(context: Context) {
            if (!isSnoozed(context)) return
            prefs(context).edit().remove("eveningAt").apply()
            show(context, "eveningTitle", "eveningBody", canSnooze = false)
        }

        private fun show(
            context: Context,
            titleKey: String,
            bodyKey: String,
            canSnooze: Boolean
        ) {
            try {
                val prefs = prefs(context)
                val title = prefs.getString(titleKey, "").orEmpty()
                val body = prefs.getString(bodyKey, "").orEmpty()
                val manager = manager(context) ?: return
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    // The channel name is what the phone's settings list.
                    manager.createNotificationChannel(
                        NotificationChannel(
                            CHANNEL_ID,
                            prefs.getString("title", "").orEmpty(),
                            NotificationManager.IMPORTANCE_DEFAULT
                        )
                    )
                }
                val open = PendingIntent.getActivity(
                    context,
                    REQUEST_CODE,
                    Intent(context, MainActivity::class.java)
                        .setFlags(
                            Intent.FLAG_ACTIVITY_NEW_TASK or
                                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                                Intent.FLAG_ACTIVITY_CLEAR_TOP
                        ),
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
                val builder = NotificationCompat.Builder(context, CHANNEL_ID)
                    .setSmallIcon(R.drawable.ic_stat_diamond)
                    .setContentTitle(title)
                    .setContentText(body)
                    .setStyle(NotificationCompat.BigTextStyle().bigText(body))
                    .setAutoCancel(true)
                    .setContentIntent(open)
                val snoozeLabel = prefs.getString("snoozeLabel", "").orEmpty()
                if (canSnooze && snoozeLabel.isNotEmpty()) {
                    builder.addAction(0, snoozeLabel, broadcast(context, ACTION_SNOOZE))
                }
                manager.notify(REQUEST_CODE, builder.build())
            } catch (e: Exception) {
                Log.w(TAG, "Payday notification failed: ${e.message}")
            }
        }
    }
}
