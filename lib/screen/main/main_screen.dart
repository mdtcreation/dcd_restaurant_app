import 'package:dcd_restaurant_app/provider/main_nav_provider.dart';
import 'package:dcd_restaurant_app/screen/favorite/favorite_screen.dart';
import 'package:dcd_restaurant_app/screen/home/home_screen.dart';
import 'package:dcd_restaurant_app/screen/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MainNavProvider>(
        builder: (context, value, child) {
          return switch (value.currentIndex) {
            1 => FavoriteScreen(),
            2 => SettingsScreen(),
            _ => HomeScreen(),
          };
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: context.watch<MainNavProvider>().currentIndex,
        onTap: (value) {
          context.read<MainNavProvider>().setIndex(value);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
