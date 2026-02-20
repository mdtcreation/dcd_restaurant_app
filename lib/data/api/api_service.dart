import 'dart:convert';

import 'package:dcd_restaurant_app/data/model/responses/restaurant_detail_response.dart';
import 'package:dcd_restaurant_app/data/model/responses/restaurant_list_response.dart';
import 'package:dcd_restaurant_app/data/model/responses/review_add_response.dart';
import 'package:dcd_restaurant_app/data/model/responses/search_response.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const _baseUrl = "https://restaurant-api.dicoding.dev";

  Future<RestaurantListResponse> getRestaurantList() async {
    final response = await http.get(Uri.parse("$_baseUrl/list"));

    if (response.statusCode == 200) {
      return RestaurantListResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load restaurant list');
    }
  }

  Future<RestaurantDetailResponse> getRestaurantDetail(String id) async {
    final response = await http.get(Uri.parse("$_baseUrl/detail/$id"));

    if (response.statusCode == 200) {
      return RestaurantDetailResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load restaurant detail');
    }
  }

  Future<ReviewAddResponse> addReview(
    String id,
    String name,
    String review,
  ) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/review"),
      body: {"id": id, "name": name, "review": review},
    );

    if (response.statusCode == 201) {
      return ReviewAddResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add review');
    }
  }

  Future<SearchResponse> searchRestaurant(String query) async {
    final response = await http.get(Uri.parse("$_baseUrl/search?q=$query"));

    if (response.statusCode == 200) {
      return SearchResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to search restaurant');
    }
  }
}
