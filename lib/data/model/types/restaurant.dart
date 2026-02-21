import 'package:dcd_restaurant_app/data/model/types/category.dart';
import 'package:dcd_restaurant_app/data/model/types/menu.dart';
import 'package:dcd_restaurant_app/data/model/types/review.dart';

class Restaurant {
  String id;
  String name;
  String description;
  String city;
  String? address;
  String pictureId;
  List<Category>? categories;
  Menu? menus;
  double rating;
  List<Review>? customerReviews;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.city,
    this.address,
    required this.pictureId,
    this.categories,
    this.menus,
    required this.rating,
    this.customerReviews,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    city: json["city"],
    address: json["address"],
    pictureId: json["pictureId"],
    categories: json['categories'] == null
        ? null
        : List<Category>.from(
            json["categories"].map((x) => Category.fromJson(x)),
          ),
    menus: json['menus'] == null ? null : Menu.fromJson(json["menus"]),
    rating: json['rating'] == null ? null : json["rating"]?.toDouble(),
    customerReviews: json['customerReviews'] == null
        ? null
        : List<Review>.from(
            json["customerReviews"].map((x) => Review.fromJson(x)),
          ),
  );

  factory Restaurant.fromDbJson(Map<String, dynamic> json) => Restaurant(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    city: json["city"],
    pictureId: json["pictureId"],
    rating: json['rating'] == null ? 0.0 : json['rating'].toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "city": city,
    if (address != null) "address": address,
    "pictureId": pictureId,
    "rating": rating,
  };

  Map<String, dynamic> toDBJson() => {
    "id": id,
    "name": name,
    "description": description,
    "city": city,
    "pictureId": pictureId,
    "rating": rating,
  };
}
