# HappyLiveSDK iOS

[简体中文](README-CN.md)

## Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies**. Enter `git@gitlab.alibaba-inc.com:happylive-open/happy-live-sdk-ios.git` and choose a version or branch that contains `Package.swift`. To use a local checkout, choose **Add Local** and select the repository folder.
2. Add the `HappyLiveSDK` product to your app target. Set the app's minimum deployment target to iOS 15 or later.
3. Download AOQ 1.4.2 for iOS from the [Alibaba Cloud SDK downloads page](https://www.alibabacloud.com/help/en/model-studio/realtime-sdk-download). Extract `AoqClientSdk.framework`, `PluginOpus.framework`, and `AoqScreenShare.framework` and add them to your app target. Under **Frameworks, Libraries, and Embedded Content**, set all three to **Embed & Sign**.

```swift
import HappyLiveSDK
```

`HappyLiveSDK` and `HappyLiveStreamMoQ` link against AOQ. When using the official AOQ binaries, build for an arm64 iOS device. The standalone `HappyLiveCore` and `HappyLiveStream` products support arm64 iOS devices and the iOS Simulator on Apple silicon.

## CocoaPods

Add `HappyLiveSDK` to your `Podfile` and replace `YourApp` with your Xcode target name.

```ruby
source 'https://cdn.cocoapods.org/'

platform :ios, '15.0'

target 'YourApp' do
  use_frameworks!

  pod 'HappyLiveSDK',
      :git => 'git@gitlab.alibaba-inc.com:happylive-open/happy-live-sdk-ios.git',
      :tag => '0.1.0'
end
```

Run `pod install` from the directory containing your `Podfile`, then open the generated `.xcworkspace`. The Git repository requires SSH read access. The public CocoaPods source provides the AOQ dependencies.
