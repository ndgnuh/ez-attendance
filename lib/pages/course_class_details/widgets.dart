import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database_service.dart';
import '../../core/enums.dart';
import '../../shared/dialogs.dart';
import 'page_model.dart';
import 'page_scope.dart';

class PeriodTile extends StatelessWidget {
  final bool isStartPeriod;

  const PeriodTile({super.key, required this.isStartPeriod});

  Text get title => Text(titleText);

  String get titleText => switch (isStartPeriod) {
    true => "Tiết bắt đầu",
    false => "Tiết kết thúc",
  };

  @override
  Widget build(BuildContext context) {
    final period = switch (isStartPeriod) {
      true => CourseClassDetailsModel.startPeriodOf(context),
      false => CourseClassDetailsModel.endPeriodOf(context),
    };

    final subtitleText = switch (period) {
      null => "Chưa có thông tin",
      PeriodData data => "Tiết ${data.id} (${data.humanize})",
    };

    return ListTile(
      title: title,
      subtitle: Text(subtitleText),
      onTap: () async {
        final scope = CourseClassDetailsPageScope.of(context);
        final newValue = await PeriodSelectionDialog.show(
          titleText: titleText,
        );

        if (isStartPeriod) {
          scope.updatePeriods(startPeriod: newValue);
        } else {
          scope.updatePeriods(endPeriod: newValue);
        }
      },
    );
  }
}

/// Shows and edits the day of week of the course class.
class DayOfWeekTile extends StatelessWidget {
  static const titleText = "Ngày học";
  static const title = Text(titleText);

  const DayOfWeekTile({super.key});

  @override
  Widget build(BuildContext context) {
    final dayOfWeek = CourseClassDetailsModel.dayOfWeekOf(context);
    return ListTile(
      title: title,
      subtitle: Text(dayOfWeek?.fullName ?? "Chưa có thông tin"),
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

/// Shows and edits the class room (location) of the course class.
class LocationEditTile extends StatelessWidget {
  static const title = Text("Phòng học");

  const LocationEditTile({super.key});

  @override
  Widget build(BuildContext context) {
    final location = CourseClassDetailsModel.locationOf(context);
    return ListTile(
      title: title,
      subtitle: Text(location ?? "Chưa có"),
      onTap: () async {
        final scope = CourseClassDetailsPageScope.of(context);
        final newLocation = await showStringEditDialog(
          title: "Phòng học",
          initialValue: location ?? "",
        );
        if (null == newLocation) return;
        await scope.updateLocation(newLocation);
      },
    );
  }
}

/// Shows the latest progress note of the course class.
class LatestNoteTile extends StatelessWidget {
  static const title = Text("Tiến độ hiện tại");

  const LatestNoteTile({super.key});

  @override
  Widget build(BuildContext context) {
    final latestNote = CourseClassDetailsModel.latestNoteOf(context);
    return ListTile(
      title: title,
      subtitle: Text(latestNote ?? "Chưa có"),
      trailing: Icon(Symbols.schedule),
    );
  }
}
