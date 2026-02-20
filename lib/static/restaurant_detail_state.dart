import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';

sealed class RestaurantDetailState {}

class RestaurantDetailNoneState extends RestaurantDetailState {}

class RestaurantDetailLoadingState extends RestaurantDetailState {}

class RestaurantDetailErrorState extends RestaurantDetailState {
  final String message;

  RestaurantDetailErrorState(this.message);
}

class RestaurantDetailLoadedState extends RestaurantDetailState {
  final Restaurant restaurant;

  RestaurantDetailLoadedState(this.restaurant);
}
