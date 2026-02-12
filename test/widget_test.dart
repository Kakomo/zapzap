import 'package:flutter_test/flutter_test.dart';
import 'package:zapzap/main.dart';

void main() {
  testWidgets('App renders ZapZap', (WidgetTester tester) async {
    await tester.pumpWidget(const ZapZapApp());

    expect(find.text('ZapZap'), findsWidgets);
  });
}
