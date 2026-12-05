import 'package:material_ui/material_ui.dart';

import '../../core/utils/time_ago.dart';
import '../../domain/entities/recent_item.dart';

/// Tarjeta que muestra un elemento reciente del Dashboard.
class RecentItemCard extends StatelessWidget {
  final RecentItem item;

  const RecentItemCard({super.key, required this.item});

  static const Map<RecentItemType, IconData> _icons = {
    RecentItemType.task: Icons.task_alt,
    RecentItemType.notification: Icons.notifications_active_outlined,
    RecentItemType.message: Icons.chat_bubble_outline,
  };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          child: Icon(_icons[item.type]),
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(item.subtitle),
        trailing: Text(
          timeAgo(item.date),
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ),
    );
  }
}
