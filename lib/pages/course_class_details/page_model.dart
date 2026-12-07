import 'package:flutter/widgets.dart';

import '../../core/database/database.dart';
import '../../core/enums.dart';
import 'page_aspect.dart';

/// Provides the course class shown by the course class details page to its
/// descendants.
///
/// Dependents register for a [CourseClassDetailsAspect] and are only rebuilt
/// when that aspect changes.
class CourseClassDetailsModel extends InheritedModel<CourseClassDetailsAspect> {
  /// The course class being shown.
  final CourseClassData courseClass;

  /// The course of [courseClass].
  final CourseData course;

  /// The semester of [courseClass].
  final SemesterData semester;

  /// The start period of [courseClass], `null` if it is not set.
  final PeriodData? startPeriod;

  /// The end period of [courseClass], `null` if it is not set.
  final PeriodData? endPeriod;

  /// The latest non-empty progress note of [courseClass], `null` if no
  /// session has a note.
  final String? latestNote;

  const CourseClassDetailsModel({
    super.key,
    required this.courseClass,
    required this.course,
    required this.semester,
    required this.startPeriod,
    required this.endPeriod,
    required this.latestNote,
    required super.child,
  });

  /// Returns the nearest [CourseClassDetailsModel] and makes [context]
  /// depend on [aspect], or on every aspect if [aspect] is `null`.
  static CourseClassDetailsModel of(
    BuildContext context, {
    CourseClassDetailsAspect? aspect,
  }) {
    final model = InheritedModel.inheritFrom<CourseClassDetailsModel>(
      context,
      aspect: aspect,
    );
    assert(model != null, 'No CourseClassDetailsModel found in context');
    return model!;
  }

  /// Returns the class code and makes [context] depend on
  /// [CourseClassDetailsAspect.classCode].
  static String classCodeOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassDetailsAspect.classCode,
    ).courseClass.classCode;
  }

  /// Returns the class room, or `null` if it is not set, and makes [context]
  /// depend on [CourseClassDetailsAspect.location].
  static String? locationOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassDetailsAspect.location,
    ).courseClass.location;
  }

  /// Returns the day of week, or `null` if it is not set, and makes
  /// [context] depend on [CourseClassDetailsAspect.dayOfWeek].
  static DayOfWeek? dayOfWeekOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassDetailsAspect.dayOfWeek,
    ).courseClass.dayOfWeek;
  }

  /// Returns the start period, or `null` if it is not set, and makes
  /// [context] depend on [CourseClassDetailsAspect.startPeriod].
  static PeriodData? startPeriodOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassDetailsAspect.startPeriod,
    ).startPeriod;
  }

  /// Returns the end period, or `null` if it is not set, and makes [context]
  /// depend on [CourseClassDetailsAspect.endPeriod].
  static PeriodData? endPeriodOf(BuildContext context) {
    return of(context, aspect: CourseClassDetailsAspect.endPeriod).endPeriod;
  }

  /// Returns the latest progress note, or `null` if no session has a note,
  /// and makes [context] depend on [CourseClassDetailsAspect.latestNote].
  static String? latestNoteOf(BuildContext context) {
    return of(
      context,
      aspect: CourseClassDetailsAspect.latestNote,
    ).latestNote;
  }

  /// Returns the course and makes [context] depend on
  /// [CourseClassDetailsAspect.course].
  static CourseData courseOf(BuildContext context) {
    return of(context, aspect: CourseClassDetailsAspect.course).course;
  }

  /// Returns the semester and makes [context] depend on
  /// [CourseClassDetailsAspect.semester].
  static SemesterData semesterOf(BuildContext context) {
    return of(context, aspect: CourseClassDetailsAspect.semester).semester;
  }

  @override
  bool updateShouldNotify(CourseClassDetailsModel oldWidget) {
    return courseClass != oldWidget.courseClass ||
        course != oldWidget.course ||
        semester != oldWidget.semester ||
        startPeriod != oldWidget.startPeriod ||
        endPeriod != oldWidget.endPeriod ||
        latestNote != oldWidget.latestNote;
  }

  @override
  bool updateShouldNotifyDependent(
    CourseClassDetailsModel oldWidget,
    Set<CourseClassDetailsAspect> dependencies,
  ) {
    final old = oldWidget.courseClass;
    return dependencies.any(
      (aspect) => switch (aspect) {
        CourseClassDetailsAspect.classCode =>
          courseClass.classCode != old.classCode,
        CourseClassDetailsAspect.location =>
          courseClass.location != old.location,
        CourseClassDetailsAspect.dayOfWeek =>
          courseClass.dayOfWeek != old.dayOfWeek,
        CourseClassDetailsAspect.startPeriod =>
          startPeriod != oldWidget.startPeriod,
        CourseClassDetailsAspect.endPeriod => endPeriod != oldWidget.endPeriod,
        CourseClassDetailsAspect.latestNote =>
          latestNote != oldWidget.latestNote,
        CourseClassDetailsAspect.course => course != oldWidget.course,
        CourseClassDetailsAspect.semester => semester != oldWidget.semester,
      },
    );
  }
}
