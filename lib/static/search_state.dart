import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';

sealed class SearchState {}

class SearchNoneState extends SearchState {}

class SearchLoadingState extends SearchState {}

class SearchErrorState extends SearchState {
  final String message;

  SearchErrorState(this.message);
}

class SearchLoadedState extends SearchState {
  final List<Restaurant> restaurants;
  final int founded;

  SearchLoadedState(this.restaurants, this.founded);
}
