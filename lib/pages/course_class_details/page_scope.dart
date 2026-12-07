import 'package:drift/drift.dart' show innerJoin, leftOuterJoin;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/database_service.dart';
import '../../core/enums.dart';
import '../../features/course_class_management/domain/export_logic.dart';
import '../../states/course_classes.dart';
import 'page_model.dart';

/// Loads the course class of the course class details page and exposes it to
/// descendants through [CourseClassDetailsModel].
class CourseClassDetailsPageScope extends ConsumerStatefulWidget {
  /// The id of the course class being shown.
  final int courseClassId;

  /// The widget below this scope in the tree.
  final Widget child;

  const CourseClassDetailsPageScope({
    super.key,
    required this.courseClassId,
    required this.child,
  });

  /// Returns the state of the nearest [CourseClassDetailsPageScope].
  ///
  /// This does not make [context] depend on the scope.
  static CourseClassDetailsPageScopeState of(BuildContext context) {
    final state =
        context.findAncestorStateOfType<CourseClassDetailsPageScopeState>();
    assert(state != null, 'No CourseClassDetailsPageScope found in context');
    return state!;
  }

  @override
  ConsumerState<CourseClassDetailsPageScope> createState() =>
      CourseClassDetailsPageScopeState();
}

/// The state of [CourseClassDetailsPageScope].
class CourseClassDetailsPageScopeState
    extends ConsumerState<CourseClassDetailsPageScope> {
  /// Deletes the course class, along with its registrations and attendance
  /// sessions.
  Future<void> deleteCourseClass() async {
    final db = await ref.read(databaseProvider.future);
    await db.deleteCourseClass(widget.courseClassId);
  }

  /// Sets the class room of the course class to [location].
  Future<void> updateLocation(String location) async {
    final db = await ref.read(databaseProvider.future);
    await db.updateClassLocation(
      courseClassId: widget.courseClassId,
      newLocation: location,
    );
  }

  /// Sets the day of week of the course class to [dayOfWeek].
  Future<void> updateDayOfWeek(DayOfWeek dayOfWeek) async {
    final db = await ref.read(databaseProvider.future);
    await db.updateClassSchedule(
      courseClassId: widget.courseClassId,
      dayOfWeek: dayOfWeek,
    );
  }

  /// Sets the start period of the course class to [startPeriod], or the end
  /// period to [endPeriod].
  ///
  /// Only [startPeriod] is set if both are given.
  Future<void> updatePeriods({
    PeriodData? startPeriod,
    PeriodData? endPeriod,
  }) async {
    final db = await ref.read(databaseProvider.future);
    await db.updateClassPeriods(
      classId: widget.courseClassId,
      startPeriod: startPeriod,
      endPeriod: endPeriod,
    );
  }

  /// Builds the attendance file of the course class.
  ///
  /// The provider is listened to until the file is built: a provider that is
  /// only read is paused, so the file would never be built.
  Future<NamedFile> _buildAttendanceFile() async {
    final subscription = ref.listenManual(
      classAttendanceXlsxProvider(widget.courseClassId).future,
      (_, _) {},
    );
    try {
      return await subscription.read();
    } finally {
      subscription.close();
    }
  }

  /// Asks where to save the attendance file of the course class, then saves
  /// it there.
  Future<void> saveAttendanceFile() async {
    final file = await _buildAttendanceFile();
    await FilePicker.saveFile(
      bytes: file.bytes,
      fileName: file.path,
    );
  }

  /// Shares the attendance file of the course class.
  Future<void> shareAttendanceFile() async {
    final file = await _buildAttendanceFile();
    final shareParams = ShareParams(
      fileNameOverrides: [file.path],
      files: [
        XFile.fromData(
          file.bytes,
          name: file.path,
          mimeType:
              "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
        ),
      ],
    );
    await SharePlus.instance.share(shareParams);
  }

  @override
  Widget build(BuildContext context) {
    final dataAsync = ref.watch(_pageDataProvider(widget.courseClassId));
    switch (dataAsync) {
      // Keeps showing the previous data while the provider reloads, e.g.
      // when the latest note changes.
      case AsyncValue(value: final value?):
        return CourseClassDetailsModel(
          courseClass: value.courseClass,
          course: value.course,
          semester: value.semester,
          startPeriod: value.startPeriod,
          endPeriod: value.endPeriod,
          latestNote: value.latestNote,
          child: widget.child,
        );
      case AsyncError(:final error, :final stackTrace):
        if (kDebugMode) {
          print(stackTrace);
        }
        return Scaffold(
          appBar: AppBar(),
          body: Center(child: ErrorWidget(error)),
        );
      default:
        return Scaffold(
          appBar: AppBar(),
          body: const Center(child: CircularProgressIndicator()),
        );
    }
  }
}

/// Everything the course class details page shows.
typedef _PageData =
    ({
      CourseClassData courseClass,
      CourseData course,
      SemesterData semester,
      PeriodData? startPeriod,
      PeriodData? endPeriod,
      String? latestNote,
    });

/// Watches the course class with the given id, along with its course,
/// semester, start period, end period and latest progress note.
final _pageDataProvider = StreamProvider.family<_PageData, int>((
  ref,
  courseClassId,
) async* {
  final db = await ref.watch(databaseProvider.future);
  final latestNote = await ref.watch(
    latestNoteProvider(courseClassId).future,
  );
  final startP = db.alias(db.period, "start_period");
  final endP = db.alias(db.period, "end_period");

  final stmt = db.select(db.courseClass).join([
    innerJoin(db.course, db.course.id.equalsExp(db.courseClass.courseId)),
    innerJoin(
      db.semester,
      db.semester.id.equalsExp(db.courseClass.semesterId),
    ),
    leftOuterJoin(startP, startP.id.equalsExp(db.courseClass.fromPeriod)),
    leftOuterJoin(endP, endP.id.equalsExp(db.courseClass.toPeriod)),
  ]);
  stmt.where(db.courseClass.id.equals(courseClassId));

  final mapped = stmt.map<_PageData>(
    (r) => (
      courseClass: r.readTable(db.courseClass),
      course: r.readTable(db.course),
      semester: r.readTable(db.semester),
      startPeriod: r.readTableOrNull(startP),
      endPeriod: r.readTableOrNull(endP),
      latestNote: latestNote,
    ),
  );
  yield* mapped.watchSingle();
});
