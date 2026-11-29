allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Some plugins (file_picker -> flutter_plugin_android_lifecycle) require a newer compileSdk
// than Flutter's default (34). Flutter sets each plugin's compileSdk during evaluation; this
// afterEvaluate runs right after, overriding it to 36. It is registered BEFORE the
// evaluationDependsOn block below so it is in place before any subproject is evaluated.
subprojects {
    afterEvaluate {
        val androidExt = project.extensions.findByName("android")
        if (androidExt is com.android.build.gradle.BaseExtension) {
            androidExt.compileSdkVersion(36)
        }
    }
}

// androidx camera 1.6 (pulled in on its own since 2026-11) breaks the Java compile of the camera
// plugin ("Cannot attach type annotations @org.jspecify.annotations.NonNull"). Every build up to
// 2026-10 used the 1.5 line; keep to it until the plugin is updated for 1.6.
allprojects {
    configurations.all {
        resolutionStrategy.eachDependency {
            if (requested.group == "androidx.camera") {
                useVersion("1.5.1")
                because("camera 1.6 does not compile with the camera plugin in use")
            }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
