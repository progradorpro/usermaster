/// Tiempos usados para simular cargas (no hay backend real en esta etapa).
abstract final class AppDurations {
  /// Tiempo exacto que se muestra la pantalla Splash.
  static const Duration splash = Duration(seconds: 3);

  /// Tiempo de carga simulado al iniciar sesión.
  static const Duration login = Duration(seconds: 2);

  /// Tiempo de carga simulado para registro, recuperación y datos.
  static const Duration fakeRequest = Duration(milliseconds: 1200);
}
