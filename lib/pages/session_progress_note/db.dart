import 'package:drift/drift.dart' show Value;

import '../../core/database/database.dart';

/// Watches the session with [sessionId].
Stream<SessionData> watchSession(AppDatabase db, int sessionId) {
  return (db.select(db.session)
    ..where((s) => s.id.equals(sessionId))).watchSingle();
}

/// Watches the course class with [courseClassId].
Stream<CourseClassData> watchCourseClass(AppDatabase db, int courseClassId) {
  return (db.select(db.courseClass)
    ..where((c) => c.id.equals(courseClassId))).watchSingle();
}

/// Sets the progress note of the session with [sessionId] to [note].
Future<void> updateProgressNote(
  AppDatabase db, {
  required int sessionId,
  required String note,
}) {
  return (db.update(db.session)..where((s) => s.id.equals(sessionId))).write(
    SessionCompanion(progressNote: Value(note)),
  );
}
