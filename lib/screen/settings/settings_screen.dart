import 'package:dcd_restaurant_app/provider/local_notification_provider.dart';
import 'package:dcd_restaurant_app/provider/setting_provider.dart';
import 'package:dcd_restaurant_app/provider/shared_preferences_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();

    final shPref = context.read<SharedPreferencesProvider>();
    final sets = context.read<SettingProvider>();

    Future.microtask(() async {
      final setSaved = await shPref.getSettingValue();
      if (setSaved != null) {
        sets.setSettings(setSaved);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(8.0),
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Settings",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.dark_mode),
                      Text(
                        "Dark Mode",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  Consumer<SettingProvider>(
                    builder: (context, val, child) {
                      return Switch(
                        value: val.setting.darkMode,
                        onChanged: (bool vale) async {
                          final shPref = context
                              .read<SharedPreferencesProvider>();
                          final newSets = val.setting.copyWith(darkMode: vale);
                          val.setSettings(newSets);
                          await shPref.saveSetting(newSets);
                        },
                      );
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.notifications),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Notify Me before Lunch Time",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          Text(
                            "Everyday at 11:00 AM",
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Consumer<SettingProvider>(
                    builder: (context, val, child) {
                      return Switch(
                        value: val.setting.notifyMe,
                        onChanged: (bool vale) async {
                          final scaffoldMessenger = ScaffoldMessenger.of(
                            context,
                          );
                          final shPref = context
                              .read<SharedPreferencesProvider>();
                          final locNotif = context
                              .read<LocalNotificationProvider>();
                          final newSets = val.setting.copyWith(notifyMe: vale);
                          val.setSettings(newSets);
                          await shPref.saveSetting(newSets);

                          if (vale) {
                            await locNotif.scheduleDailyElevenAMNotification();
                          } else {
                            await locNotif.checkPendingNotificationRequests(
                              context,
                            );
                            final firstPending =
                                locNotif.pendingNotificationRequests.first;
                            locNotif.cancelNotification(firstPending.id);
                          }

                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                vale
                                    ? "Activated! We will inform you before lunch."
                                    : "Ok, no more notifications before lunch.",
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
