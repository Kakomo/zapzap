import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:zapzap/controllers/chat_controller.dart';
import 'package:zapzap/controllers/group_controller.dart';
import 'package:zapzap/controllers/status_controller.dart';
import 'package:zapzap/controllers/contact_controller.dart';
import 'package:zapzap/controllers/theme_controller.dart';
import 'package:zapzap/main.dart';

void main() {
  testWidgets('App renders ZapZap', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ChatController()),
          ChangeNotifierProvider(create: (_) => GroupController()),
          ChangeNotifierProvider(create: (_) => StatusController()),
          ChangeNotifierProvider(create: (_) => ContactController()),
          ChangeNotifierProvider(create: (_) => ThemeController()),
        ],
        child: const ZapZapApp(),
      ),
    );

    expect(find.text('ZapZap'), findsWidgets);
  });
}
