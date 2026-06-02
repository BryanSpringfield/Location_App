import 'package:flutter_test/flutter_test.dart';
import 'package:location_app/main.dart';

void main() {
  testWidgets('App launches successfully',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      const GPSApplication(),
    );

    expect(
      find.byType(GPSApplication),
      findsOneWidget,
    );
  });
}