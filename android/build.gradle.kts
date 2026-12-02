plugins {
    id("com.android.library") version "8.7.3"
    id("org.jetbrains.kotlin.android") version "2.2.20"
    id("org.jetbrains.kotlin.plugin.compose") version "2.2.20"
    id("com.vanniktech.maven.publish") version "0.34.0"
}

group = "sa.zid"
version = "0.1.0"

android {
    namespace = "sa.zid.storefront"
    compileSdk = 35
    defaultConfig {
        minSdk = 26
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
    buildFeatures { compose = true }
    testOptions { unitTests.isIncludeAndroidResources = true }
    sourceSets["main"].kotlin.srcDir("src/generated/kotlin")
}


dependencies {
    implementation("org.jetbrains.kotlin:kotlin-reflect:2.2.20")
    api("com.squareup.moshi:moshi-kotlin:1.15.2")
    implementation("com.squareup.moshi:moshi-adapters:1.15.2")
    api("com.squareup.okhttp3:okhttp:5.1.0")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.9.0")

    val composeBom = platform("androidx.compose:compose-bom:2024.12.01")
    implementation(composeBom)
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.compose.ui:ui-tooling-preview")
    implementation("io.coil-kt.coil3:coil-compose:3.0.4")
    implementation("io.coil-kt.coil3:coil-network-okhttp:3.0.4")

    testImplementation(kotlin("test"))
    testImplementation("org.json:json:20240303") // Android ships org.json; only JVM tests need the jar
    testImplementation(composeBom)
    testImplementation("androidx.compose.ui:ui-test-junit4")
    testImplementation("org.robolectric:robolectric:4.14.1")
    testImplementation("androidx.compose.ui:ui-test-manifest")
}

mavenPublishing {
    coordinates("sa.zid", "mobile-sdks", version.toString())
    configure(com.vanniktech.maven.publish.AndroidSingleVariantLibrary("release", sourcesJar = true, publishJavadocJar = true))
    publishToMavenCentral()
    // Local builds have no key; Central refuses an unsigned upload, so a release without the key fails there.
    if (providers.gradleProperty("signingInMemoryKey").isPresent) signAllPublications()
    pom {
        name.set("Zid Mobile SDKs")
        description.set("Build native Zid store apps on the Vitrin storefront APIs: the API client and the Jetpack Compose screens.")
        url.set("https://github.com/zidsa/mobile-sdks")
        licenses {
            license {
                name.set("MIT License")
                url.set("https://github.com/zidsa/mobile-sdks/blob/master/LICENSE")
            }
        }
        developers {
            developer {
                id.set("zid")
                name.set("Zid")
                email.set("developers@zid.sa")
                organization.set("Zid")
                organizationUrl.set("https://zid.sa")
            }
        }
        scm {
            url.set("https://github.com/zidsa/mobile-sdks")
            connection.set("scm:git:https://github.com/zidsa/mobile-sdks.git")
            developerConnection.set("scm:git:ssh://git@github.com/zidsa/mobile-sdks.git")
        }
    }
}
