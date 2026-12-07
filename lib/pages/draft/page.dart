import 'package:flutter_gutter/flutter_gutter.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// A page for trying out layouts with hard-coded data.
///
/// It has no state and reads nothing from the database. It currently shows a
/// draft of the course class details page.
class DraftPage extends StatelessWidget {
  const DraftPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin lớp"),
        actions: [_MoreMenu()],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(context.gutter),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.gutter,
          children: [
            const _Header(),
            const _NavigationCards(),
            _SectionTitle("Thời gian biểu"),
            const _ScheduleCard(),
            _SectionTitle("Tiến độ gần nhất"),
            const _LatestNoteCard(),
          ],
        ),
      ),
    );
  }
}

/// The class code, course and semester of the class.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.gutterTiny,
      children: [
        Text.rich(
          TextSpan(
            text: "154321",
            children: [
              TextSpan(
                text: " · IT3080",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          style: textTheme.headlineMedium,
        ),
        Text("Mạng máy tính", style: textTheme.titleMedium),
        const Chip(
          avatar: Icon(Symbols.calendar_month),
          label: Text("20241"),
        ),
      ],
    );
  }
}

/// Large cards leading to the student list and the attendance sessions.
class _NavigationCards extends StatelessWidget {
  const _NavigationCards();

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: context.gutter,
      children: const [
        Expanded(
          child: _NavigationCard(icon: Symbols.group, label: "Danh sách lớp"),
        ),
        Expanded(
          child: _NavigationCard(icon: Symbols.how_to_reg, label: "Điểm danh"),
        ),
      ],
    );
  }
}

class _NavigationCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NavigationCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card.filled(
      margin: EdgeInsets.zero,
      color: colorScheme.primaryContainer,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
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

/// The day, periods and class room of the class.
class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard();

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Symbols.event),
            title: const Text("Thứ 3 · Tiết 1–3"),
            subtitle: const Text("6:45 – 9:10"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Symbols.location_on),
            title: const Text("D9-301"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

/// The latest progress note of the class.
class _LatestNoteCard extends StatelessWidget {
  const _LatestNoteCard();

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(context.gutter),
        child: const Text(
          "Chương 3: Tầng giao vận, TCP/IP. "
          "Bài tập 3.2, 3.5 về nhà.",
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.titleSmall);
  }
}

/// The rarely used actions: export, share and delete.
class _MoreMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return PopupMenuButton<void>(
      itemBuilder:
          (context) => [
            const PopupMenuItem(
              child: ListTile(
                leading: Icon(Symbols.download),
                title: Text("Xuất file"),
              ),
            ),
            const PopupMenuItem(
              child: ListTile(
                leading: Icon(Symbols.share),
                title: Text("Chia sẻ"),
              ),
            ),
            PopupMenuItem(
              child: ListTile(
                leading: Icon(Symbols.delete, color: error),
                title: Text("Xóa lớp", style: TextStyle(color: error)),
              ),
            ),
          ],
    );
  }
}
