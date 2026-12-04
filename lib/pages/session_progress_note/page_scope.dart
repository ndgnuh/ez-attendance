import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database_service.dart';
import 'db.dart';
import 'page_state.dart';

/// Holds the state of the session progress note page and exposes it to
/// descendants.
class SessionProgressNotePageScope extends ConsumerStatefulWidget {
  /// The id of the session whose progress note is edited.
  final int sessionId;

  /// The widget below this scope in the tree.
  final Widget child;

  const SessionProgressNotePageScope({
    super.key,
    required this.sessionId,
    required this.child,
  });

  /// Returns the state of the nearest [SessionProgressNotePageScope] and
  /// makes [context] depend on it.
  static SessionProgressNotePageScopeState of(BuildContext context) {
    final model =
        context.dependOnInheritedWidgetOfExactType<_SessionProgressNoteModel>();
    assert(model != null, 'No SessionProgressNotePageScope found in context');
    return model!.state;
  }

  @override
  ConsumerState<SessionProgressNotePageScope> createState() =>
      SessionProgressNotePageScopeState();
}

/// The state of [SessionProgressNotePageScope].
class SessionProgressNotePageScopeState
    extends ConsumerState<SessionProgressNotePageScope> {
  /// The controller of the progress note being edited.
  final noteController = TextEditingController();

  /// The session being edited, `null` until it is loaded.
  SessionData? session;

  /// The course class of [session], `null` until it is loaded.
  CourseClassData? courseClass;

  /// Whether the note is being saved.
  bool isSaving = false;

  /// Whether the edited note differs from the saved one.
  bool get isDirty =>
      session != null && noteController.text != session!.progressNote;

  /// Saves the edited note to the database.
  Future<void> save() async {
    if (isSaving) return;
    setState(() => isSaving = true);
    try {
      final db = await ref.read(databaseProvider.future);
      await updateProgressNote(
        db,
        sessionId: widget.sessionId,
        note: noteController.text,
      );
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sessionAsync = ref.watch(sessionProvider(widget.sessionId));
    final courseClassAsync = switch (sessionAsync) {
      AsyncData(:final value) => ref.watch(
        courseClassProvider(value.courseClassId),
      ),
      AsyncError(:final error, :final stackTrace) =>
        AsyncError<CourseClassData>(error, stackTrace),
      _ => const AsyncLoading<CourseClassData>(),
    };
    switch ((sessionAsync, courseClassAsync)) {
      case (AsyncData(value: final value), AsyncData(value: final klass)):
        // Fill the editor with the saved note on the first load only, so the
        // user's edits are not overwritten by later updates.
        if (session == null) noteController.text = value.progressNote;
        session = value;
        courseClass = klass;
        return _SessionProgressNoteModel(
          state: this,
          session: value,
          courseClass: klass,
          isSaving: isSaving,
          child: widget.child,
        );
      case (AsyncError(:final error, :final stackTrace), _) ||
          (_, AsyncError(:final error, :final stackTrace)):
        if (kDebugMode) {
          print(stackTrace);
        }
        return Text(error.toString());
      default:
        return LinearProgressIndicator();
    }
  }
}

class _SessionProgressNoteModel extends InheritedWidget {
  final SessionProgressNotePageScopeState state;
  final SessionData session;
  final CourseClassData courseClass;
  final bool isSaving;

  const _SessionProgressNoteModel({
    required this.state,
    required this.session,
    required this.courseClass,
    required this.isSaving,
    required super.child,
  });

  @override
  bool updateShouldNotify(_SessionProgressNoteModel oldWidget) {
    return session != oldWidget.session ||
        courseClass != oldWidget.courseClass ||
        isSaving != oldWidget.isSaving;
  }
}
