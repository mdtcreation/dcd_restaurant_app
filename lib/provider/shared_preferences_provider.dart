import 'package:dcd_restaurant_app/data/model/types/setting.dart';
import 'package:dcd_restaurant_app/services/shared_preferences_service.dart';
import 'package:flutter/widgets.dart';

class SharedPreferencesProvider extends ChangeNotifier {
  final SharedPreferencesService _service;

  SharedPreferencesProvider(this._service);

  String _message = "";
  String get message => _message;

  Setting? _setting;
  Setting? get setting => _setting;

  Future<void> saveSetting(Setting sets) async {
    try {
      await _service.saveSettingValue(sets);
    } catch (e) {
      _message = "Failed to save your data";
    }
    notifyListeners();
  }

  Future<Setting?> getSettingValue() async {
    try {
      _setting = _service.getSettingValue();
      _message = "Settings Ready";
    } catch (e) {
      _message = "Failed to get your data";
    }
    notifyListeners();
    return _setting;
  }
}
