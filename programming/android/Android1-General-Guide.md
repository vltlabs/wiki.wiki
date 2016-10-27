# Android general guide

## Programming language
Android applications are written primarily in [Kotlin](http://kotlinlang.org/docs/tutorials/kotlin-android.html) language. You can mix Kotlin and Java in the same project.
Some libraries (ex. [Butter Knife](#butter-knife), [Realm](#realm)) do not work with Kotlin, so you can write class in Java. But instead of Butter Knife you can and should use [Kotlin Android Extensions](http://kotlinlang.org/docs/tutorials/android-plugin.html).
```gradle
buildscript {
    repositories {
        jcenter()
    }
    dependencies {
        classpath 'org.jetbrains.kotlin:kotlin-gradle-plugin:0.12.1230'
        classpath 'org.jetbrains.kotlin:kotlin-android-extensions:0.12.1230'
    }
}
apply plugin: 'kotlin-android'
dependencies {
    compile 'org.jetbrains.kotlin:kotlin-stdlib:0.12.1230'
}
```

## Android testing
Android Studio has built-in support of JUnit tests.

[Article1](http://tools.android.com/tech-docs/unit-testing-support) [Article2](http://blog.blundell-apps.com/how-to-run-robolectric-junit-tests-in-android-studio)

### [Robolectric](http://robolectric.org/getting-started)
Unit test framework that de-fangs the Android SDK jar so you can test-drive the development of your Android app.

### Project Structure
Android default project structure is ok, but not ideal, follow this instead
[Android-CleanArchitecture](https://github.com/android10/Android-CleanArchitecture)