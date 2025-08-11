import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
let pedometer = CMPedometer()
    var channel: FlutterMethodChannel?

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        let controller = window?.rootViewController as! FlutterViewController
        channel = FlutterMethodChannel(name: "step_counter", binaryMessenger: controller.binaryMessenger)

        channel?.setMethodCallHandler { [weak self] (call, result) in
            if call.method == "startStepUpdates" {
                self?.startStepUpdates()
                result(nil)
            } else {
                result(FlutterMethodNotImplemented)
            }
        }

        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    func startStepUpdates() {
        if CMPedometer.isStepCountingAvailable() {
            pedometer.startUpdates(from: Date()) { [weak self] data, error in
                guard let steps = data?.numberOfSteps else { return }
                DispatchQueue.main.async {
                    self?.channel?.invokeMethod("onStepChanged", arguments: steps.intValue)
                }
            }
        }
    }
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    StepCounterPlugin.register(with: self.registrar(forPlugin: "step_counter")!)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

}
