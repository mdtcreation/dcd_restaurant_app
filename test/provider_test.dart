import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/data/model/responses/restaurant_list_response.dart';
import 'package:dcd_restaurant_app/provider/restaurant_list_provider.dart';
import 'package:dcd_restaurant_app/static/restaurant_list_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class MockApiService extends Mock implements ApiService {}

void main() {
  late MockApiService apiService;
  late RestaurantListProvider listProvider;
  final RestaurantListResponse successResponse = RestaurantListResponse(
    error: false,
    message: "success",
    restaurants: const [],
  );
  final RestaurantListResponse errorResponse = RestaurantListResponse(
    error: true,
    message: "error from server",
    restaurants: const [],
  );
  final Exception exception = Exception("Failed to load restaurant list");
  final String errorMessage =
      "Terjadi Kesalahan dalam memuat daftar restoran. Mohon periksa koneksi internet Anda dan coba kembali beberapa saat lagi.";

  setUp(() {
    apiService = MockApiService();
    listProvider = RestaurantListProvider(apiService);
  });

  group("Restaurant List Provider", () {
    test('Should return RestaurantListNoneState when provider initialize.', () {
      final initState = listProvider.resultState;

      expect(initState, isA<RestaurantListNoneState>());
    });
    test(
      "Should return RestaurantListLoadedState and list of restaurants after successful fetch",
      () async {
        when(
          () => apiService.getRestaurantList(),
        ).thenAnswer((_) async => successResponse);

        final states = <dynamic>[];
        listProvider.addListener(() {
          states.add(listProvider.resultState);
        });

        await listProvider.fetchRestaurantList();

        expect(states.first, isA<RestaurantListLoadingState>());
        expect(states.last, isA<RestaurantListLoadedState>());

        final loaded = listProvider.resultState as RestaurantListLoadedState;
        expect(loaded.listRestaurant, equals(successResponse.restaurants));
      },
    );

    test(
      "Should return RestaurantListErrorState and dynamic error message on server side error",
      () async {
        when(
          () => apiService.getRestaurantList(),
        ).thenAnswer((_) async => errorResponse);

        final states = <dynamic>[];
        listProvider.addListener(() {
          states.add(listProvider.resultState);
        });

        await listProvider.fetchRestaurantList();

        expect(states.first, isA<RestaurantListLoadingState>());
        expect(states.last, isA<RestaurantListErrorState>());

        final error = listProvider.resultState as RestaurantListErrorState;
        expect(error.message, equals(errorResponse.message));
      },
    );

    test(
      "Should return RestaurantListErrorState and static error message on app side error",
      () async {
        when(() => apiService.getRestaurantList()).thenThrow(exception);

        final states = <dynamic>[];
        listProvider.addListener(() {
          states.add(listProvider.resultState);
        });

        await listProvider.fetchRestaurantList();

        expect(states.first, isA<RestaurantListLoadingState>());
        expect(states.last, isA<RestaurantListErrorState>());

        final error = listProvider.resultState as RestaurantListErrorState;
        expect(error.message, equals(errorMessage));
      },
    );
  });
}
