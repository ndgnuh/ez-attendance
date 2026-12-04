import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database_service.dart';
import 'db.dart';

/// Watches the [ContributionStat] of a student in a course class.
final contributionStateProvider = StreamProvider.autoDispose.family(
  (ref, ({int classId, String studentId}) args) async* {
    final db = await ref.watch(databaseProvider.future);
    yield* watchStudentContributions(
      db,
      classId: args.classId,
      studentId: args.studentId,
    );
  },
);

/// Holds the text used to filter the student list.
class StudentFilterNotifier extends Notifier<String> {
  @override
  String build() => '';

  /// Sets the filter text to [searchString].
  void setSearchString(String searchString) => state = searchString;
}

/// Provides the text used to filter the student list.
final studentFilterProvider = NotifierProvider.autoDispose(
  StudentFilterNotifier.new,
);
