# Libraries

## Extensions
### [ExSwift](https://github.com/pNre/ExSwift)
A set of Swift extensions for standard types and classes.
```swift
let array = [1, 2, 3, 4, 5]
array.find(3)
```

## Events
### [Eventer](https://github.com/stanislavfeldman/Eventer)
Type-safe publish/subscribe to enum events in Swift.
```swift
Eventer.subscribe(Events.User.Followed, action: self.onNeedToReload)
Eventer.publish(Events.User.Followed)
```

## Futures, callbacks
### [FutureKit](https://github.com/FutureKit/FutureKit)
A Swift based Future/Promises Library for IOS and OS X.
```swift
class GeoFinder {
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

## Contacts
### [APAddressBook](https://github.com/Alterplay/APAddressBook)
Wrapper on AddressBook.framework that gives easy access to native address book without pain in a head.
```swift
let addressBook = APAddressBook()
addressBook.fieldsMask = APContactField.Phones
addressBook.loadContacts { (contacts, error) in
}
```