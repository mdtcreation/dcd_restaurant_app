import 'package:dcd_restaurant_app/data/model/types/setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences _prefs;

  SharedPreferencesService(this._prefs);

  static const String _keyDarkMode = "RA_DARK_MODE";
  static const String _keyNotify = "RA_NOTIFY";

  Future<void> saveSettingValue(Setting sets) async {
    try {
      await _prefs.setBool(_keyDarkMode, sets.darkMode);
      await _prefs.setBool(_keyNotify, sets.notifyMe);
    } catch (e) {
      throw Exception("Shared preferences cannot save the setting value.");
    }
  }

  Setting getSettingValue() {
    return Setting(
      darkMode: _prefs.getBool(_keyDarkMode) ?? false,
      notifyMe: _prefs.getBool(_keyNotify) ?? false,
    );
  }
}
