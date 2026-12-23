# Applied to the app by itself: the plugin finds classes and fields of the native SDK by name, R8 must not rename or remove them.
-keep class com.regula.** { *; }
