import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Optional release signing via android/key.properties (never commit this file).
// In GitHub Actions, key.properties and the keystore are created from secrets.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
val hasReleaseKeystore = keystorePropertiesFile.exists()
if (hasReleaseKeystore) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

android {
    namespace = "com.novastore.nova_store"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.novastore.nova_store"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    val isBundleBuild = gradle.startParameter.taskNames.any {
        it.contains("bundle", ignoreCase = true)
    }
    // Pass -PuniversalApk=true to emit a single universal APK containing both ARM ABIs.
    val isUniversalBuild = project.hasProperty("universalApk") &&
        project.property("universalApk").toString().equals("true", ignoreCase = true)
    // Optional single-ABI filter (e.g. -PabiSplit=arm64-v8a or -PabiSplit=armeabi-v7a)
    // so Flutter --target-platform and Gradle ABI splits never mismatch.
    val singleAbiSplit = if (project.hasProperty("abiSplit")) {
        project.property("abiSplit").toString().trim().takeIf { it.isNotEmpty() }
    } else {
        null
    }

    if (!isBundleBuild && !isUniversalBuild) {
        splits {
            abi {
                isEnable = true
                reset()
                if (singleAbiSplit != null) {
                    include(singleAbiSplit)
                } else {
                    // Separate 64-bit (arm64-v8a) and 32-bit (armeabi-v7a) APKs.
                    include("arm64-v8a", "armeabi-v7a")
                }
                isUniversalApk = false
            }
        }
    }

    buildTypes {
        release {
            // Use production keystore when key.properties exists; otherwise fall back
            // to debug signing so local/unsigned CI builds remain functional.
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
