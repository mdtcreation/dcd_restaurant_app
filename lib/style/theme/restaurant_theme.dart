import 'package:dcd_restaurant_app/style/colors/restaurant_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RestaurantTheme {
  static TextTheme _buildTextTheme(Brightness brightness) {
    final textColor = brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
    final base = GoogleFonts.rethinkSansTextTheme().apply(bodyColor: textColor);

    return base.copyWith(
      displayLarge: GoogleFonts.calSans(
        textStyle: base.displayLarge,
        fontSize: 57,
        fontWeight: FontWeight.w700,
        height: 1.11,
        letterSpacing: -2,
        color: textColor,
      ),
      displayMedium: GoogleFonts.calSans(
        textStyle: base.displayMedium,
        fontSize: 45,
        fontWeight: FontWeight.w600,
        height: 1.17,
        letterSpacing: -1,
        color: textColor,
      ),
      displaySmall: GoogleFonts.calSans(
        textStyle: base.displaySmall,
        fontSize: 36,
        fontWeight: FontWeight.w500,
        height: 1.25,
        letterSpacing: -1,
        color: textColor,
      ),
      headlineLarge: GoogleFonts.calSans(
        textStyle: base.headlineLarge,
        color: textColor,
      ),
      headlineMedium: GoogleFonts.calSans(
        textStyle: base.headlineMedium,
        color: textColor,
      ),
      headlineSmall: GoogleFonts.calSans(
        textStyle: base.headlineSmall,
        color: textColor,
      ),
    );
  }

  static AppBarTheme get _appBarTheme {
    return AppBarTheme(
      titleTextStyle: _buildTextTheme(Brightness.dark).headlineLarge,
      toolbarTextStyle: _buildTextTheme(Brightness.dark).titleLarge,
      backgroundColor: RestaurantColors.red.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      colorSchemeSeed: RestaurantColors.red.color,
      brightness: Brightness.light,
      textTheme: _buildTextTheme(Brightness.light),
      useMaterial3: true,
      appBarTheme: _appBarTheme,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      colorSchemeSeed: RestaurantColors.red.color,
      brightness: Brightness.dark,
      textTheme: _buildTextTheme(Brightness.dark),
      useMaterial3: true,
      appBarTheme: _appBarTheme,
    );
  }
}
