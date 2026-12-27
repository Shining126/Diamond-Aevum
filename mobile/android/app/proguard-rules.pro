# Diamond-Aevum — R8 / ProGuard keep rules (Android Release APK)

# Keep Google ML Kit Text Recognition & native VisionKit JNI pipeline classes
# (prevents R8 full-mode from renaming/stripping classes invoked via JNI/reflection)
-keep class com.google.mlkit.** { *; }
-keep interface com.google.mlkit.** { *; }
-keep class com.google.android.libraries.vision.** { *; }
-keep interface com.google.android.libraries.vision.** { *; }
-keep class com.google.android.gms.internal.mlkit_common.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_common.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_text_common.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_text_bundled_common.** { *; }
-keep class com.google.android.gms.vision.** { *; }

# Keep ML Kit / Firebase ComponentRegistrars loaded via ServiceLoader / reflection
-keep class * implements com.google.firebase.components.ComponentRegistrar {
    public <init>();
}

# Keep native JNI methods and Parcelables
-keepclasseswithmembernames class * {
    native <methods>;
}
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}

# Silence benign optional-module warnings from ML Kit dependencies
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.libraries.vision.**
-dontwarn com.google.android.gms.internal.mlkit_**
