import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../shared/dialogs.dart';
import '../../../../core/database_service.dart';
import '../../../../states/course_classes.dart';

/// Show and edit the class room (location) of a class
class LocationEditTile extends ConsumerWidget {
  static const title = Text("Phòng học");
  final int courseClassId;

  const LocationEditTile({super.key, required this.courseClassId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = classLocationProvider(courseClassId);
    final locationAsync = ref.watch(provider);
    switch (locationAsync) {
      case AsyncLoading():
        return ListTile(
          title: title,
          enabled: false,
          trailing: CircularProgressIndicator(),
        );
      case AsyncError(:final error, :final stackTrace):
        if (kDebugMode) {
          print(stackTrace);
        }
        return ListTile(
          title: title,
          subtitle: Text(error.toString()),
          trailing: Icon(Symbols.error),
          enabled: false,
        );
      case AsyncData(value: final location):
        return ListTile(
          title: title,
          subtitle: Text(location ?? "Chưa có"),
          onTap: () async {
            final newLocation = await showStringEditDialog(
              title: "Phòng học",
              initialValue: location ?? "",
            );
            if (null == newLocation) return;
            final db = await ref.read(databaseProvider.future);
            await db.updateClassLocation(
              courseClassId: courseClassId,
              newLocation: newLocation,
            );
          },
        );
    }
  }
}
