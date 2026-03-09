import 'package:flutter_test/flutter_test.dart';
import 'package:meal_app/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MealApp());
    expect(find.text('Discover Meals'), findsOneWidget);
  });
}
