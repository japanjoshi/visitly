import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:visitly/data/app_database.dart';
import 'package:visitly/data/sync_controller.dart';
import 'package:visitly/presentation/visit_form_screen.dart';

void main() {
  testWidgets('visit form requires a shop name and outcome', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const MaterialApp(home: VisitFormScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(VisitFormScreen), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Save visit'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save visit'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a shop name.'), findsOneWidget);
    expect(find.text('Choose an outcome.'), findsOneWidget);
    expect(await database.select(database.fieldVisits).get(), isEmpty);
  });
}
