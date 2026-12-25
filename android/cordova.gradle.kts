extensions.getByName("android").withGroovyBuilder {
    "aaptOptions" { "noCompress"("Regula/faceSdkResource.dat") }
}

// plugin.xml copies the rules into the Cordova app or into Capacitor's library with the plugins.
// Capacitor also applies this script to the app, where the file is missing: the app gets the rules from the library.
val rules = file("src/main/proguard/face-sdk/consumer-rules.pro")
if (rules.exists()) extensions.getByName("android").withGroovyBuilder {
    "defaultConfig" {
        "proguardFiles"(rules)
        "consumerProguardFiles"(rules)
    }
}

repositories {
    maven { url = uri("https://maven.regulaforensics.com/RegulaDocumentReader") }
    maven { url = uri("https://maven.regulaforensics.com/RegulaDocumentReader/Beta") }
    maven { url = uri("https://maven.regulaforensics.com/RegulaDocumentReader/Nightly") }
    maven { url = uri("https://maven.regulaforensics.com/RegulaDocumentReader/Stage") }
}

dependencies {
    //noinspection GradleDependency
    add("implementation", "com.regula.face:api:8.6.5927") {
        isTransitive = true
    }
}
