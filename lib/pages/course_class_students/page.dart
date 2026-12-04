import 'package:material_ui/material_ui.dart';
import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/database.dart';
import 'db.dart';
import 'page_model.dart';
import 'page_scope.dart';
import 'state.dart';
import 'types.dart';

class CourseClassStudentList extends StatelessWidget {
  static const routeName = "/course-class/students/";
  final int courseClassId;

  const CourseClassStudentList({super.key, required this.courseClassId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Danh sách lớp"),
      ),
      body: StudentsOfClassPageScope(
        courseClassId: courseClassId,
        child: Padding(
          padding: EdgeInsets.all(context.gutter),
          child: Column(
            spacing: context.gutter,
            children: [
              Expanded(child: _StudentList(courseClassId: courseClassId)),
              const _FilterBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudentList extends StatelessWidget {
  final int courseClassId;

  const _StudentList({required this.courseClassId});

  @override
  Widget build(BuildContext context) {
    final studentList = CourseClassStudentsModel.of(context).students;
    return ListView.separated(
      itemCount: studentList.length,
      separatorBuilder: (context, idx) => const Divider(height: 1),
      itemBuilder: (context, idx) {
        final student = studentList[idx];
        return _StudentTile(
          courseClassId: courseClassId,
          student: student,
        );
      },
    );
  }
}

/// A search field and a sort button that change the filter and the sort
/// order of the nearest [StudentsOfClassPageScope].
class _FilterBar extends StatelessWidget {
  const _FilterBar();

  @override
  Widget build(BuildContext context) {
    final scope = StudentsOfClassPageScope.of(context);
    return Row(
      spacing: context.gutter,
      children: [
        Expanded(
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: "Tìm theo tên hoặc MSSV",
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: scope.setSearchString,
          ),
        ),
        const _SortButton(),
      ],
    );
  }
}

/// A button that opens the sort menu of the nearest
/// [StudentsOfClassPageScope].
///
/// The menu stays open after an item is selected, so the direction can be
/// toggled by selecting the same item again.
class _SortButton extends StatefulWidget {
  const _SortButton();

  @override
  State<_SortButton> createState() => _SortButtonState();
}

class _SortButtonState extends State<_SortButton> {
  @override
  Widget build(BuildContext context) {
    final scope = StudentsOfClassPageScope.of(context);
    return MenuAnchor(
      menuChildren: [
        for (final aspect in SortAspect.values)
          MenuItemButton(
            closeOnActivate: false,
            leadingIcon: Icon(
              aspect == scope.sortAspect ? Icons.check : null,
            ),
            trailingIcon:
                aspect == scope.sortAspect
                    ? Icon(
                      scope.sortAscending
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                    )
                    : null,
            onPressed:
                () => setState(
                  () => scope.setSort(
                    aspect,
                    ascending:
                        aspect == scope.sortAspect
                            ? !scope.sortAscending
                            : true,
                  ),
                ),
            child: Text(aspect.label),
          ),
      ],
      builder:
          (context, controller, child) => IconButton(
            icon: const Icon(Icons.sort),
            tooltip: "Sắp xếp",
            onPressed:
                () =>
                    controller.isOpen ? controller.close() : controller.open(),
          ),
    );
  }
}

/// Shows a student and their [ContributionStat] in the course class.
class _StudentTile extends ConsumerWidget {
  final int courseClassId;
  final StudentData student;

  const _StudentTile({required this.courseClassId, required this.student});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statAsync = ref.watch(
      contributionStateProvider((
        classId: courseClassId,
        studentId: student.id,
      )),
    );
    final info = switch (statAsync) {
      AsyncData(:final value) =>
        "Đóng góp: ${value.contributionCount}\n"
            "Vắng: ${value.absentCount} · Muộn: ${value.lateCount} · "
            "Phép: ${value.excusedCount}",
      AsyncError(:final error) => error.toString(),
      _ => null,
    };
    return ListTile(
      isThreeLine: info != null,
      title: Text(student.name),
      subtitle: Text(info == null ? student.id : "${student.id}\n$info"),
    );
  }
}
