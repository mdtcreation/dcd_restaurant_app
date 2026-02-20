import 'package:dcd_restaurant_app/data/model/types/review.dart';

class ReviewAddResponse {
  final bool error;
  final String message;
  final List<Review> customerReviews;

  ReviewAddResponse({
    required this.error,
    required this.message,
    required this.customerReviews,
  });

  factory ReviewAddResponse.fromJson(Map<String, dynamic> json) =>
      ReviewAddResponse(
        error: json["error"],
        message: json["message"],
        customerReviews: List<Review>.from(
          json["customerReviews"].map((x) => Review.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "error": error,
    "message": message,
    "customerReviews": List<dynamic>.from(
      customerReviews.map((x) => x.toJson()),
    ),
  };
}
