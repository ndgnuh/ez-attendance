import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database_service.dart';

/// The kinds of [CourseClassStudentsAspect].
enum CourseClassStudentsAspectKind { studentIds, loading, error, studentDetails }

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

  /// Depends on whether the students are being loaded.
  static const loading = CourseClassStudentsAspect._(
    CourseClassStudentsAspectKind.loading,
  );

  /// Depends on the loading error and its stack trace.
  static const error = CourseClassStudentsAspect._(
    CourseClassStudentsAspectKind.error,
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

/// Provides the state of the course class students page to its descendants.
///
/// Dependents register for a [CourseClassStudentsAspect] and are only rebuilt
/// when that aspect changes.
class CourseClassStudentsModel
    extends InheritedModel<CourseClassStudentsAspect> {
  /// The ids of the students in the course class.
  final List<StudentData> students;

  /// The error raised while loading the students, if any.
  final Object? error;

  /// The stack trace of [error], if any.
  final StackTrace? stackTrace;

  /// Whether the students are being loaded.
  final bool loading;

  const CourseClassStudentsModel({
    super.key,
    required this.students,
    this.error,
    this.stackTrace,
    this.loading = false,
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

  /// Returns whether the students are being loaded and makes [context] depend
  /// on [CourseClassStudentsAspect.loading].
  static bool isLoadingOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassStudentsAspect.loading,
    ).loading;
  }

  /// Returns the loading error and its stack trace, and makes [context]
  /// depend on [CourseClassStudentsAspect.error].
  static ({Object? error, StackTrace? stackTrace}) errorOf(
    BuildContext context,
  ) {
    final model = of(context, aspect: CourseClassStudentsAspect.error);
    return (error: model.error, stackTrace: model.stackTrace);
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
    return !listEquals(students, oldWidget.students) ||
        error != oldWidget.error ||
        stackTrace != oldWidget.stackTrace ||
        loading != oldWidget.loading;
  }

  @override
  bool updateShouldNotifyDependent(
    CourseClassStudentsModel oldWidget,
    Set<CourseClassStudentsAspect> dependencies,
  ) {
    return dependencies.any(
      (aspect) => switch (aspect.kind) {
        CourseClassStudentsAspectKind.studentIds => !listEquals(
          students,
          oldWidget.students,
        ),
        CourseClassStudentsAspectKind.loading => loading != oldWidget.loading,
        CourseClassStudentsAspectKind.error =>
          error != oldWidget.error || stackTrace != oldWidget.stackTrace,
        CourseClassStudentsAspectKind.studentDetails =>
          _studentById(aspect.studentId!) !=
              oldWidget._studentById(aspect.studentId!),
      },
    );
  }
}

/// Holds the state of the course class students page and exposes it to
/// descendants through [CourseClassStudentsModel].
class StudentsOfClassPageScope extends ConsumerStatefulWidget {
  /// The id of the course class whose students are exposed.
  final int courseClassId;

  /// The widget below this scope in the tree.
  final Widget child;

  const StudentsOfClassPageScope({
    super.key,
    required this.courseClassId,
    required this.child,
  });

  @override
  ConsumerState<StudentsOfClassPageScope> createState() =>
      _StudentsOfClassPageScopeState();
}

class _StudentsOfClassPageScopeState
    extends ConsumerState<StudentsOfClassPageScope> {
  /// The text used to filter the student list.
  String searchString = '';

  @override
  Widget build(BuildContext context) {
    final studentIdsAsync = ref.watch(
      studentListProvider(widget.courseClassId),
    );
    switch (studentIdsAsync) {
      case AsyncData(:final value):
        return CourseClassStudentsModel(
          students: value,
          child: widget.child,
        );
      case AsyncError(:final error, :final stackTrace):
        return CourseClassStudentsModel(
          students: const [],
          error: error,
          stackTrace: stackTrace,
          child: widget.child,
        );
      default:
        return CourseClassStudentsModel(
          students: const [],
          loading: true,
          child: widget.child,
        );
    }
  }
}

/// Watches the list of students enrolled in the course class with the given
/// id.
final studentListProvider = StreamProvider.family(
  (ref, int courseClassId) async* {
    final db = await ref.watch(databaseProvider.future);
    final stmt = db.getClassStudentList(id: courseClassId);
    await for (final studentList in stmt.watch()) {
      yield studentList;
    }
  },
);

/// Watches the student id list
final studentIdsListProvider = StreamProvider.family(
  (ref, int courseClassId) async* {
    final db = await ref.watch(databaseProvider.future);
    final stmt = db.getClassStudentList(id: courseClassId);
    yield* stmt.map((r) => r.id).watch();
  },
);
