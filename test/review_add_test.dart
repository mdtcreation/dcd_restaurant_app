import 'dart:async';
import 'package:dcd_restaurant_app/data/api/api_service.dart';
import 'package:dcd_restaurant_app/data/model/responses/review_add_response.dart';
import 'package:dcd_restaurant_app/data/model/types/restaurant.dart';
import 'package:dcd_restaurant_app/data/model/types/review.dart';
import 'package:dcd_restaurant_app/provider/review_add_provider.dart';
import 'package:dcd_restaurant_app/screen/review/review_add_screen.dart';
import 'package:flutter/material.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class MockApiService extends Mock implements ApiService {}

void main() {
  late TextEditingController nameController;
  late TextEditingController reviewController;
  late MockApiService apiService;
  late ReviewAddProvider reviewAddProvider;
  late Widget widget;
  Restaurant dummyRestData = Restaurant.fromJson({
    "id": "1",
    "name": "dummy",
    "description": "dummy",
    "city": "dummy",
    "pictureId": "dummy",
    "rating": 1,
  });

  setUp(() {
    nameController = TextEditingController();
    reviewController = TextEditingController();
    apiService = MockApiService();
    reviewAddProvider = ReviewAddProvider(apiService);
    widget = ChangeNotifierProvider(
      create: (context) => reviewAddProvider,
      child: MaterialApp(
        home: MaterialApp(
          home: Material(child: ReviewAddScreen(rest: dummyRestData)),
        ),
      ),
    );
  });

  tearDown(() {
    nameController.dispose();
    reviewController.dispose();
  });

  group("Review Add Form submit button", () {
    testWidgets(
      "should display CircularProcessIndicator while processing, and hide it back after process ended",
      (WidgetTester tester) async {
        final completer = Completer<ReviewAddResponse>();
        when(
          () => apiService.addReview(
            dummyRestData.id,
            "My Name",
            "This Is My Review",
          ),
        ).thenAnswer((_) => completer.future);
        const name = "My Name";
        const review = "This Is My Review";

        await tester.pumpWidget(widget);
        await tester.pumpAndSettle();

        final nameInput = find.byKey(const Key("ReviewerNameInput"));
        final reviewInput = find.byKey(const Key("ReviewInput"));
        final submitButton = find.byType(ElevatedButton);

        await tester.enterText(nameInput, name);
        await tester.enterText(reviewInput, review);
        await tester.tap(submitButton);
        await tester.pump();

        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        completer.complete(
          ReviewAddResponse(
            error: false,
            message: "success",
            customerReviews: [
              Review(
                id: "1",
                name: "My Name",
                review: "This Is My Review",
                date: "2022-01-01",
              ),
            ],
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(CircularProgressIndicator), findsNothing);
      },
    );
  });
}
