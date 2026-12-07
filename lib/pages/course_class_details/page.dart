import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router.dart';
import '../../design.dart';
import 'widgets.dart';
import '../../features/course_class_management/presentation/widgets/export_button.dart';
import 'page_model.dart';
import 'page_scope.dart';

class CourseClassDeleteButton extends StatelessWidget {
  final Function(BuildContext, VoidCallback) builder;
  final int courseClassId;

  const CourseClassDeleteButton({
    super.key,
    required this.builder,
    required this.courseClassId,
  });

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    callback() async {
      final scope = CourseClassDetailsPageScope.of(context);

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
                  child: Text(
                    "Xóa",
                    style: TextStyle(color: Colors.redAccent),
                  ),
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

    return builder(context, callback);
  }
}

class CourseClassDetailsPage extends StatelessWidget {
  static final tabs = [
    const Tab(text: 'Thông tin chung'),
    const Tab(text: 'Danh sách lớp'),
    const Tab(text: 'Buổi điểm danh'),
  ];
  final int id;

  const CourseClassDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin lớp'),
      ),
      body: CourseClassDetailsPageScope(
        courseClassId: id,
        child: SingleChildScrollView(
          child: _GeneralInfoTab(id: id),
        ),
      ),
      // body: TabBarView(
      //   children: [
      //     _GeneralInfoTab(id: id),
      //     _ClassStudentsTab(id: id),
      //     _GeneralInfoTab(id: id),
      //   ],
      // ),
    );
  }
}

class _GeneralInfoTab extends StatelessWidget {
  final int id;
  const _GeneralInfoTab({required this.id});

  @override
  Widget build(BuildContext context) {
    final classCode = CourseClassDetailsModel.classCodeOf(context);
    final course = CourseClassDetailsModel.courseOf(context);
    final semester = CourseClassDetailsModel.semesterOf(context);

    final router = AppRouter(context);

    final generalInfo = [
      ListTile(
        title: Text("Mã lớp"),
        subtitle: Text(classCode),
      ),
      ListTile(
        title: Text("Học phần"),
        subtitle: Text('${course.id} - ${course.name}'),
      ),
      ListTile(
        title: Text("Học kỳ"),
        subtitle: Text(semester.name),
      ),
      ListTile(
        title: Text("Danh sách lớp"),
        subtitle: Text("Tới trang danh sách lớp"),
        trailing: Icon(Symbols.chevron_forward),
        onTap: () => router.toCourseClassStudentList(id),
      ),
      ListTile(
        title: Text("Điểm danh"),
        subtitle: Text("Danh sách buổi điểm danh"),
        trailing: Icon(Symbols.chevron_forward),
        onTap: () => router.toAttendanceSessionListPage(id),
      ),
      ListTile(
        title: Text("Tiến độ hiện tại"),
        subtitle: Text("Tiến độ"),
        trailing: Icon(Symbols.schedule),
        onTap: () => {},
      ),
    ];

    final exportZone = [
      ExportClassAttendanceButton(courseClassId: id),
      ShareClassAttendanceButton(courseClassId: id),
    ];

    final scheduleInfo = [
      LocationEditTile(),
      DayOfWeekTile(),
      PeriodTile(isStartPeriod: true),
      PeriodTile(isStartPeriod: false),
    ];

    final dangerZone = [
      CourseClassDeleteButton(
        courseClassId: id,
        builder: (context, onPress) {
          return ListTile(
            title: Text("Xóa lớp", style: TextStyle(color: Colors.red)),
            onTap: onPress,
          );
        },
      ),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(context.gutter),
      child: Column(
        spacing: context.gutter,
        children: [
          CardSection(
            title: "Thông tin chung",
            children: generalInfo,
          ),
          CardSection(title: "Thời gian biểu", children: scheduleInfo),
          CardSection(
            title: "Ngoại vi",
            children: exportZone,
          ),
          CardSection(
            title: "Vùng nguy hiểm",
            children: dangerZone,
          ),
        ],
      ),
    );
  }
}
