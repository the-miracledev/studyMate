import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'db_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Courses, Classes, Assignments, StudySessions, ActiveTimer],
)
class StudyMateDb extends _$StudyMateDb {
  StudyMateDb()
    : super(
        driftDatabase(
          name: 'StudyMate',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  // Courses
  Stream<List<Course>> watchCourses() => select(courses).watch();

  Future<int> addCourse(CoursesCompanion courseData) async {
    return await into(courses).insert(courseData);
  }

  Future<bool> updateCourse(CoursesCompanion courseData) async {
    return await update(courses).replace(courseData);
  }

  Future<int> deleteCourse(int id) async {
    return await (delete(courses)..where((tbl) => tbl.id.equals(id))).go();
  }

  // Classes

  Stream<List<ClassEntry>> watchClasses() =>
      (select(classes)..orderBy([
            (t) => OrderingTerm(expression: t.weekday),
            (t) => OrderingTerm(expression: t.startMinutes),
          ]))
          .watch();

  Future<int> addClass(ClassesCompanion classData) async {
    return await into(classes).insert(classData);
  }

  Future<bool> updateClass(ClassesCompanion classData) async {
    return await update(classes).replace(classData);
  }

  Future<int> deleteClass(int id) async {
    return await (delete(classes)..where((tbl) => tbl.id.equals(id))).go();
  }
}
