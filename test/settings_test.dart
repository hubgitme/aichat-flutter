import 'package:aichat/settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('temperature setting', () {
    test('defaults to 0.7 for existing settings and persists changes',
        () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});

      final settings = await AppSettings.load();
      expect(settings.temperature, 0.7);

      settings.temperature = 1.24;
      await settings.save();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getDouble('aichat_temperature'), 1.2);

      final reloaded = await AppSettings.load();
      expect(reloaded.temperature, 1.2);
    });

    test('invalid stored temperature falls back to 0.7', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'aichat_temperature': 9.0,
      });

      final settings = await AppSettings.load();
      expect(settings.temperature, 0.7);
    });
  });
}
