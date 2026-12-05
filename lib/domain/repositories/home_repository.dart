import '../entities/recent_item.dart';

/// Contrato para obtener los elementos recientes del Dashboard.
abstract interface class HomeRepository {
  Future<List<RecentItem>> getRecentItems();
}
