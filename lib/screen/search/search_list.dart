import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/screen/home/restaurant_card.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:flutter/material.dart';

class SearchList extends StatelessWidget {
  const SearchList({super.key, required this.founded, required this.list});

  final int founded;
  final List<Restaurant> list;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Ditemukan $founded restoran"),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final restaurant = list[index];
                return RestaurantCard(
                  restaurant: restaurant,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      NavRoute.detailRoute.name,
                      arguments: restaurant.id,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
