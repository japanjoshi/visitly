import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'sync_controller.dart';

final todayVisitsProvider = StreamProvider<List<FieldVisit>>((ref) {
  return ref.watch(appDatabaseProvider).watchToday();
});
