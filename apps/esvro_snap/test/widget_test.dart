import 'package:flutter_test/flutter_test.dart';
import 'package:esvro_snap/app/app.dart';

void main() {
  testWidgets('ESVRO Snap launches', (WidgetTester tester) async {
    await tester.pumpWidget(const EsvroSnapApp());

    expect(find.text('Welcome to ESVRO Snap'), findsOneWidget);
  });
}
