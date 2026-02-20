import 'package:flutter/material.dart';

class Setting {
  bool darkMode;
  bool notifyMe;

  Setting({required this.darkMode, required this.notifyMe});

  ThemeMode getThemeMode() {
    return switch (darkMode) {
      true => ThemeMode.dark,
      false => ThemeMode.light,
    };
  }

  Setting copyWith({bool? darkMode, bool? notifyMe}) {
    return Setting(
      darkMode: darkMode ?? this.darkMode,
      notifyMe: notifyMe ?? this.notifyMe,
    );
  }
}
