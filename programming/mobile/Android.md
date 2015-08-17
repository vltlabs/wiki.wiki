# Android

## Language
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

## Libraries
Usage of following libraries is compulsory due to their usefulness: [Crashlytics](#crashlytics).

Usage of following libraries is recommended: [Butter Knife](#butter-knife), [EventBus](#eventbus), [JDeferred](#jdeferred), [Flurry](#flurry), [Logger](#logger), [Realm](#realm).

### Analytics, crash reports
#### [Flurry](http://www.flurry.com/solutions/analytics)
Integrate Flurry Analytics in five minutes to get basic insights into your users and app performance, or set up advanced analysis of complex events to get a deep understanding of everything your users are doing.
```java
public class MyApplication extends Application {
    @Override
    public void onCreate() {
        super.onCreate();
        FlurryAgent.init(this, MY_FLURRY_APIKEY);
    }
}
```

#### [Crashlytics](https://get.fabric.io/crashlytics)
The most powerful, yet lightest weight crash reporting solution.
```gradle
buildscript {
    dependencies {
        classpath 'io.fabric.tools:gradle:1.+'
    }
}
apply plugin: 'io.fabric'
repositories {
    maven { url 'https://maven.fabric.io/public' }
}
dependencies {
  compile('com.crashlytics.sdk.android:crashlytics:2.5.0@aar') {
        transitive = true;
    }
}
```
```java
public class MyApplication extends Application {
    @Override
    public void onCreate() {
        super.onCreate();
        Fabric.with(this, new Crashlytics());
    }
}
```

### Database, persistence, cache
#### [Realm](https://realm.io/docs/java/latest)
Mobile database: a replacement for SQLite & Core Data.
It does not work with Kotlin, use Java model classes.
```gradle
compile 'io.realm:realm-android:0.82.1'
```
```java
public class MyApplication extends Application {
    @Override
    public void onCreate() {
        super.onCreate();
        RealmConfiguration realmConfig = new RealmConfiguration.Builder(context)
                .migration(new RealmMigration() {
                    @Override
                    public long execute(Realm realm, long version) {
                        final File file = new File(realm.getPath());
                        file.delete();
                        return version;
                    }
                }).build();
        Realm.setDefaultConfiguration(realmConfig);
    }
}
// in some another method
final Realm realm = Realm.getDefaultInstance();
realm.beginTransaction();
final User user = realm.createObject(User.class);
user.setId("100500");
user.setEmail("test@gmail.com");
realm.commitTransaction();
```

### Dependency Injections
####  [Kotlin Android Extensions](http://kotlinlang.org/docs/tutorials/android-plugin.html)
Various extensions facilitating Android development in Kotlin.
```xml
<com.pnikosis.materialishprogress.ProgressWheel
        android:id="@+id/hud" />
```
```java
import kotlinx.android.synthetic.my_activity.*
public class MyActivity extends AppCompatActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(layout());
        // name of variable is the same as id in xml
        hud.spin();
    }
    ProgressWheel hud;
}
```

#### [Butter Knife](http://jakewharton.github.io/butterknife)
View "injection" library for Android.
It does not work with Kotlin, use [Kotlin Android Extensions](#kotlin-android-extensions).
```gradle
compile 'com.jakewharton:butterknife:7.0.1'
```
```xml
<com.pnikosis.materialishprogress.ProgressWheel
        android:id="@+id/hud" />
```
```java
public class MyActivity extends AppCompatActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(layout());
        ButterKnife.bind(this);
        // use your views
        hud.spin();
    }
    @Bind(R.id.hud)
    ProgressWheel hud;
}
```

### Events
#### [EventBus](https://github.com/greenrobot/EventBus)
Android optimized event bus that simplifies communication between Activities, Fragments, Threads, Services, etc.
```gradle
compile 'de.greenrobot:eventbus:2.4.0'
```
```java
public abstract class OneActivity extends AppCompatActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(layout());
        //subscribe to events
        EventBus.getDefault().register(this);
    }
    public void onEvent(MyEvent event) {
        // event processing
    }
 }
 public abstract class SeconActivity extends AppCompatActivity {
    void onBtnClick() {
        // publish event
        EventBus.getDefault().post(MyEvent);
    }
}
```

### Futures, callbacks
#### [JDeferred](https://github.com/jdeferred/jdeferred)
Java Deferred/Promise library similar to JQuery's Deferred Object.

### HTTP
#### [Ion](https://github.com/koush/ion)
Android Asynchronous Networking and Image Loading.
```gradle
compile 'com.koushikdutta.ion:ion:2.1.6'
```
```java
Ion.with(context).load("GET", url)
 	.setJsonObjectBody(json).asString()
       .setCallback(new FutureCallback<String>() {
       	@Override
             public void onCompleted(final Exception e, final String result) {
             	// some result processing
             });
```

### HUD, messages
#### [Materialish-progress](https://github.com/pnikosis/materialish-progress)
A material style progress wheel compatible with 2.3.
```gradle
compile 'com.pnikosis:materialish-progress:1.5'
```
```xml
<com.pnikosis.materialishprogress.ProgressWheel
        android:id="@+id/hud"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:layout_centerHorizontal="true"
        android:layout_centerVertical="true"
        android:background="@color/hud_background"
        android:visibility="gone"
        android:clickable="true"
        app:matProg_barColor="@color/hud_color"
        app:matProg_barWidth="@dimen/hud_width"
        app:matProg_progressIndeterminate="true" />
```
```java
ProgressWheel hud = (ProgressWheel)findViewById(R.id.hud);
hud.spin();
hud.stopSpinning();
```

#### [Snackbar](https://github.com/nispok/snackbar)
Android Library that implements Snackbars from Google's Material Design documentation. It works better than Snackbar from Google support library.
```gradle
compile 'com.nispok:snackbar:2.11.0'
```
```java
SnackbarManager.show(Snackbar.with(activity)
	.text(message)
	.color(Color.BLUE))
```

### Loggers
#### [Logger](https://github.com/orhanobut/logger)
Simple, pretty and powerful logger for Android.
```gradle
compile 'com.orhanobut:logger:1.10'
```
```java
Logger.d("some string");
```

### User interface
#### [Android-validation-komensky](https://github.com/inmite/android-validation-komensky)
A simple library for validating user input in forms using annotations. 
It does not work with Kotlin, use Java classes.
```gradle
compile 'eu.inmite.android.lib:android-validation-komensky:0.9.4@aar'
```
```java
@RegExp(value = RegExp.EMAIL, messageId = "Not email!", order = 0)
EditText emailEdit;
```

## Testing
Android Studio has built-in support of JUnit tests.

[Article1](http://tools.android.com/tech-docs/unit-testing-support) [Article2](http://blog.blundell-apps.com/how-to-run-robolectric-junit-tests-in-android-studio)

### [Robolectric](http://robolectric.org/getting-started)
Unit test framework that de-fangs the Android SDK jar so you can test-drive the development of your Android app.
