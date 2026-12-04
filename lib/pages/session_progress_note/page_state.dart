import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database_service.dart';
import 'db.dart';

/// Watches the session with the given id.
final sessionProvider = StreamProvider.autoDispose.family(
  (ref, int sessionId) async* {
    final db = await ref.watch(databaseProvider.future);
    yield* watchSession(db, sessionId);
  },
);

/// Watches the course class with the given id.
final courseClassProvider = StreamProvider.autoDispose.family(
  (ref, int courseClassId) async* {
    final db = await ref.watch(databaseProvider.future);
    yield* watchCourseClass(db, courseClassId);
  },
);
