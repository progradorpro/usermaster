import '../../domain/entities/recent_item.dart';

/// Modelo de datos de un elemento reciente.
class RecentItemModel extends RecentItem {
  const RecentItemModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.date,
    required super.type,
  });

  factory RecentItemModel.fromJson(Map<String, dynamic> json) =>
      RecentItemModel(
        id: json['id'] as String,
        title: json['title'] as String,
        subtitle: json['subtitle'] as String,
        date: DateTime.parse(json['date'] as String),
        type: RecentItemType.values.byName(json['type'] as String),
      );
}
