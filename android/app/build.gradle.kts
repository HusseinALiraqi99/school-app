plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.school_app"
    compileSdk = 36         // ✅ رفع نسخة Compile SDK

    defaultConfig {
        applicationId = "com.example.school_app"
        minSdk = 24          // ✅ رفع Min SDK على الأقل 24
        targetSdk = 36       // ✅ يفضل مطابق للـ compileSdk
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}
