import 'package:flutter/material.dart';

enum RestaurantColors {
  red("Red", Colors.red),
  white("White", Colors.white),
  black("Black", Colors.black);

  final String name;
  final Color color;
  const RestaurantColors(this.name, this.color);
}
