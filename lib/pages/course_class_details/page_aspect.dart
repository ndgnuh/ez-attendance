/// An aspect of [CourseClassDetailsModel] that dependents can depend on.
enum CourseClassDetailsAspect {
  /// The class code of the course class.
  classCode,

  /// The class room of the course class.
  location,

  /// The day of week the course class takes place on.
  dayOfWeek,

  /// The start period of the course class.
  startPeriod,

  /// The end period of the course class.
  endPeriod,

  /// The course of the course class.
  course,

  /// The semester of the course class.
  semester,

  /// The latest progress note of the course class.
  latestNote,
}
