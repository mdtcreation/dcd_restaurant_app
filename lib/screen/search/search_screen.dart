import 'dart:async';

import 'package:dcd_restaurant_app/provider/search_provider.dart';
import 'package:dcd_restaurant_app/screen/search/search_empty.dart';
import 'package:dcd_restaurant_app/screen/search/search_list.dart';
import 'package:dcd_restaurant_app/static/search_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    context.read<SearchProvider>().reset();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchProvider>().findByQuery(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: TextField(
            controller: searchController,
            onChanged: _onSearchChanged,
            decoration: const InputDecoration(hintText: "Search Restaurant..."),
          ),
        ),
      ),
      body: Consumer<SearchProvider>(
        builder: (context, value, child) {
          return switch (value.resultState) {
            SearchNoneState() => const SizedBox.shrink(),
            SearchLoadingState() => const Center(
              child: CircularProgressIndicator(),
            ),
            SearchErrorState(message: var error) => Center(child: Text(error)),
            SearchLoadedState(restaurants: var list, founded: var founded) =>
              founded == 0
                  ? SearchEmpty()
                  : SearchList(founded: founded, list: list),
          };
        },
      ),
    );
  }
}
