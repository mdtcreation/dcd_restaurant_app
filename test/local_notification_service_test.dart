import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:dcd_restaurant_app/services/local_notification_service.dart';

void main() {
  const MethodChannel channel = MethodChannel('flutter_timezone');

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == 'getLocalTimezone') {
        return {'identifier': 'Asia/Jakarta'};
      }
      return null;
    });
  });

  tearDown(() {
    channel.setMockMethodCallHandler(null);
  });

  test('configureLocalTimeZone sets tz.local to locale identifier', () async {
    final service = LocalNotificationService();

    await service.configureLocalTimeZone();

    expect(tz.local.name, equals('Asia/Jakarta'));
  });
}
