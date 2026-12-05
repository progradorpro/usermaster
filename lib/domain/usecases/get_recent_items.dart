import '../entities/recent_item.dart';
import '../repositories/home_repository.dart';

/// Caso de uso: obtener los elementos recientes, del más nuevo al más viejo.
class GetRecentItems {
  final HomeRepository _repository;

  const GetRecentItems(this._repository);

  Future<List<RecentItem>> call() async {
    final items = await _repository.getRecentItems();
    return [...items]..sort((a, b) => b.date.compareTo(a.date));
  }
}
