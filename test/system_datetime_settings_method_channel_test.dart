import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_datetime_settings/system_datetime_settings_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelSystemDatetimeSettings platform = MethodChannelSystemDatetimeSettings();
  const MethodChannel channel = MethodChannel('system_datetime_settings');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

}
