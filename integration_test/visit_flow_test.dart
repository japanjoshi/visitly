import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:visitly/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('save during outage and retry', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Sync settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate server outage'));
    await tester.pumpAndSettle();
    Navigator.pop(tester.element(find.text('Sync settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log a visit'));
    await tester.pumpAndSettle();
    final shop = 'Demo shop ${DateTime.now().millisecondsSinceEpoch}';
    await tester.enterText(find.byType(TextFormField).first, shop);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Successful'));
    await tester.tap(find.text('Successful'));
    await tester.scrollUntilVisible(
      find.text('Save visit'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save visit'));
    Future<void> waitFor(Finder target) async {
      for (var i = 0; i < 100 && target.evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(target, findsWidgets);
    }

    await waitFor(find.text(shop));
    await waitFor(find.text('Needs retry'));
    await tester.tap(find.byTooltip('Sync settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simulate server outage'));
    await tester.pumpAndSettle();
    Navigator.pop(tester.element(find.text('Sync settings')));
    await waitFor(find.text('Synced'));

    // Recreate the app and its Riverpod scope so Drift reopens the on-device file.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    app.main();
    await waitFor(find.text(shop));
    await waitFor(find.text('Synced'));
  });
}
