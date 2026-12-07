import 'package:drift/drift.dart';
import 'package:riverpod/riverpod.dart';

import '../core/database_service.dart';
import '../features/course_class_management/presentation/providers.dart';

/// Provides the course classes of selected semester
final courseClassesProvider = StreamProvider((ref) async* {
  final db = await ref.watch(databaseProvider.future);
  final semester = ref.watch(SemesterNotifier.provider);
  final stmt = db.select(db.courseClass);

  /// Optional: filter by semester
  switch (semester) {
    case SemesterData semester:
      stmt.where((r) => r.semesterId.equals(semester.id));
  }

  stmt.orderBy([
    (r) => OrderingTerm.desc(r.semesterId),
    (r) => OrderingTerm(expression: r.dayOfWeek),
    (r) => OrderingTerm(expression: r.fromPeriod),
  ]);
  yield* stmt.watch();
});

/// Provides the list of course class ID by semester
final classIdsBySemesterProvider = StreamProvider.family((
  ref,
  int semesterId,
) async* {
  final db = await ref.watch(databaseProvider.future);
  final stmt = db.select(db.courseClass);
  stmt.where((r) => r.semesterId.equals(semesterId));
  yield* stmt.map((r) => r.id).watch();
});

/// Provides the day of week of a course class
final classDayOfWeekProvider = StreamProvider.family((
  ref,
  int courseClassId,
) async* {
  final db = await ref.watch(databaseProvider.future);
  final stmt = db.selectOnly(db.courseClass);
  stmt.addColumns({db.courseClass.dayOfWeek});
  stmt.where(db.courseClass.id.equals(courseClassId));
  final mapped = stmt.map(
    (r) => r.readWithConverter(db.courseClass.dayOfWeek),
  );
  yield* mapped.watchSingleOrNull();
});

/// Provides the location of a course class
final classLocationProvider = StreamProvider.family((
  ref,
  int courseClassId,
) async* {
  final db = await ref.watch(databaseProvider.future);
  final stmt = db.selectOnly(db.courseClass);
  stmt.addColumns({db.courseClass.location});
  stmt.where(db.courseClass.id.equals(courseClassId));
  final mapped = stmt.map((r) => r.read(db.courseClass.location));
  yield* mapped.watchSingleOrNull();
});

/// Provides the start and end period data of a course class
final courseClassPeriodsProvider = StreamProvider.family((
  ref,
  int courseClassId,
) async* {
  final db = await ref.watch(databaseProvider.future);

  // table aliases
  final startP = db.alias(db.period, "start_period");
  final endP = db.alias(db.period, "end_period");

  // Join and filter
  final stmt = db.select(db.courseClass).join([
    leftOuterJoin(startP, startP.id.equalsExp(db.courseClass.fromPeriod)),
    leftOuterJoin(endP, endP.id.equalsExp(db.courseClass.toPeriod)),
  ]);
  stmt.where(db.courseClass.id.equals(courseClassId));

  // Map to return type
  final mapped = stmt.map<(PeriodData?, PeriodData?)>((r) {
    final startPeriod = r.readTableOrNull(startP);
    final endPeriod = r.readTableOrNull(endP);
    return (startPeriod, endPeriod);
  });

  yield* mapped.watchSingleOrNull();
});

/// Provides the latest non-empty progress note of a course class, or `null`
/// if no session has a note.
final latestNoteProvider = StreamProvider.family((
  ref,
  int courseClassId,
) async* {
  final db = await ref.watch(databaseProvider.future);
  final stmt = db.getLatestProgressNote(courseClassId: courseClassId);
  yield* stmt.watchSingleOrNull();
});
