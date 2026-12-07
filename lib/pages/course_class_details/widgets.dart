import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database_service.dart';
import '../../core/enums.dart';
import '../../shared/dialogs.dart';
import 'page_model.dart';
import 'page_scope.dart';

/// Shows the class code, course and semester of the course class.
class CourseClassHeader extends StatelessWidget {
  const CourseClassHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final classCode = CourseClassDetailsModel.classCodeOf(context);
    final course = CourseClassDetailsModel.courseOf(context);
    final semester = CourseClassDetailsModel.semesterOf(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.gutterTiny,
      children: [
        Text.rich(
          TextSpan(
            text: classCode,
            children: [
              TextSpan(
                text: " · ${course.id}",
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          style: theme.textTheme.headlineMedium,
        ),
        Text(course.name, style: theme.textTheme.titleMedium),
        Chip(
          avatar: const Icon(Symbols.calendar_month),
          label: Text(semester.name),
        ),
      ],
    );
  }
}

/// A large card with an [icon] and a [label], calling [onTap] when tapped.
class NavigationCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const NavigationCard({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card.filled(
      margin: EdgeInsets.zero,
      color: colorScheme.primaryContainer,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(context.gutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: context.gutterSmall,
            children: [
              Icon(icon, color: colorScheme.onPrimaryContainer),
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The title of a section of the page.
class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleSmall);
  }
}

/// Shows and edits the day, periods and class room of the course class.
class ScheduleCard extends StatelessWidget {
  const ScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: const Column(
        children: [DayOfWeekTile(), PeriodsTile(), LocationEditTile()],
      ),
    );
  }
}

/// Shows and edits the day of week of the course class.
class DayOfWeekTile extends StatelessWidget {
  static const titleText = "Ngày học";

  const DayOfWeekTile({super.key});

  @override
  Widget build(BuildContext context) {
    final dayOfWeek = CourseClassDetailsModel.dayOfWeekOf(context);
    return ListTile(
      leading: const Icon(Symbols.event),
      title: Text(dayOfWeek?.fullName ?? "Chưa có ngày học"),
      onTap: () async {
        final scope = CourseClassDetailsPageScope.of(context);
        final newValue = await showSelectionDialog(
          title: titleText,
          values: DayOfWeek.values,
          optionBuilder: (value) {
            return Text(value.fullName);
          },
        );
        if (null == newValue) return;
        await scope.updateDayOfWeek(newValue);
      },
    );
  }
}

/// Shows and edits the start and end periods of the course class.
///
/// Tapping it asks for the start period, then for the end period.
class PeriodsTile extends StatelessWidget {
  const PeriodsTile({super.key});

  @override
  Widget build(BuildContext context) {
    final start = CourseClassDetailsModel.startPeriodOf(context);
    final end = CourseClassDetailsModel.endPeriodOf(context);

    final titleText = switch ((start, end)) {
      (null, null) => "Chưa có tiết học",
      _ => "Tiết ${start?.id ?? "?"}–${end?.id ?? "?"}",
    };
    final subtitleText = switch ((start, end)) {
      (PeriodData start, PeriodData end) =>
        "${start.humanizeStartTime} – ${end.humanizeEndTime}",
      _ => null,
    };

    return ListTile(
      leading: const Icon(Symbols.schedule),
      title: Text(titleText),
      subtitle: subtitleText == null ? null : Text(subtitleText),
      onTap: () async {
        final scope = CourseClassDetailsPageScope.of(context);

        final newStart = await PeriodSelectionDialog.show<PeriodData>(
          titleText: "Tiết bắt đầu",
        );
        if (newStart == null) return;
        await scope.updatePeriods(startPeriod: newStart);

        final newEnd = await PeriodSelectionDialog.show<PeriodData>(
          titleText: "Tiết kết thúc",
        );
        if (newEnd == null) return;
        await scope.updatePeriods(endPeriod: newEnd);
      },
    );
  }
}

/// Shows and edits the class room (location) of the course class.
class LocationEditTile extends StatelessWidget {
  static const titleText = "Phòng học";

  const LocationEditTile({super.key});

  @override
  Widget build(BuildContext context) {
    final location = CourseClassDetailsModel.locationOf(context);
    return ListTile(
      leading: const Icon(Symbols.location_on),
      title: Text(location ?? "Chưa có phòng học"),
      onTap: () async {
        final scope = CourseClassDetailsPageScope.of(context);
        final newLocation = await showStringEditDialog(
          title: titleText,
          initialValue: location ?? "",
        );
        if (null == newLocation) return;
        await scope.updateLocation(newLocation);
      },
    );
  }
}

/// Shows the latest progress note of the course class.
class LatestNoteCard extends StatelessWidget {
  const LatestNoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    final latestNote = CourseClassDetailsModel.latestNoteOf(context);
    final theme = Theme.of(context);
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(context.gutter),
        child: switch (latestNote) {
          String note => Text(note),
          null => Text(
            "Chưa có ghi chú",
            style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
          ),
        },
      ),
    );
  }
}
