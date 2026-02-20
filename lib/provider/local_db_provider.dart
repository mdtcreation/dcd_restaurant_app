import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/services/sqlite_service.dart';
import 'package:flutter/widgets.dart';

class LocalDbProvider extends ChangeNotifier {
  final SqliteService _service;
  LocalDbProvider(this._service) {
    Future.microtask(loadAllFavoriteRest);
  }

  String _message = "";
  String get message => _message;

  List<Restaurant>? _restList;
  List<Restaurant>? get restList => _restList;

  final Set<String> _favoriteIds = {};
  bool isFavorite(String id) => _favoriteIds.contains(id);

  Restaurant? _rest;
  Restaurant? get rest => _rest;

  Future<void> saveFavoriteRest(Restaurant restaurant) async {
    try {
      final result = await _service.insertItem(restaurant);
      final isError = result == 0;

      if (isError) {
        _message = "Saving Failed";
      } else {
        _message = "Saving Success";
        _favoriteIds.add(restaurant.id);
        await loadAllFavoriteRest();
      }
      notifyListeners();
    } catch (e) {
      _message = "Error on saving data";
      notifyListeners();
    }
  }

  Future<void> loadAllFavoriteRest() async {
    try {
      _restList = await _service.getAllItems();
      _favoriteIds
        ..clear()
        ..addAll(_restList?.map((r) => r.id) ?? []);
      _message = "All of your data is loaded";
      notifyListeners();
    } catch (e) {
      _message = "Failed to load your all data";
      notifyListeners();
    }
  }

  Future<void> loadRestaurantById(String id) async {
    try {
      _rest = await _service.getItemById(id);
      _message = "Your data is loaded";
      notifyListeners();
    } catch (e) {
      _message = "Failed to load your data";
      notifyListeners();
    }
  }

  Future<void> updateFavRestaurantById(String id, Restaurant value) async {
    try {
      final result = await _service.updateItem(id, value);

      final isEmptyRowUpdated = result == 0;
      if (isEmptyRowUpdated) {
        _message = "Failed to update your data";
        notifyListeners();
      } else {
        _message = "Your data is updated";
        notifyListeners();
      }
    } catch (e) {
      _message = "Failed to update your data";
      notifyListeners();
    }
  }

  Future<void> removeFavRestaurantById(String id) async {
    try {
      await _service.removeItem(id);
      _favoriteIds.remove(id);
      _restList?.removeWhere((r) => r.id == id);
      _message = "Your data is removed";
      notifyListeners();
    } catch (e) {
      _message = "Failed to remove your data";
      notifyListeners();
    }
  }

  bool checkIsFavorite(String id) => isFavorite(id);
}
