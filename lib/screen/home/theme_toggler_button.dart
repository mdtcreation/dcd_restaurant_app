import 'package:dcd_restaurant_app/provider/theme_provider.dart';
import 'package:dcd_restaurant_app/style/colors/restaurant_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeTogglerButton extends StatefulWidget {
  final ThemeMode mode;
  const ThemeTogglerButton({super.key, required this.mode});

  @override
  State<ThemeTogglerButton> createState() => _ThemeTogglerButtonState();
}

class _ThemeTogglerButtonState extends State<ThemeTogglerButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<ThemeProvider>().setThemeMode(
          widget.mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
        );
      },
      icon: Icon(
        widget.mode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
        color: RestaurantColors.white.color,
      ),
    );
  }
}
