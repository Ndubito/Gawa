import 'package:flutter_1/gawa_ui/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Gawa UI preview boots on the Home screen', (tester) async {
    await tester.pumpWidget(const GawaApp());
    await tester.pumpAndSettle();

    expect(find.text('gawa'), findsOneWidget);
    expect(find.text('Habari, Malaika'), findsOneWidget);
    expect(find.text('Bills'), findsWidgets);
  });

  testWidgets('Gawa UI preview switches to the Bills tab', (tester) async {
    await tester.pumpWidget(const GawaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bills').last);
    await tester.pumpAndSettle();

    expect(find.text('YOUR MONEY'), findsOneWidget);
    expect(find.text('TOTAL TO PAY'), findsOneWidget);
  });
}
