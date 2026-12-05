import '../../core/constants/app_durations.dart';
import '../models/recent_item_model.dart';

/// Fuente de datos SIMULADA de elementos recientes (JSON en memoria).
class HomeLocalDataSource {
  final Duration delay;

  HomeLocalDataSource({this.delay = AppDurations.fakeRequest});

  Future<List<RecentItemModel>> getRecentItems() async {
    await Future.delayed(delay);
    final now = DateTime.now();

    final json = <Map<String, dynamic>>[
      {
        'id': '1',
        'title': 'Revisar Pull Request',
        'subtitle': 'feature/login-ui pendiente de aprobación',
        'date': now.subtract(const Duration(minutes: 15)).toIso8601String(),
        'type': 'task',
      },
      {
        'id': '2',
        'title': 'Nuevo inicio de sesión',
        'subtitle': 'Se detectó un acceso desde Chrome en Windows',
        'date': now.subtract(const Duration(hours: 1)).toIso8601String(),
        'type': 'notification',
      },
      {
        'id': '3',
        'title': 'Mensaje del instructor',
        'subtitle': 'Recuerden subir el enlace de GitHub Pages',
        'date': now.subtract(const Duration(hours: 3)).toIso8601String(),
        'type': 'message',
      },
      {
        'id': '4',
        'title': 'Actualizar el README',
        'subtitle': 'Agregar capturas y el enlace del despliegue',
        'date': now.subtract(const Duration(hours: 6)).toIso8601String(),
        'type': 'task',
      },
      {
        'id': '5',
        'title': 'Perfil actualizado',
        'subtitle': 'Tus datos se guardaron correctamente',
        'date': now.subtract(const Duration(days: 1)).toIso8601String(),
        'type': 'notification',
      },
      {
        'id': '6',
        'title': 'Estudiar Clean Architecture',
        'subtitle': 'Capas: presentación, dominio y datos',
        'date': now.subtract(const Duration(days: 2)).toIso8601String(),
        'type': 'task',
      },
    ];

    return json.map(RecentItemModel.fromJson).toList();
  }
}
