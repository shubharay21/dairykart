import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_first_app/src/app/app.dart';

void main() {
  testWidgets('DairyKartApp logs in via Demo Login, filters, and opens Cart', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DairyKartApp());
    await tester.pumpAndSettle();

    expect(find.text('ONE-TAP DEMO LOGIN'), findsOneWidget);

    await tester.tap(find.text('ONE-TAP DEMO LOGIN'));
    await tester.pumpAndSettle();

    expect(find.text('DairyKart'), findsOneWidget);
    expect(find.text('Paneer'), findsOneWidget);

    await tester.tap(find.text('Paneer'));
    await tester.pump();

    expect(find.text('Malai Fresh Cow Milk Paneer'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -250));
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ ADD TO CART').first);
    await tester.pump();

    await tester.tap(find.byTooltip('Cart'));
    await tester.pumpAndSettle();

    expect(find.text('My Cart'), findsOneWidget);
    expect(find.text('PRICE DETAILS'), findsOneWidget);
    expect(find.text('PLACE ORDER'), findsOneWidget);
  });
}
