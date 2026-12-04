import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database_service.dart';
import 'page_model.dart';
import 'state.dart';
import 'types.dart';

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

  /// Returns the state of the nearest [StudentsOfClassPageScope], used to
  /// change the filter and the sort order.
  ///
  /// This does not make [context] depend on the scope.
  static StudentsOfClassPageScopeState of(BuildContext context) {
    final state =
        context.findAncestorStateOfType<StudentsOfClassPageScopeState>();
    assert(state != null, 'No StudentsOfClassPageScope found in context');
    return state!;
  }

  @override
  ConsumerState<StudentsOfClassPageScope> createState() =>
      StudentsOfClassPageScopeState();
}

/// The state of [StudentsOfClassPageScope].
class StudentsOfClassPageScopeState
    extends ConsumerState<StudentsOfClassPageScope> {
  /// The text used to filter the student list.
  String searchString = '';

  /// The field the student list is sorted by.
  SortAspect sortAspect = SortAspect.firstName;

  /// Whether the student list is sorted in ascending order.
  bool sortAscending = true;

  /// Filters the student list by [value].
  void setSearchString(String value) {
    setState(() => searchString = value);
  }

  /// Sorts the student list by [aspect], in ascending order if [ascending].
  void setSort(SortAspect aspect, {required bool ascending}) {
    setState(() {
      sortAspect = aspect;
      sortAscending = ascending;
    });
  }

  /// Returns the students matching [searchString], sorted by [sortAspect].
  ///
  /// When sorting by a [ContributionStat] field, the stat of each student is
  /// watched; a stat that is not loaded yet counts as `0`.
  List<StudentData> _filterAndSort(List<StudentData> students) {
    final query = searchString.trim().toLowerCase();
    final result = [
      for (final student in students)
        if (student.searchKey.toLowerCase().contains(query)) student,
    ];

    int statOf(StudentData student) {
      final stat =
          ref
              .watch(
                contributionStateProvider((
                  classId: widget.courseClassId,
                  studentId: student.id,
                )),
              )
              .value;
      if (stat == null) return 0;
      return switch (sortAspect) {
        SortAspect.contributionCount => stat.contributionCount,
        SortAspect.absentCount => stat.absentCount,
        SortAspect.lateCount => stat.lateCount,
        SortAspect.excusedCount => stat.excusedCount,
        SortAspect.firstName || SortAspect.studentId => 0,
      };
    }

    int compareName(StudentData a, StudentData b) {
      final order = a.sortKey.compareTo(b.sortKey);
      return order != 0 ? order : a.name.compareTo(b.name);
    }

    final Map<String, int> stats = switch (sortAspect) {
      SortAspect.firstName || SortAspect.studentId => const {},
      _ => {for (final student in result) student.id: statOf(student)},
    };
    result.sort((a, b) {
      final order = switch (sortAspect) {
        SortAspect.firstName => compareName(a, b),
        SortAspect.studentId => a.id.compareTo(b.id),
        _ => stats[a.id]!.compareTo(stats[b.id]!),
      };
      if (order == 0) return compareName(a, b);
      return sortAscending ? order : -order;
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final studentIdsAsync = ref.watch(
      studentListProvider(widget.courseClassId),
    );
    switch (studentIdsAsync) {
      case AsyncData(:final value):
        return CourseClassStudentsModel(
          students: _filterAndSort(value),
          child: widget.child,
        );
      case AsyncError(:final error, :final stackTrace):
        if (kDebugMode) {
          print(stackTrace);
        }
        return Text(error.toString());
      default:
        return LinearProgressIndicator();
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
