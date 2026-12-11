# HappyLiveSDK iOS

## Swift Package Manager

1. 在 Xcode 中选择 **File > Add Package Dependencies**，输入仓库地址 `git@gitlab.alibaba-inc.com:happylive-open/happy-live-sdk-ios.git`，选择包含 `Package.swift` 的版本或分支。本地检出可通过 **Add Local** 选择本仓库目录。
2. 将 `HappyLiveSDK` 产品添加到 App target。App 的最低部署版本为 iOS 15 或更高版本。
3. 从[阿里云 SDK 下载页](https://www.alibabacloud.com/help/zh/model-studio/realtime-sdk-download)获取 iOS AOQ 1.4.2。把解压后的 `AoqClientSdk.framework`、`PluginOpus.framework` 和 `AoqScreenShare.framework` 添加到 App target，在 **Frameworks, Libraries, and Embedded Content** 中将三者设为 **Embed & Sign**。

```swift
import HappyLiveSDK
```

`HappyLiveSDK` 和 `HappyLiveStreamMoQ` 会链接 AOQ。配合官方 AOQ 二进制使用时，请选择 arm64 iOS 真机作为构建目标。独立的 `HappyLiveCore` 和 `HappyLiveStream` 产品支持 arm64 真机和 Apple Silicon 模拟器。

## CocoaPods

在 `Podfile` 中添加 `HappyLiveSDK`，将 `YourApp` 替换为实际的 Xcode target 名称。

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

在 `Podfile` 所在目录运行 `pod install`，然后打开生成的 `.xcworkspace`。接入方需要有 Git 仓库的 SSH 读取权限。AOQ 依赖由 CocoaPods 公共源提供。
