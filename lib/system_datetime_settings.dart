import 'system_datetime_settings_platform_interface.dart';

class SystemDatetimeSettings {
  static SystemDatetimeSettings get instance => SystemDatetimeSettings();

  Future<bool> isAutomaticTimeEnabled() =>
      SystemDatetimeSettingsPlatform.instance.isAutomaticTimeEnabled();

  Future<void> openDateTimeSettings() =>
      SystemDatetimeSettingsPlatform.instance.openDateTimeSettings();

  // Future<bool> initializeTrueTime({
  //   String ntpHost = "time.google.com",
  //   int timeout = 5000,
  //   bool logging = false,
  //   int retryCount = 5,
  // }) => SystemDatetimeSettingsPlatform.instance.initializeTrueTime(
  //   ntpHost: ntpHost,
  //   timeout: timeout,
  //   logging: logging,
  //   retryCount: retryCount,
  // );
  //
  // Future<DateTime?> getTrueTime() =>
  //     SystemDatetimeSettingsPlatform.instance.getTrueTime();
}
