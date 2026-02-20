class Menu {
  List<MenuItem>? foods;
  List<MenuItem>? drinks;

  Menu({this.foods, this.drinks});

  factory Menu.fromJson(Map<String, dynamic> json) => Menu(
    foods: List<MenuItem>.from(json["foods"].map((x) => MenuItem.fromJson(x))),
    drinks: List<MenuItem>.from(
      json["drinks"].map((x) => MenuItem.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "foods": foods == null
        ? []
        : List<dynamic>.from(foods!.map((x) => x.toJson())),
    "drinks": drinks == null
        ? []
        : List<dynamic>.from(drinks!.map((x) => x.toJson())),
  };
}

class MenuItem {
  String name;

  MenuItem({required this.name});

  factory MenuItem.fromJson(Map<String, dynamic> json) =>
      MenuItem(name: json['name']);

  Map<String, dynamic> toJson() => {"name": name};
}
