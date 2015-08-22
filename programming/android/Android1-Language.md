#Android programming language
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