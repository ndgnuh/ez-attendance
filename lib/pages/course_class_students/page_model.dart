import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../core/database/database.dart';
import 'types.dart';

/// Provides the state of the course class students page to its descendants.
///
/// Dependents register for a [CourseClassStudentsAspect] and are only rebuilt
/// when that aspect changes.
class CourseClassStudentsModel
    extends InheritedModel<CourseClassStudentsAspect> {
  /// The ids of the students in the course class.
  final List<StudentData> students;

  const CourseClassStudentsModel({
    super.key,
    required this.students,
    required super.child,
  });

  /// Returns the nearest [CourseClassStudentsModel] and makes [context]
  /// depend on [aspect].
  static CourseClassStudentsModel of(
    BuildContext context, {
    CourseClassStudentsAspect? aspect,
  }) {
    final model = InheritedModel.inheritFrom<CourseClassStudentsModel>(
      context,
      aspect: aspect,
    );
    assert(model != null, 'No CourseClassStudentsModel found in context');
    return model!;
  }

  /// Returns the student ids and makes [context] depend on
  /// [CourseClassStudentsAspect.studentIds].
  static List<String> studentIdsOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassStudentsAspect.studentIds,
    ).students.map((r) => r.id).toList();
  }

  /// Returns the details of the student with [studentId], or `null` if there
  /// is no such student, and makes [context] depend on
  /// [CourseClassStudentsAspect.studentDetails] of that student.
  static StudentData? studentDetailsOf(BuildContext context, String studentId) {
    return of(
      context,
      aspect: CourseClassStudentsAspect.studentDetails(studentId),
    )._studentById(studentId);
  }

  StudentData? _studentById(String studentId) {
    for (final student in students) {
      if (student.id == studentId) return student;
    }
    return null;
  }

  @override
  bool updateShouldNotify(CourseClassStudentsModel oldWidget) {
    return !listEquals(students, oldWidget.students);
  }

  @override
  bool updateShouldNotifyDependent(
    CourseClassStudentsModel oldWidget,
    Set<CourseClassStudentsAspect> dependencies,
  ) {
    return dependencies.any(
      (aspect) => switch (aspect.kind) {
        CourseClassStudentsAspectKind.studentIds =>
          !listEquals(
            students,
            oldWidget.students,
          ),
        CourseClassStudentsAspectKind.studentDetails =>
          _studentById(aspect.studentId!) !=
              oldWidget._studentById(aspect.studentId!),
      },
    );
  }
}
