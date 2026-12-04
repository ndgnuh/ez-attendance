import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'page_scope.dart';

final _dateFormat = DateFormat("dd/MM/yyyy");
final _timeFormat = DateFormat("HH:mm");

/// A page to view and edit the progress note of a session.
class SessionProgressNotePage extends StatelessWidget {
  static const routeName = "/session/progress-note/";

  /// The id of the session whose progress note is edited.
  final int sessionId;

  const SessionProgressNotePage({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tiến độ buổi học")),
      body: SessionProgressNotePageScope(
        sessionId: sessionId,
        child: const _DirtyGuard(
          child: SafeArea(child: _Body()),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final scope = SessionProgressNotePageScope.of(context);
    final session = scope.session!;
    final courseClass = scope.courseClass!;
    final date = _dateFormat.format(session.startTime);
    final start = _timeFormat.format(session.startTime);
    final end = _timeFormat.format(session.endTime);
    return Padding(
      padding: EdgeInsets.all(context.gutter),
      child: Column(
        spacing: context.gutter,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text("Lớp"),
                  subtitle: Text(
                    "${courseClass.courseId} - ${courseClass.classCode}",
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text("Lịch học"),
                  subtitle: Text(
                    "Thời gian: $date $start - $end\nĐịa điểm: ${courseClass.location}",
                  ),
                ),
                const Gutter(),
                Expanded(
                  child: TextField(
                    controller: scope.noteController,
                    expands: true,
                    maxLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      hintText: "Nội dung đã dạy, bài tập, ghi chú...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const _SaveButton(),
          OutlinedButton(
            onPressed: () => Navigator.maybePop(context),
            child: const Text("Quay lại"),
          ),
        ],
      ),
    );
  }
}

/// Saves the note of the nearest [SessionProgressNotePageScope].
class _SaveButton extends StatelessWidget {
  const _SaveButton();

  @override
  Widget build(BuildContext context) {
    final scope = SessionProgressNotePageScope.of(context);
    return ListenableBuilder(
      listenable: scope.noteController,
      builder:
          (context, _) => FilledButton(
            onPressed: scope.isDirty && !scope.isSaving ? scope.save : null,
            child: const Text("Lưu"),
          ),
    );
  }
}

/// Asks for confirmation before leaving the page while the note of the
/// nearest [SessionProgressNotePageScope] has unsaved changes.
class _DirtyGuard extends StatelessWidget {
  final Widget child;

  const _DirtyGuard({required this.child});

  @override
  Widget build(BuildContext context) {
    final scope = SessionProgressNotePageScope.of(context);
    return ListenableBuilder(
      listenable: scope.noteController,
      child: child,
      builder:
          (context, child) => PopScope(
            canPop: !scope.isDirty,
            onPopInvokedWithResult: (didPop, _) async {
              if (didPop) return;
              final navigator = Navigator.of(context);
              final discard = await showDialog<bool>(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: const Text("Chưa lưu thay đổi"),
                      content: const Text("Bỏ các thay đổi chưa lưu?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text("Ở lại"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text("Bỏ thay đổi"),
                        ),
                      ],
                    ),
              );
              if (discard == true) navigator.pop();
            },
            child: child!,
          ),
    );
  }
}
