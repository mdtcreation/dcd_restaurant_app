import 'package:dcd_restaurant_app/provider/restaurant_list_provider.dart';
import 'package:dcd_restaurant_app/screen/home/home_error.dart';
import 'package:dcd_restaurant_app/screen/home/home_list.dart';
import 'package:dcd_restaurant_app/screen/home/home_loading.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:dcd_restaurant_app/static/restaurant_list_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<RestaurantListProvider>().fetchRestaurantList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurant App"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NavRoute.searchRoute.name);
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Consumer<RestaurantListProvider>(
        builder: (context, value, child) {
          return switch (value.resultState) {
            RestaurantListLoadingState() => HomeLoading(),
            RestaurantListErrorState(message: var error) => HomeError(
              message: error,
            ),
            RestaurantListLoadedState(listRestaurant: var list) => HomeList(
              list: list,
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
