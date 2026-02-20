import 'package:dcd_restaurant_app/data/model/responses/api_response.dart';
import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';

class SearchResponse extends ApiResponse {
  final List<Restaurant> restaurants;
  final int founded;

  SearchResponse({
    required this.restaurants,
    required this.founded,
    super.error,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    return SearchResponse(
      error: json['error'],
      founded: json['founded'],
      restaurants: json['restaurants'] != null
          ? List<Restaurant>.from(
              json['restaurants'].map((place) => Restaurant.fromJson(place)),
            )
          : <Restaurant>[],
    );
  }
}
