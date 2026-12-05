import '../../domain/entities/recent_item.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_datasource.dart';

/// Implementación del repositorio del Dashboard.
class HomeRepositoryImpl implements HomeRepository {
  final HomeLocalDataSource _dataSource;

  const HomeRepositoryImpl(this._dataSource);

  @override
  Future<List<RecentItem>> getRecentItems() => _dataSource.getRecentItems();
}
