class Review {
  String? id;
  String name;
  String review;
  String? date;

  Review({
    this.id,
    required this.name,
    required this.date,
    required this.review,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json["id"],
    name: json["name"],
    review: json["review"],
    date: json["date"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "review": review,
    "date": date,
  };
}
