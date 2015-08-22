# iOS general guide

## Programming language
You should write iOS applications in Swift because it is type-safe and more expressive language. You can write some parts of program in Objective-C, though it is not recommended.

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