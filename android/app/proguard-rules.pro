# Jangan hapus atau acak class milik Google ML Kit & Google Play Services
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.gms.**

# Flutter merujuk Play Core (deferred components) yang tidak dipakai Insap.
# Tanpa baris ini R8 gagal dengan "Missing classes com.google.android.play.core".
-dontwarn com.google.android.play.core.**

# Firebase Auth dan Firestore memakai refleksi untuk model data internal.
-keepattributes Signature,*Annotation*,EnclosingMethod,InnerClasses
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# AdMob dan UMP (formulir persetujuan iklan).
-keep class com.google.android.ump.** { *; }
-dontwarn com.google.android.ump.**
