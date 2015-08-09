# Libraries

## Futures, callbacks
### [JDeferred](https://github.com/jdeferred/jdeferred)
Java Deferred/Promise library similar to JQuery's Deferred Object.

## HTTP
### [Ion](https://github.com/koush/ion)
```gradle
compile 'com.koushikdutta.ion:ion:2.1.6'
```
```swift
Ion.with(context).load("GET", url)
 	.setJsonObjectBody(json).asString()
       .setCallback(new FutureCallback<String>() {
       	@Override
             public void onCompleted(final Exception e, final String result) {
             	// some result processing
             });
```

## HUD
### [Materialish-progress](https://github.com/pnikosis/materialish-progress)
A material style progress wheel compatible with 2.3.