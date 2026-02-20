import 'package:dcd_restaurant_app/data/model/types/review.dart';
import 'package:flutter/material.dart';

class ReviewData extends StatelessWidget {
  const ReviewData({super.key, required this.customerReviews});

  final List<Review> customerReviews;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: customerReviews.length,
      itemBuilder: (context, idx) {
        final review = customerReviews[idx];
        return SizedBox(
          width: 200,
          child: Card.outlined(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(review.review),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.name,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        review.date!,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
