import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // مطلوب لعرض الإشعارات المحلية أثناء فتح التطبيق (foreground).
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    registerSeasonIcon(engineBridge.applicationRegistrar.messenger())
  }

  /// The season's icon («IconRamadan», … in Assets.xcassets). iOS itself tells the user each time it changes.
  private func registerSeasonIcon(_ messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "app/season_icon", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      let app = UIApplication.shared
      switch call.method {
      case "current":
        result(app.alternateIconName.map { $0.replacingOccurrences(of: "Icon", with: "").lowercased() })
      case "show":
        guard app.supportsAlternateIcons else {
          result(FlutterError(code: "unsupported", message: nil, details: nil))
          return
        }
        let season = call.arguments as? String
        app.setAlternateIconName(season.map { "Icon" + $0.capitalized }) { error in
          result(error.map { FlutterError(code: "failed", message: $0.localizedDescription, details: nil) })
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
