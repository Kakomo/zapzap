import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/main.dart';

void main() {
  testWidgets('App renders ZapZap', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: ZapZapApp()),
    );

    expect(find.text('ZapZap'), findsWidgets);
  });
}
