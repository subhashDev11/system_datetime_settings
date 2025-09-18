import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'system_datetime_settings_platform_interface.dart';

/// An implementation of [SystemDatetimeSettingsPlatform] that uses method channels.
class MethodChannelSystemDatetimeSettings
    extends SystemDatetimeSettingsPlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('system_datetime_settings');

  @override
  Future<bool> isAutomaticTimeEnabled() async {
    final bool result = await methodChannel.invokeMethod('isAutomaticTimeEnabled');
    return result;
  }

  @override
  Future<void> openDateTimeSettings() async {
    await methodChannel.invokeMethod('openDateTimeSettings');
  }

  // @override
  // Future<bool> initializeTrueTime({
  //   String ntpHost = "time.google.com",
  //   int timeout = 5000,
  //   bool logging = false,
  //   int retryCount = 5,
  // }) async {
  //   final bool result = await methodChannel.invokeMethod(
  //     'initializeTrueTime',
  //     {
  //       'ntpHost': ntpHost,
  //       'timeout': timeout,
  //       'logging': logging,
  //       'retryCount': retryCount,
  //     },
  //   );
  //   return result;
  // }
  //
  // @override
  // Future<DateTime?> getTrueTime() async {
  //   final int? millis = await methodChannel.invokeMethod('getTrueTime');
  //   return millis != null ? DateTime.fromMillisecondsSinceEpoch(millis) : null;
  // }
}
