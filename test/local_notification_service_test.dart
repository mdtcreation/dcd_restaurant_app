import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:dcd_restaurant_app/services/local_notification_service.dart';

void main() {
  const MethodChannel channel = MethodChannel('flutter_timezone');

  setUp(() {
    // Ensure binding is initialized before setting mock handlers
    TestWidgetsFlutterBinding.ensureInitialized();
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == 'getLocalTimezone') {
        // return a map matching the TimezoneInfo structure
        // use a real timezone identifier so tz.getLocation can resolve it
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

    // call the method under test
    await service.configureLocalTimeZone();

    // after configuration, tz.local.name should match the mocked identifier
    expect(tz.local.name, equals('Asia/Jakarta'));
  });
}
