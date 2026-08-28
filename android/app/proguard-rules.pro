# Gson uses generic type information stored in class-file signatures.
-keepattributes Signature

# Preserve annotations used by Gson adapters and serialized fields.
-keepattributes *Annotation*

-dontwarn sun.misc.**

# Preserve Gson adapter interfaces used through reflection.
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

# Prevent R8 from treating serialized fields as unused.
-keepclassmembers,allowobfuscation class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

# Retain TypeToken generic signatures used to restore scheduled notifications.
-keep,allowobfuscation,allowshrinking class com.google.gson.reflect.TypeToken
-keep,allowobfuscation,allowshrinking class * extends com.google.gson.reflect.TypeToken
