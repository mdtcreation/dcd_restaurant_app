import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/provider/restaurant_detail_provider.dart';
import 'package:dcd_restaurant_app/screen/review/review_data.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:dcd_restaurant_app/static/restaurant_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReviewScreen extends StatefulWidget {
  final Restaurant rest;
  const ReviewScreen({super.key, required this.rest});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Reviews", style: Theme.of(context).textTheme.labelSmall),
            Text(widget.rest.name),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<RestaurantDetailProvider>(
          builder: (context, provider, child) {
            return switch (provider.resultState) {
              RestaurantDetailLoadingState() => const Center(
                child: CircularProgressIndicator(),
              ),
              RestaurantDetailErrorState(message: var error) => Center(
                child: Text(error),
              ),
              RestaurantDetailLoadedState(restaurant: var rest) => ReviewData(
                customerReviews: rest.customerReviews!,
              ),
              _ => const SizedBox.shrink(),
            };
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final res = await Navigator.pushNamed(
            context,
            NavRoute.reviewAddRoute.name,
            arguments: widget.rest,
          );
          if (res == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Review added successfully")),
            );
            context.read<RestaurantDetailProvider>().fetchRestaurantDetail(
              widget.rest.id,
            );
          }
        },
        label: const Text("Add Review"),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
