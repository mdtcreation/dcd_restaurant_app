import 'package:dcd_restaurant_app/data/model/responses/api_response.dart';
import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';

class RestaurantDetailResponse extends ApiResponse {
  final Restaurant restaurant;

  RestaurantDetailResponse({
    required this.restaurant,
    super.error,
    super.message,
  });

  factory RestaurantDetailResponse.fromJson(Map<String, dynamic> json) {
    return RestaurantDetailResponse(
      error: json['error'],
      message: json['message'],
      restaurant: Restaurant.fromJson(json['restaurant']),
    );
  }
}
