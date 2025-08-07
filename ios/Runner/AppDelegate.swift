import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    let userApiImpl = UserApiImpl()
    let messenger = self.flutterEngine?.binaryMessenger
    if let messenger = messenger {
        Pigeon.UserApi.setup(messenger, api: userApiImpl)
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
