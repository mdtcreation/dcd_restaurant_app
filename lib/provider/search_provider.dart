import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/static/search_state.dart';
import 'package:flutter/widgets.dart';

class SearchProvider extends ChangeNotifier {
  final ApiService _apiService;

  SearchProvider(this._apiService);

  SearchState _resultState = SearchNoneState();

  SearchState get resultState => _resultState;

  void reset() {
    _resultState = SearchNoneState();
  }

  Future<void> findByQuery(String query) async {
    try {
      if (query.isEmpty) {
        _resultState = SearchNoneState();
        notifyListeners();
        return;
      }
      _resultState = SearchLoadingState();
      notifyListeners();

      final result = await _apiService.searchRestaurant(query);
      if (result.error ?? false) {
        _resultState = SearchErrorState(result.message ?? "");
        notifyListeners();
      } else {
        _resultState = SearchLoadedState(result.restaurants, result.founded);
        notifyListeners();
      }
    } on Exception {
      _resultState = SearchErrorState(
        "Terjadi Kesalahan dalam memuat daftar restoran. Mohon periksa koneksi internet Anda dan coba kembali beberapa saat lagi.",
      );
      notifyListeners();
    }
  }
}
