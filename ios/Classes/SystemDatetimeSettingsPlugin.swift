import Flutter
import UIKit

public class SystemDatetimeSettingsPlugin: NSObject, FlutterPlugin {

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
            result(nil)
            
        case "openDateTimeSettings":
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
            result(nil)

    
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
