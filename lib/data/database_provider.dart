import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

final databaseProvider = Provider<StudyMateDb>((ref) {
  final db = StudyMateDb();
  ref.onDispose(db.close);
  return db;
});