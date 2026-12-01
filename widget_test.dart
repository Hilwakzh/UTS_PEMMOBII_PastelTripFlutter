
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:pastel_trip/main.dart';
import 'package:pastel_trip/providers/destination_provider.dart';

void main() {
  testWidgets('PastelTrip app renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => DestinationProvider(),
        child: const PastelTripApp(),
      ),
    );

    expect(find.text('Where to today?'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
    expect(find.text('Bali Beach'), findsOneWidget);
  });
}
