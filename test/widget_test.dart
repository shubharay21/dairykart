import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_app/src/app/app.dart';

void main() {
  testWidgets('DairyKartApp renders categories, filters, and adds to cart', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DairyKartApp());
    await tester.pumpAndSettle();

    expect(find.text('DairyKart'), findsOneWidget);
    expect(find.text('Cow Milk'), findsOneWidget);
    expect(find.text('Ghee'), findsOneWidget);
    expect(find.text('Butter'), findsOneWidget);
    expect(find.text('Paneer'), findsOneWidget);

    // Filter by Paneer
    await tester.tap(find.text('Paneer'));
    await tester.pump();

    expect(find.text('Malai Fresh Cow Milk Paneer'), findsOneWidget);
    expect(find.text('A2 Desi Gir Cow Fresh Milk'), findsNothing);

    // Add first Paneer product to cart and open Cart
    await tester.tap(find.text('+ ADD TO CART').first);
    await tester.pump();

    await tester.tap(find.byTooltip('Cart'));
    await tester.pumpAndSettle();

    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('PRICE DETAILS'), findsOneWidget);
    expect(find.text('PLACE ORDER'), findsOneWidget);
  });
}
