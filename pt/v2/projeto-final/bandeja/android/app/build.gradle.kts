import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

// A chave de envio, lida de um arquivo fora do repositório.
val arquivoChave = rootProject.file("key.properties")
val chave = Properties()
if (arquivoChave.exists()) {
    chave.load(FileInputStream(arquivoChave))
}

fun lida(nome: String): String = chave.getProperty(nome)

android {
    namespace = "br.org.cantinasleste.bandeja"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "br.org.cantinasleste.bandeja"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (arquivoChave.exists()) {
            create("envio") {
                keyAlias = lida("keyAlias")
                keyPassword = lida("keyPassword")
                storeFile = file(lida("storeFile"))
                storePassword = lida("storePassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig =
                if (arquivoChave.exists()) {
                    signingConfigs.getByName("envio")
                } else {
                    signingConfigs.getByName("debug")
                }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget =
            org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
