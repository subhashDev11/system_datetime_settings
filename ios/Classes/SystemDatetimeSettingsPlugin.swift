import Flutter
import UIKit
import TrueTime

public class SystemDatetimeSettingsPlugin: NSObject, FlutterPlugin {
    private let client = TrueTimeClient.sharedInstance
    private var initialized = false

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "system_datetime_settings",
            binaryMessenger: registrar.messenger()
        )
        let instance = SystemDatetimeSettingsPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "isAutomaticTimeEnabled":
            checkTimeCorrectness { isCorrect in
                result(isCorrect)
            }

        case "openDateTimeSettings":
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
            result(nil)

        case "initializeTrueTime":
            let args = call.arguments as? [String: Any]
            let logging = args?["logging"] as? Bool ?? false

            if self.initialized {
                result(true)
            }
            
            if logging {
                print("⏱ Initializing TrueTime iOS…")
            }
            
            if self.initialized{
                client.start()
                client.fetchIfNeeded(completion:  { fetchResult in
                    switch fetchResult {
                    case .success(_):
                        self.initialized = true
                        result(true)
                    case .failure(let error):
                        result(FlutterError(code: "TRUETIME_INIT_ERROR",
                                            message: error.localizedDescription,
                                            details: nil))
                    }
                })
            }else {
                result(true)
            }

        case "getTrueTime":
            if !initialized {
                result(FlutterError(code: "TRUETIME_NOT_INITIALIZED",
                                    message: "Call initializeTrueTime first",
                                    details: nil))
                return
            }

            if let referenceTime = client.referenceTime {
                let date = referenceTime.now()
                result(Int64(date.timeIntervalSince1970 * 1000)) // epoch millis
            } else {
                result(FlutterError(code: "TRUETIME_ERROR",
                                    message: "Reference time not available",
                                    details: nil))
            }

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func checkTimeCorrectness(completion: @escaping (Bool) -> Void) {
        client.start()
        client.fetchIfNeeded(completion:  { fetchResult in
            switch fetchResult {
            case let .success(referenceTime):
                let deviceNow = Date()
                let networkNow = referenceTime.now()
                let diff = abs(deviceNow.timeIntervalSince(networkNow))
                completion(diff < 30) // ✅ drift less than 30 sec
            case .failure(_):
                completion(false)
            }
        })
    }
}
