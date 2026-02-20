import 'package:dcd_restaurant_app/provider/local_db_provider.dart';
import 'package:dcd_restaurant_app/screen/favorite/favorite_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<LocalDbProvider>().loadAllFavoriteRest();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Favorites",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Expanded(
                child: Consumer<LocalDbProvider>(
                  builder: (context, value, child) {
                    final list = value.restList;

                    return list == null
                        ? Center(child: Text("Nothing here."))
                        : FavoriteList(list: list);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
