import 'package:dcd_restaurant_app/provider/restaurant_detail_provider.dart';
import 'package:dcd_restaurant_app/screen/detail/detail_data.dart';
import 'package:dcd_restaurant_app/screen/detail/detail_error.dart';
import 'package:dcd_restaurant_app/screen/detail/detail_loading.dart';
import 'package:dcd_restaurant_app/static/restaurant_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatefulWidget {
  final String id;
  const DetailScreen({super.key, required this.id});

  @override
  State<StatefulWidget> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<RestaurantDetailProvider>().fetchRestaurantDetail(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RestaurantDetailProvider>(
        builder: (context, value, child) {
          return switch (value.resultState) {
            RestaurantDetailLoadingState() => DetailLoading(),
            RestaurantDetailErrorState(message: var error) => DetailError(
              message: error,
            ),
            RestaurantDetailLoadedState(restaurant: var rest) => DetailData(
              rest: rest,
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
