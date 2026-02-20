import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/screen/detail/favorite_button.dart';
import 'package:dcd_restaurant_app/static/nav_route.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class DetailData extends StatefulWidget {
  final Restaurant rest;

  const DetailData({super.key, required this.rest});

  @override
  State<StatefulWidget> createState() => _DetailDataState();
}

class _DetailDataState extends State<DetailData> {
  @override
  Widget build(BuildContext context) {
    final threeReviews = widget.rest.customerReviews?.take(3);

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 200, minWidth: 200),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(12.0),
                      bottomRight: Radius.circular(12.0),
                    ),
                    child: Hero(
                      tag: widget.rest.id,
                      child: Image.network(
                        "https://restaurant-api.dicoding.dev/images/medium/${widget.rest.pictureId}",
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) => Container(
                          decoration: BoxDecoration(color: Colors.grey[300]),
                          child: Icon(
                            Icons.broken_image_outlined,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.rest.name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        "${widget.rest.city} - ${widget.rest.address ?? ""}",
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Divider(),
                      ReadMoreText(
                        widget.rest.description,
                        trimLines: 3,
                        colorClickableText:
                            (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Colors.black),
                        trimMode: TrimMode.Line,
                        trimCollapsedText: " Read more",
                        trimExpandedText: " Show less",
                        lessStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        moreStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Review",
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                NavRoute.reviewRoute.name,
                                arguments: widget.rest,
                              );
                            },
                            child: Row(
                              spacing: 4,
                              children: [
                                Image.asset(
                                  "assets/images/star.png",
                                  height: 12,
                                  width: 12,
                                ),
                                Text(widget.rest.rating.toString()),
                                Icon(Icons.arrow_forward_ios, size: 12),
                              ],
                            ),
                          ),
                        ],
                      ),
                      threeReviews == null
                          ? SizedBox(
                              height: 100,
                              child: Center(
                                child: Text(
                                  "No Review until now. Be the First one!",
                                ),
                              ),
                            )
                          : ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: 100,
                                maxHeight: 150,
                              ),
                              child: Center(
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: threeReviews.length,
                                  itemBuilder: (context, idx) {
                                    final review = threeReviews.elementAt(idx);
                                    return SizedBox(
                                      width: 200,
                                      child: Card.outlined(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            spacing: 8,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(review.review),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    review.name,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelMedium
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                  Text(
                                                    review.date!,
                                                    style: Theme.of(
                                                      context,
                                                    ).textTheme.labelSmall,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                      Divider(),
                      widget.rest.menus == null
                          ? SizedBox(
                              height: 100,
                              child: Center(
                                child: Text("No Menu served here."),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Foods",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                widget.rest.menus!.foods == null
                                    ? SizedBox(
                                        height: 100,
                                        child: Center(
                                          child: Text("No Food Available."),
                                        ),
                                      )
                                    : SizedBox(
                                        height: 150,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount:
                                              widget.rest.menus!.foods?.length,
                                          itemBuilder: (context, idx) {
                                            final food =
                                                widget.rest.menus!.foods![idx];
                                            return Card.outlined(
                                              child: Column(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/food.png",
                                                    height: 90,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          8.0,
                                                        ),
                                                    child: Center(
                                                      child: Text(food.name),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                Text(
                                  "Drinks",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                widget.rest.menus!.drinks == null
                                    ? SizedBox(
                                        height: 100,
                                        child: Center(
                                          child: Text("No Drink Available."),
                                        ),
                                      )
                                    : SizedBox(
                                        height: 150,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount:
                                              widget.rest.menus!.drinks?.length,
                                          itemBuilder: (context, idx) {
                                            final food =
                                                widget.rest.menus!.drinks![idx];
                                            return Card.outlined(
                                              child: Column(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/drink.png",
                                                    height: 90,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          8.0,
                                                        ),
                                                    child: Center(
                                                      child: Text(food.name),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                              ],
                            ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Material(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.black
                        : Colors.white,
                    shape: const CircleBorder(),
                    elevation: 2,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).pop(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.arrow_back,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.black
                        : Colors.white,
                    shape: const CircleBorder(),
                    elevation: 2,
                    child: FavoriteButton(rest: widget.rest),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
