import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/provider/local_db_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteButton extends StatelessWidget {
  final Restaurant rest;

  const FavoriteButton({super.key, required this.rest});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocalDbProvider>(
      builder: (context, localDb, child) {
        final isFav = localDb.isFavorite(rest.id);
        return InkWell(
          customBorder: const CircleBorder(),
          onTap: () async {
            if (isFav) {
              await localDb.removeFavRestaurantById(rest.id);
            } else {
              await localDb.saveFavoriteRest(rest);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav
                  ? Colors.red
                  : (Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : Colors.black),
            ),
          ),
        );
      },
    );
  }
}
