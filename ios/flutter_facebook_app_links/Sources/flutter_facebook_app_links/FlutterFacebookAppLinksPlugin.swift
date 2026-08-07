import Flutter
import UIKit
import FBSDKCoreKit

/// Upstream 3.1.0'daki SwiftFlutterFacebookAppLinksPlugin ile davranışsal olarak aynıdır;
/// tek fark ObjC köprüsünün (Classes/FlutterFacebookAppLinksPlugin.h/.m) kaldırılıp sınıfın
/// doğrudan pubspec'teki `pluginClass` adını taşımasıdır. Böylece aynı kaynak hem SPM hem
/// CocoaPods tarafından derlenebiliyor.
@objc(FlutterFacebookAppLinksPlugin)
public class FlutterFacebookAppLinksPlugin: NSObject, FlutterPlugin {

    private var deepLinkUrl: String = ""

    public static func register(with registrar: FlutterPluginRegistrar) {
        let instance = FlutterFacebookAppLinksPlugin()
        let channel = FlutterMethodChannel(
            name: "plugins.remedia.it/flutter_facebook_app_links",
            binaryMessenger: registrar.messenger()
        )

        instance.initializeSDK()

        registrar.addMethodCallDelegate(instance, channel: channel)
        registrar.addApplicationDelegate(instance)
    }

    public func detachFromEngine(for registrar: FlutterPluginRegistrar) {
        // No-op
    }

    public func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [AnyHashable: Any] = [:]
    ) -> Bool {
        Settings.shared.isAdvertiserTrackingEnabled = false

        let facebookLaunchOptions = launchOptions as? [UIApplication.LaunchOptionsKey: Any]
        ApplicationDelegate.shared.application(
            application,
            didFinishLaunchingWithOptions: facebookLaunchOptions
        )

        AppLinkUtility.fetchDeferredAppLink { [weak self] url, error in
            if let error = error {
                print("flutter_facebook_app_links: deferred app link error: \(error.localizedDescription)")
            }
            if let url = url {
                self?.deepLinkUrl = url.absoluteString
            }
        }

        return true
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getPlatformVersion":
            result("iOS " + UIDevice.current.systemVersion)
        case "initFBLinks":
            initializeSDK()
            result(nil)
        case "getDeepLinkUrl":
            result(deepLinkUrl)
        case "activateApp":
            AppEvents.shared.activateApp()
            result(true)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func initializeSDK() {
        ApplicationDelegate.shared.initializeSDK()
    }
}
