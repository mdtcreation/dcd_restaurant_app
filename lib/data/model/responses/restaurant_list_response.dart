import 'package:dcd_restaurant_app/data/model/responses/api_response.dart';
import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';

class RestaurantListResponse extends ApiResponse {
  final List<Restaurant> restaurants;

  RestaurantListResponse({
    required this.restaurants,
    super.error,
    super.message,
    super.count,
  });

  factory RestaurantListResponse.fromJson(Map<String, dynamic> json) {
    return RestaurantListResponse(
      error: json['error'],
      message: json['message'],
      count: json['count'],
      restaurants: json['restaurants'] != null
          ? List<Restaurant>.from(
              json['restaurants'].map((place) => Restaurant.fromJson(place)),
            )
          : <Restaurant>[],
    );
  }
}
