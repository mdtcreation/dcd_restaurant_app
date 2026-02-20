import 'package:dcd_restaurant_app/data/model/types/setting.dart';
import 'package:flutter/widgets.dart';

class SettingProvider extends ChangeNotifier {
  Setting _setting;

  SettingProvider([Setting? initial])
    : _setting = initial ?? Setting(darkMode: false, notifyMe: false);

  Setting get setting => _setting;

  void setSettings(Setting sets) {
    _setting = sets;
    notifyListeners();
  }
}
