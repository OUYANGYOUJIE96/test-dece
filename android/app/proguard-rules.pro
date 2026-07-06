# Flutter相关规则
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Dart相关规则
-keep class com.google.dart.** { *; }

# Firebase相关规则
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-keep class com.google.android.gms.tasks.** { *; }

# Flutter InAppWebView相关规则
-keep class com.pichillilorenzo.flutter_inappwebview.** { *; }
-keep class com.pichillilorenzo.flutter_inappwebview_android.** { *; }

# 蓝牙相关规则
-keep class com.bosch.** { *; }
-keep class org.altbeacon.** { *; }

# 串口相关规则
-keep class com.felhr.usbserial.** { *; }
-keep class com.github.aurelienribon.** { *; }

# Flutter Secure Storage
-keep class com.it_nomads.fluttersecurestorage.** { *; }

# 权限处理
-keep class com.baseflow.permissionhandler.** { *; }

# Hive数据库
-keep class com.hivedb.** { *; }

# Drift数据库
-keep class org.jetbrains.exposed.** { *; }

# 网络相关
-keep class io.flutter.plugins.webviewflutter.** { *; }

# 避免混淆Flutter引擎的JNI调用
-keepattributes Signature
-keepattributes *Annotation*

# 保留类成员名称以支持Flutter的反射机制
-keepclassmembers class ** {
    @io.flutter.plugin.common.MethodCallHandler *;
    @io.flutter.plugin.common.PluginRegistry$PluginRegistrantCallback *;
}

# 保留枚举值
-keepclassmembers enum ** {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# 保留Parcelable实现
-keep class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# 保留Gson序列化相关类
-keep class com.google.gson.** { *; }
-keep class sun.misc.Unsafe { *; }
-keep class com.google.gson.stream.** { *; }

# 移除不必要的日志
-assumenosideeffects class android.util.Log {
    public static boolean isLoggable(java.lang.String, int);
    public static int v(...);
    public static int i(...);
    public static int w(...);
    public static int d(...);
    public static int e(...);
}

# Flutter Foreground Task
-keep class com.pravera.flutter_foreground_task.** { *; }

# Universal BLE
-keep class com.tadelv.universalble.** { *; }

# 移除调试代码
-assumenosideeffects class kotlin.jvm.internal.Intrinsics {
    static void checkParameterIsNotNull(java.lang.Object, java.lang.String);
}

# Flutter WebView JavaScript Bridge
-keep class io.flutter.plugins.webviewjavascriptbridge.** { *; }

# Google Play Core Split APK相关类 - 忽略缺失的类
-dontwarn com.google.android.play.core.splitcompat.**
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.tasks.**