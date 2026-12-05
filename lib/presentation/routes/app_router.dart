import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_routes.dart';
import '../pages/dashboard_page.dart';
import '../pages/forgot_password_page.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/splash_page.dart';

/// Configuración de la navegación por rutas con nombre.
abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      AppRoutes.splash => const SplashPage(),
      AppRoutes.login => const LoginPage(),
      AppRoutes.register => const RegisterPage(),
      AppRoutes.forgotPassword => const ForgotPasswordPage(),
      AppRoutes.dashboard => const DashboardPage(),
      _ => const LoginPage(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
