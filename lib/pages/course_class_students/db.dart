import 'package:drift/drift.dart';

import '../../core/database/database.dart';
import '../../core/enums.dart';
import 'types.dart';

/// Returns the [ContributionStat] of the student with [studentId] in the
/// course class with [classId].
Future<ContributionStat> getStudentContributions(
  AppDatabase db, {
  required int classId,
  required String studentId,
}) async {
  final rows =
      await _contributionQuery(
        db,
        classId: classId,
        studentId: studentId,
      ).get();
  return _summarize(db, rows);
}

/// Watches the [ContributionStat] of the student with [studentId] in the
/// course class with [classId].
Stream<ContributionStat> watchStudentContributions(
  AppDatabase db, {
  required int classId,
  required String studentId,
}) {
  return _contributionQuery(
    db,
    classId: classId,
    studentId: studentId,
  ).watch().map((rows) => _summarize(db, rows));
}

JoinedSelectStatement<HasResultSet, dynamic> _contributionQuery(
  AppDatabase db, {
  required int classId,
  required String studentId,
}) {
  return db.select(db.attendance).join([
    innerJoin(
      db.session,
      db.session.id.equalsExp(db.attendance.sessionId),
    ),
  ])..where(
    db.session.courseClassId.equals(classId) &
        db.attendance.studentId.equals(studentId),
  );
}

ContributionStat _summarize(AppDatabase db, List<TypedResult> rows) {
  var contributionCount = 0;
  var absentCount = 0;
  var lateCount = 0;
  var excusedCount = 0;
  for (final row in rows) {
    final attendance = row.readTable(db.attendance);
    contributionCount += attendance.numContributions;
    if (row.readTable(db.session).ignoreAttendance) continue;
    switch (attendance.attendanceStatus) {
      case AttendanceStatus.absent:
        absentCount++;
      case AttendanceStatus.late:
        lateCount++;
      case AttendanceStatus.excused:
        excusedCount++;
      case AttendanceStatus.unknown || AttendanceStatus.present:
        break;
    }
  }
  return (
    contributionCount: contributionCount,
    absentCount: absentCount,
    lateCount: lateCount,
    excusedCount: excusedCount,
  );
}
