import 'package:equatable/equatable.dart';

/// Tipos de elementos recientes que se muestran en el Dashboard.
enum RecentItemType { task, notification, message }

/// Elemento reciente (tarea, notificación o mensaje).
class RecentItem extends Equatable {
  final String id;
  final String title;
  final String subtitle;
  final DateTime date;
  final RecentItemType type;

  const RecentItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.type,
  });

  @override
  List<Object?> get props => [id, title, subtitle, date, type];
}
