import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';

sealed class RestaurantListState {}

class RestaurantListNoneState extends RestaurantListState {}

class RestaurantListLoadingState extends RestaurantListState {}

class RestaurantListErrorState extends RestaurantListState {
  final String message;

  RestaurantListErrorState(this.message);
}

class RestaurantListLoadedState extends RestaurantListState {
  final List<Restaurant> listRestaurant;

  RestaurantListLoadedState(this.listRestaurant);
}
