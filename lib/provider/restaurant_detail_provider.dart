import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/static/restaurant_detail_state.dart';
import 'package:flutter/widgets.dart';

class RestaurantDetailProvider extends ChangeNotifier {
  final ApiService _apiService;

  RestaurantDetailProvider(this._apiService);

  RestaurantDetailState _resultState = RestaurantDetailNoneState();

  RestaurantDetailState get resultState => _resultState;

  Future<void> fetchRestaurantDetail(String id) async {
    try {
      _resultState = RestaurantDetailLoadingState();
      notifyListeners();

      final result = await _apiService.getRestaurantDetail(id);
      if (result.error ?? false) {
        _resultState = RestaurantDetailErrorState(result.message ?? "");
        notifyListeners();
      } else {
        _resultState = RestaurantDetailLoadedState(result.restaurant);
        notifyListeners();
      }
    } on Exception {
      _resultState = RestaurantDetailErrorState(
        "Terjadi Kesalahan dalam memuat daftar restoran. Mohon periksa koneksi internet Anda dan coba kembali beberapa saat lagi.",
      );
      notifyListeners();
    }
  }
}
