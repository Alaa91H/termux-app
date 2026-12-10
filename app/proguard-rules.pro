# Add project specific ProGuard rules here.
# By default, the flags in this file are appended to flags specified
# in android-sdk/tools/proguard/proguard-android.txt
# You can edit the include path and order by changing the proguardFiles
# directive in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

-dontobfuscate
# AGP 9 no longer accepts proguard-android.txt (which implied -dontoptimize), so the
# previous release behaviour is kept explicitly instead of silently enabling R8 optimization.
-dontoptimize
# javax.annotation.* comes from jsr305, which is compileOnly (see termux-shared/build.gradle).
# The annotations are never present at runtime, so R8 must not fail on the missing classes.
-dontwarn javax.annotation.**
#-renamesourcefileattribute SourceFile
#-keepattributes SourceFile,LineNumberTable
