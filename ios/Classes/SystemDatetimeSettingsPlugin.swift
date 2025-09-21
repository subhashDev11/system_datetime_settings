import Flutter
import UIKit
import Foundation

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
            result(isAutomaticTimeEnabled())

        case "openDateTimeSettings":
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
            result(nil)

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    func isAutomaticTimeEnabled() -> Bool {
        // If system is set to automatic, autoupdatingCurrent should equal current
        debugPrint("Auto Time Zone: \(TimeZone.autoupdatingCurrent)")
        debugPrint("Current Time Zone: \(TimeZone.current)")

        return TimeZone.autoupdatingCurrent == TimeZone.current
    }
}
