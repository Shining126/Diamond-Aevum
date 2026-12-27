package com.diamondaevum.diamond_aevum

import android.Manifest
import android.app.Activity
import android.content.ClipData
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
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
import kotlin.math.sqrt

class MainActivity : FlutterActivity(), SensorEventListener {
    companion object {
        private const val TAG = "DiamondAevum"
        private const val CHANNEL_NOTIFICATIONS = "diamond_aevum/notifications"
        private const val CHANNEL_PERMISSIONS = "diamond_aevum/permissions"
        private const val CHANNEL_SECURITY = "diamond_aevum/security"
        private const val CHANNEL_FILES = "diamond_aevum/files"

        private const val REQ_POST_NOTIFICATIONS = 4021
        private const val REQ_CREATE_DOCUMENT = 4022
        private const val REQ_OPEN_DOCUMENT = 4023
        private const val REQ_PICK_IMAGE = 4024
        private const val REQ_CAMERA_PERMISSION = 4025
        private const val REQ_GALLERY_PERMISSION = 4026
        private const val REQ_TAKE_PHOTO = 4027
    }

    private data class BiometricState(
        val supported: Boolean,
        val available: Boolean,
        val enrolled: Boolean,
        val biometryType: String,
        val statusLabel: String
    )

    private var securityChannel: MethodChannel? = null
    private var sensorManager: SensorManager? = null
    private var accelerometer: Sensor? = null
    private var lastShakeTimeMs: Long = 0L

    private var pendingNotificationResult: MethodChannel.Result? = null
    private var pendingCameraPermResult: MethodChannel.Result? = null
    private var pendingGalleryPermResult: MethodChannel.Result? = null
    private var pendingExportResult: MethodChannel.Result? = null
    private var pendingExportBytes: ByteArray? = null
    private var pendingImportResult: MethodChannel.Result? = null
    private var pendingGalleryResult: MethodChannel.Result? = null
    private var pendingCameraPhotoResult: MethodChannel.Result? = null
    private var pendingCameraPhotoPath: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        sensorManager = getSystemService(Context.SENSOR_SERVICE) as? SensorManager
        accelerometer = sensorManager?.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)

        // 1. Notifications
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL_NOTIFICATIONS)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getStatus" -> result.success(areNotificationsAllowed())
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
                    "installApk" -> {
                        val path = call.argument<String>("path")
                        if (path.isNullOrBlank()) {
                            result.success("invalid_path")
                            return@setMethodCallHandler
                        }
                        val apkFile = File(path)
                        if (!apkFile.exists() || apkFile.length() <= 0L) {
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
                                    "text/plain",
                                    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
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
            if (now - lastShakeTimeMs > 950L) {
                lastShakeTimeMs = now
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
                        val bytes = contentResolver.openInputStream(uri)?.use { it.readBytes() }
                        if (bytes != null) {
                            res?.success(mapOf("name" to name, "bytes" to bytes))
                        } else {
                            res?.success(null)
                        }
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

    private fun queryFileName(uri: Uri): String? {
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { cursor ->
            if (cursor.moveToFirst()) {
                val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                if (idx >= 0) return cursor.getString(idx)
            }
        }
        return uri.lastPathSegment
    }
}
