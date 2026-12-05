import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/recent_item.dart';
import '../../../domain/usecases/get_recent_items.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  final List<RecentItem> items;

  const HomeLoaded(this.items);
}

final class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);
}

/// Cubit que carga los elementos recientes de la pestaña Inicio.
class HomeCubit extends Cubit<HomeState> {
  final GetRecentItems _getRecentItems;

  HomeCubit(this._getRecentItems) : super(const HomeLoading());

  Future<void> loadItems() async {
    emit(const HomeLoading());
    try {
      emit(HomeLoaded(await _getRecentItems()));
    } catch (_) {
      emit(const HomeError('No se pudieron cargar los elementos recientes'));
    }
  }
}
