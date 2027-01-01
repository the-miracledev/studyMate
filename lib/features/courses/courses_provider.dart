import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_database.dart';
import '../../data/database_provider.dart';

final coursesProvider = StreamProvider<List<Course>>((ref) {
  return ref.watch(databaseProvider).watchCourses();
});