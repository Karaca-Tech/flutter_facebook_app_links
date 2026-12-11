#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#
Pod::Spec.new do |s|
  s.name             = 'flutter_facebook_app_links'
  s.version          = '3.1.0'
  s.summary          = 'A Flutter plugin to catch deferred deep links from Facebook ads with FB App Links SDK.'
  s.description      = <<-DESC
Flutter plugin for Facebook App Links SDK. Supports both Swift Package Manager and CocoaPods.
                       DESC
  s.homepage         = 'https://github.com/Karaca-Tech/flutter_facebook_app_links'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Marco Nicotra' => 'm26.nicotra@gmail.com' }
  s.source           = { :path => '.' }
  # SPM hedefiyle aynı kaynak: implementasyon tek yerde durur.
  s.source_files     = 'flutter_facebook_app_links/Sources/flutter_facebook_app_links/**/*.swift'
  s.dependency 'Flutter'
  s.dependency 'FBSDKCoreKit', '~> 19.0'
  s.swift_version    = '5.0'

  s.ios.deployment_target = '15.0'
end
