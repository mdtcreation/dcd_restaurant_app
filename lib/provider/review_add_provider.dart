import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/static/review_add_state.dart';
import 'package:flutter/widgets.dart';

class ReviewAddProvider extends ChangeNotifier {
  final ApiService _apiService;

  ReviewAddProvider(this._apiService);

  ReviewAddState _resultState = ReviewAddNoneState();

  ReviewAddState get resultState => _resultState;

  void reset() {
    _resultState = ReviewAddNoneState();
  }

  Future<void> addReview(String id, String name, String review) async {
    try {
      _resultState = ReviewAddLoadingState();
      notifyListeners();

      final result = await _apiService.addReview(id, name, review);
      if (result.error) {
        _resultState = ReviewAddErrorState(result.message);
        notifyListeners();
      } else {
        _resultState = ReviewAddSuccessState();
        notifyListeners();
      }
    } on Exception catch (e) {
      _resultState = ReviewAddErrorState(
        "Terjadi Kesalahan dalam menambahkan review. Periksa koneksi Internet Anda dan coba lagi.",
      );
      notifyListeners();
    }
  }
}
