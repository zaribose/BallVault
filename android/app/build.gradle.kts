plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android") // ✅ Kotlin plugin
    id("dev.flutter.flutter-gradle-plugin")

    // ✅ Firebase plugin
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.football_app"
    compileSdk = flutter.compileSdkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.football_app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // ✅ Use the new NDK version
        ndkVersion = "29.0.14206865"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // ✅ Firebase BoM for consistent versions
    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))

    // ✅ Firebase Analytics
    implementation("com.google.firebase:firebase-analytics")

    // ✅ Add other Firebase dependencies here if needed (Auth, Firestore, etc.)
}
