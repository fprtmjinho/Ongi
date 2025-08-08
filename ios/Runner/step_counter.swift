import Flutter
import UIKit
import CoreMotion

public class StepCounterPlugin: NSObject, FlutterPlugin {
  let pedometer = CMPedometer()
  var channel: FlutterMethodChannel?

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "step_counter", binaryMessenger: registrar.messenger())
    let instance = StepCounterPlugin()
    instance.channel = channel
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "startStepUpdates":
      startStepUpdates()
      result(nil)
    case "getStepsFromTo":
      guard let args = call.arguments as? [String: Any],
            let fromMillis = args["from"] as? Int64,
            let toMillis = args["to"] as? Int64 else {
        result(FlutterError(code: "INVALID_ARGS", message: "Invalid arguments", details: nil))
        return
      }

      let fromDate = Date(timeIntervalSince1970: TimeInterval(fromMillis) / 1000)
      let toDate = Date(timeIntervalSince1970: TimeInterval(toMillis) / 1000)

      pedometer.queryPedometerData(from: fromDate, to: toDate) { (data, error) in
        if let error = error {
          result(FlutterError(code: "PEDOMETER_ERROR", message: error.localizedDescription, details: nil))
        } else if let data = data {
          result(Int(data.numberOfSteps))
        }
      }

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func startStepUpdates() {
    if CMPedometer.isStepCountingAvailable() {
      pedometer.startUpdates(from: Date()) { [weak self] (data, error) in
        guard let stepCount = data?.numberOfSteps, error == nil else {
          return
        }
        DispatchQueue.main.async {
          self?.channel?.invokeMethod("onStepChanged", arguments: Int(stepCount))
        }
      }
    }
  }
}
