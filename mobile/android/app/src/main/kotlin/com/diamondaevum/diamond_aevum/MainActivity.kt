package com.diamondaevum.diamond_aevum

import android.media.AudioAttributes
import android.os.VibrationAttributes
import android.os.VibrationEffect
import android.os.Vibrator
import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.provider.CalendarContract
import java.util.TimeZone
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.ColorMatrix
import android.graphics.ColorMatrixColorFilter
import android.graphics.Matrix
import android.graphics.Paint
import android.media.ExifInterface
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import androidx.core.app.NotificationCompat
import com.google.android.gms.tasks.Tasks
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.latin.TextRecognizerOptions
import java.io.ByteArrayOutputStream
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.hardware.biometrics.BiometricManager
import android.hardware.biometrics.BiometricPrompt
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.provider.MediaStore
import android.provider.OpenableColumns
import android.provider.Settings
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import android.util.Log
import android.view.WindowManager
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec
import kotlin.math.sqrt

/**
 * Main Android activity hosting the Flutter engine and native platform channels:
 * - `diamond_aevum/notifications`: Runtime notification authorization and local notifications.
 * - `diamond_aevum/permissions`: Camera, media gallery, and OS settings deep links.
 * - `diamond_aevum/security`: BiometricPrompt, accelerometer shake detection, FLAG_SECURE privacy shield,
 *   and hardware-backed Android Keystore (AES-256-GCM) secret storage.
 * - `diamond_aevum/files`: SAF document export/import, gallery/camera image capture, APK installer,
 *   and offline on-device ML Kit receipt OCR.
 * - `diamond_aevum/calendar`: Two-way device calendar sync via Android CalendarContract.
 */
class MainActivity : FlutterActivity(), SensorEventListener {
    companion object {
        private const val TAG = "DiamondAevum"
        private const val ANDROID_KEYSTORE = "AndroidKeyStore"
        private const val MASTER_KEY_ALIAS = "diamond_aevum_master_key_v1"
        private const val SECURE_PREFS_NAME = "diamond_aevum_secure_store"
        private const val MAX_IMPORT_FILE_BYTES = 20 * 1024 * 1024L
        private const val CHANNEL_NOTIFICATIONS = "diamond_aevum/notifications"
        private const val CHANNEL_HAPTICS = "diamond_aevum/haptics"
        private const val CHANNEL_PERMISSIONS = "diamond_aevum/permissions"
        private const val CHANNEL_SECURITY = "diamond_aevum/security"
        private const val CHANNEL_FILES = "diamond_aevum/files"
        private const val CHANNEL_CALENDAR = "diamond_aevum/calendar"
        private const val CHANNEL_WIDGET = "diamond_aevum/widget"

        private const val REQ_POST_NOTIFICATIONS = 4021
        private const val REQ_CREATE_DOCUMENT = 4022
        private const val REQ_OPEN_DOCUMENT = 4023
        private const val REQ_PICK_IMAGE = 4024
        private const val REQ_CAMERA_PERMISSION = 4025
        private const val REQ_GALLERY_PERMISSION = 4026
        private const val REQ_TAKE_PHOTO = 4027
        private const val REQ_CALENDAR_PERMISSION = 4028
    }

    private data class BiometricState(
        val supported: Boolean,
        val available: Boolean,
        val enrolled: Boolean,
        val biometryType: String,
        val statusLabel: String
    )

    private var securityChannel: MethodChannel? = null
    private var widgetChannel: MethodChannel? = null
    private var sensorManager: SensorManager? = null
    private var accelerometer: Sensor? = null
    private var lastShakeTimeMs: Long = 0L

    private var pendingNotificationResult: MethodChannel.Result? = null
    private var pendingCameraPermResult: MethodChannel.Result? = null
    private var pendingGalleryPermResult: MethodChannel.Result? = null
    private var pendingCalendarPermResult: MethodChannel.Result? = null
    private var pendingExportResult: MethodChannel.Result? = null
    private var pendingExportBytes: ByteArray? = null
    private var pendingImportResult: MethodChannel.Result? = null
    private var pendingGalleryResult: MethodChannel.Result? = null
    private var pendingCameraPhotoResult: MethodChannel.Result? = null
    private var pendingCameraPhotoPath: String? = null

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (intent.hasExtra(AvailabilityWidget.EXTRA_ACTION)) {
            widgetChannel?.invokeMethod("action", null)
        }
    }

    /** What was pressed on the widget, only once and not when reopened from the recent apps. */
    private fun takeWidgetAction(): String? {
        val opened = intent ?: return null
        val action = opened.getStringExtra(AvailabilityWidget.EXTRA_ACTION)
        opened.removeExtra(AvailabilityWidget.EXTRA_ACTION)
        val reopened = opened.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        return if (reopened) null else action
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        sensorManager = getSystemService(Context.SENSOR_SERVICE) as? SensorManager
        accelerometer = sensorManager?.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)

        // 1. Notifications
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_NOTIFICATIONS)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getStatus" -> result.success(areNotificationsAllowed())
                    "showLocalNotification" -> {
                        val title = call.argument<String>("title") ?: "Diamond-Aevum"
                        val body = call.argument<String>("body") ?: ""
                        showLocalNotification(title, body)
                        result.success(true)
                    }
                    "schedulePaydayReminders" -> {
                        PaydayReminderReceiver.schedule(
                            this,
                            call.argument<List<String>>("dates") ?: emptyList(),
                            call.argument<Int>("hour") ?: 9,
                            call.argument<Int>("eveningHour") ?: 20,
                            call.argument<Map<String, String>>("texts") ?: emptyMap()
                        )
                        result.success(true)
                    }
                    "snoozePaydayReminder" -> {
                        PaydayReminderReceiver.snooze(this)
                        result.success(true)
                    }
                    "cancelPaydaySnooze" -> {
                        PaydayReminderReceiver.cancelSnooze(this)
                        result.success(true)
                    }
                    "isPaydaySnoozed" -> result.success(PaydayReminderReceiver.isSnoozed(this))
                    "requestPermission" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                            if (ContextCompat.checkSelfPermission(
                                    this,
                                    Manifest.permission.POST_NOTIFICATIONS
                                ) == PackageManager.PERMISSION_GRANTED
                            ) {
                                result.success(true)
                            } else {
                                pendingNotificationResult?.success(false)
                                pendingNotificationResult = result
                                ActivityCompat.requestPermissions(
                                    this,
                                    arrayOf(Manifest.permission.POST_NOTIFICATIONS),
                                    REQ_POST_NOTIFICATIONS
                                )
                            }
                        } else {
                            result.success(NotificationManagerCompat.from(this).areNotificationsEnabled())
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        // 2. Camera & Gallery Permissions
        widgetChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_WIDGET)
            .apply {
                setMethodCallHandler { call, result ->
                    when (call.method) {
                        "update" -> {
                            AvailabilityWidget.update(
                                this@MainActivity, call.argument<String>("data") ?: ""
                            )
                            result.success(null)
                        }
                        "takeAction" -> result.success(takeWidgetAction())
                        else -> result.notImplemented()
                    }
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_HAPTICS)
            .setMethodCallHandler { call, result ->
                if (call.method == "pulse") {
                    result.success(vibratePulse(call.argument<Double>("strength") ?: 0.5))
                } else {
                    result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_PERMISSIONS)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getCameraStatus" -> result.success(isCameraGranted())
                    "requestCameraPermission" -> {
                        if (isCameraGranted()) {
                            result.success(true)
                        } else {
                            pendingCameraPermResult?.success(false)
                            pendingCameraPermResult = result
                            ActivityCompat.requestPermissions(
                                this,
                                arrayOf(Manifest.permission.CAMERA),
                                REQ_CAMERA_PERMISSION
                            )
                        }
                    }
                    "getGalleryStatus" -> result.success(isGalleryGranted())
                    "requestGalleryPermission" -> {
                        if (isGalleryGranted()) {
                            result.success(true)
                        } else {
                            pendingGalleryPermResult?.success(false)
                            pendingGalleryPermResult = result
                            val perms = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                                arrayOf(
                                    Manifest.permission.READ_MEDIA_IMAGES,
                                    Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED
                                )
                            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                                arrayOf(Manifest.permission.READ_MEDIA_IMAGES)
                            } else {
                                arrayOf(Manifest.permission.READ_EXTERNAL_STORAGE)
                            }
                            ActivityCompat.requestPermissions(
                                this,
                                perms,
                                REQ_GALLERY_PERMISSION
                            )
                        }
                    }
                    "openNotificationSettings" -> {
                        try {
                            val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).apply {
                                    putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                                }
                            } else {
                                Intent(
                                    Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                                    Uri.fromParts("package", packageName, null)
                                )
                            }
                            startActivity(intent)
                            result.success(true)
                        } catch (_: Exception) {
                            result.success(false)
                        }
                    }
                    "openAppSettings" -> {
                        try {
                            val intent = Intent(
                                Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                                Uri.fromParts("package", packageName, null)
                            )
                            startActivity(intent)
                            result.success(true)
                        } catch (_: Exception) {
                            result.success(false)
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        // 3. Security (Biometrics + Shake detection)
        val secCh = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_SECURITY)
        secCh.setMethodCallHandler { call, result ->
            when (call.method) {
                "getCapabilities" -> {
                    val state = inspectBiometrics()
                    Log.d(
                        TAG,
                        "Biometrics: supported=${state.supported}, available=${state.available}, enrolled=${state.enrolled}, type=${state.biometryType}, status=${state.statusLabel}"
                    )
                    result.success(
                        mapOf(
                            "biometricsSupported" to state.supported,
                            "biometricsAvailable" to state.available,
                            "biometricsEnrolled" to state.enrolled,
                            "biometryType" to state.biometryType,
                            "biometricStatus" to state.statusLabel,
                            "shakeSupported" to (accelerometer != null)
                        )
                    )
                }
                "authenticate" -> {
                    val reason = call.argument<String>("reason") ?: "Unlock Diamond-Aevum"
                    val cancelLabel = call.argument<String>("cancelLabel") ?: "Cancel"
                    authenticateBiometric(reason, cancelLabel, result)
                }
                "setPrivacyShieldEnabled" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    runOnUiThread {
                        if (enabled) {
                            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        } else {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        }
                    }
                    result.success(null)
                }
                "readSecureValue" -> {
                    val key = call.argument<String>("key")
                    if (key.isNullOrBlank()) {
                        result.success(null)
                    } else {
                        result.success(readKeystoreSecret(key))
                    }
                }
                "writeSecureValue" -> {
                    val key = call.argument<String>("key")
                    val value = call.argument<String>("value")
                    if (key.isNullOrBlank() || value == null) {
                        result.success(false)
                    } else {
                        result.success(writeKeystoreSecret(key, value))
                    }
                }
                "deleteSecureValue" -> {
                    val key = call.argument<String>("key")
                    if (key.isNullOrBlank()) {
                        result.success(false)
                    } else {
                        result.success(deleteKeystoreSecret(key))
                    }
                }
                else -> result.notImplemented()
            }
        }
        securityChannel = secCh

        // 4. Files (SAF export/import + Gallery image picker + Camera photo capture)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_FILES)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getAppDocumentsDir" -> result.success(filesDir.absolutePath)
                    "getAppCacheDir" -> result.success(cacheDir.absolutePath)
                    "getAndroidVersion" -> result.success(Build.VERSION.RELEASE)
                    "openExternalUrl" -> {
                        val url = call.argument<String>("url")
                        if (url.isNullOrBlank()) {
                            result.success(false)
                        } else {
                            try {
                                val parsedUri = Uri.parse(url.trim())
                                // Allow strictly HTTPS external links to block unsafe URI schemes.
                                if (parsedUri.scheme?.lowercase() != "https" || parsedUri.host.isNullOrBlank()) {
                                    Log.w(TAG, "Blocked non-HTTPS external URL")
                                    result.success(false)
                                    return@setMethodCallHandler
                                }
                                val intent = Intent(Intent.ACTION_VIEW, parsedUri).apply {
                                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                                }
                                startActivity(intent)
                                result.success(true)
                            } catch (e: Exception) {
                                Log.e(TAG, "openExternalUrl failed: ${e.message}", e)
                                result.success(false)
                            }
                        }
                    }
                    "writeEmail" -> {
                        // SENDTO with mailto: only mail apps answer.
                        val email = Intent(
                            Intent.ACTION_SENDTO,
                            Uri.fromParts("mailto", call.argument<String>("address") ?: "", null)
                        ).putExtra(Intent.EXTRA_SUBJECT, call.argument<String>("subject") ?: "")
                        result.success(runCatching { startActivity(email) }.isSuccess)
                    }
                    "prepareReceiptImage" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrBlank()) {
                            result.success(null)
                        } else {
                            Thread {
                                val prepared = prepareReceiptJpegBytes(path)
                                runOnUiThread {
                                    result.success(prepared)
                                }
                            }.start()
                        }
                    }
                    "recognizeReceiptOcr" -> {
                        val path = call.argument<String>("path")
                        val enhance = call.argument<Boolean>("enhance") ?: true
                        if (path.isNullOrBlank()) {
                            result.success(null)
                        } else {
                            Thread {
                                val ocrPayload = recognizeReceiptWithAndroidOcr(path, enhance)
                                runOnUiThread {
                                    result.success(ocrPayload)
                                }
                            }.start()
                        }
                    }
                    "installApk" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrBlank()) {
                            result.success("invalid_path")
                            return@setMethodCallHandler
                        }
                        val apkFile = File(path)
                        val allowedUpdatesDir = File(cacheDir, "updates")
                        val isScopedToUpdatesDir = try {
                            apkFile.canonicalPath.startsWith(
                                allowedUpdatesDir.canonicalPath + File.separator
                            )
                        } catch (_: Exception) {
                            false
                        }
                        if (!isScopedToUpdatesDir || !apkFile.exists() || apkFile.length() <= 0L) {
                            result.success("missing_file")
                            return@setMethodCallHandler
                        }
                        try {
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
                                !packageManager.canRequestPackageInstalls()
                            ) {
                                val permIntent = Intent(
                                    Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                    Uri.parse("package:$packageName")
                                )
                                startActivity(permIntent)
                                result.success("needs_permission")
                                return@setMethodCallHandler
                            }
                            val apkUri = FileProvider.getUriForFile(
                                this,
                                "$packageName.fileprovider",
                                apkFile
                            )
                            val installIntent = Intent(Intent.ACTION_VIEW).apply {
                                setDataAndType(apkUri, "application/vnd.android.package-archive")
                                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            }
                            startActivity(installIntent)
                            result.success("started")
                        } catch (e: Exception) {
                            Log.e(TAG, "installApk failed: ${e.message}", e)
                            result.success("error:${e.message}")
                        }
                    }
                    "exportFile" -> {
                        val fileName = call.argument<String>("fileName") ?: "diamond_aevum_export.csv"
                        val mimeType = call.argument<String>("mimeType") ?: "text/csv"
                        val bytes = call.argument<ByteArray>("bytes")
                        if (bytes == null) {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                        pendingExportResult?.success(false)
                        pendingExportResult = result
                        pendingExportBytes = bytes
                        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = mimeType
                            putExtra(Intent.EXTRA_TITLE, fileName)
                        }
                        try {
                            startActivityForResult(intent, REQ_CREATE_DOCUMENT)
                        } catch (e: Exception) {
                            Log.e(TAG, "exportFile failed: ${e.message}", e)
                            pendingExportResult = null
                            pendingExportBytes = null
                            result.success(false)
                        }
                    }
                    "pickImportFile" -> {
                        pendingImportResult?.success(null)
                        pendingImportResult = result
                        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = "*/*"
                            putExtra(
                                Intent.EXTRA_MIME_TYPES,
                                arrayOf(
                                    "text/csv",
                                    "text/comma-separated-values",
                                    "text/tab-separated-values",
                                    "text/plain",
                                    "text/html",
                                    "application/csv",
                                    "application/vnd.ms-excel",
                                    "application/vnd.oasis.opendocument.spreadsheet",
                                    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
                                    "application/zip",
                                    // What many file managers say of a CSV they do not know.
                                    "application/octet-stream"
                                )
                            )
                        }
                        try {
                            startActivityForResult(intent, REQ_OPEN_DOCUMENT)
                        } catch (e: Exception) {
                            Log.e(TAG, "pickImportFile failed: ${e.message}", e)
                            pendingImportResult = null
                            result.success(null)
                        }
                    }
                    "pickGalleryImage" -> {
                        pendingGalleryResult?.success(null)
                        pendingGalleryResult = result
                        val intent = Intent(Intent.ACTION_GET_CONTENT).apply {
                            type = "image/*"
                            addCategory(Intent.CATEGORY_OPENABLE)
                        }
                        try {
                            startActivityForResult(intent, REQ_PICK_IMAGE)
                        } catch (e: Exception) {
                            Log.e(TAG, "pickGalleryImage failed: ${e.message}", e)
                            pendingGalleryResult = null
                            result.success(null)
                        }
                    }
                    "takeCameraPhoto" -> {
                        pendingCameraPhotoResult?.success(null)
                        pendingCameraPhotoResult = null
                        pendingCameraPhotoPath = null
                        try {
                            val photosDir = File(cacheDir, "camera_photos")
                            if (!photosDir.exists()) photosDir.mkdirs()
                            val outFile = File(photosDir, "camera_avatar_${System.currentTimeMillis()}.jpg")
                            val photoUri = FileProvider.getUriForFile(
                                this,
                                "$packageName.fileprovider",
                                outFile
                            )
                            val intent = Intent(MediaStore.ACTION_IMAGE_CAPTURE).apply {
                                putExtra(MediaStore.EXTRA_OUTPUT, photoUri)
                                clipData = ClipData.newRawUri("", photoUri)
                                addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
                                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                            }
                            val handlers = packageManager.queryIntentActivities(
                                intent,
                                PackageManager.MATCH_DEFAULT_ONLY
                            )
                            for (resolveInfo in handlers) {
                                grantUriPermission(
                                    resolveInfo.activityInfo.packageName,
                                    photoUri,
                                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                                        Intent.FLAG_GRANT_READ_URI_PERMISSION
                                )
                            }
                            pendingCameraPhotoResult = result
                            pendingCameraPhotoPath = outFile.absolutePath
                            startActivityForResult(intent, REQ_TAKE_PHOTO)
                        } catch (e: Exception) {
                            Log.e(TAG, "takeCameraPhoto failed: ${e.message}", e)
                            pendingCameraPhotoResult = null
                            pendingCameraPhotoPath = null
                            result.error("CAMERA_ERROR", e.message ?: "Unable to open camera", null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        // 5. Native Device Calendar (CalendarContract — Google, Outlook, Exchange, CalDAV)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_CALENDAR)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getPermissionStatus" -> result.success(isCalendarGranted())
                    "requestPermission" -> {
                        if (isCalendarGranted()) {
                            result.success(true)
                        } else {
                            pendingCalendarPermResult?.success(false)
                            pendingCalendarPermResult = result
                            ActivityCompat.requestPermissions(
                                this,
                                arrayOf(
                                    Manifest.permission.READ_CALENDAR,
                                    Manifest.permission.WRITE_CALENDAR
                                ),
                                REQ_CALENDAR_PERMISSION
                            )
                        }
                    }
                    "listCalendars" -> {
                        if (!isCalendarGranted()) {
                            result.success(emptyList<Map<String, Any>>())
                        } else {
                            Thread {
                                val list = listDeviceCalendars()
                                runOnUiThread { result.success(list) }
                            }.start()
                        }
                    }
                    "getEvents" -> {
                        if (!isCalendarGranted()) {
                            result.success(emptyList<Map<String, Any>>())
                        } else {
                            val calIds = call.argument<List<String>>("calendarIds") ?: emptyList()
                            val startMs = (call.argument<Number>("startMs") ?: 0L).toLong()
                            val endMs = (call.argument<Number>("endMs") ?: 0L).toLong()
                            Thread {
                                val events = queryDeviceCalendarEvents(calIds, startMs, endMs)
                                runOnUiThread { result.success(events) }
                            }.start()
                        }
                    }
                    "createEvent" -> {
                        if (!isCalendarGranted()) {
                            result.success(null)
                        } else {
                            val calId = call.argument<String>("calendarId") ?: ""
                            val title = call.argument<String>("title") ?: ""
                            val startMs = (call.argument<Number>("startMs") ?: 0L).toLong()
                            val endMs = (call.argument<Number>("endMs") ?: 0L).toLong()
                            val allDay = call.argument<Boolean>("allDay") ?: false
                            val reminder = call.argument<Number>("reminderMinutes")?.toInt()
                            val notes = call.argument<String>("notes")
                            Thread {
                                val createdId = createDeviceCalendarEvent(calId, title, startMs, endMs, allDay, reminder, notes)
                                runOnUiThread { result.success(createdId) }
                            }.start()
                        }
                    }
                    "updateEvent" -> {
                        if (!isCalendarGranted()) {
                            result.success(false)
                        } else {
                            val eventId = call.argument<String>("eventId") ?: ""
                            val title = call.argument<String>("title") ?: ""
                            val startMs = (call.argument<Number>("startMs") ?: 0L).toLong()
                            val endMs = (call.argument<Number>("endMs") ?: 0L).toLong()
                            val allDay = call.argument<Boolean>("allDay") ?: false
                            Thread {
                                val ok = updateDeviceCalendarEvent(eventId, title, startMs, endMs, allDay)
                                runOnUiThread { result.success(ok) }
                            }.start()
                        }
                    }
                    "deleteEvent" -> {
                        if (!isCalendarGranted()) {
                            result.success(false)
                        } else {
                            val eventId = call.argument<String>("eventId") ?: ""
                            Thread {
                                val ok = deleteDeviceCalendarEvent(eventId)
                                runOnUiThread { result.success(ok) }
                            }.start()
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onResume() {
        super.onResume()
        accelerometer?.let { sensor ->
            sensorManager?.registerListener(this, sensor, SensorManager.SENSOR_DELAY_UI)
        }
    }

    override fun onPause() {
        super.onPause()
        sensorManager?.unregisterListener(this)
    }

    override fun onSensorChanged(event: SensorEvent?) {
        if (event?.sensor?.type != Sensor.TYPE_ACCELEROMETER) return
        val gx = event.values[0] / SensorManager.GRAVITY_EARTH
        val gy = event.values[1] / SensorManager.GRAVITY_EARTH
        val gz = event.values[2] / SensorManager.GRAVITY_EARTH
        val gForce = sqrt((gx * gx + gy * gy + gz * gz).toDouble())
        if (gForce > 2.35) {
            val now = System.currentTimeMillis()
            // Counted from the last strong movement: one long shake is one shake.
            val startsNow = now - lastShakeTimeMs > 950L
            lastShakeTimeMs = now
            if (startsNow) {
                runOnUiThread {
                    securityChannel?.invokeMethod("onShake", null)
                }
            }
        }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    private fun areNotificationsAllowed(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.POST_NOTIFICATIONS
            ) == PackageManager.PERMISSION_GRANTED
        } else {
            NotificationManagerCompat.from(this).areNotificationsEnabled()
        }
    }

    private fun isCameraGranted(): Boolean {
        return ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.CAMERA
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun isGalleryGranted(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.READ_MEDIA_IMAGES
            ) == PackageManager.PERMISSION_GRANTED ||
                ContextCompat.checkSelfPermission(
                    this,
                    Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED
                ) == PackageManager.PERMISSION_GRANTED
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.READ_MEDIA_IMAGES
            ) == PackageManager.PERMISSION_GRANTED
        } else {
            ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.READ_EXTERNAL_STORAGE
            ) == PackageManager.PERMISSION_GRANTED
        }
    }

    private fun inspectBiometrics(): BiometricState {
        val hasFpFeature = packageManager.hasSystemFeature(PackageManager.FEATURE_FINGERPRINT)
        val hasFaceFeature = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            packageManager.hasSystemFeature(PackageManager.FEATURE_FACE)
        } else {
            false
        }
        val preferredType = when {
            hasFpFeature && !hasFaceFeature -> "fingerprint"
            hasFpFeature || hasFaceFeature -> "biometric"
            else -> "biometric"
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val bm = getSystemService(BiometricManager::class.java)
            val status = bm?.canAuthenticate(
                BiometricManager.Authenticators.BIOMETRIC_STRONG or
                    BiometricManager.Authenticators.BIOMETRIC_WEAK
            ) ?: BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE

            return when (status) {
                BiometricManager.BIOMETRIC_SUCCESS -> BiometricState(
                    supported = true,
                    available = true,
                    enrolled = true,
                    biometryType = preferredType,
                    statusLabel = "BIOMETRIC_SUCCESS"
                )
                BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED -> BiometricState(
                    supported = true,
                    available = false,
                    enrolled = false,
                    biometryType = preferredType,
                    statusLabel = "BIOMETRIC_ERROR_NONE_ENROLLED"
                )
                BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE -> BiometricState(
                    supported = true,
                    available = false,
                    enrolled = false,
                    biometryType = preferredType,
                    statusLabel = "BIOMETRIC_ERROR_HW_UNAVAILABLE"
                )
                BiometricManager.BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED -> BiometricState(
                    supported = true,
                    available = false,
                    enrolled = false,
                    biometryType = preferredType,
                    statusLabel = "BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED"
                )
                else -> {
                    val hwFallback = hasFpFeature || hasFaceFeature
                    BiometricState(
                        supported = hwFallback,
                        available = false,
                        enrolled = false,
                        biometryType = if (hwFallback) preferredType else "none",
                        statusLabel = "BIOMETRIC_STATUS_$status"
                    )
                }
            }
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val bm = getSystemService(BiometricManager::class.java)
            @Suppress("DEPRECATION")
            val status = bm?.canAuthenticate() ?: BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE
            return when (status) {
                BiometricManager.BIOMETRIC_SUCCESS -> BiometricState(
                    supported = true,
                    available = true,
                    enrolled = true,
                    biometryType = preferredType,
                    statusLabel = "BIOMETRIC_SUCCESS_Q"
                )
                BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED -> BiometricState(
                    supported = true,
                    available = false,
                    enrolled = false,
                    biometryType = preferredType,
                    statusLabel = "BIOMETRIC_ERROR_NONE_ENROLLED_Q"
                )
                else -> BiometricState(
                    supported = hasFpFeature || hasFaceFeature,
                    available = false,
                    enrolled = false,
                    biometryType = if (hasFpFeature || hasFaceFeature) preferredType else "none",
                    statusLabel = "BIOMETRIC_Q_$status"
                )
            }
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            return BiometricState(
                supported = hasFpFeature,
                available = hasFpFeature,
                enrolled = hasFpFeature,
                biometryType = if (hasFpFeature) "fingerprint" else "none",
                statusLabel = if (hasFpFeature) "API28_FINGERPRINT" else "API28_NO_HW"
            )
        }
        return BiometricState(
            supported = false,
            available = false,
            enrolled = false,
            biometryType = "none",
            statusLabel = "UNSUPPORTED_SDK"
        )
    }

    private fun authenticateBiometric(
        reason: String,
        cancelLabel: String,
        result: MethodChannel.Result
    ) {
        val state = inspectBiometrics()
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P || !state.available) {
            Log.w(TAG, "authenticateBiometric aborted: ${state.statusLabel}")
            result.success(false)
            return
        }
        var responded = false
        try {
            val builder = BiometricPrompt.Builder(this)
                .setTitle("Diamond-Aevum")
                .setDescription(reason)
                .setNegativeButton(cancelLabel, mainExecutor) { _, _ ->
                    if (!responded) {
                        responded = true
                        result.success(false)
                    }
                }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                builder.setAllowedAuthenticators(
                    BiometricManager.Authenticators.BIOMETRIC_STRONG or
                        BiometricManager.Authenticators.BIOMETRIC_WEAK
                )
            }
            val prompt = builder.build()

            prompt.authenticate(
                CancellationSignal(),
                mainExecutor,
                object : BiometricPrompt.AuthenticationCallback() {
                    override fun onAuthenticationSucceeded(authResult: BiometricPrompt.AuthenticationResult?) {
                        if (!responded) {
                            responded = true
                            result.success(true)
                        }
                    }

                    override fun onAuthenticationError(errorCode: Int, errString: CharSequence?) {
                        Log.w(TAG, "BiometricPrompt error ($errorCode): $errString")
                        if (!responded) {
                            responded = true
                            result.success(false)
                        }
                    }
                }
            )
        } catch (e: Exception) {
            Log.e(TAG, "authenticateBiometric exception: ${e.message}", e)
            if (!responded) {
                responded = true
                result.success(false)
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        when (requestCode) {
            REQ_POST_NOTIFICATIONS -> {
                val granted =
                    grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
                pendingNotificationResult?.success(granted)
                pendingNotificationResult = null
            }
            REQ_CAMERA_PERMISSION -> {
                val granted = isCameraGranted()
                pendingCameraPermResult?.success(granted)
                pendingCameraPermResult = null
            }
            REQ_GALLERY_PERMISSION -> {
                val granted = isGalleryGranted()
                pendingGalleryPermResult?.success(granted)
                pendingGalleryPermResult = null
            }
            REQ_CALENDAR_PERMISSION -> {
                val granted = isCalendarGranted()
                pendingCalendarPermResult?.success(granted)
                pendingCalendarPermResult = null
            }
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        when (requestCode) {
            REQ_CREATE_DOCUMENT -> {
                val res = pendingExportResult
                val bytes = pendingExportBytes
                pendingExportResult = null
                pendingExportBytes = null
                val uri = data?.data
                if (resultCode == Activity.RESULT_OK && uri != null && bytes != null) {
                    try {
                        contentResolver.openOutputStream(uri)?.use { out ->
                            out.write(bytes)
                            out.flush()
                        }
                        res?.success(true)
                    } catch (e: Exception) {
                        Log.e(TAG, "REQ_CREATE_DOCUMENT write failed: ${e.message}", e)
                        res?.success(false)
                    }
                } else {
                    res?.success(false)
                }
            }

            REQ_OPEN_DOCUMENT -> {
                val res = pendingImportResult
                pendingImportResult = null
                val uri = data?.data
                if (resultCode == Activity.RESULT_OK && uri != null) {
                    try {
                        val name = queryFileName(uri) ?: "import.csv"
                        val bytes = readBoundedBytes(uri, MAX_IMPORT_FILE_BYTES)
                        // Without bytes, the app explains that the file is too large.
                        res?.success(mapOf("name" to name, "bytes" to (bytes ?: ByteArray(0))))
                    } catch (e: Exception) {
                        Log.e(TAG, "REQ_OPEN_DOCUMENT read failed: ${e.message}", e)
                        res?.success(null)
                    }
                } else {
                    res?.success(null)
                }
            }

            REQ_PICK_IMAGE -> {
                val res = pendingGalleryResult
                pendingGalleryResult = null
                val uri = data?.data
                if (resultCode == Activity.RESULT_OK && uri != null) {
                    try {
                        val tmpFile = File(cacheDir, "picked_avatar_${System.currentTimeMillis()}.img")
                        contentResolver.openInputStream(uri)?.use { input ->
                            tmpFile.outputStream().use { output ->
                                input.copyTo(output)
                            }
                        }
                        res?.success(tmpFile.absolutePath)
                    } catch (e: Exception) {
                        Log.e(TAG, "REQ_PICK_IMAGE copy failed: ${e.message}", e)
                        res?.success(null)
                    }
                } else {
                    res?.success(null)
                }
            }

            REQ_TAKE_PHOTO -> {
                val res = pendingCameraPhotoResult
                val path = pendingCameraPhotoPath
                pendingCameraPhotoResult = null
                pendingCameraPhotoPath = null
                if (resultCode == Activity.RESULT_OK && path != null) {
                    val outFile = File(path)
                    if (outFile.exists() && outFile.length() > 0L) {
                        res?.success(path)
                    } else {
                        @Suppress("DEPRECATION")
                        val bmp = data?.extras?.get("data") as? Bitmap
                        if (bmp != null) {
                            try {
                                outFile.outputStream().use { out ->
                                    bmp.compress(Bitmap.CompressFormat.JPEG, 92, out)
                                }
                                res?.success(outFile.absolutePath)
                            } catch (e: Exception) {
                                Log.e(TAG, "REQ_TAKE_PHOTO bitmap fallback failed: ${e.message}", e)
                                res?.success(null)
                            }
                        } else {
                            Log.w(TAG, "REQ_TAKE_PHOTO returned RESULT_OK but empty file")
                            res?.success(null)
                        }
                    }
                } else {
                    res?.success(null)
                }
            }
        }
    }

    private fun showLocalNotification(title: String, body: String) {
        try {
            val channelId = "diamond_aevum_receipts"
            val nm = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager ?: return
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                val channel = NotificationChannel(
                    channelId,
                    "Diamond-Aevum",
                    NotificationManager.IMPORTANCE_HIGH
                )
                nm.createNotificationChannel(channel)
            }
            val launchIntent = Intent(this, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
            }
            val pendingFlags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            } else {
                PendingIntent.FLAG_UPDATE_CURRENT
            }
            val pi = PendingIntent.getActivity(this, 7011, launchIntent, pendingFlags)
            val notif = NotificationCompat.Builder(this, channelId)
                .setSmallIcon(R.drawable.ic_stat_diamond)
                .setContentTitle(title)
                .setContentText(body)
                .setStyle(NotificationCompat.BigTextStyle().bigText(body))
                .setAutoCancel(true)
                .setPriority(NotificationCompat.PRIORITY_HIGH)
                .setContentIntent(pi)
                .build()
            nm.notify(7011, notif)
        } catch (e: Exception) {
            Log.w(TAG, "showLocalNotification failed: ${e.message}")
        }
    }

    private fun decodeUprightReceiptBitmap(path: String, maxSide: Int): Bitmap? {
        val file = File(path)
        if (!file.exists() || file.length() <= 0L) return null

        var rotationDeg = 0f
        try {
            val exif = ExifInterface(path)
            rotationDeg = when (
                exif.getAttributeInt(
                    ExifInterface.TAG_ORIENTATION,
                    ExifInterface.ORIENTATION_NORMAL
                )
            ) {
                ExifInterface.ORIENTATION_ROTATE_90 -> 90f
                ExifInterface.ORIENTATION_ROTATE_180 -> 180f
                ExifInterface.ORIENTATION_ROTATE_270 -> 270f
                else -> 0f
            }
        } catch (_: Exception) {}

        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(path, bounds)
        val srcW = bounds.outWidth
        val srcH = bounds.outHeight
        if (srcW <= 0 || srcH <= 0) return null

        val longest = maxOf(srcW, srcH)
        var sample = 1
        while (longest / sample > maxSide * 2) {
            sample *= 2
        }
        val decodeOpts = BitmapFactory.Options().apply { inSampleSize = sample }
        var bmp = BitmapFactory.decodeFile(path, decodeOpts) ?: return null

        if (rotationDeg != 0f) {
            val m = Matrix().apply { postRotate(rotationDeg) }
            val rotated = Bitmap.createBitmap(bmp, 0, 0, bmp.width, bmp.height, m, true)
            if (rotated !== bmp) bmp.recycle()
            bmp = rotated
        }
        val curLongest = maxOf(bmp.width, bmp.height)
        if (curLongest > maxSide) {
            val scale = maxSide.toFloat() / curLongest.toFloat()
            val newW = maxOf(1, (bmp.width * scale).toInt())
            val newH = maxOf(1, (bmp.height * scale).toInt())
            val scaled = Bitmap.createScaledBitmap(bmp, newW, newH, true)
            if (scaled !== bmp) bmp.recycle()
            bmp = scaled
        }
        return bmp
    }

    /**
     * Enhances thermal receipt legibility using grayscale conversion, calibrated
     * contrast scaling, and a subtle brightness offset without cropping any region.
     */
    private fun enhanceReceiptBitmapForOcr(source: Bitmap): Bitmap {
        val out = Bitmap.createBitmap(source.width, source.height, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(out)
        val gray = ColorMatrix().apply { setSaturation(0f) }
        val contrast = 1.42f
        val translate = (-0.5f * contrast + 0.5f) * 255f + 10f
        val boost = ColorMatrix(
            floatArrayOf(
                contrast, 0f, 0f, 0f, translate,
                0f, contrast, 0f, 0f, translate,
                0f, 0f, contrast, 0f, translate,
                0f, 0f, 0f, 1f, 0f
            )
        )
        gray.postConcat(boost)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG).apply {
            colorFilter = ColorMatrixColorFilter(gray)
        }
        canvas.drawBitmap(source, 0f, 0f, paint)
        return out
    }

    private fun runMlKitOcrPass(
        recognizer: com.google.mlkit.vision.text.TextRecognizer,
        bmp: Bitmap
    ): Pair<String, List<Map<String, Any>>> {
        val input = InputImage.fromBitmap(bmp, 0)
        val visionText = Tasks.await(recognizer.process(input))
        val w = maxOf(1, bmp.width).toDouble()
        val h = maxOf(1, bmp.height).toDouble()
        val lines = mutableListOf<Map<String, Any>>()
        for (block in visionText.textBlocks) {
            for (line in block.lines) {
                val clean = line.text.trim()
                if (clean.isEmpty()) continue
                val box = line.boundingBox
                lines.add(
                    mapOf(
                        "text" to clean,
                        "left" to ((box?.left ?: 0).toDouble() / w),
                        "top" to ((box?.top ?: 0).toDouble() / h),
                        "right" to ((box?.right ?: bmp.width).toDouble() / w),
                        "bottom" to ((box?.bottom ?: bmp.height).toDouble() / h)
                    )
                )
            }
        }
        return Pair(visionText.text, lines)
    }

    private fun recognizeReceiptWithAndroidOcr(
        path: String,
        enhance: Boolean
    ): Map<String, Any>? {
        var upright: Bitmap? = null
        var enhanced: Bitmap? = null
        var recognizer: com.google.mlkit.vision.text.TextRecognizer? = null
        return try {
            recognizer = TextRecognition.getClient(TextRecognizerOptions.DEFAULT_OPTIONS)
            upright = decodeUprightReceiptBitmap(path, 2400) ?: return null
            val primaryResult: Pair<String, List<Map<String, Any>>> = if (enhance) {
                enhanced = enhanceReceiptBitmapForOcr(upright)
                val enhancedPass = runMlKitOcrPass(recognizer, enhanced)
                if (enhancedPass.first.trim().length < 20) {
                    val rawPass = runMlKitOcrPass(recognizer, upright)
                    if (rawPass.first.trim().length > enhancedPass.first.trim().length) {
                        rawPass
                    } else {
                        enhancedPass
                    }
                } else {
                    enhancedPass
                }
            } else {
                runMlKitOcrPass(recognizer, upright)
            }
            mapOf(
                "engine" to "android_mlkit",
                "rawText" to primaryResult.first,
                "lines" to primaryResult.second
            )
        } catch (t: Throwable) {
            Log.e(TAG, "recognizeReceiptWithAndroidOcr failed: ${t.message}", t)
            null
        } finally {
            try {
                recognizer?.close()
            } catch (_: Throwable) {}
            try {
                enhanced?.recycle()
            } catch (_: Throwable) {}
            try {
                upright?.recycle()
            } catch (_: Throwable) {}
        }
    }

    private fun prepareReceiptJpegBytes(path: String): ByteArray? {
        val file = File(path)
        if (!file.exists() || file.length() <= 0L) return null
        val maxPayloadBytes = 18 * 1024 * 1024
        try {
            val bmp = decodeUprightReceiptBitmap(path, 2048) ?: run {
                val raw = file.readBytes()
                return if (raw.size <= maxPayloadBytes) raw else null
            }
            val out = ByteArrayOutputStream()
            bmp.compress(Bitmap.CompressFormat.JPEG, 88, out)
            bmp.recycle()
            val bytes = out.toByteArray()
            return if (bytes.size <= maxPayloadBytes) bytes else null
        } catch (e: Exception) {
            Log.w(TAG, "prepareReceiptJpegBytes fallback: ${e.message}")
            return try {
                val raw = file.readBytes()
                if (raw.size <= maxPayloadBytes) raw else null
            } catch (_: Exception) {
                null
            }
        }
    }

    private fun isCalendarGranted(): Boolean {
        val read = ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.READ_CALENDAR
        ) == PackageManager.PERMISSION_GRANTED
        val write = ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.WRITE_CALENDAR
        ) == PackageManager.PERMISSION_GRANTED
        return read && write
    }

    private fun listDeviceCalendars(): List<Map<String, Any>> {
        val out = mutableListOf<Map<String, Any>>()
        val projection = arrayOf(
            CalendarContract.Calendars._ID,
            CalendarContract.Calendars.CALENDAR_DISPLAY_NAME,
            CalendarContract.Calendars.ACCOUNT_NAME,
            CalendarContract.Calendars.CALENDAR_COLOR,
            CalendarContract.Calendars.CALENDAR_ACCESS_LEVEL,
            CalendarContract.Calendars.IS_PRIMARY
        )
        try {
            contentResolver.query(
                CalendarContract.Calendars.CONTENT_URI,
                projection,
                null,
                null,
                "${CalendarContract.Calendars.IS_PRIMARY} DESC, ${CalendarContract.Calendars.CALENDAR_DISPLAY_NAME} ASC"
            )?.use { cursor ->
                while (cursor.moveToNext()) {
                    val id = cursor.getLong(0).toString()
                    val name = cursor.getString(1)?.trim().orEmpty()
                    val account = cursor.getString(2)?.trim().orEmpty()
                    val color = if (cursor.isNull(3)) 0xFF3B82F6.toInt() else cursor.getInt(3)
                    val access = cursor.getInt(4)
                    val isPrimary = !cursor.isNull(5) && cursor.getInt(5) == 1
                    val isWritable = access >= CalendarContract.Calendars.CAL_ACCESS_CONTRIBUTOR
                    out.add(
                        mapOf(
                            "id" to id,
                            "name" to (if (name.isNotEmpty()) name else account.ifEmpty { "Calendar" }),
                            "accountName" to account,
                            "colorValue" to (color or 0xFF000000.toInt()),
                            "isWritable" to isWritable,
                            "isPrimary" to isPrimary
                        )
                    )
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "listDeviceCalendars failed: ${e.message}", e)
        }
        return out
    }

    private fun queryDeviceCalendarEvents(
        calendarIds: List<String>,
        startMs: Long,
        endMs: Long
    ): List<Map<String, Any>> {
        val out = mutableListOf<Map<String, Any>>()
        if (endMs <= startMs) return out
        val calendarsById = listDeviceCalendars().associateBy { it["id"] as String }
        val allowedSet = calendarIds.toSet()

        val builder = CalendarContract.Instances.CONTENT_URI.buildUpon()
        ContentUris.appendId(builder, startMs)
        ContentUris.appendId(builder, endMs)

        val projection = arrayOf(
            CalendarContract.Instances.EVENT_ID,
            CalendarContract.Instances.CALENDAR_ID,
            CalendarContract.Instances.TITLE,
            CalendarContract.Instances.BEGIN,
            CalendarContract.Instances.END,
            CalendarContract.Instances.ALL_DAY
        )

        try {
            contentResolver.query(
                builder.build(),
                projection,
                null,
                null,
                "${CalendarContract.Instances.BEGIN} ASC"
            )?.use { cursor ->
                while (cursor.moveToNext()) {
                    val eventId = cursor.getLong(0).toString()
                    val calId = cursor.getLong(1).toString()
                    if (allowedSet.isNotEmpty() && !allowedSet.contains(calId)) continue
                    val title = cursor.getString(2)?.trim().orEmpty()
                    if (title.isEmpty()) continue
                    val begin = cursor.getLong(3)
                    val end = cursor.getLong(4)
                    val allDay = cursor.getInt(5) == 1
                    val calInfo = calendarsById[calId]
                    out.add(
                        mapOf(
                            "eventId" to eventId,
                            "calendarId" to calId,
                            "calendarName" to ((calInfo?.get("name") as? String) ?: ""),
                            "calendarColor" to ((calInfo?.get("colorValue") as? Int) ?: 0xFF3B82F6.toInt()),
                            "title" to title,
                            "startMs" to begin,
                            "endMs" to end,
                            "allDay" to allDay,
                            "isWritable" to ((calInfo?.get("isWritable") as? Boolean) ?: false)
                        )
                    )
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "queryDeviceCalendarEvents failed: ${e.message}", e)
        }
        return out
    }

    private fun createDeviceCalendarEvent(
        calendarId: String,
        title: String,
        startMs: Long,
        endMs: Long,
        allDay: Boolean,
        reminderMinutes: Int?,
        notes: String?
    ): String? {
        val calLong = calendarId.toLongOrNull() ?: return null
        return try {
            val values = ContentValues().apply {
                put(CalendarContract.Events.CALENDAR_ID, calLong)
                put(CalendarContract.Events.TITLE, title)
                if (notes != null) put(CalendarContract.Events.DESCRIPTION, notes)
                put(CalendarContract.Events.DTSTART, startMs)
                put(CalendarContract.Events.DTEND, maxOf(endMs, startMs))
                put(CalendarContract.Events.ALL_DAY, if (allDay) 1 else 0)
                put(
                    CalendarContract.Events.EVENT_TIMEZONE,
                    if (allDay) "UTC" else TimeZone.getDefault().id
                )
            }
            val uri = contentResolver.insert(CalendarContract.Events.CONTENT_URI, values)
            val eventId = uri?.lastPathSegment
            if (eventId != null && reminderMinutes != null) {
                addDeviceCalendarReminder(eventId, reminderMinutes)
            }
            eventId
        } catch (e: Exception) {
            Log.e(TAG, "createDeviceCalendarEvent failed: ${e.message}", e)
            null
        }
    }

    /** The event already exists here, so a failure must not report it as not created. */
    private fun addDeviceCalendarReminder(eventId: String, minutes: Int) {
        try {
            val values = ContentValues().apply {
                put(CalendarContract.Reminders.EVENT_ID, eventId.toLong())
                put(CalendarContract.Reminders.MINUTES, minutes)
                put(CalendarContract.Reminders.METHOD, CalendarContract.Reminders.METHOD_ALERT)
            }
            contentResolver.insert(CalendarContract.Reminders.CONTENT_URI, values)
        } catch (e: Exception) {
            Log.e(TAG, "addDeviceCalendarReminder failed: ${e.message}", e)
        }
    }

    private fun updateDeviceCalendarEvent(
        eventId: String,
        title: String,
        startMs: Long,
        endMs: Long,
        allDay: Boolean
    ): Boolean {
        val evLong = eventId.toLongOrNull() ?: return false
        return try {
            val values = ContentValues().apply {
                put(CalendarContract.Events.TITLE, title)
                put(CalendarContract.Events.DTSTART, startMs)
                put(CalendarContract.Events.DTEND, maxOf(endMs, startMs))
                put(CalendarContract.Events.ALL_DAY, if (allDay) 1 else 0)
                put(
                    CalendarContract.Events.EVENT_TIMEZONE,
                    if (allDay) "UTC" else TimeZone.getDefault().id
                )
            }
            val updateUri = ContentUris.withAppendedId(CalendarContract.Events.CONTENT_URI, evLong)
            contentResolver.update(updateUri, values, null, null) > 0
        } catch (e: Exception) {
            Log.e(TAG, "updateDeviceCalendarEvent failed: ${e.message}", e)
            false
        }
    }

    private fun deleteDeviceCalendarEvent(eventId: String): Boolean {
        val evLong = eventId.toLongOrNull() ?: return false
        return try {
            val deleteUri = ContentUris.withAppendedId(CalendarContract.Events.CONTENT_URI, evLong)
            contentResolver.delete(deleteUri, null, null) > 0
        } catch (e: Exception) {
            Log.e(TAG, "deleteDeviceCalendarEvent failed: ${e.message}", e)
            false
        }
    }

    private fun queryFileName(uri: Uri): String? {
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { cursor ->
            if (cursor.moveToFirst()) {
                val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                if (idx >= 0) return cursor.getString(idx)
            }
        }
        return uri.lastPathSegment
    }

    /**
     * Reads at most [maxBytes] from a content [Uri] to prevent excessive memory allocation
     * when importing user-selected files.
     */
    /** A short pulse, following the phone's setting for touch vibration. */
    private fun vibratePulse(strength: Double): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val vibrator = getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
            if (vibrator == null || !vibrator.hasVibrator()) return false
            val effect = VibrationEffect.createOneShot(22, (130 + 90 * strength).toInt())
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                vibrator.vibrate(
                    effect,
                    VibrationAttributes.createForUsage(VibrationAttributes.USAGE_TOUCH)
                )
            } else {
                @Suppress("DEPRECATION")
                vibrator.vibrate(
                    effect,
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                        .build()
                )
            }
            true
        } catch (e: Exception) {
            Log.w(TAG, "Vibration failed: ${e.message}")
            false
        }
    }

    private fun readBoundedBytes(uri: Uri, maxBytes: Long): ByteArray? {
        contentResolver.openInputStream(uri)?.use { input ->
            val out = ByteArrayOutputStream()
            val buffer = ByteArray(16 * 1024)
            var total = 0L
            while (true) {
                val read = input.read(buffer)
                if (read < 0) break
                total += read
                if (total > maxBytes) {
                    Log.w(TAG, "Import file exceeds $maxBytes bytes limit")
                    return null
                }
                out.write(buffer, 0, read)
            }
            return out.toByteArray()
        }
        return null
    }

    /**
     * Retrieves or generates a non-exportable 256-bit AES-GCM master key inside
     * the hardware-backed Android Keystore.
     */
    private fun getOrCreateMasterSecretKey(): SecretKey {
        val keyStore = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        val existing = keyStore.getEntry(MASTER_KEY_ALIAS, null) as? KeyStore.SecretKeyEntry
        if (existing != null) {
            return existing.secretKey
        }
        val keyGenerator = KeyGenerator.getInstance(
            KeyProperties.KEY_ALGORITHM_AES,
            ANDROID_KEYSTORE
        )
        val spec = KeyGenParameterSpec.Builder(
            MASTER_KEY_ALIAS,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setKeySize(256)
            .build()
        keyGenerator.init(spec)
        return keyGenerator.generateKey()
    }

    /**
     * Encrypts [value] with AES-256-GCM under the Android Keystore master key
     * and stores `base64(iv):base64(ciphertext)` in private preferences.
     */
    private fun writeKeystoreSecret(key: String, value: String): Boolean {
        return try {
            val secretKey = getOrCreateMasterSecretKey()
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            cipher.init(Cipher.ENCRYPT_MODE, secretKey)
            val iv = cipher.iv
            val encrypted = cipher.doFinal(value.toByteArray(Charsets.UTF_8))
            val payload = Base64.encodeToString(iv, Base64.NO_WRAP) + ":" +
                Base64.encodeToString(encrypted, Base64.NO_WRAP)
            getSharedPreferences(SECURE_PREFS_NAME, Context.MODE_PRIVATE)
                .edit()
                .putString(key, payload)
                .apply()
            true
        } catch (e: Exception) {
            Log.e(TAG, "writeKeystoreSecret failed for key=$key: ${e.message}")
            false
        }
    }

    /**
     * Decrypts a secret previously stored by [writeKeystoreSecret].
     */
    private fun readKeystoreSecret(key: String): String? {
        return try {
            val raw = getSharedPreferences(SECURE_PREFS_NAME, Context.MODE_PRIVATE)
                .getString(key, null) ?: return null
            val parts = raw.split(":", limit = 2)
            if (parts.size != 2) return null
            val iv = Base64.decode(parts[0], Base64.NO_WRAP)
            val ciphertext = Base64.decode(parts[1], Base64.NO_WRAP)
            val secretKey = getOrCreateMasterSecretKey()
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            cipher.init(Cipher.DECRYPT_MODE, secretKey, GCMParameterSpec(128, iv))
            String(cipher.doFinal(ciphertext), Charsets.UTF_8)
        } catch (e: Exception) {
            Log.e(TAG, "readKeystoreSecret failed for key=$key: ${e.message}")
            null
        }
    }

    private fun deleteKeystoreSecret(key: String): Boolean {
        return try {
            getSharedPreferences(SECURE_PREFS_NAME, Context.MODE_PRIVATE)
                .edit()
                .remove(key)
                .apply()
            true
        } catch (_: Exception) {
            false
        }
    }
}
