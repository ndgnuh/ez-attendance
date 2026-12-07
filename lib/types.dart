import 'shared/utilities.dart';

/// Data model for course class
class ImportData {
  final String courseClassCode;
  final String courseId;
  final String courseName;
  final List<String> studentIds;
  final List<String> studentNames;
  late final List<String> studentEmails;

  ImportData({
    required this.courseClassCode,
    required this.courseId,
    required this.courseName,
    required this.studentIds,
    required this.studentNames,
    List<String>? studentEmails,
  }) : studentEmails =
           studentEmails ??
           autoStudentEmails(
             studentNames: studentNames,
             studentIds: studentIds,
           );
}
