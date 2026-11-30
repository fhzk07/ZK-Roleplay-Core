plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "br.com.zkrp.launcher"
    compileSdk = 35

    defaultConfig {
        applicationId = "br.com.zkrp.launcher"
        minSdk = 23
        targetSdk = 35
        versionCode = 1
        versionName = "1.0"
    }
}
