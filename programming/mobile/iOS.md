# Libraries

## Contacts
### [APAddressBook](https://github.com/Alterplay/APAddressBook)
Wrapper on AddressBook.framework that gives easy access to native address book without pain in a head.
```swift
let addressBook = APAddressBook()
addressBook.fieldsMask = APContactField.Phones
addressBook.loadContacts { (contacts, error) in
}
```

## Events
### [Eventer](https://github.com/stanislavfeldman/Eventer)
Type-safe publish/subscribe to enum events in Swift.
```swift
Eventer.subscribe(Events.User.Followed, action: self.onNeedToReload)
Eventer.publish(Events.User.Followed)
```

## Extensions
### [ExSwift](https://github.com/pNre/ExSwift)
A set of Swift extensions for standard types and classes.
```swift
let array = [1, 2, 3, 4, 5]
array.find(3)
```

## Futures, callbacks
### [FutureKit](https://github.com/FutureKit/FutureKit)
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

## HTTP
### [Net](https://github.com/nghialv/Net)
Http Request wrapper written in Swift.
```swift
let net = Net(baseUrlString: "https://api.foursquare.com/v2")
var params:[String:AnyObject] = ["client_id": FoursquareClientId, "client_secret": FoursquareClientSecret, "v": "20150702"]
GET("/venues/search", params: params, successHandler: { response in
}, failureHandler: { error in
}
```

## Images
### [SDWebImage](https://github.com/rs/SDWebImage)
Asynchronous image downloader with cache support as a UIImageView category.
```swift
photoView.sd_setImageWithURL(NSURL(string: photo))
```

## HUD
### [SVProgressHUD](https://github.com/TransitApp/SVProgressHUD)
A clean and lightweight progress HUD for your iOS app.
```swift
SVProgressHUD.showWithStatus("Saving...")
SVProgressHUD.dismiss()
```
