import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    StepCounterPlugin.register(with: self.registrar(forPlugin: "step_counter")!)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

}
