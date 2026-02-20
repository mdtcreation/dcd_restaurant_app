import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/screen/home/restaurant_card.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:flutter/material.dart';

class FavoriteList extends StatelessWidget {
  final List<Restaurant> list;

  const FavoriteList({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return list.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                Icon(Icons.question_mark, color: Colors.grey, size: 64),
                Text(
                  "Belum Ada data",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                Text(
                  "Ayo tambahkan restoran favorit Anda agar muncul di sini.",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        : ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, idx) {
              final rest = list[idx];

              return RestaurantCard(
                restaurant: rest,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    NavRoute.detailRoute.name,
                    arguments: rest.id,
                  );
                },
              );
            },
          );
  }
}
