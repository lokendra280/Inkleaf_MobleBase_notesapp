# flutter_local_notifications stores scheduled notifications with Gson,
# which needs generic type signatures that R8 would otherwise strip.
-keepattributes Signature
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken
-keep class com.dexterous.** { *; }

# Play Core (in_app_update) references optional split-install classes.
-dontwarn com.google.android.play.core.**
