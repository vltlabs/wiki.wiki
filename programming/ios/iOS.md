# iOS

## Project structure
Xcode by default creates bad project structure, you should change it to something like this.

**└ src**

**&nbsp;&nbsp;&nbsp;&nbsp;└ models**

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ SomeModel.swift

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; Your models are here. They may be Core Data models, Realm models etc.

**&nbsp;&nbsp;&nbsp;&nbsp;└ controllers**

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ SomeUIViewController.swift

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; Your UIViewControllers are here.

**&nbsp;&nbsp;&nbsp;&nbsp;└ views**

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ Main.storyboard

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ SomeView.xib

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ Localizable.strings

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ InfoPlist.strings

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; Your storyboards, xibs, strings are here.

**&nbsp;&nbsp;&nbsp;&nbsp;└ core**

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ AppDelegate.swift

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ Bridging-Header.h

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;└ Info.plist

**└ libs**

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; Your libraries are here. You should create a folder for each library.

**└ images**

&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; Your images inside xcassets.

## Libraries
Usage of following libraries is compulsory due to their usefulness: [Crashlytics](#crashlytics).

Usage of following libraries is recommended: [Eventer](#eventer), [Flurry](#flurry),  [FutureKit](#futurekit), [Realm](#realm).

### Analytics, crash reports
#### [Flurry](http://www.flurry.com/solutions/analytics)
Integrate Flurry Analytics in five minutes to get basic insights into your users and app performance, or set up advanced analysis of complex events to get a deep understanding of everything your users are doing.
```swift
func application(application: UIApplication, didFinishLaunchingWithOptions launchOptions: [NSObject: AnyObject]?) -> Bool {
        Flurry.startSession(flurryApplicationKey)
}
```

#### [Crashlytics](https://get.fabric.io/crashlytics)
The most powerful, yet lightest weight crash reporting solution.
```swift
func application(application: UIApplication, didFinishLaunchingWithOptions launchOptions: [NSObject: AnyObject]?) -> Bool {
        Fabric.with([Crashlytics()])
}
```


### Contacts
#### [APAddressBook](https://github.com/Alterplay/APAddressBook)
Wrapper on AddressBook.framework that gives easy access to native address book without pain in a head.
```swift
let addressBook = APAddressBook()
addressBook.fieldsMask = APContactField.Phones
addressBook.loadContacts { (contacts, error) in
}
```

### Database, persistence, cache
#### [Realm](https://realm.io/docs/objc/latest)
Mobile database: a replacement for SQLite & Core Data.
```swift
let realm = RLMRealm.defaultRealm()
realm.beginWriteTransaction()
let obj = createOrUpdateInDefaultRealmWithValue(["id":"1"])
obj.name = "test name"
realm.commitWriteTransaction()
```

### Demo, debug
#### [COSTouchVisualizer](https://github.com/conopsys/COSTouchVisualizer)
Visualize touches, gestures and long presses on your iPhone or iPad.
```swift
// add DEMO flag in Debug build parameters and run this code in AppDelegate didFinishLaunchingWithOptions
#if DEMO
var bounds = UIScreen.mainScreen().bounds
if UIDevice.currentDevice().userInterfaceIdiom == UIUserInterfaceIdiom.Pad && !UIInterfaceOrientationIsLandscape(UIApplication.sharedApplication().statusBarOrientation) {
	bounds.size = CGSizeMake(bounds.size.height, bounds.size.width)
}
window = COSTouchVisualizerWindow(frame: bounds)
#endif
```

### Events
#### [Eventer](https://github.com/stanislavfeldman/Eventer)
Type-safe publish/subscribe to enum events in Swift.
```swift
Eventer.subscribe(Events.User.Followed, action: self.onNeedToReload)
Eventer.publish(Events.User.Followed)
```

### Extensions
#### [ExSwift](https://github.com/pNre/ExSwift)
A set of Swift extensions for standard types and classes.
```swift
let array = [1, 2, 3, 4, 5]
array.find(3)
```

### Futures, callbacks
#### [FutureKit](https://github.com/FutureKit/FutureKit)
A Swift based Future/Promises Library for IOS and OS X.
```swift
class MyClass {
	class func getSmth() -> Future<Int> {
		let promise = Promise<Int>()
		SomeClass.methodWithCallback { (result) in
			if result != nil {
				promise.completeWithSuccess(result)			}
			else {
				promise.completeWithFail("fail")			}		}
		return promise
	}
}
MyClass.getSmth()
.onSuccess(.Main) { (result) in
}
.onFail { _ in
}
```

### HTTP
#### [Net](https://github.com/nghialv/Net)
Http Request wrapper written in Swift.
```swift
let net = Net(baseUrlString: "https://api.foursquare.com/v2")
var params:[String:AnyObject] = ["client_id": FoursquareClientId, "client_secret": FoursquareClientSecret, "v": "20150702"]
GET("/venues/search", params: params, successHandler: { response in
}, failureHandler: { error in
}
```

### HUDs, alerts, messages
#### [CRToast](https://github.com/cruffenach/CRToast)
A modern iOS toast view that can fit your notification needs.
```swift
let params = [kCRToastTextKey: message, kCRToastBackgroundColorKey: UIColor.fromHex(0x98DB23), kCRToastTextColorKey: UIColor.whiteColor()]
CRToastManager.showNotificationWithOptions(params, apperanceBlock: nil, completionBlock: nil)
```

#### [SVProgressHUD](https://github.com/TransitApp/SVProgressHUD)
A clean and lightweight progress HUD for your iOS app.
```swift
SVProgressHUD.showWithStatus("Saving...")
SVProgressHUD.dismiss()
```

### Images
#### [SDWebImage](https://github.com/rs/SDWebImage)
Asynchronous image downloader with cache support as a UIImageView category.
```swift
photoView.sd_setImageWithURL(NSURL(string: photo))
```
