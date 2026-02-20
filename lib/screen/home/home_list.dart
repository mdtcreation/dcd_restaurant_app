import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/screen/home/restaurant_card.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:flutter/material.dart';

class HomeList extends StatelessWidget {
  final List<Restaurant> list;

  const HomeList({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: list.isEmpty
          ? Center(
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    Icon(Icons.warning, color: Colors.orange, size: 64),
                    Text(
                      "Belum Ada data",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text("Saat ini belum ada data yang Anda cari."),
                  ],
                ),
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
            ),
    );
  }
}
