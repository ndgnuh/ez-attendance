import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/attendance/attendance.dart';
import '../pages/course_class_details/page.dart';
import '../pages/draft/page.dart';
import '../pages/course_class_students/page.dart';
import '../pages/session_progress_note/page.dart';
import '../features/composite_screens/composite_screens.dart';
import '../features/course_class_management/course_class_management.dart';
import '../features/gui/gui.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/settings/settings.dart';
import '../features/student_management/student_management.dart';
import 'database/database.dart';

class AppRouter {
  final BuildContext context;

  const AppRouter(this.context);
  NavigatorState get navigator => Navigator.of(context);

  ProviderContainer get ref => ProviderScope.containerOf(context);

  Widget homePage() {
    if (kDebugMode) {
      // return AttendanceSessionCreatePage(courseClassId: 3);
    }
    return MiddlewarePage();
  }

  Future simpleTo<T>(Widget page, {bool replace = false}) {
    final route = MaterialPageRoute<T>(builder: (context) => page);
    if (replace) {
      return navigator.pushReplacement(route);
    } else {
      return navigator.push<T>(route);
    }
  }

  Future<StudentCompanion?> toAddStudentPage({String? studentId}) {
    final route = MaterialPageRoute<StudentCompanion>(
      builder: (context) => AddStudentPage(studentId: studentId),
    );
    return navigator.push<StudentCompanion>(route);
  }

  Future toAttendanceSessionListPage(int courseClassId) => simpleTo(
    AttendanceSessionListPage(courseClassId: courseClassId),
  );

  Future toAttendanceSessionStudentListPage(int sessionId) => simpleTo(
    AttendanceStudentListPage(sessionId: sessionId),
  );

  Future toCourseClassCreatePage() => simpleTo(CourseClassCreatePage());

  Future toCourseClassDetails(int courseClassId) {
    final route = MaterialPageRoute(
      builder: (context) => CourseClassDetailsPage(id: courseClassId),
    );
    return navigator.push(route);
  }

  Future<void> toCourseClassImportPage() => simpleTo(CourseClassImportPage());

  Future toCourseClassStudentList(int courseClassId) => simpleTo(
    CourseClassStudentList(
      courseClassId: courseClassId,
    ),
  );

  Future toSessionProgressNote(int sessionId) =>
      simpleTo(SessionProgressNotePage(sessionId: sessionId));

  Future<void> toExportPage() => simpleTo(ExportSemesterAttendanceScreen());

  Future toInitialSetupPage() => simpleTo(InitialSetupPage(), replace: true);

  Future toRealHomePage() => simpleTo(HomePage(), replace: true);

  Future toSettingsPage() => simpleTo(SettingsPage());

  Future toDraftPage() => simpleTo(const DraftPage());

  Future toStudentSearchPage() => simpleTo(StudentSearchScreen());
}

extension EzRouter on BuildContext {
  AppRouter get router => AppRouter(this);
}
