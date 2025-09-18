import 'package:flutter_test/flutter_test.dart';
import 'package:system_datetime_settings/system_datetime_settings.dart';
import 'package:system_datetime_settings/system_datetime_settings_platform_interface.dart';
import 'package:system_datetime_settings/system_datetime_settings_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSystemDatetimeSettingsPlatform
    with MockPlatformInterfaceMixin
    implements SystemDatetimeSettingsPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<bool> isAutomaticTimeEnabled() {
    // TODO: implement isAutomaticTimeEnabled
    throw UnimplementedError();
  }

  @override
  Future<void> openDateTimeSettings() {
    // TODO: implement openDateTimeSettings
    throw UnimplementedError();
  }

  @override
  Future<DateTime?> getTrueTime() {
    // TODO: implement getTrueTime
    throw UnimplementedError();
  }

  @override
  Future<bool> initializeTrueTime({String ntpHost = "time.google.com", int timeout = 5000, bool logging = false, int retryCount = 5}) {
    // TODO: implement initializeTrueTime
    throw UnimplementedError();
  }
}

void main() {
  final SystemDatetimeSettingsPlatform initialPlatform = SystemDatetimeSettingsPlatform.instance;

  test('$MethodChannelSystemDatetimeSettings is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSystemDatetimeSettings>());
  });

}
