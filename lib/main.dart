import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/provider/local_db_provider.dart';
import 'package:dcd_restaurant_app/provider/local_notification_provider.dart';
import 'package:dcd_restaurant_app/provider/main_nav_provider.dart';
import 'package:dcd_restaurant_app/provider/restaurant_detail_provider.dart';
import 'package:dcd_restaurant_app/provider/restaurant_list_provider.dart';
import 'package:dcd_restaurant_app/provider/review_add_provider.dart';
import 'package:dcd_restaurant_app/provider/search_provider.dart';
import 'package:dcd_restaurant_app/provider/setting_provider.dart';
import 'package:dcd_restaurant_app/provider/shared_preferences_provider.dart';
import 'package:dcd_restaurant_app/provider/theme_provider.dart';
import 'package:dcd_restaurant_app/screen/detail/detail_screen.dart';
import 'package:dcd_restaurant_app/screen/main/main_screen.dart';
import 'package:dcd_restaurant_app/screen/review/review_add_screen.dart';
import 'package:dcd_restaurant_app/screen/review/review_screen.dart';
import 'package:dcd_restaurant_app/screen/search/search_screen.dart';
import 'package:dcd_restaurant_app/services/local_notification_service.dart';
import 'package:dcd_restaurant_app/services/shared_preferences_service.dart';
import 'package:dcd_restaurant_app/services/sqlite_service.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:dcd_restaurant_app/style/theme/restaurant_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final localNotificationService = LocalNotificationService();
  await localNotificationService.init();
  await localNotificationService.configureLocalTimeZone();

  runApp(
    MultiProvider(
      providers: [
        Provider(create: (context) => SharedPreferencesService(prefs)),
        ChangeNotifierProvider(
          create: (context) => SharedPreferencesProvider(
            context.read<SharedPreferencesService>(),
          ),
        ),
        Provider(create: (context) => SqliteService()),
        ChangeNotifierProvider(
          create: (context) => LocalDbProvider(context.read<SqliteService>()),
        ),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        Provider(create: (context) => ApiService()),
        ChangeNotifierProvider(create: (context) => MainNavProvider()),
        ChangeNotifierProvider(
          create: (context) =>
              RestaurantListProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              RestaurantDetailProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => ReviewAddProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => SearchProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) {
            final saved = context
                .read<SharedPreferencesService>()
                .getSettingValue();
            return SettingProvider(saved);
          },
        ),
        Provider(create: (context) => localNotificationService),
        ChangeNotifierProvider(
          create: (context) => LocalNotificationProvider(
            context.read<LocalNotificationService>(),
          )..requestPermissions(),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Restaurant App",
      theme: RestaurantTheme.lightTheme,
      darkTheme: RestaurantTheme.darkTheme,
      themeMode: context.watch<SettingProvider>().setting.getThemeMode(),
      initialRoute: NavRoute.mainRoute.name,
      routes: {
        NavRoute.mainRoute.name: (context) => const MainScreen(),
        NavRoute.detailRoute.name: (context) => DetailScreen(
          id: ModalRoute.of(context)?.settings.arguments as String,
        ),
        NavRoute.reviewRoute.name: (context) => ReviewScreen(
          rest: ModalRoute.of(context)?.settings.arguments as Restaurant,
        ),
        NavRoute.reviewAddRoute.name: (context) => ReviewAddScreen(
          rest: ModalRoute.of(context)?.settings.arguments as Restaurant,
        ),
        NavRoute.searchRoute.name: (context) => const SearchScreen(),
      },
    );
  }
}
