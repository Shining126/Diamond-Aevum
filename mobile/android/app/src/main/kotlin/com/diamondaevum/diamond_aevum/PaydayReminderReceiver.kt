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
 * Shows the payday notification. The app hands over the next paydays; only the first one has an
 * alarm, and each notification sets the following one. Android forgets alarms on restart and app
 * update, and clock changes move them, so those broadcasts set it again.
 */
class PaydayReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == ACTION_PAYDAY) showIfDue(context)
        setNextAlarm(context)
    }

    companion object {
        private const val TAG = "DiamondAevum"
        private const val ACTION_PAYDAY = "com.diamondaevum.diamond_aevum.PAYDAY"
        private const val PREFS = "diamond_aevum_payday"
        private const val CHANNEL_ID = "diamond_aevum_payday"
        private const val REQUEST_CODE = 7012

        /** Replaces the plan. [dates] are local days as `yyyy-MM-dd`; none turns reminders off. */
        fun schedule(
            context: Context,
            dates: List<String>,
            hour: Int,
            title: String,
            body: String
        ) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                .putString("dates", dates.sorted().joinToString(","))
                .putInt("hour", hour)
                .putString("title", title)
                .putString("body", body)
                .apply()
            setNextAlarm(context)
        }

        private fun format() = SimpleDateFormat("yyyy-MM-dd", Locale.US)

        /** The first day still to be notified: today counts even if its hour has passed. */
        private fun nextDate(context: Context): String? {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            val today = format().format(Date())
            val lastShown = prefs.getString("lastShown", "").orEmpty()
            return prefs.getString("dates", "").orEmpty()
                .split(",")
                .firstOrNull { it.isNotEmpty() && it >= today && it > lastShown }
        }

        private fun setNextAlarm(context: Context) {
            val alarms = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
            val pending = PendingIntent.getBroadcast(
                context,
                REQUEST_CODE,
                Intent(context, PaydayReminderReceiver::class.java).setAction(ACTION_PAYDAY),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            alarms.cancel(pending)
            val day = nextDate(context)?.let { format().parse(it) } ?: return
            val hour = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getInt("hour", 9)
            val time = Calendar.getInstance().apply {
                timeInMillis = day.time
                set(Calendar.HOUR_OF_DAY, hour)
            }.timeInMillis
            // Inexact: a few minutes do not matter, and no special permission is needed.
            alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, time, pending)
        }

        private fun showIfDue(context: Context) {
            val today = format().format(Date())
            if (nextDate(context) != today) return
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            prefs.edit().putString("lastShown", today).apply()
            try {
                val title = prefs.getString("title", "").orEmpty()
                val body = prefs.getString("body", "").orEmpty()
                val manager =
                    context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
                        ?: return
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    // The channel name is what the phone's settings list.
                    manager.createNotificationChannel(
                        NotificationChannel(
                            CHANNEL_ID,
                            title,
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
                manager.notify(
                    REQUEST_CODE,
                    NotificationCompat.Builder(context, CHANNEL_ID)
                        .setSmallIcon(R.drawable.ic_stat_diamond)
                        .setContentTitle(title)
                        .setContentText(body)
                        .setStyle(NotificationCompat.BigTextStyle().bigText(body))
                        .setAutoCancel(true)
                        .setContentIntent(open)
                        .build()
                )
            } catch (e: Exception) {
                Log.w(TAG, "Payday notification failed: ${e.message}")
            }
        }
    }
}
