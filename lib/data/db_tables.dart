import 'package:drift/drift.dart';

enum Phase { focus, breakTime }

class Courses extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get courseCode => text().unique()();

  TextColumn get courseTitle => text()();
}

@DataClassName('ClassEntry')
class Classes extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get courseId =>
      integer().references(Courses, #id, onDelete: KeyAction.cascade)();

  IntColumn get weekday => integer().check(weekday.isBetweenValues(1, 7))();

  IntColumn get startMinutes =>
      integer().check(startMinutes.isBetweenValues(0, 1439))();

  IntColumn get endMinutes =>
      integer().check(endMinutes.isBetweenValues(0, 1439))();

  TextColumn get venue => text()();

  @override
  List<String> get customConstraints => ['CHECK (end_minutes > start_minutes)'];
}

class Assignments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get courseId =>
      integer().references(Courses, #id, onDelete: KeyAction.cascade)();

  TextColumn get title => text()();

  DateTimeColumn get deadline => dateTime()();

  TextColumn get notes => text().withDefault(const Constant(''))();

  BoolColumn get done => boolean().withDefault(const Constant(false))();
}

class StudySessions extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get courseId =>
      integer().references(Courses, #id, onDelete: KeyAction.cascade)();

  DateTimeColumn get endedAt => dateTime()();

  IntColumn get minutes => integer()();
}

class ActiveTimer extends Table {
  IntColumn get id =>
      integer().withDefault(const Constant(1)).check(id.equals(1))();

  IntColumn get courseId =>
      integer().references(Courses, #id, onDelete: KeyAction.cascade)();

  TextColumn get phase => textEnum<Phase>()();

  DateTimeColumn get endsAt => dateTime().nullable()();

  IntColumn get secondsLeft =>
      integer().check(secondsLeft.isBiggerOrEqualValue(0))();

  @override
  Set<Column> get primaryKey => {id};
}
