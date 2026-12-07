import 'package:diacritic/diacritic.dart';
import 'package:drift/drift.dart';

import '../../types.dart';
import '../database_service.dart';
import '../enums.dart';

/// Infer management email from student name and student's id
String _autoEmail({required String studentName, required studentId}) {
  final studentIdShort = studentId.substring(2);
  final normalized = removeDiacritics(studentName);

  final parts = normalized.split(" ");
  final firstName = parts.last;
  final initials = parts.map((part) => part.substring(0, 0)).join();

  return "$firstName.$initials$studentIdShort@sis.hust.edu.vn";
}

extension CourseClassesDao on AppDatabase {
  /// Automatically insert course class information or update it from the imported excel file
  /// the different format import is handled by different functions. This function should
  /// only require the greatest common divisor of the two formats. The other information should
  /// be optional. Returns the upserted course class id.
  Future<int> importCourseClassOld({
    required int semesterId,
    required String courseClassCode,
    required String courseId,
    required String courseName,
    required List<String> studentIds,
    required List<String> studentNames,
    required List<String>? studentEmails,
  }) async {
    // Basic check
    final numStudents = studentIds.length;
    assert(
      numStudents == studentNames.length,
      "Danh sách tên và mã sinh viên không khớp độ dài",
    );

    // Automatically infer email list if not provided
    studentEmails ??=
        studentIds.indexed.map<String>((entry) {
          final (idx, studentId) = entry;
          final studentName = studentNames[idx];
          return _autoEmail(studentName: studentName, studentId: studentId);
        }).toList();

    // Check if the provided email list matches length (inferred list will match)
    assert(numStudents == studentEmails.length);

    // This is done in a transactional way
    return transaction(() async {
      // insert or update the course class
      final courseClassId = await into(courseClass).insertOnConflictUpdate(
        CourseClassCompanion.insert(
          classCode: courseClassCode,
          courseId: courseId,
          semesterId: semesterId,
        ),
      );

      // update the class registration
      final studentEntities = <StudentCompanion>[];
      final registrationEntities = <RegistrationCompanion>[];
      for (int idx = 0; idx < numStudents; idx++) {
        final studentName = studentNames[idx];
        final studentId = studentIds[idx];
        final studentEmail = studentEmails![idx];

        // Student entity
        final studentEntity = StudentCompanion.insert(
          id: studentId,
          email: studentEmail,
          name: studentName,
        );

        // registration entity
        final registrationEntity = RegistrationCompanion.insert(
          courseClassId: courseClassId,
          studentId: studentId,
        );

        // Store entities
        studentEntities.add(studentEntity);
        registrationEntities.add(registrationEntity);
      }

      // Upsert all the students and registrations
      await batch((batch) async {
        batch.insertAllOnConflictUpdate(student, studentEntities);
        batch.insertAllOnConflictUpdate(registration, registrationEntities);
      });

      return courseClassId;
    });
  }

  /// Get list of students based on course class [id]
  Selectable<StudentData> getClassStudentList({
    required int id,
  }) {
    final stmt = select(courseClass).join([
      innerJoin(
        registration,
        courseClass.id.equalsExp(registration.courseClassId),
      ),
      innerJoin(
        student,
        student.id.equalsExp(registration.studentId),
      ),
    ]);

    stmt.where(courseClass.id.equals(id));
    return stmt.map((row) => row.readTable(student));
  }

  /// Get all attendance session of a class with ID [id]
  Selectable<SessionData> getAttendanceSessions({
    required int id,
  }) {
    final stmt = select(session);
    stmt.where((r) => r.courseClassId.equals(id));
    return stmt;
  }

  /// Get the progress note of the latest session of the course class with
  /// [courseClassId], skipping sessions with an empty note.
  ///
  /// Sessions are sorted by [Session.startTime], newest first. The query has
  /// no result if no session has a note.
  Selectable<String> getLatestProgressNote({required int courseClassId}) {
    final stmt = select(session);
    stmt.where(
      (r) =>
          r.courseClassId.equals(courseClassId) &
          r.progressNote.equals("").not(),
    );
    stmt.orderBy([(r) => OrderingTerm.desc(r.startTime)]);
    stmt.limit(1);
    return stmt.map((r) => r.progressNote);
  }

  /// Get list of student and the attendance status for a single attendance session
  /// Returns selection query of tuples of type [(StudentData, AttendanceStatus)]
  Selectable<(StudentData, AttendanceStatus)> getAttendanceSessionRecords({
    required int sessionId,
  }) {
    final stmt = select(session).join([
      innerJoin(attendance, attendance.sessionId.equalsExp(session.id)),
      innerJoin(student, student.id.equalsExp(attendance.studentId)),
    ]);
    return stmt.map((row) {
      final studentData = row.readTable(student);
      final attendanceData = row.readTable(attendance);
      return (studentData, attendanceData.attendanceStatus);
    });
  }

  /// Delete course class, along with all
  /// the registration and attendance session
  Future<void> deleteCourseClass(int courseClassId) async {
    // Select session ids to cascade deletion
    final sessionIdstmt = selectOnly(session);
    sessionIdstmt.where(session.courseClassId.equals(courseClassId));
    sessionIdstmt.addColumns([session.id]);

    final statements = [
      // Delete student registration
      delete(registration)
        ..where((row) => row.courseClassId.equals(courseClassId)),

      // Delete attendance records
      delete(attendance)
        ..where((row) => row.sessionId.isInQuery(sessionIdstmt)),

      // Delete session entries
      delete(session)..where((row) => row.id.isInQuery(sessionIdstmt)),

      // Delete course class
      delete(courseClass)..where(
        (row) => row.id.equals(courseClassId),
      ),
    ];

    return transaction(() async {
      for (final stmt in statements) {
        await stmt.go();
      }
    });
  }

  Selectable<CourseClassData> getCourseClasses({
    int? courseClassId,
    String? courseClassCode,
    SemesterData? semester,
  }) {
    final stmt = select(courseClass);

    // Optionally filter by semester
    if (semester != null) {
      stmt.where((row) => row.semesterId.equals(semester.id));
    }

    // Get by class code if possible
    if (courseClassCode != null) {
      stmt.where((row) => row.classCode.equals(courseClassCode));
    }

    // Get by natural id if possible
    if (courseClassId != null) {
      stmt.where((row) => row.id.equals(courseClassId));
    }

    return stmt;
  }

  /// Import course class from data
  Future<int> importCourseClass({
    required ImportData data,
    required SemesterData semester,
  }) async {
    // Check if the provided email list matches length (inferred list will match)
    final numStudents = data.studentIds.length;
    assert(numStudents == data.studentNames.length);
    assert(numStudents == data.studentEmails.length);

    // This is done in a transactional way
    return transaction(() async {
      // insert or update course
      final courseCompanion = CourseCompanion.insert(
        id: data.courseId,
        name: data.courseName,
      );
      await into(course).insertOnConflictUpdate(courseCompanion);

      // insert or update the course class
      final courseClassId = await into(courseClass).insertOnConflictUpdate(
        CourseClassCompanion.insert(
          classCode: data.courseClassCode,
          courseId: data.courseId,
          semesterId: semester.id,
        ),
      );

      // update the class registration
      final studentEntities = <StudentCompanion>[];
      final registrationEntities = <RegistrationCompanion>[];
      for (int idx = 0; idx < numStudents; idx++) {
        final studentName = data.studentNames[idx];
        final studentId = data.studentIds[idx];
        final studentEmail = data.studentEmails[idx];

        // Student entity
        final studentEntity = StudentCompanion.insert(
          id: studentId,
          email: studentEmail,
          name: studentName,
        );

        // registration entity
        final registrationEntity = RegistrationCompanion.insert(
          courseClassId: courseClassId,
          studentId: studentId,
        );

        // Store entities
        studentEntities.add(studentEntity);
        registrationEntities.add(registrationEntity);
      }

      // Upsert all the students and registrations
      await batch((batch) async {
        batch.insertAllOnConflictUpdate(student, studentEntities);
        batch.insertAllOnConflictUpdate(registration, registrationEntities);
      });

      return courseClassId;
    });
  }

  Future<void> updateClassLocation({
    required int courseClassId,
    required String newLocation,
  }) async {
    final companion = CourseClassCompanion(location: Value(newLocation));
    final stmt = update(courseClass);
    stmt.where((c) => c.id.equals(courseClassId));
    stmt.write(companion);
  }

  Future<void> updateClassSchedule({
    required int courseClassId,
    DayOfWeek? dayOfWeek,
  }) async {
    final companion = CourseClassCompanion(dayOfWeek: Value(dayOfWeek));
    final stmt = update(courseClass);
    stmt.where((c) => c.id.equals(courseClassId));
    stmt.write(companion);
  }

  Future<void> updateClassPeriods({
    required final int classId,
    final PeriodData? startPeriod,
    final PeriodData? endPeriod,
  }) async {
    assert(startPeriod != null || endPeriod != null);
    final stmt = update(courseClass);
    stmt.where((r) => r.id.equals(classId));
    if (startPeriod != null) {
      stmt.write(CourseClassCompanion(fromPeriod: Value(startPeriod.id)));
    } else if (endPeriod != null) {
      stmt.write(CourseClassCompanion(toPeriod: Value(endPeriod.id)));
    }
  }

  /// Get attendance records base on mutiple filters
  // Selectable<List<AttendanceData>> getAttendanceRecordByStudentInClass({
  //   required String studentId,
  //   required String courseClass,
  // }) {
  //   final stmt = select(attendance);
  // }
}
