Pod::Spec.new do |s|
  s.name = 'HappyLiveSDK'
  s.version = '0.1.1'
  s.summary = 'Swift SDK for Happy Live digital avatar calls.'
  s.homepage = 'https://help.aliyun.com/zh/model-studio/'
  s.author = 'Happy Live SDK'

  s.license = {
    :type => 'Proprietary',
    :text => 'Copyright © 2026 Alibaba. All rights reserved.'
  }

  s.source = { :git => "https://github.com/Future-Living-Lab/happy-live-sdk-ios.git", :tag => "#{s.version}" }
  s.ios.deployment_target = '15.0'
  s.cocoapods_version = '>= 1.9.0'
  s.default_subspecs = ['SDK']

  s.subspec 'Core' do |core|
    core.vendored_frameworks = 'HappyLiveCore.xcframework'
  end

  s.subspec 'Stream' do |stream|
    stream.vendored_frameworks = 'HappyLiveStream.xcframework'
  end

  s.subspec 'StreamMoQ' do |moq|
    moq.vendored_frameworks = 'HappyLiveStreamMoQ.xcframework'
    moq.dependency 'HappyLiveSDK/Stream'
    moq.dependency 'AoqClientSdk'
    moq.dependency 'AoqScreenShare'
    moq.dependency 'AoqPluginOpus'
  end

  s.subspec 'SDK' do |sdk|
    sdk.vendored_frameworks = 'HappyLiveSDK.xcframework'
    sdk.dependency 'HappyLiveSDK/Core'
    sdk.dependency 'HappyLiveSDK/Stream'
    sdk.dependency 'HappyLiveSDK/StreamMoQ'
  end
end
