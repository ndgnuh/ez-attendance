// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import 'converters.dart';

const tables = [
  Course,
  CourseClass,
  Session,
  Attendance,
  Registration,
  Semester,
  Student,
  Period,
];

class Period extends Table {
  IntColumn get id => integer()();
  IntColumn get startHour =>
      integer().check(startHour.isBetweenValues(0, 23))();
  IntColumn get startMinute =>
      integer().check(startMinute.isBetweenValues(0, 59))();
  IntColumn get endHour => integer().check(endHour.isBetweenValues(0, 23))();
  IntColumn get endMinute =>
      integer().check(endMinute.isBetweenValues(0, 59))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Store the active score and attendance status of students
class Attendance extends Table {
  TextColumn get attendanceStatus => text().map(const AttendanceConverter())();
  IntColumn get numContributions => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {sessionId, studentId};

  IntColumn get sessionId =>
      integer().references(
        Session,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.cascade,
      )();

  TextColumn get studentId =>
      text().references(
        Student,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.cascade,
      )();
}

class Course extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// generated search key
  TextColumn get searchKey =>
      text().generatedAs(
        FunctionCallExpression("createSearchKey", [name, id]),
        stored: true,
      )();

  @override
  Set<Column> get primaryKey => {id};
}

class CourseClass extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get classCode => text()();
  IntColumn get dayOfWeek =>
      integer().map(DayOfWeekConverter.instance).nullable()();
  IntColumn get fromPeriod => integer().references(Period, #id).nullable()();
  IntColumn get toPeriod => integer().references(Period, #id).nullable()();
  TextColumn get location => text().nullable()();

  TextColumn get courseId =>
      text().references(
        Course,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.restrict,
      )();
  IntColumn get semesterId =>
      integer().references(
        Semester,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.restrict,
      )();
}

class Registration extends Table {
  IntColumn get courseClassId =>
      integer().references(
        CourseClass,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get studentId =>
      text().references(
        Student,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.cascade,
      )();

  @override
  Set<Column> get primaryKey => {courseClassId, studentId};
}

class Semester extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
}

/// Represent one study [Session].
/// Sessions are loosely coupled with the period
/// Since periods data can change, but the sessions are history.
class Session extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseClassId =>
      integer().references(
        CourseClass,
        #id,
        onUpdate: KeyAction.cascade,
        onDelete: KeyAction.cascade,
      )();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime()();
  BoolColumn get ignoreAttendance => boolean().clientDefault(() => false)();
  BoolColumn get isHomework =>
      boolean().withDefault(const Constant(false)).clientDefault(() => false)();

  TextColumn get progressNote =>
      text().withDefault(const Constant("")).clientDefault(() => "")();
}

class Student extends Table {
  TextColumn get id => text()();
  TextColumn get email => text()();
  TextColumn get name => text()();

  // Generated columns
  TextColumn get sortKey =>
      text().generatedAs(
        FunctionCallExpression("getFirstName", [name]),
        stored: true,
      )();
  TextColumn get searchKey =>
      text().generatedAs(
        FunctionCallExpression("createSearchKey", [name, id]),
        stored: true,
      )();

  @override
  Set<Column> get primaryKey => {id};
}
