import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_routes.dart';
import '../pages/splash_page.dart';

/// Configuración de la navegación por rutas con nombre.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.splash => const SplashPage(),
      _ => const SplashPage(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
