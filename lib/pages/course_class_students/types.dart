import 'package:flutter/foundation.dart';

/// The attendance summary of a student in a course class.
///
/// `contributionCount` is the total number of contributions over all
/// sessions. `absentCount`, `lateCount` and `excusedCount` ("phép") count the
/// sessions with that [AttendanceStatus], skipping sessions marked with
/// [Session.ignoreAttendance].
typedef ContributionStat =
    ({
      int contributionCount,
      int absentCount,
      int lateCount,
      int excusedCount,
    });

/// Sort by [SortAspect]
enum SortAspect {
  firstName("Tên"),
  studentId("MSSV"),
  contributionCount("Đóng góp"),
  absentCount("Vắng"),
  lateCount("Muộn"),
  excusedCount("Phép");

  /// The label shown in the sort menu.
  final String label;

  const SortAspect(this.label);
}

/// The kinds of [CourseClassStudentsAspect].
enum CourseClassStudentsAspectKind { studentIds, studentDetails }

/// An aspect of [CourseClassStudentsModel] that dependents can depend on.
@immutable
class CourseClassStudentsAspect {
  /// The kind of this aspect.
  final CourseClassStudentsAspectKind kind;

  /// The id of the student, only set for
  /// [CourseClassStudentsAspectKind.studentDetails].
  final String? studentId;

  const CourseClassStudentsAspect._(this.kind, [this.studentId]);

  /// Depends on the ids of the students.
  static const studentIds = CourseClassStudentsAspect._(
    CourseClassStudentsAspectKind.studentIds,
  );

  /// Depends on the details of the student with [studentId].
  const CourseClassStudentsAspect.studentDetails(String studentId)
    : this._(CourseClassStudentsAspectKind.studentDetails, studentId);

  @override
  bool operator ==(Object other) {
    return other is CourseClassStudentsAspect &&
        other.kind == kind &&
        other.studentId == studentId;
  }

  @override
  int get hashCode => Object.hash(kind, studentId);
}
