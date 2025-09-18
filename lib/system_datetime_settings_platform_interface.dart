import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'system_datetime_settings_method_channel.dart';

abstract class SystemDatetimeSettingsPlatform extends PlatformInterface {
  SystemDatetimeSettingsPlatform() : super(token: _token);

  static final Object _token = Object();

  static SystemDatetimeSettingsPlatform _instance =
  MethodChannelSystemDatetimeSettings();

  static SystemDatetimeSettingsPlatform get instance => _instance;

  static set instance(SystemDatetimeSettingsPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<bool> isAutomaticTimeEnabled();
  Future<void> openDateTimeSettings();

  // /// Initialize TrueTime (NTP sync)
  // Future<bool> initializeTrueTime({
  //   String ntpHost = "time.google.com",
  //   int timeout = 5000,
  //   bool logging = false,
  //   int retryCount = 5,
  // });
  //
  // /// Fetch accurate NTP-based time (epoch millis → DateTime)
  // Future<DateTime?> getTrueTime();
}
