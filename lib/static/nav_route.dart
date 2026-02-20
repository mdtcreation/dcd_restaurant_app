enum NavRoute {
  mainRoute("/"),
  detailRoute("/detail"),
  favoriteRoute("/favorite"),
  settingsRoute("/settings"),
  reviewRoute("/review"),
  reviewAddRoute("/review/add"),
  searchRoute("/search");

  const NavRoute(this.name);
  final String name;
}
