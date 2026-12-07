import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router.dart';
import 'page_scope.dart';
import 'widgets.dart';

/// Shows the details of the course class with [id].
class CourseClassDetailsPage extends StatelessWidget {
  final int id;

  const CourseClassDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter(context);
    return CourseClassDetailsPageScope(
      courseClassId: id,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Thông tin lớp'),
          actions: const [_MoreMenu()],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(context.gutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.gutter,
            children: [
              const CourseClassHeader(),
              Row(
                spacing: context.gutter,
                children: [
                  Expanded(
                    child: NavigationCard(
                      icon: Symbols.patient_list,
                      label: "Danh sách lớp",
                      onTap: () => router.toCourseClassStudentList(id),
                    ),
                  ),
                  Expanded(
                    child: NavigationCard(
                      icon: Symbols.co_present,
                      label: "Buổi học",
                      onTap: () => router.toAttendanceSessionListPage(id),
                    ),
                  ),
                ],
              ),
              const SectionTitle("Thời gian biểu"),
              const ScheduleCard(),
              const SectionTitle("Tiến độ gần nhất"),
              const LatestNoteCard(),
            ],
          ),
        ),
      ),
    );
  }
}

/// The actions of the ⋮ menu.
enum _MenuAction { save, share, delete }

/// The rarely used actions: saving, sharing and deleting the course class.
class _MoreMenu extends StatelessWidget {
  const _MoreMenu();

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return PopupMenuButton<_MenuAction>(
      onSelected: (action) {
        final scope = CourseClassDetailsPageScope.of(context);
        switch (action) {
          case _MenuAction.save:
            scope.saveAttendanceFile();
          case _MenuAction.share:
            scope.shareAttendanceFile();
          case _MenuAction.delete:
            _confirmAndDelete(context);
        }
      },
      itemBuilder:
          (context) => [
            const PopupMenuItem(
              value: _MenuAction.save,
              child: ListTile(
                leading: Icon(Symbols.download),
                title: Text("Lưu điểm danh"),
              ),
            ),
            const PopupMenuItem(
              value: _MenuAction.share,
              child: ListTile(
                leading: Icon(Symbols.share),
                title: Text("Chia sẻ điểm danh"),
              ),
            ),
            PopupMenuItem(
              value: _MenuAction.delete,
              child: ListTile(
                leading: Icon(Symbols.delete, color: error),
                title: Text("Xóa lớp", style: TextStyle(color: error)),
              ),
            ),
          ],
    );
  }
}

/// Asks the user to confirm, then deletes the course class and leaves the
/// page.
Future<void> _confirmAndDelete(BuildContext context) async {
  final scope = CourseClassDetailsPageScope.of(context);
  final navigator = Navigator.of(context);

  // Last confirmation
  final ok = await showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Text("Xóa lớp?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text("Hủy"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text("Xóa", style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        ),
  );

  // User does not confirm
  if (ok != true) {
    return;
  }

  await scope.deleteCourseClass();
  navigator.pop();
}
