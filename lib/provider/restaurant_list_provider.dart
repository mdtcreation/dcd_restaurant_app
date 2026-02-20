import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/static/restaurant_list_state.dart';
import 'package:flutter/widgets.dart';

class RestaurantListProvider extends ChangeNotifier {
  final ApiService _apiService;

  RestaurantListProvider(this._apiService);

  RestaurantListState _resultState = RestaurantListNoneState();

  RestaurantListState get resultState => _resultState;

  Future<void> fetchRestaurantList() async {
    try {
      _resultState = RestaurantListLoadingState();
      notifyListeners();

      final result = await _apiService.getRestaurantList();
      if (result.error ?? false) {
        _resultState = RestaurantListErrorState(result.message ?? "");
        notifyListeners();
      } else {
        _resultState = RestaurantListLoadedState(result.restaurants);
        notifyListeners();
      }
    } on Exception {
      _resultState = RestaurantListErrorState(
        "Terjadi Kesalahan dalam memuat daftar restoran. Mohon periksa koneksi internet Anda dan coba kembali beberapa saat lagi.",
      );
      notifyListeners();
    }
  }
}
