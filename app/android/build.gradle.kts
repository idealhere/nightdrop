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

// camera_android_camerax compiles against androidx camera-core 1.6, whose classes carry JSpecify
// nullness annotations; without the annotation classes on its compile path javac stops with
// "Cannot attach type annotations @org.jspecify.annotations.NonNull". They are only needed to
// compile, so they go in as compileOnly.
subprojects {
    if (name == "camera_android_camerax") {
        afterEvaluate {
            dependencies.add("compileOnly", "org.jspecify:jspecify:1.0.0")
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
